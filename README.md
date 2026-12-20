# Arch_web

![Versión](https://img.shields.io/badge/versión-1.2.0-1C2B36) ![Licencia MIT](https://img.shields.io/badge/licencia-MIT-1C2B36) ![Compatible](https://img.shields.io/badge/compatible-Claude%20%C2%B7%20Antigravity%20%C2%B7%20Gemini%20%C2%B7%20Cursor%20%C2%B7%20ChatGPT-B84F1F)

Skill para asistentes de IA (Claude, Gemini, ChatGPT, Cursor, Antigravity) que convierte el "vibe coding" en un proceso de ingeniería: aplica **el ciclo de vida del software completo en 6 fases**, de la idea a la operación. El resultado es código modular en archivos pequeños, backend seguro (el servidor decide precios y roles), pruebas, CI, versiones, seguridad OWASP, Lighthouse 90+ y SEO listo para Google, gastando el mínimo de tokens.

Incluye una **skill compañera, `vibe-ui-designer`**, que define el sistema visual (paleta, tipografía, tokens CSS, animaciones) antes de programar la interfaz.

---

## ¿Qué es y para qué sirve?

`arch-web` es un conjunto de instrucciones (`SKILL.md`) que el asistente lee y sigue. No es una librería ni genera código por sí misma: **cambia cómo trabaja tu asistente** cuando le pides una web.

| Sin Arch_web | Con Arch_web |
|---|---|
| Pides "hazme una app" y recibes 500 líneas de golpe | Primero 3 preguntas, luego un plan, luego código paso a paso |
| El modelo reescribe archivos enteros en cada cambio | Solo diffs del fragmento cambiado |
| Cada sesión nueva olvida el proyecto | `STATE.md` guarda fase, decisiones y progreso |
| Login sin protección real | Checklist OWASP Top 10 obligatoria |
| Formularios y APIs de IA abiertos al abuso | Rate limiting desde el plan, verificado con `429` |
| Diseño genérico "hecho con IA" | Handoff a `vibe-ui-designer` antes de construir |
| Web lenta o invisible en Google | Lighthouse 90+ y guía de indexación |
| Un `globals.css` de 1.500 líneas y componentes gigantes | Archivos pequeños con límites medidos por un script en la CI |
| Precios y roles enviados desde el navegador | El servidor calcula precios y lee roles; el frontend solo pide |
| Código sin pruebas, sin historial ni plan de mantenimiento | Git, commit por paso, pruebas, CI, versiones, runbook y manual del cliente |

## ¿Qué hacer con ella? (flujo de uso)

1. **Instálala** (ver abajo) y abre una conversación nueva.
2. **Pide tu web con normalidad**, por ejemplo: *"Quiero una web para mi taller con área de clientes"*. La skill se activa sola.
3. **Elige el modo**: `1` Automático o `2` Guiado (ver abajo).
4. **Responde las preguntas** de la Fase 1 (en automático, solo corrige los supuestos). Aún no habrá código.
5. **Revisa y aprueba el Blueprint** (Fase 2): páginas, stack, seguridad, rate limiting y roadmap.
6. **Activa `vibe-ui-designer`** cuando te lo sugiera (o di "omitir").
7. **Avanza paso a paso** en la Fase 3 diciendo `continúa`. Prueba lo que te indique cada paso.
8. **Pasa el QA** (Fase 4) y **despliega** (Fase 5) con la documentación SEO y el runbook.
9. **Opera y mantén** (Fase 6): monitorización, copias de seguridad, actualizaciones y manual para el cliente.
10. **Guarda `STATE.md`** en tu proyecto: si abres otra sesión, el asistente retoma desde ahí.

### Dos modos de trabajo

| | ⚡ Automático | 🧭 Guiado |
|---|---|---|
| Para quién | Quieres resultados rápidos y confías en buenas prácticas | Quieres decidir y entender cada elección |
| Qué decides tú | Solo aprobar el plan y el despliegue | Stack, estilo visual, paleta, tipografía y estructura, entre 2–3 opciones |
| Ritmo | Hasta 3 pasos por turno; diseño automático | 1 paso por turno |

Se activa solo si escribes *"decide tú"* o *"rápido"* (automático) o *"paso a paso"* (guiado). Cambia cuando quieras con `modo auto` o `modo guiado`. La seguridad (OWASP, rate limiting, QA) es igual en ambos.

Las opciones llegan así; respondes con el número (`2`), combinando (`1 con lo de 3`) o con varias a la vez (`A1 B2`):

```
**Decisión: estilo visual**
1. Editorial cálido ⭐ Recomendada — cercano y artesanal · menos tech
2. Premium minimal — producto protagonista · exige buenas fotos
3. Tech dinámico — energía y contraste · menos cálido
```

### Funcionalidades a la carta

**Botón flotante de WhatsApp incluido por defecto** (abajo a la derecha, en el color disruptivo, con mensaje según la página). Además: búsqueda, cambio de tema claro/oscuro, idiomas, carrito, favoritos, formularios, newsletter, mapa, compartir y cuenta de usuario. En modo guiado eliges cuáles quieres; en automático se incluyen las recomendadas para tu rubro. Cámbialas cuando quieras con `añade <funcionalidad>` o `quita <funcionalidad>`.

**Todo lo que se ve, funciona:** cada funcionalidad se construye completa y se prueba en el QA; si no se implementa, no aparece. Nada de iconos de adorno ni botones "próximamente".

### Las 6 fases del ciclo de vida

| Fase | Qué pasa | Qué entrega | Qué haces tú |
|---|---|---|---|
| 1. Definición | Máx. 3 preguntas, sin código | Repositorio git, `README`, `.env.example`, `STATE.md` | Responder (o decir "usa los defaults") |
| 2. Blueprint | Plan visual/técnico, contrato de API, OWASP, rate limiting, rendimiento, carpetas por funcionalidad, roadmap | `docs/BLUEPRINT.md`, `docs/API.md`, `docs/DECISIONES.md` | Aprobar o pedir cambios |
| → Handoff | Sugiere `vibe-ui-designer` si hay interfaz | Sistema visual y `tokens.css` | Activarla u omitirla |
| 3. Construcción | 1 paso por turno; el Paso 1 monta la base (carpetas, CSS en módulos, primitivas, CI) | Un commit por paso con sus pruebas y el control de modularidad | Probar y decir `continúa` |
| 4. QA | Responsive, Lighthouse 90+, presupuesto, manipulación de precios y roles, 401/403/429, modularidad, pruebas y CI | `docs/QA.md` | Ejecutar las pruebas indicadas |
| 5. Despliegue | HTTPS, entornos, rollback, robots.txt, sitemap, meta, JSON-LD, Search Console | `v1.0.0`, `CHANGELOG.md`, `docs/SEO.md`, `docs/RUNBOOK.md` | Publicar y enviar el sitemap |
| 6. Operación | Errores, disponibilidad, analítica, copias de seguridad, dependencias | `docs/MANUAL.md` para el cliente | Revisar alertas; cada mejora vuelve a una mini Fase 1 |

### Calidad del código que genera

- **Archivos pequeños:** rutas de 150 líneas como máximo, componentes de 250 y CSS de 300; carpetas por funcionalidad; `styles/` en módulos; sin estilos en línea estáticos; todo el texto en `content/`. Lo comprueba [`assets/check-modularidad.sh`](assets/check-modularidad.sh) en cada paso y en la CI.
- **Backend seguro:** el frontend solo envía intención (`productId`, cantidad, código de cupón); precios, totales, roles, `userId` y estados de pago los decide el servidor. El QA intenta manipularlos.
- **Pruebas y CI:** unitarias, de integración y extremo a extremo; [`assets/ci.yml`](assets/ci.yml) ejecuta lint, tipos, modularidad, pruebas, build, auditoría y Lighthouse con el presupuesto de [`assets/lighthouserc.json`](assets/lighthouserc.json).

### Comandos útiles

`continúa` · `estado` (muestra STATE.md) · `deshaz` (revierte el último paso) · `vuelve al paso N` · `modo auto` · `modo guiado` · `opciones` (pide alternativas para la decisión actual) · `añade <funcionalidad>` · `quita <funcionalidad>` · `pasa a fase N` · `usa los defaults` · `omitir` · `QA` · `despliega`

---

## Skill compañera: `vibe-ui-designer`

Vive en [`companions/vibe-ui-designer/`](companions/vibe-ui-designer/SKILL.md) y **se instala junto a `arch-web`**.

- **Cuándo actúa:** al terminar la Fase 2, si el proyecto tiene interfaz, `arch-web` recomienda activarla. También puedes llamarla sola: *"define la paleta y los tokens de mi web"*.
- **Qué entrega:** un estilo visual elegido según el rubro (premium minimal, sistema amable, tech dinámico, editorial cálido o corporativo sobrio) con un rasgo firma propio, paleta de 3 colores base (2 bases + 1 disruptivo en 60-30-10; más colores solo si los pides) con contraste AA, escala tipográfica fluida, espaciado calculado (escala de 8 px y proporción 1:2:4), botones en píldora (primario relleno + secundario de contorno o tonal, nunca un enlace subrayado), header con mega-menú y web multipágina, contenido dinámico desde datos, formularios por pasos horizontales, footer limpio, hero con 4 variantes según el objetivo, movimiento en 3 niveles (sutil con CSS; dinámico con AOS y Motion, antes Framer Motion; cinematográfico con GSAP ScrollTrigger y Lenis) con entrada del hero, efectos de scroll de entrada y salida, transiciones entre páginas rápidas) y presupuesto de velocidad, `styles/tokens.css` y una checklist contra el diseño genérico de IA y de plantilla antigua.
- **Es opcional:** si dices "omitir" o ya tienes diseño, el flujo sigue directo a la Fase 3.

