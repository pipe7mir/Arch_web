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
3. ¿Cambio de tema claro/oscuro: sí, no o después? (si `STATE.md` → `Funcionalidades:` ya lo dice, no preguntes).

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
   📦 Para el escaparate, prepara cada producto en PNG con fondo transparente, recortado, mín. 2000 px en el lado largo, misma luz y ángulo en todos, y sin sombra ni restos de suelo o fondo (la web genera la sombra). La web los publicará optimizados en WebP/AVIF.
   ```
   Antes de usarlos, revisa cada PNG sobre fondo oscuro y claro: si quedan halos, manchas de suelo o bordes dentados, avisa al usuario y pide otro recorte (o límpialo con una herramienta de recorte) en lugar de publicarlo.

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

## Paso 2 — Paleta 60-30-10: 2 bases + 1 disruptivo

Toda paleta tiene **exactamente 3 colores base**:

| Rol | % de superficie | Uso |
|---|---|---|
| **Base 1 · dominante** | 60 % | Fondos y grandes áreas |
| **Base 2 · secundario** | 30 % | Texto principal, bandas alternas, superficies, footer |
| **Disruptivo** | 10 % | CTA primario, botón flotante de WhatsApp, enlaces clave y estados activos |

- **El disruptivo rompe de verdad:** contrasta en tono con las dos bases (complementario o análogo lejano), no es un tono más oscuro de una de ellas.
- **Tonos derivados no cuentan como colores nuevos:** la escala de cada base (50–900), transparencias, mezclas con `color-mix()` y el tinte de cada producto en la tarjeta de cristal (≤22 %, mezclado con la base 2).
- **Más colores solo si el usuario los pide** (colores de marca extra): se registran como `extra`, con un uso concreto y limitado, y nunca ocupan el 10 % del disruptivo.
- **Tema oscuro:** la base 2 pasa a dominante y la base 1 a secundaria; el disruptivo mantiene su tono y ajusta su luminosidad para el contraste.
- Regístrala en `STATE.md`: `Paleta: base1 #… (60) · base2 #… (30) · disruptivo #… (10)`.
- Añade semánticos (`success`, `warning`, `danger`, `info`) solo para estados, nunca como decoración.
- Escala de 5 tonos por color (50, 100, 500, 700, 900).
- Indica el contraste de cada par texto/fondo usado (mín. `4.5:1` en texto normal).
- Neutros tintados (levemente cálidos o fríos según el rubro) en vez de `#000`/`#FFF` puros: ej. fondo `#F7F5F0`, texto `#1C2B36`.
- Disruptivo **solo** en CTA principal, botón flotante de WhatsApp, enlaces clave y estados activos. Nunca en fondos de sección, iconos decorativos ni titulares.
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

- **Cero `card-soup`:** prohibido envolver cada elemento en una tarjeta con borde, sombra y `border-radius` exagerado. Excepción: la tarjeta de producto en cristal del Paso 5 en catálogos y destacados.
- **Composición continua:** padding de sección `clamp(4rem, 8vw, 7rem)`, cambios suaves de fondo por banda (`--color-bg` ↔ `--color-bg-alt`) y divisores finos de `1px` (`--color-line`).
- **Elevación:** máx. 1 nivel de borde/sombra por pantalla, y solo para agrupar elementos interactivos reales (formulario, tabla, comparativa).
- **Grillas con propósito:** 40/60, 50/50 con aire o lista horizontal con divisores. Prohibido el patrón "hero centrado + 3 tarjetas iguales".
- **Una sola acción primaria (CTA) destacada por vista**; el resto, enlaces o botones secundarios.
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
- **Web multipágina, no un HTML interminable:** cada entrada del menú es una página real con su ruta (`/piezas`, `/taller`). Prohibido que el menú solo salte a anclas `#seccion` de la misma página, salvo que el usuario pida una one-page. Header y mega-menú: ver Paso 5.
- **Dinámico, sin textos quemados:**
  - Todo el contenido (menú, productos, textos de secciones, footer) sale de datos: `content/*.json`/`.md`, CMS o base de datos. Los componentes reciben props; ningún texto de negocio escrito a mano dentro del JSX/HTML. Ese contenido se lee al compilar o en el servidor, nunca con `fetch` en el navegador para pintar la página.
  - Menos texto y más interacción: tabs o controles segmentados que cambian el contenido en el sitio, filtros de catálogo instantáneos con estado en la URL (`?categoria=ceramica`), vista rápida de producto, carruseles con `scroll-snap`.
  - Transiciones entre páginas con View Transitions API (fallback sin animación) y skeletons mientras carga, nunca pantallas en blanco.
