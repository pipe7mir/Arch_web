# Composición y jerarquía (anti-islas)

Lo usa el Paso 4.

- **Cero `card-soup`:** prohibido envolver cada elemento en una tarjeta con borde, sombra y `border-radius` exagerado. Excepción: la tarjeta de producto en cristal de `references/componentes.md` en catálogos y destacados.
- **Composición continua:** padding de sección `clamp(4rem, 8vw, 7rem)`, cambios suaves de fondo por banda (`--color-bg` ↔ `--color-bg-alt`) y divisores finos de `1px` (`--color-line`).
- **Elevación:** máx. 1 nivel de borde/sombra por pantalla, y solo para agrupar elementos interactivos reales (formulario, tabla, comparativa).
- **Grillas con propósito:** 40/60, 50/50 con aire o lista horizontal con divisores. Prohibido el patrón "hero centrado + 3 tarjetas iguales".
- **Una sola acción primaria (CTA) destacada por vista**; el resto, botones secundarios en píldora o enlaces dentro del contenido.
- **Espaciado calculado, nunca a ojo:**
  - Una sola escala (base 8): `4 · 8 · 12 · 16 · 24 · 32 · 48 · 64 · 96 · 128 px`. Prohibido cualquier valor fuera de ella.
  - Proximidad 1 : 2 : 4 → elementos relacionados `16px`, bloques dentro de una sección `32–48px`, secciones `--section-pad`. Lo que está junto se lee como grupo.
  - Contenedor `max-width: 1200–1280px` con márgenes laterales `clamp(1rem, 4vw, 2.5rem)`; todo se alinea a las mismas columnas de una grilla de 12.
  - Alto mínimo de bloque hero: `min(88svh, 760px)`; nunca pantallas medio vacías ni bloques apretados.
- **Menos elementos compitiendo:** por vista, 1 titular, 1 CTA primario (el botón flotante de WhatsApp no cuenta), 1 imagen protagonista y máx. 3 tamaños de texto visibles. Si un elemento no ayuda a decidir, se quita.
- **Longitud con criterio (no scroll infinito):**
  - Landing de máx. 6 secciones; el resto del contenido va a páginas propias.
  - Colecciones (productos, galería, testimonios, servicios) en patrones horizontales: carrusel con `scroll-snap`, tabs o segmentos. Catálogos con paginación o "Cargar más", nunca scroll infinito.
  - Detalles secundarios (FAQ, condiciones) en acordeones `<details>`.
- **Web multipágina, no un HTML interminable:** cada entrada del menú es una página real con su ruta (`/piezas`, `/taller`). Prohibido que el menú solo salte a anclas `#seccion` de la misma página, salvo que el usuario pida una one-page. Header y mega-menú: ver `references/componentes.md`.
- **Dinámico, sin textos quemados:**
  - Todo el contenido (menú, productos, textos de secciones, footer) sale de datos: `content/*.json`/`.md`, CMS o base de datos. Los componentes reciben props; ningún texto de negocio escrito a mano dentro del JSX/HTML. Ese contenido se lee al compilar o en el servidor, nunca con `fetch` en el navegador para pintar la página.
  - Menos texto y más interacción: tabs o controles segmentados que cambian el contenido en el sitio, filtros de catálogo instantáneos con estado en la URL (`?categoria=ceramica`), vista rápida de producto, carruseles con `scroll-snap`.
  - Transiciones entre páginas con View Transitions API (fallback sin animación) y skeletons mientras carga, nunca pantallas en blanco.
- **Principios de producto premium** (aplican a todos los estilos):
  - **Una idea por pantalla:** titular de ≤8 palabras, subtítulo de ≤15 y 1 acción. Si hace falta más texto, es otra sección.
  - **Lo que se vende es el protagonista:** imagen grande y de calidad sobre fondo limpio, con dirección de arte (`<picture>` con recortes distintos para móvil y escritorio). Nada de fotos de stock genéricas.
  - **La tipografía también es imagen:** display de hasta `clamp(3rem, 2rem + 5vw, 6rem)` en la sección principal; el resto de la página baja de tamaño con jerarquía clara.
  - **Capítulos con ritmo:** alterna bandas (claro ↔ oscuro o `--color-bg` ↔ `--color-bg-alt`) para marcar cada tema; en páginas de producto, sub-navegación sticky con las secciones.
  - **Resumen tipo bento:** una grilla de módulos de distintos tamaños está permitida solo para resumir características, una por página y como su único nivel de elevación.
  - **Precisión:** todo alineado a la grilla, márgenes ópticos en titulares grandes, iconos del mismo trazo y cifras con `font-variant-numeric: tabular-nums` en tablas y precios.

> **Por que importa:** Un espaciado con escala y proporción fija, menos elementos y páginas cortas hacen que el diseño se perciba ordenado, moderno y fácil de recorrer.
