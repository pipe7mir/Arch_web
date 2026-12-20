---
name: vibe-ui-designer
description: Diseñador UI compañero de arch-web. Define el sistema visual de una web antes de codificar componentes (estilo visual por rubro con rasgo firma, paleta 60-30-10, tipografía, espaciado calculado, botones, formularios, footer, tokens CSS y efectos de scroll), con principios de diseño de producto premium evitando el aspecto genérico de las webs hechas con IA o con plantillas antiguas. Úsala cuando el usuario pida paleta de colores, tipografía, design tokens, estilo visual, identidad de la interfaz, diseño de botones, formularios o footer, microinteracciones o animaciones, o cuando arch-web haga el handoff al terminar la Fase 2.
---

# Vibe UI Designer

Produce un sistema visual listo para codificar en **≤3 turnos**. No escribe componentes: entrega decisiones y `tokens.css`.

## Reglas

1. Hereda las reglas de ahorro de tokens de `arch-web`: cero relleno, diffs quirúrgicos, una tarea por turno.
2. Si existe `STATE.md`, léelo primero y no repitas preguntas que ya responde.
3. Respeta el `Modo:` de `STATE.md` (si no hay, guiado). **Automático:** decide tú todos los pasos y entrégalos en ≤2 turnos, con el motivo de cada decisión en 1 línea. **Guiado:** en las decisiones del Paso 1 (estilo), Paso 2 (paleta) y Paso 3 (tipografía) presenta 2–3 opciones con el "Formato de opciones" de `arch-web`; el resto lo decides tú.
4. Cada decisión crítica de estilo, color, tipografía, composición, componentes o animación (pasos 1–8) termina con exactamente 1 línea `> **Por que importa:** ...`.
5. Todo color de texto o UI pasa contraste WCAG AA: 4.5:1 en texto normal, 3:1 en texto grande e iconos.

## Paso 1 — Dirección (máx. 3 preguntas, sin código)

1. 3 adjetivos de la marca (ej.: cercana, precisa, cálida).
2. ¿Colores o logo existentes? ¿Alguna web de referencia?
3. ¿Modo oscuro: sí, no o después?

Modo automático o "decide tú": no preguntes; deduce la dirección del rubro y de `STATE.md`, escríbela en 2 líneas y continúa.

Modo guiado: tras las preguntas, ofrece 2–3 estilos del catálogo como opciones, cada uno con una muestra mínima para que se pueda imaginar:
```
**Decisión: estilo visual**
1. Editorial cálido ⭐ Recomendada — fondo #F4EFE6 · texto #2B2A26 · acento #B84F1F · Fraunces + Source Sans 3 · rasgo: fotos de taller con pie de foto
2. Premium minimal — fondo #F5F5F2 · texto #111 · acento #1D4ED8 · Geist + Geist · rasgo: producto gigante sobre blanco
3. Tech dinámico — fondo #0E0E10 · texto #F2F2F2 · acento #E4FF3A · Archivo + Manrope · rasgo: módulos de anchos variables
Responde con el número o mezcla ("1 con el acento de 3").
```

Con las respuestas y el rubro de `STATE.md`:
1. **Elige 1 estilo del catálogo** (abajo) según rubro, público y objetivo. Puedes combinar máx. 2: uno base y otro de acento.
2. **Define 1 rasgo firma**: el elemento que hará reconocible la web (ej.: titular gigante a sangre, banda oscura cinematográfica, forma recurrente, fotografía con tratamiento propio). Se repite con disciplina en toda la web.
3. Regístralos en `STATE.md` (`Estilo: <base> [+ acento] · Rasgo firma: ...`). Los pasos 2–7 aplican los valores de ese estilo.
4. **Si la web vende objetos**, recomienda al usuario, en 1 línea y antes de construir:
   ```
   📦 Para el escaparate, prepara cada producto en PNG con fondo transparente, recortado, mín. 2000 px en el lado largo, misma luz y ángulo en todos. La web los publicará optimizados en WebP/AVIF.
   ```

> **Por que importa:** Un estilo elegido por necesidad del cliente y un rasgo firma constante dan identidad propia en lugar de una plantilla neutra.

### Catálogo de estilos visuales

