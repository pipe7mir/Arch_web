# Funcionalidades a la carta

Catálogo y criterio "funciona de verdad". Lo usan la Fase 1 (elegir), la Fase 2 (tabla del blueprint), la Fase 3 (un paso por funcionalidad) y la Fase 4 (prueba de cada una).

El cliente elige qué funcionalidades quiere; cada una incluida tiene su paso en el roadmap y su prueba en el QA.

| Funcionalidad | Funciona de verdad cuando… |
|---|---|
| **Búsqueda** | Índice de todo el contenido público (páginas, productos, artículos) generado al compilar (Pagefind, MiniSearch) o en servidor. Se abre con el icono, `/` o `⌘K`; resultados mientras se escribe (≤100 ms), navegables con flechas y `Enter`; resalta coincidencias; estados de "sin resultados" con sugerencias; página `/buscar?q=` compartible; funciona en móvil. |
| **Cambio de tema** | Claro, oscuro y "sistema" (`prefers-color-scheme`). Tokens de color para ambos temas con contraste AA en los dos; se guarda en `localStorage`; script en línea en `<head>` para que no parpadee al cargar (código listo: `companions/vibe-ui-designer/assets/tema.html`); imágenes y logos adaptados; `aria-pressed`/etiqueta clara. |
| **Idiomas** | Rutas por idioma (`/en/…`), textos desde la capa de contenido, `hreflang` y `lang` correctos, el selector mantiene la página actual. |
| **Carrito / compra** | Añadir, cambiar cantidad y quitar; contador del header en vivo; persiste entre visitas; resumen con totales **calculados en el servidor** desde la base de datos (el carrito del navegador guarda solo `productId` y cantidad); checkout con pasarela (Stripe, Mercado Pago) en modo test hasta el despliegue. |
| **Favoritos** | Guardar y quitar con un toque, contador, página de favoritos, persistencia local (o en cuenta si hay login). |
| **Formulario de contacto / reservas** | Validación, envío real (email o base de datos), rate limit, confirmación en pantalla y aviso al negocio. |
| **WhatsApp (botón flotante) — incluido por defecto** | Botón fijo abajo a la derecha en el color disruptivo (código listo: `companions/vibe-ui-designer/assets/whatsapp-fab.html`), enlace `wa.me` con el número real y mensaje prellenado según la página o el producto; horario visible si no hay atención 24 h. |
| **Newsletter** | Alta real con proveedor (Brevo, Mailchimp, Buttondown), doble confirmación, mensajes de éxito y error. |
| **Mapa** | Fachada estática ligera que carga el mapa interactivo al tocar, con dirección y botón "Cómo llegar". |
| **Compartir** | Web Share API en móvil y copiar enlace con aviso en escritorio. |
| **Cuenta / login** | Registro, inicio, cierre de sesión, recuperar contraseña y área privada; activa OWASP. |

- **WhatsApp va por defecto** en toda web con interfaz: pide el número en la Fase 1 (o en **Supuestos**). Si no hay número, el botón no se muestra hasta tenerlo; se quita con `quita whatsapp`.
- **Cómo se eligen:**
  - Modo guiado: tras las preguntas de la Fase 1, muestra la lista numerada con las recomendadas por rubro marcadas con ⭐; el usuario responde con los números (`1 2 5`) o "las recomendadas".
  - Modo automático: incluye solo las recomendadas para el rubro y lístalas en **Supuestos**.
- **Añadir o quitar en cualquier momento:** `añade <funcionalidad>` / `quita <funcionalidad>`. Al añadir, entra al roadmap con su paso y su prueba. Al quitar, se elimina todo rastro (UI, código, rutas, dependencias y tokens); nunca queda un botón huérfano.
- Regístralas en `STATE.md` → `Funcionalidades:`.
