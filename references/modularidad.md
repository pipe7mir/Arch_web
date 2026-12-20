# Modularidad: archivos pequeños, una responsabilidad (Fases 2–4)

Obligatorio en todo proyecto. Lo usan la Fase 2 (árbol de carpetas), la Fase 3 (cada paso lo cumple antes de cerrarse) y la Fase 4 (se mide con `assets/check-modularidad.sh`).

**Principio:** un archivo = una responsabilidad. Si para cambiar un botón hay que abrir un archivo de 1.500 líneas, el proyecto ya es caro de mantener y de editar con IA (cada cambio relee todo el archivo).

## 1. Límites de tamaño

| Tipo de archivo | Objetivo | Máximo (❌ por encima) |
|---|---|---|
| Página o ruta (`page.tsx`, `.astro`, `.vue` de ruta) | ≤80 líneas: solo carga datos y compone secciones | 150 |
| Componente | ≤150 | 250 |
| Hook, util, servicio o endpoint | ≤120 | 200 |
| Función | ≤40 | 60 |
| Archivo CSS | ≤200 | 300 |
| Archivo de contenido (`content/*.json`) | 1 archivo por página o colección | — |

Al pasar el objetivo, divide en el mismo paso; no se deja "para después".

## 2. Estructura de carpetas (por funcionalidad)

```
src/
├── app/                      Rutas finas: cargan datos y componen (≤80 líneas)
├── features/<funcionalidad>/ catalogo, carrito, buscar, cuenta, admin…
│   ├── components/           Componentes propios de la funcionalidad
│   ├── server/               Servicios, consultas y cálculo (precios, roles)
│   └── schema.ts             Esquemas Zod de entrada y salida
├── components/
│   ├── ui/                   Primitivas: Button, Section, Container, Stack, Field
│   └── layout/               Header, MegaMenu, MobileDrawer, Footer, WhatsAppFab
├── lib/                      Utilidades puras sin dependencias de UI
content/                      Textos, productos, navegación, footer, UI (todo el texto de negocio)
styles/                       CSS global en módulos (ver sección 3)
tests/                        unit/ y e2e/
```

## 3. CSS en módulos (nunca un `globals.css` gigante)

```
styles/
├── tokens.css        Variables (copiado de vibe-ui-designer/assets/tokens.css)
├── base.css          Reset, tipografía base, foco visible
├── layout.css        Contenedor, grillas, bandas de sección
├── utilities.css     .stack, .cluster, .section-head, .prose, .visually-hidden
├── motion.css        AOS nativo, transiciones entre páginas, reduced-motion
└── index.css         Solo @import de los anteriores, en ese orden
```

- **Estilos de componente junto al componente:** CSS Modules (`Header.module.css`) o un archivo por componente en `styles/components/`. Con Tailwind: clases en el componente y `@apply` solo en primitivas.
- **Prohibidos los estilos en línea estáticos** (`style={{ display: 'grid', gap: 16 }}`): pasan a una clase reutilizable. Solo se permite `style` para **variables CSS dinámicas** que vienen de datos (`style={{ '--tint': producto.color }}`).
- Un patrón que se repite 2 veces se convierte en clase de utilidad o primitiva de `components/ui/`.

## 4. Componentes compartidos = consistencia automática

- **`<Section>`** aplica a todas las bandas el mismo espaciado, `content-visibility` bajo el pliegue y su `data-aos`. Ninguna sección escribe esas clases a mano, así no quedan secciones con un tratamiento distinto.
- **`<Button variant="primary|secondary|tonal">`** es el único botón del proyecto.
- **`<ProductCard>`**, **`<Field>`**, **`<EmptyState>`** se reutilizan en catálogo, búsqueda, favoritos y formularios.

## 5. Cómo dividir lo que crece

| Archivo grande | Se divide en |
|---|---|
| `Header` | `Header` (≤120) + `MegaMenu` + `MobileDrawer` + `HeaderActions` |
| Formulario por pasos | `StepForm` (estado y navegación) + un componente por paso + `StepSummary` |
| Hero escaparate | `HeroShowcase` (composición) + `useRotation` (rotación, pausa y gestos) + `ShowcaseSlide` |
| Página de catálogo | `page.tsx` (datos) + `CatalogFilters` + `ProductGrid` + `EmptyState` |
| `globals.css` | Los módulos de la sección 3 + CSS de cada componente |

## 6. Contenido 100 % en datos

- Todo texto visible sale de `content/`: también los de catálogo, categorías, búsqueda, 404, estados vacíos, etiquetas de botones y mensajes de error (`content/ui.json`).
- En el JSX solo quedan variables: `{t.catalogo.titulo}`, nunca `"Nuestras piezas"`.
- Excepción: atributos técnicos (`aria-hidden`, `type`, `rel`).

## 7. Verificación

- **Al cerrar cada paso de la Fase 3:** `bash scripts/check-modularidad.sh src` (copiado de `assets/check-modularidad.sh`) sin ❌. Si hay ❌, el paso no está hecho.
- **En la Fase 4:** el mismo script forma parte del QA y de la CI.