Inspirados en los **principios** de los mejores sitios de producto (Apple, Google, Samsung), nunca en sus marcas: prohibido copiar logos, imágenes, textos, layouts exactos o fuentes propietarias (SF Pro, Google Sans, SamsungOne).

| Estilo | Para quién | Paleta | Tipografía (libre) | Forma | Imagen y movimiento | Componente firma |
|---|---|---|---|---|---|---|
| **Premium minimal** (principios tipo Apple) | Producto físico, tecnología, lujo, arquitectura, estudios | Blanco cálido / casi negro tintado, acento mínimo; capítulos alternando claro ↔ oscuro | Sans neo-grotesca (Geist, Manrope, Inter Display) en 600–700, display enorme | Radios medios (`12–20px`), casi sin bordes | Producto aislado en estudio, mucha aire; revelado y escala lenta al hacer scroll | Titular gigante + producto a pantalla completa; sub-nav sticky de la página |
| **Sistema amable** (principios tipo Google / Material) | SaaS, apps, educación, servicios digitales, ONG | Roles de color: `primary`, `secondary`, `tertiary` y sus `container` tonales sobre neutro claro | Sans humanista o geométrica redondeada (Figtree, Plus Jakarta Sans, Outfit) | Radios grandes en contenedores (`20–28px`), botones píldora | Ilustración plana o capturas de producto; transiciones de forma y color | Contenedores tonales de color suave en vez de sombras; chips y filtros |
| **Tech dinámico** (principios tipo Samsung) | E-commerce, electrónica, deporte, retail, automoción | Base negra o blanca de alto contraste, 1 acento eléctrico controlado | Sans ancha o condensada (Archivo, Barlow, Space Grotesk) en mayúsculas para display | Rectos o radio pequeño (`0–8px`) | Producto a sangre, ángulos dinámicos; carruseles horizontales y banners que entran en deslizamiento | Grilla de módulos de anchos variables + carrusel de producto con `scroll-snap` |
| **Editorial cálido** | Gastronomía, artesanía, boutique, turismo, bienestar | Neutros papel, 1 acento terroso | Serif de display (Fraunces, Lora) + sans legible | Radios pequeños (`4–10px`) | Fotografía natural de luz cálida; aparición suave | Composición tipo revista: asimetría 40/60 y pies de foto |
| **Corporativo sobrio** | Legal, finanzas, salud, B2B, industria | Neutros fríos, azul o verde profundo, semánticos claros | Sans sobria (IBM Plex Sans, Source Sans 3) | Radios pequeños, divisores de `1px` | Fotografía real del equipo y del lugar, datos y gráficos; movimiento mínimo | Cifras clave grandes y tablas comparativas limpias |

## Paso 2 — Paleta 60-30-10

| Rol | % de superficie | Uso |
|---|---|---|
| Dominante | 60 % | Fondos y grandes áreas |
| Secundario | 30 % | Superficies, tarjetas, texto principal |
| Acento | 10 % | Solo CTA, enlaces y estados activos |

- Añade semánticos: `success`, `warning`, `danger`, `info`.
- Escala de 5 tonos por color (50, 100, 500, 700, 900).
- Indica el contraste de cada par texto/fondo usado (mín. `4.5:1` en texto normal).
- Neutros tintados (levemente cálidos o fríos según el rubro) en vez de `#000`/`#FFF` puros: ej. fondo `#F7F5F0`, texto `#1C2B36`.
- Acento **solo** en CTA principal, enlaces clave y estados activos. Nunca en fondos de sección, iconos decorativos ni titulares.
- Prohibidos los degradados morado/azul genéricos y los brillos neón, salvo justificación explícita de marca.

> **Por que importa:** Si el acento aparece en todo, el usuario ya no sabe dónde hacer clic.

## Paso 3 — Tipografía

- Máx. 2 familias (títulos + texto); justifica la elección con los 3 adjetivos.
- Escala modular 1.25, fluida con `clamp()` entre móvil y escritorio (ej. `clamp(2.5rem, 1.6rem + 4vw, 4.5rem)` en el titular principal).
- Titulares grandes: `letter-spacing` de `-0.02em` a `-0.04em` (más negativo cuanto mayor el tamaño) y `line-height` 1.05–1.15.
- Cuerpo alineado a la izquierda (nunca centrado en párrafos de más de 2 líneas), `line-height` 1.5–1.65 y `max-width: 65ch`.
- Carga: `font-display: swap`, solo los pesos usados (máx. 3).