- **Principios de producto premium** (aplican a todos los estilos):
  - **Una idea por pantalla:** titular de ≤8 palabras, subtítulo de ≤20 y 1 acción. Si hace falta más texto, es otra sección.
  - **Lo que se vende es el protagonista:** imagen grande y de calidad sobre fondo limpio, con dirección de arte (`<picture>` con recortes distintos para móvil y escritorio). Nada de fotos de stock genéricas.
  - **La tipografía también es imagen:** display de hasta `clamp(3rem, 2rem + 5vw, 6rem)` en la sección principal; el resto de la página baja de tamaño con jerarquía clara.
  - **Capítulos con ritmo:** alterna bandas (claro ↔ oscuro o `--color-bg` ↔ `--color-bg-alt`) para marcar cada tema; en páginas de producto, sub-navegación sticky con las secciones.
  - **Resumen tipo bento:** una grilla de módulos de distintos tamaños está permitida solo para resumir características, una por página y como su único nivel de elevación.
  - **Precisión:** todo alineado a la grilla, márgenes ópticos en titulares grandes, iconos del mismo trazo y cifras con `font-variant-numeric: tabular-nums` en tablas y precios.

### Hero efectivo (todas las webs)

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
- **Entra** con la secuencia de carga del Paso 7 y **sale** al hacer scroll (el contenido sube y se atenúa mientras el visual se reduce levemente y la sección siguiente lo cubre).

> **Por que importa:** Un hero con una sola promesa, una acción clara y un visual protagonista convierte más que uno con mucho texto.

### Hero escaparate de producto (obligatorio si la web vende objetos)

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

> **Por que importa:** Un espaciado con escala y proporción fija, menos elementos y páginas cortas hacen que el diseño se perciba ordenado, moderno y fácil de recorrer.

## Paso 5 — Componentes clave: botones, formularios y footer

**Botones (3 niveles, misma familia):**
- **Forma:** los botones de acción son **píldoras** (`border-radius: 999px`) en todos los estilos; solo Corporativo sobrio puede usar radio `8px`. Tarjetas e inputs siguen el radio del estilo.
- **Primario:** píldora rellena de acento (o del color de texto en estilos monocromos), texto de alto contraste, 1 por vista.
- **Secundario: siempre un botón de verdad**, nunca un enlace subrayado. Mismo alto, forma y padding que el primario, en una de dos variantes:
  - *Contorno:* fondo transparente, borde `1.5px` y texto en el color del acento (o del texto).
  - *Tonal:* fondo neutro tintado suave (`--color-bg-alt` o acento al 10–14 %), sin borde, texto en color de texto.
- **Terciario:** enlace de texto con flecha `→` que se desplaza `2–4px` en hover. Solo dentro de contenido (tarjetas, listas, párrafos); **prohibido en hero, header y bandas de CTA**.
- **Parejas de CTA** (hero, header, cierre): siempre primario + secundario, ambos píldora, mismo alto, separados `12–16px`. Puede ir un icono lineal pequeño dentro (`↓` descargar, `↗` externo).
- Medidas: alto `44–48px` (`40px` en el header), padding horizontal `1.25–1.75em`, peso 500–600, sin sombras ni degradados.
- Estados definidos para los 3 niveles: `hover`, `:focus-visible` (anillo `2px` con `offset 2px`), `active` (`scale(.98)`), `disabled` y `loading` (spinner sin cambiar el ancho).
- Prohibido: dos botones rellenos del mismo color lado a lado, secundario como texto subrayado, secundario de bajo contraste, botones de distintos altos o formas en la misma fila.

