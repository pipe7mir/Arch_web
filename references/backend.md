# Backend y API: el servidor decide (Fases 2–4)

Obligatorio en toda web con backend: tienda, reservas, login, panel o formularios que guardan datos. Lo usan la Fase 2 (contrato de API), la Fase 3 (cada endpoint) y la Fase 4 (pruebas de manipulación).

**Principio:** el navegador es territorio del usuario y cualquiera puede editar lo que envía (DevTools, curl, Postman). El frontend solo **pide**; el backend **decide**. Nunca confíes en un dato del cliente que afecte a dinero, permisos o identidad.

## 1. Lo que el frontend NUNCA envía (y el backend ignora si llega)

| Dato | Quién lo decide | De dónde sale en el servidor |
|---|---|---|
| Precio, subtotal, total, impuestos, envío | Backend | Base de datos de productos + reglas de envío e impuestos |
| Descuento o cupón aplicado | Backend | El cliente envía solo el **código**; el servidor lo valida (vigencia, usos, mínimo, usuario) y calcula el importe |
| Rol, permisos, `isAdmin`, plan | Backend | Tabla de roles, leída en cada petición desde la sesión |
| `userId`, `ownerId`, autor | Backend | La sesión autenticada (cookie `HttpOnly`); nunca del cuerpo ni de la URL |
| Estado de pedido o de pago (`paid`, `shipped`) | Backend | Webhook firmado de la pasarela o acción de un admin autorizado |
| Stock, saldo, puntos, créditos | Backend | Base de datos, con actualización atómica (transacción o `UPDATE … WHERE stock >= n`) |
| Fechas de creación, IDs internos, campos de auditoría | Backend | El propio servidor |

El cliente solo envía **intención + referencias**: `{ productId, quantity }`, `{ couponCode }`, `{ slotId }`, `{ message }`.

## 2. Contrato de la API (Fase 2, sección B)

Tabla obligatoria por endpoint:

| Ruta | Método | Quién puede (rol) | El cliente envía | El servidor calcula/decide | Respuesta |
|---|---|---|---|---|---|
| `/api/cart/quote` | POST | público | `[{productId, quantity}]`, `couponCode?` | precios, descuento, envío, total | líneas + total |
| `/api/orders` | POST | cliente | `cartId` o líneas, `addressId` | total final, `userId`, estado `pending` | `{orderId, total, checkoutUrl}` |
| `/api/admin/users/:id/role` | PATCH | admin | `{role}` (de una lista cerrada) | valida que quien pide es admin y registra auditoría | usuario sin datos sensibles |

## 3. Reglas de implementación (Fase 3)

1. **Esquema estricto en cada entrada:** validación con lista blanca (Zod `.strict()`, Pydantic `extra="forbid"`) que **rechaza** campos desconocidos como `price`, `role`, `total` o `userId`. Nunca pases el body entero al ORM (`Model.create(req.body)`): eso permite asignación masiva.
   ```ts
   const LineaPedido = z.object({ productId: z.string().uuid(), quantity: z.number().int().min(1).max(20) }).strict();
   const CrearPedido = z.object({ lines: z.array(LineaPedido).min(1).max(50), couponCode: z.string().max(32).optional() }).strict();
   ```
2. **Precio desde la base de datos, siempre:** el total se recalcula en el servidor en cada cotización y otra vez al crear el pedido. El importe que se manda a la pasarela (Stripe, Mercado Pago) sale de ese cálculo, nunca del cliente.
3. **Dinero en enteros:** céntimos o la unidad mínima (`18500000` = $185.000,00), nunca `float`. Moneda explícita por pedido.
4. **Precio congelado en el pedido:** al crear el pedido guarda el precio unitario y el total calculados; si el producto cambia de precio después, el pedido no cambia.
5. **Roles solo en el servidor:** el rol se lee de la base de datos en cada petición (o de un token firmado por el servidor que el cliente no puede alterar). La columna `role` no se puede escribir desde los endpoints del usuario; cambiarla exige rol admin, un endpoint propio y queda registrado en la auditoría.
6. **Autorización por recurso (anti-IDOR):** cada consulta filtra por el dueño (`WHERE id = :id AND user_id = :sessionUserId`) o comprueba el rol. Denegar por defecto. Con Supabase/Firebase: RLS o Security Rules que impiden escribir `price`, `role` y `status` desde el cliente.
7. **Ocultar en la interfaz no es proteger:** el botón de admin oculto en el frontend es solo diseño; el endpoint igual debe devolver `403` a quien no sea admin.
8. **Respuestas mínimas (DTO de salida):** devuelve solo lo que la vista necesita. Nunca hashes, tokens, costos internos, márgenes, roles ni datos de otros usuarios.
9. **Pagos con webhook firmado:** el pedido pasa a `paid` solo cuando llega el webhook de la pasarela con firma verificada y el importe y la moneda coinciden con el pedido. La página de "gracias" no marca nada como pagado.
10. **Idempotencia:** los endpoints que cobran o crean pedidos aceptan una `Idempotency-Key` para que un doble clic no cree dos pedidos.
11. **Límites de negocio en el servidor:** cantidad máxima por línea, stock disponible, cupón de un solo uso, reservas sin solaparse; todo comprobado dentro de una transacción.
12. **Errores genéricos:** `400` con el campo inválido, `401`, `403`, `404`, `409` (conflicto de stock o duplicado), `429`; sin trazas ni mensajes internos.

## 4. Pruebas de manipulación (Fase 4)

Cada prueba debe fallar de forma segura (el servidor ignora o rechaza el dato manipulado):

```bash
# Precio inyectado: rechazado (400) o ignorado; el total debe salir de la base de datos
curl -s -X POST https://app/api/cart/quote -H 'Content-Type: application/json' \
  -d '{"lines":[{"productId":"<id>","quantity":1,"price":1}]}'
# Total o descuento inyectado en el pedido: 400
curl -s -X POST https://app/api/orders -H 'Content-Type: application/json' -b 'session=<cliente>' \
  -d '{"lines":[{"productId":"<id>","quantity":1}],"total":1,"discount":100}' -w '\n%{http_code}\n'
# Escalada de rol desde el perfil: 400/403 y el rol no cambia
curl -s -X PATCH https://app/api/me -H 'Content-Type: application/json' -b 'session=<cliente>' \
  -d '{"name":"Ana","role":"admin"}' -w '\n%{http_code}\n'
# Endpoint de admin con sesión de cliente: 403
curl -s -o /dev/null -w '%{http_code}\n' -X PATCH https://app/api/admin/users/<id>/role -b 'session=<cliente>' -d '{"role":"admin"}'
# Cantidad negativa o enorme: 400
curl -s -o /dev/null -w '%{http_code}\n' -X POST https://app/api/cart/quote -H 'Content-Type: application/json' \
  -d '{"lines":[{"productId":"<id>","quantity":-5}]}'
```

Además: cambia el precio de un producto en la base de datos y comprueba que los pedidos anteriores conservan su total; envía un webhook sin firma o con otro importe y comprueba que el pedido no pasa a `paid`.
