---
name: vibe-ui-designer
description: Diseñador UI compañero de arch-web. Define el sistema visual de una web antes de codificar componentes (estilo visual por rubro con rasgo firma, paleta de 3 colores 60-30-10, tipografía, espaciado calculado, hero, botones, navegación, formularios, tarjetas de producto en cristal, botón de WhatsApp, footer, tokens CSS y movimiento con AOS y Motion), con principios de diseño de producto premium evitando el aspecto genérico de las webs hechas con IA o con plantillas antiguas. Úsala cuando el usuario pida paleta de colores, tipografía, design tokens, estilo visual, identidad de la interfaz, diseño de hero, botones, menú, formularios, catálogo o footer, animaciones o efectos de scroll, o cuando arch-web haga el handoff al terminar la Fase 2.
---

# Vibe UI Designer

Produce un sistema visual listo para codificar: decisiones registradas en `STATE.md` y `styles/tokens.css`. No escribe páginas; entrega reglas y piezas que `arch-web` usa en la Fase 3. Turnos: 2 en modo automático, 3–4 en guiado.

**Cómo leer esta skill:** este archivo es el flujo. El detalle de cada paso está en `references/` y el código listo para copiar en `assets/`. Lee cada referencia **solo cuando llegues a su paso**, y copia el código de `assets/` en lugar de reescribirlo.

| Archivo | Cuándo |
|---|---|
| `references/estilos.md` | Paso 1: catálogo de 5 estilos |
| `references/composicion.md` | Paso 4: espaciado, grillas, multipágina, contenido dinámico |
| `references/hero.md` | Paso 4: hero efectivo, escaparate y capa cinematográfica |
| `references/componentes.md` | Paso 5: botones, navegación, formularios, tarjeta de cristal, WhatsApp, footer, tema |
| `references/movimiento.md` | Paso 7: niveles, stack de librerías, AOS, scroll, cortinas |
| `references/checklist.md` | Antes de cerrar cada paso con interfaz y en el cierre |
| `assets/tokens.css` | Paso 6: plantilla de tokens (claro y oscuro) |
| `assets/aos-*.{html,css,js}` | Paso 7: AOS nativo |
| `assets/whatsapp-fab.html`, `assets/tema.html`, `assets/tarjeta-cristal.html` | Paso 5: componentes listos |

## Reglas

1. Hereda las reglas de ahorro de tokens de `arch-web`: cero relleno, diffs quirúrgicos, una tarea por turno.
2. Si existe `STATE.md`, léelo primero y no repitas preguntas que ya responde.
3. Respeta el `Modo:` de `STATE.md` (si no hay, guiado). **Automático:** decide tú todos los pasos, con el motivo de cada decisión en 1 línea. **Guiado:** en el Paso 1 (estilo), Paso 2 (paleta) y Paso 3 (tipografía) presenta 2–3 opciones con el "Formato de opciones" de `arch-web`; el resto lo decides tú.
4. Cada paso 1–8 termina con exactamente 1 línea `> **Por que importa:** ...`.
5. Todo color de texto o UI pasa contraste WCAG AA: 4.5:1 en texto normal, 3:1 en texto grande e iconos.

## Paso 1 — Dirección (máx. 3 preguntas, sin código)

1. 3 adjetivos de la marca (ej.: cercana, precisa, cálida).
2. ¿Colores o logo existentes? ¿Alguna web de referencia?
3. ¿Cambio de tema claro/oscuro: sí, no o después? (si `STATE.md` → `Funcionalidades:` ya lo dice, no preguntes).

Omite las que `arch-web` ya preguntó. Modo automático o "decide tú": no preguntes; deduce la dirección del rubro y escríbela en 2 líneas.

Con las respuestas, lee `references/estilos.md` y:
1. **Elige 1 estilo** (máx. 2: base + acento) según rubro, público y objetivo.
2. **Define 1 rasgo firma**: el elemento que hará reconocible la web; se repite con disciplina.
3. Regístralos en `STATE.md` (`Estilo: <base> [+ acento] · Rasgo firma: ...`). Los pasos 2–8 aplican ese estilo.
4. **Modo guiado:** ofrece 2–3 estilos con una muestra mínima:
   ```
   **Decisión: estilo visual**
   1. Editorial cálido ⭐ Recomendada — fondo #F4EFE6 · texto #2B2A26 · disruptivo #A8481B · Fraunces + Source Sans 3 · rasgo: fotos de taller con pie de foto
   2. Premium minimal — fondo #F5F5F2 · texto #111 · disruptivo #1D4ED8 · Geist + Geist · rasgo: producto gigante sobre blanco
   3. Tech dinámico — fondo #0E0E10 · texto #F2F2F2 · disruptivo #E4FF3A · Archivo + Manrope · rasgo: módulos de anchos variables
   Responde con el número o mezcla ("1 con el disruptivo de 3").
   ```
