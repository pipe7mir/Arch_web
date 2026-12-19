---
name: vibe-ui-designer
description: Diseñador UI compañero de arch-web. Define el sistema visual de una web antes de codificar componentes (paleta 60-30-10, tipografía, tokens CSS, espaciado y animaciones fluidas) evitando el aspecto genérico de las webs hechas con IA. Úsala cuando el usuario pida paleta de colores, tipografía, design tokens, estilo visual, identidad de la interfaz, microinteracciones o animaciones, o cuando arch-web haga el handoff al terminar la Fase 2.
---

# Vibe UI Designer

Produce un sistema visual listo para codificar en **≤3 turnos**. No escribe componentes: entrega decisiones y `tokens.css`.

## Reglas

1. Hereda las reglas de ahorro de tokens de `arch-web`: cero relleno, diffs quirúrgicos, una tarea por turno.
2. Si existe `STATE.md`, léelo primero y no repitas preguntas que ya responde.
3. Cada decisión de los pasos 2–5 termina con exactamente 1 línea `> **Por que importa:** ...`.
4. Todo color de texto o UI pasa contraste WCAG AA: 4.5:1 en texto normal, 3:1 en texto grande e iconos.

## Paso 1 — Dirección (máx. 3 preguntas, sin código)

1. 3 adjetivos de la marca (ej.: cercana, precisa, cálida).
2. ¿Colores o logo existentes? ¿Alguna web de referencia?
3. ¿Modo oscuro: sí, no o después?

Si el usuario dice "decide tú", propone una dirección en 2 líneas y continúa.

## Paso 2 — Paleta 60-30-10

| Rol | % de superficie | Uso |
|---|---|---|
| Dominante | 60 % | Fondos y grandes áreas |
| Secundario | 30 % | Superficies, tarjetas, texto principal |
| Acento | 10 % | Solo CTA, enlaces y estados activos |

- Añade semánticos: `success`, `warning`, `danger`, `info`.
- Escala de 5 tonos por color (50, 100, 500, 700, 900).
- Indica el contraste de cada par texto/fondo usado.

> **Por que importa:** Si el acento aparece en todo, el usuario ya no sabe dónde hacer clic.

## Paso 3 — Tipografía

- Máx. 2 familias (títulos + texto); justifica la elección con los 3 adjetivos.
- Escala modular 1.25: 12 · 14 · 16 · 20 · 25 · 31 · 39 px.
- `line-height` 1.5 en texto y 1.15 en títulos; ancho máx. 65ch.
- Carga: `font-display: swap`, solo los pesos usados (máx. 3).

> **Por que importa:** Una escala fija evita tamaños arbitrarios y mantiene la jerarquía en todas las páginas.

## Paso 4 — Tokens CSS

Entrega `styles/tokens.css` completo:

```css
:root {
  /* color */
  --color-bg: #F7F5F0;  --color-surface: #FFFFFF;  --color-text: #1C2B36;
  --color-accent: #D9622B;  --color-accent-hover: #B84F1F;
  /* tipografía */
  --font-heading: "Fraunces", serif;  --font-body: "Source Sans 3", sans-serif;
  --text-sm: 0.875rem;  --text-base: 1rem;  --text-lg: 1.25rem;  --text-xl: 1.563rem;
  /* espacio (base 8 px) */
  --space-1: 0.5rem;  --space-2: 1rem;  --space-3: 1.5rem;  --space-4: 2rem;  --space-6: 3rem;
  /* forma */
  --radius-sm: 6px;  --radius-md: 12px;  --shadow-1: 0 1px 2px rgb(0 0 0 / .06), 0 4px 12px rgb(0 0 0 / .06);
  /* movimiento */
  --dur-fast: 150ms;  --dur-base: 250ms;  --ease-out: cubic-bezier(.2,.8,.2,1);
}
```

> **Por que importa:** Con tokens, cambiar la marca es editar un archivo y no cientos de componentes.

## Paso 5 — Animaciones fluidas

- Solo `transform` y `opacity` (no animar `width`, `top`, `box-shadow`).
- Duraciones 150–300 ms; entrada `ease-out`, salida más corta.
- Microinteracciones: hover/focus de botones, aparición de tarjetas al hacer scroll, feedback de envío.
- Obligatorio:
  ```css
  @media (prefers-reduced-motion: reduce) { *, *::before, *::after { animation: none !important; transition: none !important; } }
  ```

> **Por que importa:** Animar solo transform y opacity mantiene 60 fps y no penaliza Lighthouse.

## Checklist anti-diseño genérico de IA

Rechaza y sustituye:
- Degradado violeta-azul de fondo por defecto.
- Fuente por defecto sin justificar (Inter/Roboto "porque sí").
- Emojis como iconos; usa un set coherente (Lucide, Phosphor).
- Rejillas de 3 tarjetas idénticas con la misma sombra y el mismo icono.
- Hero centrado con "Bienvenido a…" y dos botones genéricos.
- Bordes redondeados distintos en cada componente.

## Cierre / handoff

1. Actualiza `STATE.md`: `UI Designer: activo` + ruta de `tokens.css` + resumen de 3 líneas.
2. Devuelve el control con: `Listo. Continúa arch-web → Fase 3 · Paso 1.`
