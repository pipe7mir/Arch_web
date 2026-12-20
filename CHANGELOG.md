# Changelog

Todos los cambios relevantes de este proyecto se documentan aquí.
Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y versionado [SemVer](https://semver.org/lang/es/).

## [Sin publicar]

### Añadido
- `arch-web`: **modos de trabajo** elegidos al empezar: ⚡ automático (supuestos editables, hasta 3 pasos por turno, solo aprueba plan y despliegue) y 🧭 guiado (opciones en cada decisión importante). Comandos `modo auto`, `modo guiado` y `opciones`.
- `arch-web`: **formato estándar de opciones**: máx. 3 por decisión, una recomendada, respuesta por número o combinadas (`A1 B2`).
- `vibe-ui-designer`: respeta el modo; en guiado ofrece 2–3 estilos con muestra de colores, fuentes y rasgo firma.
- `vibe-ui-designer`: **hero efectivo** con estructura fija (titular ≤8 palabras, subtítulo ≤15, pareja de CTA, visual) y 4 variantes por objetivo: escaparate, titular gigante, demo viva e inmersivo.
- `vibe-ui-designer`: **sistema de movimiento nativo**: secuencia de entrada del hero, efectos de scroll de entrada y salida reversibles, cortinas entre páginas (View Transitions), de imagen, de sección y de footer, y microinteracciones con `@starting-style`. Nuevos tokens de movimiento.
- `arch-web`: el blueprint incluye variante de hero y plan de movimiento; el QA revisa CLS, "reducir movimiento" y que nada quede oculto sin JS.
- `vibe-ui-designer`: **navegación de producto**: header fijo con mega-menú a todo el ancho (enlaces grandes + secundarios + producto destacado), desplegables simples, menú móvil con subpaneles y barra de aviso opcional, todo desde `content/navigation.json`.
- `vibe-ui-designer`: **contenido dinámico**: textos, productos y menú desde datos (JSON, Markdown, CMS o base de datos), filtros con estado en la URL, tabs y View Transitions.
- `arch-web`: el blueprint exige mapa del sitio multipágina, capa de contenido y un roadmap de **construcción completa** (todas las páginas, header, footer, 404 y legales); el QA comprueba que ningún enlace lleve a `#` o a 404.
- `vibe-ui-designer`: patrón **hero escaparate de producto**: objeto grande en PNG/WebP transparente sin tarjetas ni marcos, texto mínimo orientado a la compra y rotación automática de 3–5 piezas con pausa, contador y soporte de `prefers-reduced-motion`.
- `vibe-ui-designer`: recomendación al usuario de preparar los productos en PNG recortado (mín. 2000 px) antes de construir.
- `arch-web`: el blueprint pide el hero escaparate y las imágenes en PNG cuando la web vende objetos.

### Cambiado
- Botones de acción en **píldora**; el secundario es siempre un botón real (contorno o tonal), y el enlace con flecha queda prohibido en hero, header y bandas de CTA.
- El menú deja de saltar a anclas de una sola página: cada entrada es una página real.
- Sin imagen, el hero pasa a ser tipográfico: prohibidos los recuadros vacíos y los avisos "sube tu imagen" en la web pública.
- El checklist distingue el slider de banners antiguo (prohibido) del escaparate de producto (permitido).

## [1.0.0] - 2026-12-18

### Añadido
- `vibe-ui-designer`: catálogo de 5 estilos visuales por rubro con rasgo firma, principios de diseño de producto premium y paso de componentes (botones en 3 niveles, formularios por pasos horizontales, footer limpio).
- `vibe-ui-designer`: espaciado con escala de 8 px y proporción 1:2:4, efectos de scroll sutiles, validación con contenido real y bloque de responsividad y diseño responsable.
- `arch-web`: el blueprint limita la landing a 6 secciones y exige formularios por pasos con más de 5 campos.
- `CHANGELOG.md` y `.gitattributes`.

## [0.3.0] - 2026-12-18

### Añadido
- Skill compañera `vibe-ui-designer` en `companions/`.
- `install.sh` para Claude (`~/.claude/skills`) y Antigravity (`~/.gemini/config/skills`).
- Rate limiting en las Fases 2, 3 y 4, y handoff obligatorio a `vibe-ui-designer` cuando el proyecto tiene interfaz.
- Licencia MIT y `.gitignore`.

### Cambiado
- Proyecto renombrado a **Arch_web**; la skill principal pasa a llamarse `arch-web`.
- README reescrito con guía de uso, flujo por fases e instalación por plataforma.

## [0.2.0] - 2026-12-18

### Cambiado
- Reglas aclaradas tras la autoevaluación: excepción a "una tarea por turno", ubicación de "Por que importa", blueprint de máx. 80 líneas, manejo de peticiones urgentes en Fase 1.
- `robots.txt` sin rutas privadas y `sitemap.xml` generado desde el router.
- OWASP A01 exige RLS o Security Rules con BaaS.

## [0.1.0] - 2026-12-18

### Añadido
- Skill inicial `vibe-web-architect`: ciclo de 5 fases, reglas de ahorro de tokens, `STATE.md`, OWASP Top 10 (2025), Lighthouse 90+ e indexación en Google.
- `prompts/quick-start.md` y `examples/STATE.example.md`.

[1.0.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v1.0.0
[0.3.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v0.3.0
[0.2.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v0.2.0
[0.1.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v0.1.0