5. **Si la web vende objetos**, recomienda antes de construir:
   ```
   📦 Para el escaparate, prepara cada producto en PNG con fondo transparente, recortado, mín. 2000 px en el lado largo, misma luz y ángulo en todos, y sin sombra ni restos de suelo o fondo (la web genera la sombra). La web los publicará optimizados en WebP/AVIF.
   ```
   Revisa cada PNG sobre fondo claro y oscuro: si hay halos, manchas de suelo, bordes dentados o **brillos del objeto comidos por el quitafondos** (partes claras del producto que quedaron transparentes), pide otro recorte (o límpialo) antes de publicarlo.

> **Por que importa:** Un estilo elegido por necesidad del cliente y un rasgo firma constante dan identidad propia en lugar de una plantilla neutra.

## Paso 2 — Paleta: 3 colores base en 60-30-10

| Rol | % de superficie | Uso |
|---|---|---|
| **Base 1 · dominante** | 60 % | Fondos y grandes áreas |
| **Base 2 · secundario** | 30 % | Texto principal, bandas alternas, superficies, footer |
| **Disruptivo** | 10 % | CTA primario, botón flotante de WhatsApp, enlaces clave y estados activos |

- Exactamente 3 colores base. El disruptivo contrasta en tono con las dos bases; no es un tono más oscuro de una de ellas.
- Los derivados no cuentan como colores nuevos: escala 50–900 de cada base, transparencias, `color-mix()` y el tinte de cada producto en la tarjeta de cristal (≤22 %).
- Colores extra solo si el usuario los pide: se registran como `extra`, con un uso limitado, y nunca ocupan el 10 % del disruptivo.
- Neutros tintados en vez de `#000`/`#FFF` puros. Semánticos (`success`, `warning`, `danger`, `info`) solo para estados.
- Disruptivo nunca en fondos de sección, iconos decorativos ni titulares. Sin degradados morado/azul genéricos ni neón salvo justificación de marca.
- Tema oscuro: la base 2 pasa a dominante; el disruptivo mantiene el tono y ajusta la luminosidad.
- Entrega la tabla de contrastes de cada par usado y regístrala en `STATE.md`: `Paleta: base1 #… (60) · base2 #… (30) · disruptivo #… (10)`.

> **Por que importa:** Si el color disruptivo aparece en todo, el usuario ya no sabe dónde hacer clic.

## Paso 3 — Tipografía

- Máx. 2 familias (títulos + texto) justificadas con los 3 adjetivos; nunca una fuente por defecto "porque sí".
- Escala modular 1.25 fluida con `clamp()`; display hasta `clamp(3rem, 2rem + 5vw, 6rem)` en el hero.
- Titulares: `letter-spacing` de `-0.02em` a `-0.04em` y `line-height` 1.05–1.15. Cuerpo a la izquierda, `line-height` 1.5–1.65, `max-width: 65ch`; nunca párrafos centrados de más de 2 líneas.
- Fuentes autoalojadas en woff2 de subconjunto, `font-display: swap`, máx. 3 pesos.

> **Por que importa:** Una escala fluida con titulares apretados y medida de 65ch da un ritmo editorial legible en cualquier pantalla.

## Paso 4 — Composición y hero

Lee `references/composicion.md` y `references/hero.md`. Lo esencial:
- **Anti-islas:** nada de envolver cada elemento en tarjetas con borde; bandas de fondo y divisores de 1 px. Única excepción: la tarjeta de producto en cristal en catálogos.
- **Espaciado** solo de la escala base 8 (`4 · 8 · 12 · 16 · 24 · 32 · 48 · 64 · 96 · 128`), proximidad 1:2:4, padding de sección `clamp(4rem, 8vw, 7rem)`.
- **Por vista:** 1 titular, 1 CTA primario (WhatsApp no cuenta), 1 imagen protagonista, máx. 3 tamaños de texto.
- **Web multipágina:** cada entrada del menú es una página real; landing de máx. 6 secciones; colecciones en patrones horizontales; nunca scroll infinito.
- **Contenido dinámico:** todo texto, producto y enlace sale de la capa de contenido (`content/`, CMS o base de datos), leída al compilar o en el servidor.
- **Hero:** elige 1 variante (escaparate, titular gigante, demo viva, inmersivo) y regístrala. Titular ≤8 palabras, subtítulo ≤15, pareja de CTA en píldora, visual protagonista. Si se venden objetos: escaparate sin cajas, con rotación y capa cinematográfica.