> **Por que importa:** Una jerarquía de botones clara le dice al usuario qué hacer primero sin que las acciones compitan entre sí.

**Navegación: header y mega-menú** (patrón de las webs de producto grandes):
- **Header:** `56–64px`, fijo; logo a la izquierda, 4–6 entradas, y a la derecha solo las funcionalidades incluidas en `STATE.md` (búsqueda, cambio de tema, idioma, favoritos, carrito; cada una funcional, ver `arch-web` → "Funcionalidades a la carta") + secundario y primario en píldora `40px`. En móvil, las que no caben pasan al panel del menú. Al bajar se oculta, al subir reaparece con fondo translúcido (`backdrop-filter: blur(16px)`). La página activa se marca.
- **Mega-menú** para entradas con subpáginas: al pasar el ratón (con 150 ms de intención) o con clic/Enter se despliega un panel a todo el ancho bajo el header, del mismo color que él, y el resto de la página se atenúa.
  - Columna 1 "Explorar": ≤8 enlaces grandes (`1.5–2rem`, peso 600). Columna 2: ≤8 enlaces pequeños secundarios con una etiqueta gris arriba. Columna 3 opcional: 1 producto destacado (PNG) con botón.
  - Animación: el panel abre con `opacity` + `translateY(-8px)` en 200–250 ms y los enlaces entran escalonados 20 ms. Cierra con `Esc`, al salir el ratón (300 ms de margen) o al perder el foco.
  - Accesible: `button` con `aria-expanded`/`aria-controls`, navegable con Tab y flechas.
- **Desplegable simple** para entradas con ≤5 hijos: panel compacto con icono lineal + título + 1 línea de descripción por opción.
- **Móvil:** botón de menú → panel a pantalla completa con tipografía grande; las entradas con hijos se abren deslizando a un subpanel con "‹ Atrás" (no acordeones apilados).
- **Barra de aviso** opcional sobre el header: 1 línea con chip "Nuevo" + enlace, cerrable y recordada.
- Toda la navegación sale de un único archivo de datos (`content/navigation.json`) que también alimenta el footer y el `sitemap.xml`.

> **Por que importa:** Un menú con páginas reales y submenús claros deja explorar sin hacer scroll, y Google indexa cada página por separado.

**Formularios y entrada de datos:**
- Más de 5 campos → **formulario por pasos horizontal**: grupos de 2–4 campos por paso, transición `translateX` entre pasos, indicador "Paso 2 de 3" con barra de progreso y botón "Atrás" secundario.
- **Revelado progresivo:** los campos condicionales aparecen solo cuando aplican (ej. "Empresa" solo si el tipo es empresa), con `opacity` + `translateY(8px)`.
- Opciones cortas como chips, controles segmentados o tarjetas de opción en fila horizontal (con `scroll-snap` en móvil) en vez de `<select>` largos.
- Etiqueta siempre visible arriba del campo (nunca solo placeholder), validación al salir del campo, errores con `aria-live` y foco al título del paso al avanzar.
- Resumen editable antes de enviar y confirmación en la misma vista (sin recargar).

> **Por que importa:** Dividir y revelar los campos en pasos cortos reduce el abandono, sobre todo en móvil.