---

## Instalación

### Claude Code y app de escritorio de Claude (Mac/Linux)

```bash
git clone https://github.com/pipe7mir/Arch_web.git ~/Arch_web
```

```bash
~/Arch_web/install.sh claude
```

El script enlaza ambas skills en `~/.claude/skills/` (`arch-web` y `vibe-ui-designer`). Abre una sesión nueva para que se carguen. Comprueba con `/skills` o preguntando *"¿qué skills tienes?"*.

### Antigravity

```bash
~/Arch_web/install.sh antigravity
```

Enlaza ambas en `~/.gemini/config/skills/` (skills globales de Antigravity CLI e IDE). Por proyecto, copia las carpetas a `.agent/skills/`.

### Claude.ai (web)

Comprime por separado la raíz del repo (`arch-web.zip`) y `companions/vibe-ui-designer` (`vibe-ui-designer.zip`) → Configuración → Capacidades → Skills → Subir cada zip.

Cada `SKILL.md` es corto y el asistente abre `references/` y `assets/` solo cuando la fase los necesita. Mantén las carpetas juntas: no copies solo el `SKILL.md`.

### Gemini CLI

En el `GEMINI.md` de tu proyecto (usa la ruta absoluta donde clonaste el repo):
```
@/ruta/a/Arch_web/SKILL.md
@/ruta/a/Arch_web/companions/vibe-ui-designer/SKILL.md
```