> **Por que importa:** Una escala fluida con titulares apretados y medida de 65ch da un ritmo editorial legible en cualquier pantalla.

## Paso 4 — Composición y jerarquía (anti-islas)

- **Cero `card-soup`:** prohibido envolver cada elemento en una tarjeta con borde, sombra y `border-radius` exagerado.
- **Composición continua:** padding de sección `clamp(4rem, 8vw, 7rem)`, cambios suaves de fondo por banda (`--color-bg` ↔ `--color-bg-alt`) y divisores finos de `1px` (`--color-line`).
- **Elevación:** máx. 1 nivel de borde/sombra por pantalla, y solo para agrupar elementos interactivos reales (formulario, tabla, comparativa).
- **Grillas con propósito:** 40/60, 50/50 con aire o lista horizontal con divisores. Prohibido el patrón "hero centrado + 3 tarjetas iguales".
- **Una sola acción primaria (CTA) destacada por vista**; el resto, enlaces o botones secundarios.
- **Espaciado calculado, nunca a ojo:**
  - Una sola escala (base 8): `4 · 8 · 12 · 16 · 24 · 32 · 48 · 64 · 96 · 128 px`. Prohibido cualquier valor fuera de ella.
  - Proximidad 1 : 2 : 4 → elementos relacionados `16px`, bloques dentro de una sección `32–48px`, secciones `--section-pad`. Lo que está junto se lee como grupo.
  - Contenedor `max-width: 1200–1280px` con márgenes laterales `clamp(1rem, 4vw, 2.5rem)`; todo se alinea a las mismas columnas de una grilla de 12.
  - Alto mínimo de bloque hero: `min(88svh, 760px)`; nunca pantallas medio vacías ni bloques apretados.
- **Menos elementos compitiendo:** por vista, 1 titular, 1 CTA primario, 1 imagen protagonista y máx. 3 tamaños de texto visibles. Si un elemento no ayuda a decidir, se quita.
- **Longitud con criterio (no scroll infinito):**
  - Landing de máx. 6 secciones; el resto del contenido va a páginas propias.
  - Colecciones (productos, galería, testimonios, servicios) en patrones horizontales: carrusel con `scroll-snap`, tabs o segmentos. Catálogos con paginación o "Cargar más", nunca scroll infinito.
  - Detalles secundarios (FAQ, condiciones) en acordeones `<details>`.
- **Header:** compacto (`64–72px`), fijo, y se reduce o gana fondo al hacer scroll; máx. 5 enlaces + 1 CTA.
- **Principios de producto premium** (aplican a todos los estilos):
  - **Una idea por pantalla:** titular de ≤8 palabras, subtítulo de ≤20 y 1 acción. Si hace falta más texto, es otra sección.
  - **Lo que se vende es el protagonista:** imagen grande y de calidad sobre fondo limpio, con dirección de arte (`<picture>` con recortes distintos para móvil y escritorio). Nada de fotos de stock genéricas.
  - **La tipografía también es imagen:** display de hasta `clamp(3rem, 2rem + 5vw, 6rem)` en la sección principal; el resto de la página baja de tamaño con jerarquía clara.
  - **Capítulos con ritmo:** alterna bandas (claro ↔ oscuro o `--color-bg` ↔ `--color-bg-alt`) para marcar cada tema; en páginas de producto, sub-navegación sticky con las secciones.
  - **Resumen tipo bento:** una grilla de módulos de distintos tamaños está permitida solo para resumir características, una por página y como su único nivel de elevación.
  - **Precisión:** todo alineado a la grilla, márgenes ópticos en titulares grandes, iconos del mismo trazo y cifras con `font-variant-numeric: tabular-nums` en tablas y precios.

### Hero escaparate de producto (obligatorio si la web vende objetos)