**Tarjeta de producto en cristal (catálogo y destacados):**
Cada producto es una isla independiente de cristal: sin bordes, con un degradado de la paleta y el producto recortado flotando dentro. Es el único nivel de elevación de las páginas de catálogo.
- **Fondo que le da sentido al cristal:** detrás de la grilla, una capa de 2–3 manchas de luz grandes y difuminadas con los colores de la paleta (acento y neutros al 10–20 %), fijas o con deriva muy lenta. Sin ese fondo, `backdrop-filter` no se ve y la tarjeta parece una caja plana.
- **Cristal:** fondo translúcido (`--glass-bg`) + `backdrop-filter: blur(var(--glass-blur)) saturate(140%)` + degradado propio de la pieza: `linear-gradient(160deg, color-mix(in oklab, var(--tint) 22%, transparent), transparent 65%)`. `--tint` sale del dato `color` del producto en la capa de contenido; si no hay, el acento.
- **Sin bordes:** prohibido `border` y contorno de 1 px. El canto se insinúa con un brillo interior en la parte superior (`box-shadow: inset 0 1px 0 var(--glass-highlight)`) y una sombra exterior muy amplia y suave del color del fondo, nunca gris.
- **Radio coherente con la página:** `--radius-card` según el estilo (premium y sistema amable `24–28px`, editorial `16–20px`, tech y corporativo `8–12px`). Los elementos de dentro usan radio concéntrico: `radio interior = --radius-card − padding`.
- **Contenido:** producto recortado ocupando 70–80 % del alto de la zona de imagen, con la sombra generada por la web; debajo, dentro de la misma isla: material o colección en versalitas, nombre y precio con `tabular-nums`. Botón de añadir o favorito solo si esa funcionalidad está incluida.
- **Interacción:** al pasar el ratón o enfocar, el cristal se aclara (`--glass-bg-hover`), la pieza sube `6px` y escala `1.03` y un reflejo de luz sigue al cursor (pseudo-elemento que se mueve con `transform`). Se anima la pieza y el reflejo, no la tarjeta, para que el desenfoque no se recalcule. Toda la isla es un único enlace a la ficha, con foco visible.
- **Tema claro:** cristal blanco (`rgb(255 255 255 / .55)`) sobre manchas de la paleta más suaves; mismo radio, mismo brillo.
- **Rendimiento:** desenfoque ≤20 px y solo en las tarjetas de la grilla visible (las de fuera de pantalla con `content-visibility: auto`); con `@supports not (backdrop-filter: blur(1px))` o `prefers-reduced-transparency: reduce`, fondo sólido translúcido sin desenfoque. Contraste AA del texto comprobado sobre la zona más clara del degradado.
- Entran con `data-aos="fade-up"` escalonado (60 ms, máx. 4 por fila).

> **Por que importa:** Una isla de cristal con el color de cada pieza destaca el producto sin la rigidez de una caja con borde y mantiene la paleta en toda la página.

**Botón flotante de WhatsApp (incluido por defecto):**
- Círculo de `56px` (`60–64px` en escritorio) fijo abajo a la derecha, a `16–24px` de los bordes y respetando `env(safe-area-inset-bottom)`. Fondo del **color disruptivo**, icono oficial de WhatsApp en SVG en línea, en blanco o en la base 1 según el contraste (mín. 3:1), y sombra amplia del color del fondo.
- **Notorio sin molestar:** entra con `scale(.6)→1` + `opacity` 1 s después de la carga; a los 8 s, una sola pulsación (anillo que se expande y desvanece) y no vuelve a repetirse; al pasar el ratón se despliega en píldora con un texto corto ("¿Hablamos?") y, si hay horario, "Respondemos en ~15 min".
- **Funciona de verdad:** enlace `https://wa.me/<número>?text=<mensaje>` con el número real de `STATE.md` y un mensaje prellenado según la página ("Hola, me interesa la Vasija Terracota Alta"), `target="_blank" rel="noopener"`, `aria-label="Escríbenos por WhatsApp"` y evento de analítica si la hay. Sin scripts ni widgets de terceros.
- **Convive con el resto:** por encima del contenido y por debajo de menús, diálogos y carrito (`--z-fab`); sube si aparece un aviso de cookies o una barra inferior; se oculta mientras el teclado del móvil está abierto en un formulario y en el checkout.
- Con `prefers-reduced-motion`: aparece sin escala ni pulsación.

> **Por que importa:** Un contacto directo siempre a mano, en el color que más destaca, convierte visitas en conversaciones sin tapar el contenido.

**Footer (cierre limpio):**
- Una banda de cierre opcional antes del footer con 1 frase + CTA primario.
- Footer de máx. 3 columnas: marca + 1 frase, enlaces clave (≤6), contacto y horario. Debajo, una fila con legal, año y redes en iconos lineales monocromos.
- Fondo neutro oscuro tintado o `--color-bg-alt`, divisores de `1px`, mismo contenedor y grilla que el resto.
- Prohibido: 4+ columnas de enlaces genéricos, widgets ("Entradas recientes", nube de etiquetas), mapas gigantes embebidos, logos de redes a color, newsletter más grande que el contenido.

