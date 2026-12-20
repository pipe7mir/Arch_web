# Componentes clave

Lo usa el Paso 5. Código listo en `assets/` para WhatsApp, cambio de tema y tarjeta de cristal.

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

**Tarjeta de producto en cristal (catálogo y destacados)** · código listo en `assets/tarjeta-cristal.html`:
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

**Botón flotante de WhatsApp (incluido por defecto)** · código listo en `assets/whatsapp-fab.html`:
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

**Cambio de tema** (solo si está incluido) · código listo en `assets/tema.html`: claro, oscuro y sistema, sin parpadeo al cargar, con los tokens oscuros de `assets/tokens.css`.