El hero es una vitrina, no un bloque de texto con una caja al lado.
- **Producto libre, sin contenedor:** PNG/WebP transparente directamente sobre el fondo de la sección. Prohibido meterlo en tarjeta, marco, cápsula, borde, radio o panel con otro fondo. Solo se permite una sombra de suelo suave bajo el objeto.
- **Escala de vitrina:** el producto ocupa 55–70 % del alto del hero en escritorio y ≥45 % en móvil; puede romper la grilla y solapar el titular (titular detrás, producto delante).
- **Texto mínimo y orientado a vender:** nombre de la pieza (≤5 palabras), 1 línea de valor o precio, 1 CTA primario de compra ("Comprar", "Ver pieza") + 1 enlace secundario. Nada más en pantalla.
- **Rotación de productos, una pieza por pantalla:**
  - 3–5 productos que pasan solos cada 5–6 s con fundido + leve desplazamiento o escala del objeto; nombre, precio y CTA cambian con él.
  - Fondo plano del color de marca; opcionalmente un tinte suave propio de cada pieza que transiciona con ella.
  - Indicador discreto: contador `01 / 04` y una línea de progreso fina. Sin flechas gruesas, sin puntos grandes, sin textos superpuestos al objeto.
  - Se pausa con hover, foco, pestaña oculta y con un botón de pausa visible (WCAG 2.2.2). Deslizable con el dedo en móvil y con flechas de teclado.
  - Con `prefers-reduced-motion`: no avanza solo; muestra el primer producto y controles manuales.
- **Rendimiento:** la primera pieza con `fetchpriority="high"` y sin `lazy` (es el LCP); las demás `loading="lazy"`. Formato servido WebP/AVIF con alfa y `width`/`height` fijos.
- **Sin imagen todavía:** el hero se vuelve tipográfico (titular grande + CTA). Nunca un recuadro vacío ni avisos tipo "Sube tu imagen" en la web pública; esos mensajes van solo en el panel de administración.

> **Por que importa:** Un objeto grande, recortado y sin cajas alrededor se percibe como producto premium y lleva la mirada directo a la compra.

> **Por que importa:** Un espaciado con escala y proporción fija, menos elementos y páginas cortas hacen que el diseño se perciba ordenado, moderno y fácil de recorrer.

## Paso 5 — Componentes clave: botones, formularios y footer

**Botones (3 niveles, misma familia):**
- **Primario:** relleno de acento, texto claro, 1 por vista.
- **Secundario:** mismo alto, radio y padding que el primario, pero borde `1.5px` en color de texto (`--color-text` al 25–35 %) o fondo neutro tintado (`--color-bg-alt`); texto en color de texto, nunca en acento.
- **Terciario:** enlace de texto con subrayado fino o flecha `→` que se desplaza `2–4px` en hover.
- Medidas: alto `44–48px`, padding horizontal `1.25–1.5em`, peso 600, sin sombras ni degradados; radio según el estilo elegido (recto, medio o píldora), igual en los 3 niveles.
- Estados definidos para los 3 niveles: `hover`, `:focus-visible` (anillo `2px` con `offset 2px`), `active` (`scale(.98)`), `disabled` y `loading` (spinner sin cambiar el ancho).
- Prohibido: dos botones rellenos lado a lado, secundario de bajo contraste, botones de distintos altos en la misma fila.

> **Por que importa:** Una jerarquía de botones clara le dice al usuario qué hacer primero sin que las acciones compitan entre sí.

**Formularios y entrada de datos:**
- Más de 5 campos → **formulario por pasos horizontal**: grupos de 2–4 campos por paso, transición `translateX` entre pasos, indicador "Paso 2 de 3" con barra de progreso y botón "Atrás" secundario.
- **Revelado progresivo:** los campos condicionales aparecen solo cuando aplican (ej. "Empresa" solo si el tipo es empresa), con `opacity` + `translateY(8px)`.
- Opciones cortas como chips, controles segmentados o tarjetas de opción en fila horizontal (con `scroll-snap` en móvil) en vez de `<select>` largos.
- Etiqueta siempre visible arriba del campo (nunca solo placeholder), validación al salir del campo, errores con `aria-live` y foco al título del paso al avanzar.
- Resumen editable antes de enviar y confirmación en la misma vista (sin recargar).

> **Por que importa:** Dividir y revelar los campos en pasos cortos reduce el abandono, sobre todo en móvil.