> **Por que importa:** Un footer corto y ordenado cierra la página con confianza en vez de parecer una plantilla de blog.

## Paso 6 — Tokens CSS

Entrega `styles/tokens.css` completo. Si el cambio de tema está incluido, define también los tokens del tema oscuro en `[data-theme="dark"]` (y en `@media (prefers-color-scheme: dark)` cuando el usuario elige "sistema"), con contraste AA comprobado en ambos temas; nunca un tema "invertido" automático:

```css
:root {
  /* color: base 1 = --color-bg (60) · base 2 = --color-text (30) · disruptivo = --color-accent (10); el resto son derivados */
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
  --btn-h: 48px;  --btn-h-sm: 40px;  --btn-pad-x: 1.5em;  --btn-radius: 999px;
  --btn-secondary-border: 1.5px solid var(--color-accent);  --btn-tonal-bg: var(--color-bg-alt);  --focus-ring: 0 0 0 2px var(--color-bg), 0 0 0 4px var(--color-text);
  /* forma (1 solo nivel de elevación por pantalla) */
  --border-hair: 1px solid var(--color-line);  --radius-sm: 6px;  --radius-md: 10px;  --radius-card: 20px;
  /* cristal (tarjetas de producto) */
  --glass-bg: rgb(255 255 255 / .06);  --glass-bg-hover: rgb(255 255 255 / .10);  --glass-blur: 18px;
  --glass-highlight: rgb(255 255 255 / .10);  --tint: var(--color-accent);
  /* botón flotante de WhatsApp */
  --fab-size: 56px;  --fab-offset: clamp(1rem, 3vw, 1.5rem);  --z-fab: 40;
  --shadow-1: 0 1px 2px rgb(28 43 54 / .06), 0 4px 12px rgb(28 43 54 / .06);
  /* movimiento */
  --dur-fast: 150ms;  --dur-base: 220ms;  --dur-reveal: 450ms;  --dur-page: 200ms;  --dur-curtain: 220ms;  --stagger: 60ms;
  --ease-out: cubic-bezier(.2,.8,.2,1);  --ease-emphasized: cubic-bezier(.16,1,.3,1);  --ease-curtain: cubic-bezier(.65,0,.35,1);
}
```

> **Por que importa:** Con tokens, cambiar la marca es editar un archivo y no cientos de componentes.

## Paso 7 — Sistema de movimiento: entradas, salidas, cortinas y scroll

**Niveles de movimiento** (se eligen en el blueprint; modo guiado → opciones; modo automático → nivel 2):

| Nivel | Qué incluye | JS de movimiento inicial |
|---|---|---|
| **1 · Sutil** | Solo CSS nativo: scroll-driven animations, View Transitions, `@starting-style` | 0–2 KB |
| **2 · Dinámico** ⭐ | Nivel 1 + **AOS** (`data-aos`) en todas las páginas + **Motion** (antes Framer Motion) para entradas y salidas, gestos, escaparate y transiciones | ≤25 KB gzip |
| **3 · Cinematográfico** | Nivel 2 + **GSAP ScrollTrigger** (secciones fijadas, líneas de tiempo, scroll horizontal) + **Lenis** (scroll suave) + división de texto | ≤60 KB gzip; GSAP solo en las páginas que lo usan, con `import()` dinámico |

**Stack aprobado** (usa estas y no equivalentes; cada una suma su peso al presupuesto D de `arch-web`):

