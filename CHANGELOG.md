# Changelog

Todos los cambios relevantes de este proyecto se documentan aquí.
Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y versionado [SemVer](https://semver.org/lang/es/).

## [1.2.0] - 2026-12-20

### Añadido
- `arch-web`: **ciclo de vida del software completo** (`references/ciclo-de-vida.md`) con 6 fases: se añade la **Fase 6 · Operación y mantenimiento** (errores, disponibilidad, analítica, copias de seguridad, dependencias y `docs/MANUAL.md` para el cliente). Cada fase entrega sus artefactos: repositorio, `README`, `.env.example`, `docs/BLUEPRINT.md`, `docs/API.md`, `docs/DECISIONES.md`, `docs/QA.md`, `docs/RUNBOOK.md`, `CHANGELOG.md` y etiqueta `v1.0.0`.
- `arch-web`: **modularidad obligatoria** (`references/modularidad.md`): límites de tamaño por tipo de archivo, carpetas por funcionalidad, CSS en módulos, sin estilos en línea estáticos, componentes compartidos (`Section`, `Button`) y todo el texto en `content/`.
- `assets/check-modularidad.sh`: script que detecta archivos demasiado grandes, estilos en línea y texto escrito a mano en componentes; sale con error para bloquear la CI.
- `assets/ci.yml` y `assets/lighthouserc.json`: integración continua (lint, tipos, modularidad, pruebas, build, auditoría, Playwright y Lighthouse con el presupuesto D).
- Pruebas por niveles (unitarias, integración, extremo a extremo), un commit por paso con Conventional Commits y los comandos `deshaz` y `vuelve al paso N`.
- `arch-web`: **el servidor decide** (`references/backend.md`). Precios, totales, descuentos, stock, roles, `userId` y estados de pago nunca vienen del frontend; el cliente solo envía intención y referencias. Incluye contrato de API por endpoint en el blueprint, esquema estricto contra asignación masiva, dinero en enteros, precio congelado en el pedido, roles leídos de la base de datos, pagos solo por webhook firmado, idempotencia y pruebas de manipulación en el QA.

### Cambiado
- El Paso 1 de la construcción monta siempre la base: carpetas, `styles/` en módulos, primitivas, CI y control de modularidad.
- QA (Fase 4) con modularidad, pruebas y CI en verde; `vibe-ui-designer` exige CSS en módulos y detecta brillos del producto borrados por el quitafondos.
- README, quick-start y `STATE.example.md` actualizados al ciclo de 6 fases.

## [1.1.0] - 2026-12-20

### Añadido
- **Botón flotante de WhatsApp por defecto**: abajo a la derecha, color disruptivo, entrada y una sola pulsación, píldora con texto al pasar el ratón, mensaje prellenado según la página y convivencia con cookies, menús y teclado móvil. `arch-web` pide el número en la Fase 1.
- `vibe-ui-designer`: **tarjeta de producto en cristal** para catálogos: isla sin bordes con `backdrop-filter`, degradado con el color de cada pieza, manchas de luz de la paleta detrás, radio coherente con el estilo (concéntrico por dentro), reflejo que sigue al cursor, variante clara y respaldo sin desenfoque. Nuevos tokens `--radius-card` y `--glass-*`.
- `vibe-ui-designer`: **niveles de movimiento** (1 sutil, 2 dinámico, 3 cinematográfico) y **stack aprobado** de librerías: AOS, Motion (antes Framer Motion), GSAP ScrollTrigger, Lenis, SplitText, Embla, dotLottie y AutoAnimate, con su integración y su peso dentro del presupuesto.
- `vibe-ui-designer`: **AOS integrado** con la API `data-aos` (entrada y salida con `mirror`) implementado con `IntersectionObserver` + CSS en ≤1,5 KB, sin ocultar contenido si falla el JS; el paquete `aos` queda como alternativa.
- `vibe-ui-designer`: **capa cinematográfica del hero escaparate**: luz de estudio que respira y cambia de tono con cada pieza, levitación con sombra sincronizada, cambio de pieza con máscara y precio que rueda, tipografía de fondo, profundidad con el cursor, acercamiento al hacer scroll y giro de producto en vídeo opcional.
- `vibe-ui-designer`: **rendimiento del hero**: HTML del servidor con CSS crítico, precarga de la primera pieza, resto en reposo, JS propio ≤4 KB, bucles pausados fuera de pantalla y `content-visibility` bajo el pliegue.
- Sombra del producto generada por la web y revisión de los PNG (halos, restos de suelo) antes de publicarlos.
- `arch-web`: **funcionalidades a la carta** (búsqueda, cambio de tema, idiomas, carrito, favoritos, formularios, WhatsApp, newsletter, mapa, compartir y cuenta), cada una con su criterio "funciona de verdad", paso propio en el roadmap y prueba en el QA. Comandos `añade` y `quita`.
- Regla "todo lo que se ve, funciona": prohibidos los controles decorativos, `href="#"` y "próximamente".
- `arch-web`: **presupuesto de rendimiento y agilidad** en el blueprint (LCP ≤2,0 s, INP ≤200 ms, CLS ≤0,05, cambio de página ≤300 ms, JS inicial ≤120 KB, hero ≤200 KB), render estático o en servidor desde CDN, prerender con Speculation Rules y QA con tabla de métricas medidas.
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
- **Estructura más ligera:** cada `SKILL.md` queda como flujo corto y el detalle pasa a `references/`, que el asistente lee solo cuando la fase lo necesita. Las instrucciones que se cargan siempre bajan de unas 10.500 a unas 3.800 palabras.
- **Código listo en `assets/`:** `tokens.css` (claro y oscuro con contraste AA), AOS nativo (`aos-head.html`, `aos-nativo.css`, `aos-nativo.js`), botón flotante de WhatsApp, cambio de tema sin parpadeo, tarjeta de producto en cristal y Speculation Rules.
- `quick-start.md` actualizado con modos, paleta de 3 colores, funcionalidades, WhatsApp, movimiento y presupuesto.

### Corregido
- `vibe-ui-designer` prometía "≤3 turnos" con 8 pasos; ahora 2 turnos en automático y 3–4 en guiado.
- Referencias a "pasos 2–7" cuando ya eran 8; doble línea "Por que importa" en el Paso 4; líneas "Por que importa" que faltaban en las secciones B y C1 del blueprint.
- QA con CLS <0,1 frente al presupuesto ≤0,05, y anchos de prueba 1280 frente a 1440 px.
- Subtítulo del hero ≤20 palabras en un sitio y ≤15 en otro; secundario descrito como "enlace" en composición.
- Tokens de cristal del tema claro con valores del oscuro.
- `STATE.example.md` usaba Inter sin justificar.
- Paleta obligatoria de **3 colores base**: base 1 (60 %), base 2 (30 %) y disruptivo (10 %); los tonos derivados no cuentan y los colores extra solo si el usuario los pide.
- Las librerías de movimiento pasan de evitarse a usarse desde un stack aprobado según el nivel; el scroll suave se permite solo con Lenis configurado.
- Movimiento más ágil: entrada del hero ≤600 ms y solo en la primera visita, transición entre páginas por defecto en fundido de 200 ms, cortina de marca opcional ≤450 ms y nunca tapando una carga.
- El contenido de `content/` se lee al compilar o en el servidor, nunca con `fetch` en el navegador.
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

[1.2.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v1.2.0
[1.1.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v1.1.0
[1.0.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v1.0.0
[0.3.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v0.3.0
[0.2.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v0.2.0
[0.1.0]: https://github.com/pipe7mir/Arch_web/releases/tag/v0.1.0