**Footer (cierre limpio):**
- Una banda de cierre opcional antes del footer con 1 frase + CTA primario.
- Footer de máx. 3 columnas: marca + 1 frase, enlaces clave (≤6), contacto y horario. Debajo, una fila con legal, año y redes en iconos lineales monocromos.
- Fondo neutro oscuro tintado o `--color-bg-alt`, divisores de `1px`, mismo contenedor y grilla que el resto.
- Prohibido: 4+ columnas de enlaces genéricos, widgets ("Entradas recientes", nube de etiquetas), mapas gigantes embebidos, logos de redes a color, newsletter más grande que el contenido.

> **Por que importa:** Un footer corto y ordenado cierra la página con confianza en vez de parecer una plantilla de blog.

## Paso 6 — Tokens CSS

Entrega `styles/tokens.css` completo:

```css
:root {
  /* color */
  --color-bg: #F7F5F0;  --color-bg-alt: #EFEBE3;  --color-surface: #FBFAF7;  --color-text: #1C2B36;
  --color-line: #DDD6CA;  --color-accent: #B84F1F;  --color-accent-hover: #963F17;
  /* tipografía (fluida) */
  --font-heading: "Fraunces", serif;  --font-body: "Source Sans 3", sans-serif;
  --text-sm: clamp(0.875rem, 0.85rem + 0.1vw, 0.938rem);  --text-base: clamp(1rem, 0.95rem + 0.25vw, 1.125rem);
  --text-xl: clamp(1.563rem, 1.3rem + 1.2vw, 2rem);  --text-display: clamp(2.5rem, 1.6rem + 4vw, 4.5rem);
  --tracking-display: -0.03em;  --leading-display: 1.08;  --leading-body: 1.6;  --measure: 65ch;
  /* espacio (base 8 px) */
  --space-0: 0.25rem;  --space-1: 0.5rem;  --space-1h: 0.75rem;  --space-2: 1rem;  --space-3: 1.5rem;
  --space-4: 2rem;  --space-6: 3rem;  --space-8: 4rem;  --space-12: 6rem;  --space-16: 8rem;
  --section-pad: clamp(4rem, 8vw, 7rem);  --container: 1240px;  --gutter: clamp(1rem, 4vw, 2.5rem);
  /* botones (3 niveles, mismas medidas) */
  --btn-h: 48px;  --btn-pad-x: 1.375em;  --btn-radius: var(--radius-sm);
  --btn-secondary-border: 1.5px solid rgb(28 43 54 / .3);  --focus-ring: 0 0 0 2px var(--color-bg), 0 0 0 4px var(--color-text);
  /* forma (1 solo nivel de elevación por pantalla) */
  --border-hair: 1px solid var(--color-line);  --radius-sm: 6px;  --radius-md: 10px;
  --shadow-1: 0 1px 2px rgb(28 43 54 / .06), 0 4px 12px rgb(28 43 54 / .06);
  /* movimiento */
  --dur-fast: 150ms;  --dur-base: 250ms;  --ease-out: cubic-bezier(.2,.8,.2,1);
}
```

> **Por que importa:** Con tokens, cambiar la marca es editar un archivo y no cientos de componentes.

## Paso 7 — Animaciones y efectos de scroll

- Solo `transform` y `opacity` (no animar `width`, `top`, `box-shadow`).
- Duraciones 150–300 ms; entrada `ease-out`, salida más corta.
- Microinteracciones: hover/focus de botones, aparición de tarjetas al hacer scroll, feedback de envío.
- **Efectos de scroll (sutiles y con propósito):**
  - Aparición por sección, no por cada elemento: `opacity 0→1` + `translateY(12–16px)`, una sola vez; escalonado ≤60 ms en máx. 4 elementos.
  - Preferir CSS nativo `animation-timeline: view()` con fallback `IntersectionObserver`.
  - Header que se compacta y gana fondo al bajar; barra de progreso de lectura solo en artículos largos.
  - Imágenes: escala `1.04→1` o parallax ≤10 % solo en el hero o en una imagen protagonista.
  - Carruseles horizontales con `scroll-snap` y desplazamiento suave, controlables con flechas y teclado.
  - Escaparate del hero: transición de 500–700 ms entre piezas (`opacity` + `translateX/Y` o `scale 0.96→1`), la saliente se va antes de que entre la nueva; nunca cortes bruscos ni efectos 3D.