| Necesidad | Librería | Cómo se integra |
|---|---|---|
| Aparición al hacer scroll | **AOS** (API `data-aos`) | Ver "AOS integrado" abajo |
| Entradas, salidas, gestos, presencia, elemento compartido | **Motion** (`motion`) | React/Next: `motion/react` con `LazyMotion` + `m` y `domAnimation` cargado aparte; `AnimatePresence` para salidas (cambio de pieza, menús, toasts, páginas); `layoutId` para elemento compartido; `useScroll` + `useTransform` para efectos ligados al scroll; `MotionConfig reducedMotion="user"`. Vue/Nuxt: `motion-v`. Astro o HTML: `animate`, `scroll` e `inView` de `motion`. |
| Secciones fijadas, timelines, scroll horizontal | **GSAP + ScrollTrigger** | `gsap.matchMedia()` para separar escritorio, móvil y `prefers-reduced-motion`; `ScrollTrigger.refresh()` tras cargar imágenes; limpiar al desmontar. |
| Scroll suave | **Lenis** | `lerp: 0.1`, `autoRaf: true`, sin suavizado en táctil, desactivado con `prefers-reduced-motion`; anclas con `lenis.scrollTo(el, { offset: -altoHeader })`; con GSAP: `lenis.on('scroll', ScrollTrigger.update)`. Mantiene la barra de scroll, el teclado y la búsqueda del navegador. |
| Texto por líneas o letras | **GSAP SplitText** (o máscara CSS en nivel 2) | El texto original queda accesible (`aria-label` en el contenedor). |
| Carruseles | **Embla Carousel** | Con `scroll-snap` como respaldo sin JS. |
| Ilustraciones o iconos animados | **dotLottie** (`@lottiefiles/dotlottie-web`) | Carga al entrar en vista; nunca en el hero ni como LCP. |
| Listas que se reordenan (filtros, carrito) | **AutoAnimate** (`@formkit/auto-animate`) | Una línea por lista. |

**AOS integrado** (por defecto en niveles 2 y 3):
- Misma API que AOS: `data-aos="fade-up|fade-down|fade-left|fade-right|fade|zoom-in|zoom-out|slide-up|flip-up|reveal"`, `data-aos-delay`, `data-aos-duration`, `data-aos-mirror` (anima también al salir y se revierte al volver).
- Implementación nativa por defecto: `IntersectionObserver` + CSS, ≤1,5 KB y sin dependencias. Solo si el usuario pide el paquete `aos` (v2.3.4, ~14 KB, sin mantenimiento activo): `AOS.init({ offset: 80, duration: 600, easing: 'ease-out-cubic', mirror: true, disable: () => matchMedia('(prefers-reduced-motion: reduce)').matches })` y su CSS limitado a `.js` para no ocultar contenido.
- Uso: un `data-aos` por bloque, no por cada elemento; escalonado con `data-aos-delay` de 60 ms en máx. 4 elementos; nunca en el hero ni en el LCP (el hero tiene su secuencia propia); el texto de lectura no lleva `mirror`.
  ```html
  <!-- en <head>: oculta solo si el JS arranca; si no arranca en 2 s, todo se muestra -->
  <script>document.documentElement.classList.add('js');setTimeout(()=>{if(!window.aosReady)document.documentElement.classList.remove('js')},2000)</script>
  ```
  ```css
  .js [data-aos]{opacity:0;transition:opacity var(--aos-dur,600ms) var(--ease-emphasized),transform var(--aos-dur,600ms) var(--ease-emphasized),clip-path var(--aos-dur,600ms) var(--ease-emphasized);transition-delay:var(--aos-delay,0ms)}
  .js [data-aos="fade-up"]{transform:translateY(24px)} .js [data-aos="fade-left"]{transform:translateX(24px)} .js [data-aos="zoom-in"]{transform:scale(.94)} .js [data-aos="reveal"]{clip-path:inset(100% 0 0 0)}
  .js [data-aos].aos-animate{opacity:1;transform:none;clip-path:inset(0)}
  @media (prefers-reduced-motion:reduce){.js [data-aos]{opacity:1;transform:none;clip-path:none;transition:none}}
  /* fade-down, fade-right, zoom-out, slide-up y flip-up siguen el mismo patrón con su transform inicial */
  ```
  ```js
  const io = new IntersectionObserver((entries) => entries.forEach(({ target: el, isIntersecting }) => {
    const mirror = el.hasAttribute('data-aos-mirror');
    if (isIntersecting) { el.classList.add('aos-animate'); if (!mirror) io.unobserve(el); }
    else if (mirror) el.classList.remove('aos-animate');
  }), { rootMargin: '0px 0px -10% 0px' });
  document.querySelectorAll('[data-aos]').forEach((el) => {
    el.style.setProperty('--aos-delay', (el.dataset.aosDelay || 0) + 'ms');
    if (el.dataset.aosDuration) el.style.setProperty('--aos-dur', el.dataset.aosDuration + 'ms');
    io.observe(el);
  });
  window.aosReady = true;
  ```

