# vibe-web-architect

Skill universal que convierte a tu asistente de IA en un arquitecto web: te lleva de la idea al despliegue en 5 fases, con seguridad OWASP, Lighthouse 90+ y SEO listo para Google, gastando el mínimo de tokens.

## Qué resuelve

| Problema del vibe coding | Solución |
|---|---|
| El modelo reescribe archivos enteros | Diffs quirúrgicos |
| Se pierde el contexto entre sesiones | Snapshot `STATE.md` |
| Código sin plan | Blueprint + roadmap atómico |
| Apps con login inseguras | Checklist OWASP Top 10 obligatoria |
| Web lenta o invisible en Google | Lighthouse 90+ e indexación documentada |

## Instalación

**Claude Code**
```bash
git clone https://github.com/<usuario>/vibe-web-architect ~/.claude/skills/vibe-web-architect
```
Por proyecto: `.claude/skills/vibe-web-architect/`. Se activa sola por la `description`.

**Claude.ai / app de escritorio**
Comprime la carpeta en `.zip` → Configuración → Capacidades → Skills → Subir.

**Gemini CLI**
Copia la carpeta al proyecto y añade en `GEMINI.md`:
```
@./vibe-web-architect/SKILL.md
```
Gemini web: pega `prompts/quick-start.md` en las instrucciones de un Gem.

**Cursor**
Crea `.cursor/rules/vibe-web-architect.mdc`:
```
---
description: Arquitecto web por fases (planificar, construir, QA, desplegar)
alwaysApply: false
---
@vibe-web-architect/SKILL.md
```

**Antigravity**
Copia la carpeta a `.agent/skills/vibe-web-architect/` (proyecto) o `~/.gemini/antigravity/skills/` (global).

**ChatGPT y cualquier chat web**
Pega `prompts/quick-start.md` como primer mensaje o en las instrucciones de un Proyecto/GPT.

## Uso

```
Quiero una web para mi estudio de yoga con reservas y área de alumnos.
```

Respuesta esperada (Fase 1):
```
FASE 1 · Definición
1. ¿Las reservas requieren pago online?
2. ¿Qué datos guardarás de cada alumno?
3. ¿Stack u hosting preferido?
> **Por que importa:** Login + datos personales activa la checklist OWASP desde el diseño.
```

Comandos útiles: `continúa`, `estado`, `pasa a fase N`, `QA`, `despliega`.

## Estructura

```
SKILL.md                 Skill completa
prompts/quick-start.md   Versión compacta (<200 palabras)
examples/STATE.example.md  Formato del snapshot
```

## Licencia

MIT
