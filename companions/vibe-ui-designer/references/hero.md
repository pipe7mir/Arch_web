# Hero

Lo usa el Paso 4. Elige la variante, regístrala en `STATE.md` y aplica sus reglas.

## Hero efectivo (todas las webs)

Objetivo: en 5 segundos el visitante sabe qué es, para quién y qué hacer.
- **Estructura:** chip opcional (novedad o prueba social) → titular de ≤8 palabras con un beneficio (nunca "Bienvenido a…") → subtítulo de ≤15 palabras → pareja de CTA en píldora → visual protagonista. Opcional bajo los botones: 1 línea de prueba social (`★ 4,9 · 1.200 pedidos`).
- **Elige 1 variante según el objetivo** y regístrala en `STATE.md`:

| Variante | Para | Visual |
|---|---|---|
| **Escaparate** | Vender objetos | Producto recortado y grande que rota (ver abajo) |
| **Titular gigante** | Servicios, marca personal, agencias | La tipografía es la imagen; visual secundario o abstracto |
| **Demo viva** | Apps, SaaS, herramientas | Vídeo corto en bucle sin sonido o interfaz animada |
| **Inmersivo** | Turismo, gastronomía, eventos, inmobiliaria | Foto o vídeo a sangre con velo para contraste AA y texto encima |

- En `360px` el titular y el CTA primario se ven sin hacer scroll.
- Todos los textos del hero salen de la capa de contenido.
- **Entra** con la secuencia de carga de `references/movimiento.md` y **sale** al hacer scroll (el contenido sube y se atenúa mientras el visual se reduce levemente y la sección siguiente lo cubre).

> **Por que importa:** Un hero con una sola promesa, una acción clara y un visual protagonista convierte más que uno con mucho texto.

## Hero escaparate de producto (obligatorio si la web vende objetos)

El hero es una vitrina, no un bloque de texto con una caja al lado.
- **Producto libre, sin contenedor:** PNG/WebP transparente directamente sobre el fondo de la sección. Prohibido meterlo en tarjeta, marco, cápsula, borde, radio o panel con otro fondo. La sombra de suelo la genera la web (elemento propio bajo el objeto con un degradado radial en forma de elipse), nunca viene pintada en el PNG.
- **Escala de vitrina:** el producto ocupa 55–70 % del alto del hero en escritorio y ≥45 % en móvil; puede romper la grilla y solapar el titular (titular detrás, producto delante).
- **Texto mínimo y orientado a vender:** nombre de la pieza (≤5 palabras), 1 línea de valor o precio, 1 CTA primario de compra ("Comprar", "Ver pieza") + 1 secundario en píldora. Nada más en pantalla.
- **Rotación de productos, una pieza por pantalla:**
  - 3–5 productos que pasan solos cada 5–6 s con fundido + leve desplazamiento o escala del objeto; nombre, precio y CTA cambian con él.
  - Fondo plano del color de marca; opcionalmente un tinte suave propio de cada pieza que transiciona con ella.
  - Indicador discreto: contador `01 / 04` y una línea de progreso fina. Sin flechas gruesas, sin puntos grandes, sin textos superpuestos al objeto.
  - Se pausa con hover, foco, pestaña oculta y con un botón de pausa visible (WCAG 2.2.2). Deslizable con el dedo en móvil y con flechas de teclado.
  - Con `prefers-reduced-motion`: no avanza solo; muestra el primer producto y controles manuales.
- **Capa cinematográfica** (elige 3–4; todas con `transform`/`opacity` en capas propias; con CSS en nivel 1 y con Motion en niveles 2–3):
  - **Luz de estudio:** un foco radial suave detrás del producto, pre-renderizado en una capa propia que "respira" con `opacity` (`.85↔1`, 6–8 s). Al cambiar de pieza, la luz y el tinte de fondo se funden al color de la nueva (dos capas que alternan `opacity`, nunca animando el degradado).
  - **Levitación:** el producto flota en bucle lento (`translateY ±6px`, `rotate ±1deg`, 6–8 s, `ease-in-out`) y su sombra se encoge y aclara en sincronía.
  - **Cambio de pieza como un corte de cine:** la saliente sale con `scale(.94)` + `translateX(-6%)` + `opacity 0` (350 ms); la nueva entra desde `translateX(8%)` + `scale(1.04)` revelándose con máscara (`clip-path: circle()` desde el centro del objeto o barrido lateral) en 600–700 ms con `--ease-emphasized`. El nombre cambia por líneas con máscara y el precio rueda dígito a dígito (cada dígito sube en `translateY`).
  - **Tipografía de fondo:** el material o la colección (`TERRACOTA`) en `18–24vw`, contorno o `opacity .05`, detrás del producto, desplazándose en horizontal muy lento; cambia con la pieza.
  - **Profundidad con el cursor** (solo `pointer: fine`): el producto se mueve `8–12px` en sentido contrario al cursor, la tipografía de fondo `4px`, con `requestAnimationFrame` y suavizado.
  - **Salida al hacer scroll:** el producto se acerca (`scale 1→1.15`) y se centra mientras el texto sube y se atenúa, ligado al scroll (`animation-timeline: view()`).
  - **Giro de producto opcional:** vídeo corto en bucle (360°, 4–6 s, AV1/H.264 sin audio, ≤1,5 MB) que sustituye a la foto solo tras la carga, si la pieza está visible, la conexión es rápida y no hay "ahorro de datos". Su `poster` es la foto (el LCP).
- **Rendimiento del hero** (el efecto nunca empeora el LCP):
  - Hero pintado en el HTML del servidor con su CSS crítico en línea; la primera pieza precargada (`<link rel="preload" as="image" imagesrcset… fetchpriority="high">`), ≤200 KB, AVIF/WebP con alfa en 3 tamaños (`srcset`) con `width`/`height` fijos. El PNG original nunca se sirve.
  - Las demás piezas se precargan en reposo (`requestIdleCallback`, `fetchpriority="low"`) antes de su turno.
  - La lógica del escaparate en JS propio ≤4 KB gzip (nivel 1) o con Motion ya incluido en el stack (niveles 2–3), cargada como módulo diferido; el hero se ve completo antes de que llegue.
  - Cada capa animada en su propia capa de composición (`will-change: transform` solo mientras anima); bucles pausados cuando el hero sale de pantalla, la pestaña se oculta o el usuario pausa (`animation-play-state: paused`).
  - Secciones bajo el pliegue con `content-visibility: auto` y `contain-intrinsic-size` para que el navegador solo trabaje en el hero al cargar.
  - Con `prefers-reduced-motion` o "ahorro de datos": sin bucles, sin cursor ni vídeo; queda la luz estática y el cambio de pieza en fundido simple.
- **Sin imagen todavía:** el hero se vuelve tipográfico (titular grande + CTA). Nunca un recuadro vacío ni avisos tipo "Sube tu imagen" en la web pública; esos mensajes van solo en el panel de administración.

> **Por que importa:** Un objeto grande, recortado y sin cajas alrededor se percibe como producto premium y lleva la mirada directo a la compra.