**Reglas comunes:** anima solo `transform`, `opacity` y `clip-path` (este último en cortinas y revelados). Mejora progresiva: sin JS o sin soporte, todo el contenido se ve en su sitio. El elemento LCP (imagen o titular del hero) nunca empieza en `opacity: 0`.

**1. Carga: secuencia de entrada del hero** (≤600 ms en total; nunca retrasa la lectura ni el primer clic)
- `0 ms`: el titular se revela por líneas con máscara (cada línea sube desde `translateY(100%)` dentro de un contenedor con `overflow: clip`), 450 ms, escalonado 60 ms.
- `120 ms`: subtítulo con `opacity` + `translateY(12px)`.
- `200 ms`: pareja de CTA y chip; los botones son clicables desde el primer instante.
- `0–500 ms` en paralelo: el visual entra con `scale(1.04)→1` (foto) o `translateY(16px)→0` (producto).
- Solo en la primera visita de la sesión; al volver a la home desde otra página, el hero aparece directamente.

**2. Scroll: entrada y salida, en ambos sentidos**
- Ligadas a la posición (scroll-driven), así que al volver a subir se revierten solas.
- **Entrada** (`animation-range: entry 10% cover 30%`): bloques con `opacity 0→1` + `translateY(24px)→0`; titulares de sección por líneas con máscara; imágenes con cortina (`clip-path: inset(100% 0 0 0)→inset(0)`) + `scale(1.1)→1`.
- **Salida** (`animation-range: exit 0% exit 100%`): solo hero, imágenes y titulares protagonistas suben `16–40px` y bajan a `opacity .3` o `scale(.96)`. El texto de lectura nunca se desvanece.
- Extras con propósito: cifras que cuentan al entrar (≤1,2 s), parallax ≤10 % en capas de imagen.
- **Sección fijada** opcional (máx. 1 por página, ≤200svh): un visual queda `sticky` y cambia (color, ángulo, pieza) mientras el texto pasa con el scroll normal. En móvil, secuencia normal sin fijar.
  ```css
  @supports (animation-timeline: view()) {
    .reveal { animation: reveal linear both; animation-timeline: view(); animation-range: entry 10% cover 30%; }
    .reveal-out { animation: fade-out linear both; animation-timeline: view(); animation-range: exit 0% exit 100%; }
  }
  @keyframes reveal { from { opacity: 0; transform: translateY(24px); } }
  @keyframes fade-out { to { opacity: .3; transform: translateY(-24px) scale(.98); } }
  ```

**3. Cortinas**
- **Entre páginas** (View Transitions; en multipágina `@view-transition { navigation: auto; }`), con la página siguiente ya precargada (ver presupuesto D de `arch-web`):
  - **Por defecto, fundido rápido:** 180–220 ms de fundido cruzado + elemento compartido (la foto del producto viaja de la tarjeta a la ficha con `view-transition-name`).
  - **Cortina de marca** solo si el estilo la pide: un panel del color de marca cubre y se retira en ≤450 ms en total (`--ease-curtain`). Se omite si la página nueva no está lista: nunca una cortina tapando una carga.
  - Solo al cambiar de página; nunca en anclas, pestañas ni filtros. Los saltos a secciones de la misma página usan `scroll-behavior: smooth` con `scroll-margin-top` igual al alto del header.
- **De imagen:** revelado con `clip-path` al entrar en vista (ver punto 2).
- **De sección:** la sección siguiente sube y tapa a la anterior, que queda `sticky` debajo. Máx. 2 por página.
- **Footer cortina** (opcional, si el footer ocupa ≤60svh): el footer está fijo detrás y se descubre al llegar al final.