- Prohibido: scroll-jacking (secuestrar la rueda), animar todo, rebotes, contenido que tarda más de 400 ms en aparecer.
- Obligatorio:
  ```css
  @media (prefers-reduced-motion: reduce) { *, *::before, *::after { animation: none !important; transition: none !important; } }
  ```

> **Por que importa:** Animar solo `transform` y `opacity` mantiene 60 fps en móvil, ahorra batería y respeta `prefers-reduced-motion`.

## Paso 8 — Validación con contenido real

- Prohibido diseñar con "Lorem ipsum" o nombres clónicos ("John Doe", "Acme", "Producto 1"): usa textos reales del negocio o verosímiles.
- Antes de aprobar el CSS, prueba cada vista con:
  1. un título el doble de largo de lo previsto;
  2. un dato ausente (sin imagen, sin precio, sin descripción): sin imagen, el bloque se adapta (hero tipográfico, ficha sin hueco), nunca muestra un recuadro vacío;
  3. un estado vacío (lista sin elementos, con mensaje y acción).
- Si algo se rompe, corrige tokens o layout antes del cierre.

> **Por que importa:** Probar textos largos, datos ausentes y estados vacíos evita que el layout se rompa en producción con datos reales.

## Iconografía y micro-detalles

- Un único set de iconos lineales (Lucide, Phosphor) con el mismo `stroke-width` (1.5–1.75 px) en toda la web.
- Prohibido mezclar emojis con iconos SVG y poner iconos decorativos dentro de círculos pastel en cada bloque.

## Responsividad y diseño responsable

- **Mobile-first real:** diseña primero para `360px`, luego escala con `clamp()`, Grid/Flex fluido y áreas táctiles mínimas de `44×44px` en botones y enlaces.
- **Accesibilidad obligatoria:** foco visible (`:focus-visible`) en navegación por teclado, contraste WCAG AA y etiquetas semánticas claras.
- **Web responsable (rendimiento):** imágenes optimizadas (WebP/AVIF con `width`/`height`) y cero scripts o fuentes de relleno innecesarios.

## Checklist anti-diseño genérico de IA

Rechaza y sustituye:
- Degradados morado/azul o brillos neón sin justificación de marca.
- `#000`/`#FFF` puros cuando un neutro tintado funciona.
- Fuente por defecto sin justificar (Inter/Roboto "porque sí").
- `card-soup`: tarjeta con borde + sombra + radio grande para cada elemento (el único resumen bento permitido no cuenta).
- Diseño sin estilo declarado o sin rasgo firma; mezclar más de 2 estilos del catálogo.
- Copiar logos, imágenes, textos, layouts exactos o fuentes propietarias de Apple, Google, Samsung u otra marca.
- Hero centrado + rejilla de 3 tarjetas idénticas con el mismo icono.
- Más de un CTA primario por vista.
- Párrafos centrados de más de 2 líneas.
- Emojis como iconos o iconos en círculos pastel.
- Bordes redondeados distintos en cada componente.
- Producto encerrado en tarjeta, marco, cápsula o panel en el hero; foto con fondo de estudio cuadrado cuando hay PNG recortado.
- Recuadros vacíos o mensajes "sube tu imagen" visibles en la web pública.
- Lorem ipsum o nombres clónicos.

Y el aspecto de plantilla antigua (WordPress 2016):
- Slider de banners con flechas grandes, puntos y textos encima, sin pausa (el escaparate de producto del Paso 4 sí está permitido), sidebar con widgets, "Leer más" repetido en cada bloque.
- Botones con degradado, sombra o biselado; secundario idéntico al primario.
- Espaciados inconsistentes o fuera de escala; secciones pegadas sin aire.
- Página eterna con 10+ secciones apiladas; catálogos con scroll infinito.
- Formularios verticales de 10 campos en una sola pantalla.
- Footer de 4+ columnas, iconos de redes a color, mapa gigante embebido.

## Cierre / handoff

1. Actualiza `STATE.md`: `UI Designer: activo` + ruta de `tokens.css` + resumen de 3 líneas.
2. Devuelve el control con: `Listo. Continúa arch-web → Fase 3 · Paso 1.`