### Cursor

Crea `.cursor/rules/arch-web.mdc`:
```
---
description: Arquitecto web por fases (planificar, construir, QA, desplegar)
alwaysApply: false
---
@/ruta/a/Arch_web/SKILL.md
```
Repite con `vibe-ui-designer.mdc` apuntando a `companions/vibe-ui-designer/SKILL.md`.

### ChatGPT, Gemini web o cualquier chat

Pega [`prompts/quick-start.md`](prompts/quick-start.md) como primer mensaje o en las instrucciones de un Proyecto, GPT o Gem.

---

## Ejemplo

```
Tú:  Hazme ya una app con login de clientes para mi negocio en Next.js

IA:  FASE 1 · Definición
     1. ¿Qué tipo de negocio es y qué harán los clientes al entrar?
     2. ¿Qué datos personales o de pago se guardan? ¿Se registran solos o los das de alta tú?
     3. ¿Hosting, presupuesto y plazo?
     > **Por que importa:** Saber qué datos ve cada cliente define el control de acceso.
     Siguiente: Fase 2 · Blueprint · ¿Respondes?
```

Formato del snapshot de progreso: [`examples/STATE.example.md`](examples/STATE.example.md).

## Estructura

```
Arch_web/
├── SKILL.md                              Skill principal (arch-web): el flujo
├── references/                           Detalle por fase: ciclo de vida, modularidad, backend, funcionalidades,
│                                         rendimiento, OWASP, QA, SEO
├── assets/                               Código listo: CI, Lighthouse CI, control de modularidad, Speculation Rules
├── companions/vibe-ui-designer/
│   ├── SKILL.md                          Skill compañera de diseño: el flujo
│   ├── references/                       Estilos, composición, hero, componentes, movimiento, checklist
│   └── assets/                           Código listo: tokens.css, AOS nativo, WhatsApp, tema, tarjeta de cristal
├── prompts/quick-start.md                Versión compacta para chats web (<200 palabras)
├── examples/STATE.example.md             Ejemplo de snapshot de progreso
├── install.sh                            Instalador local (Claude / Antigravity)
├── CHANGELOG.md                          Historial de versiones
└── LICENSE                               Licencia MIT
```

## Contribuir

1. Abre un issue describiendo la mejora o el fallo (con el prompt usado y la respuesta obtenida).
2. Cambios en las skills: diffs pequeños, una regla por commit, mensajes en formato [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/).
3. Prueba el cambio con `install.sh` en una sesión nueva antes de abrir el pull request y anótalo en `CHANGELOG.md`.

## Licencia

[MIT](LICENSE)