**4. Microinteracciones (entrada y salida)**
- Botones: hover 150–200 ms, `active: scale(.98)`, foco visible.
- Menús, desplegables, diálogos y toasts entran y salen animados con `@starting-style` y `transition-behavior: allow-discrete` (salida ≈ 70 % de la duración de entrada).
- Escaparate del hero: 500–700 ms entre piezas; la saliente se va antes de que entre la nueva; sin cortes bruscos ni efectos 3D.
- Header que se oculta al bajar y reaparece con fondo translúcido al subir; barra de progreso de lectura solo en artículos largos.

**Prohibido:** scroll-jacking (bloquear la rueda, cambiar su dirección o saltar secciones a la fuerza); el scroll suave solo con Lenis configurado como en el stack; animar todo, rebotes, más de 10 elementos animándose a la vez, cortina en cada clic, transiciones entre páginas de más de 450 ms, contenido que tarda más de 400 ms en aparecer al entrar en vista.

**Obligatorio con `prefers-reduced-motion: reduce`:** sin cortinas (como mucho un fundido de 150 ms), sin parallax, sin secciones fijadas ni salidas; el contenido aparece directamente.
```css
@media (prefers-reduced-motion: reduce) { *, *::before, *::after { animation: none !important; transition-duration: .01ms !important; } ::view-transition-group(*) { animation: none !important; } }
```

> **Por que importa:** Un movimiento nativo, ligado al scroll y con cortinas solo entre páginas da sensación de producto moderno sin bajar los 60 fps ni el Lighthouse.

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
- **Web responsable (rendimiento):** cumple el presupuesto D de `arch-web` (LCP ≤2,0 s, JS inicial ≤120 KB, imagen del hero ≤200 KB). Imágenes AVIF/WebP responsivas con `width`/`height`, máx. 2 familias tipográficas en woff2 de subconjunto, cero scripts o fuentes de relleno, y librerías solo del stack aprobado, del nivel elegido y dentro del presupuesto.

## Checklist anti-diseño genérico de IA

Rechaza y sustituye:
- Degradados morado/azul o brillos neón sin justificación de marca.
- `#000`/`#FFF` puros cuando un neutro tintado funciona.
- Fuente por defecto sin justificar (Inter/Roboto "porque sí").
- `card-soup`: tarjeta con borde + sombra + radio grande para cada elemento (el resumen bento y la tarjeta de producto en cristal no cuentan).
- Tarjetas de producto con borde de 1 px, cristal sobre fondo plano (sin manchas de luz detrás) o degradados ajenos a la paleta.
- Diseño sin estilo declarado o sin rasgo firma; mezclar más de 2 estilos del catálogo.
- Copiar logos, imágenes, textos, layouts exactos o fuentes propietarias de Apple, Google, Samsung u otra marca.
- Hero centrado + rejilla de 3 tarjetas idénticas con el mismo icono.
- Más de un CTA primario por vista.
- Párrafos centrados de más de 2 líneas.
- Emojis como iconos o iconos en círculos pastel.
- Bordes redondeados distintos en cada componente.
- Botón secundario como texto subrayado, o pareja de CTA con formas o altos distintos.
- Menú que solo salta a anclas de la misma página; entradas sin submenú cuando hay subpáginas; enlaces del menú que llevan a páginas inexistentes.
- Web estática sin movimiento, o al revés: todo animado, cortinas en cada clic y transiciones entre páginas de más de 450 ms.
- Entrada lenta: hero de más de 200 KB, PNG sin convertir, fuentes de 3+ familias, contenido pintado con `fetch` en el navegador o páginas en blanco mientras cargan.
- Contenido oculto hasta que carga el JS; LCP que empieza invisible.
- Controles decorativos: icono de búsqueda, carrito, tema o idioma que no hace nada; botones con `href="#"` o "próximamente".
- Textos de negocio escritos a mano dentro de los componentes en vez de salir de datos.
- Hero escaparate estático: producto inmóvil sin luz ni profundidad, cambio de pieza con un simple fundido teniendo capa cinematográfica disponible.
- PNG con restos de fondo, halos o sombra pintada que no encaja con el fondo de la web.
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