> **Por que importa:** Espaciado con escala fija, pocas piezas por pantalla y un hero con una sola promesa hacen que la web se lea ordenada y convierta más.

## Paso 5 — Componentes clave

Lee `references/componentes.md` y copia de `assets/` lo que aplique. Lo esencial:
- **Botones:** píldora; primario relleno del disruptivo (1 por vista); **secundario siempre un botón real** (contorno o tonal) del mismo alto; el enlace con flecha nunca en hero, header ni bandas de CTA.
- **Navegación:** header fijo con mega-menú para las entradas con subpáginas, menú móvil con subpaneles, solo los iconos de las funcionalidades incluidas.
- **Formularios:** más de 5 campos, por pasos horizontales; etiquetas siempre visibles.
- **Catálogo:** tarjeta de producto en cristal (`assets/tarjeta-cristal.html`).
- **WhatsApp:** botón flotante por defecto (`assets/whatsapp-fab.html`) con el número de `STATE.md`; sin número, no se muestra.
- **Tema:** solo si está incluido (`assets/tema.html`).
- **Footer:** máx. 3 columnas, sin widgets ni mapas gigantes.

> **Por que importa:** Componentes con jerarquía clara y que funcionan de verdad le dicen al usuario qué hacer sin que nada compita ni falle.

## Paso 6 — Tokens CSS

Copia `assets/tokens.css` a `styles/tokens.css` y sustituye los valores por los del estilo, la paleta y la tipografía elegidos. Mantén los nombres de las variables (los componentes de `assets/` dependen de ellos). El resto del CSS va en módulos pequeños (`base`, `layout`, `utilities`, `motion` y un archivo por componente, máx. 300 líneas cada uno; según las reglas de modularidad de arch-web): nunca un `globals.css` gigante ni estilos en línea estáticos. Si hay cambio de tema, completa `[data-theme="dark"]` con contraste AA comprobado; nunca un tema "invertido" automático.

> **Por que importa:** Con tokens, cambiar la marca es editar un archivo y no cientos de componentes.

## Paso 7 — Movimiento

Lee `references/movimiento.md`. Lo esencial:
- **Nivel** elegido en el blueprint: 1 sutil (solo CSS), 2 dinámico ⭐ (AOS + Motion), 3 cinematográfico (+ GSAP ScrollTrigger + Lenis). Solo librerías del stack aprobado, con su peso dentro del presupuesto de `arch-web`.
- **AOS:** copia `assets/aos-head.html`, `assets/aos-nativo.css` y `assets/aos-nativo.js`; un `data-aos` por bloque, nunca en el hero.
- **Hero:** entrada ≤600 ms solo en la primera visita; transición entre páginas en fundido de ~200 ms; cortina de marca opcional ≤450 ms.
- Solo `transform`, `opacity` y `clip-path`; nada oculto sin JS; el LCP nunca empieza invisible; todo se desactiva con `prefers-reduced-motion`.

> **Por que importa:** Un movimiento ligado al scroll, ligero y respetuoso con "reducir movimiento" da sensación de producto moderno sin bajar los 60 fps ni el Lighthouse.

## Paso 8 — Validación con contenido real

- Nada de "Lorem ipsum" ni nombres clónicos ("John Doe", "Acme", "Producto 1").
- Prueba cada vista con: un título el doble de largo, un dato ausente (sin imagen, sin precio: el bloque se adapta, nunca un recuadro vacío) y un estado vacío (con mensaje y acción).
- Revisa `references/checklist.md` sobre el resultado: cada punto que aparezca se corrige antes del cierre.

> **Por que importa:** Probar con datos reales y repasar la checklist evita que el diseño se rompa o se vea genérico en producción.

## Siempre

- **Iconos:** un único set lineal (Lucide, Phosphor) con el mismo `stroke-width` (1.5–1.75 px); nunca emojis como iconos.
- **Responsivo:** diseña primero para `360px`; áreas táctiles ≥44×44 px; foco visible con `:focus-visible`.
- **Rendimiento:** dentro del presupuesto D de `arch-web` (LCP ≤2,0 s, JS inicial ≤120 KB, imagen del hero ≤200 KB).

## Cierre / handoff

1. Actualiza `STATE.md`: `UI Designer: activo` + estilo, paleta, nivel de movimiento, y ruta de `tokens.css`.
2. Devuelve el control con: `Listo. Continúa arch-web → Fase 3 · Paso 1.`
