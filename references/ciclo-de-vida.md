# Ciclo de vida del software (todas las fases)

Cada proyecto sale con su ciclo de vida completo: control de versiones, documentación, pruebas, integración continua, versiones y mantenimiento. No es un extra: cada fase entrega sus artefactos y no se cierra sin ellos.

## 1. Artefactos por fase

| Fase | Artefactos obligatorios |
|---|---|
| 1 Definición | Repositorio git (`main`), `.gitignore`, `.env.example` sin secretos, `README.md` del proyecto (qué es, cómo arrancarlo), `STATE.md` |
| 2 Blueprint | `docs/BLUEPRINT.md` (el blueprint aprobado), `docs/API.md` (contrato de API), `docs/DECISIONES.md` (una línea por decisión: fecha, decisión, motivo) |
| 3 Construcción | Un commit por paso, pruebas del paso, CI en verde desde el Paso 1 (`.github/workflows/ci.yml` desde `assets/ci.yml`), `scripts/check-modularidad.sh` |
| 4 QA | `docs/QA.md` con las tablas de resultados (✅/❌, medidas y fixes) |
| 5 Despliegue | Entornos (preview y producción), etiqueta `v1.0.0`, `CHANGELOG.md`, `docs/SEO.md`, `docs/RUNBOOK.md` (desplegar, volver atrás, restaurar copia) |
| 6 Operación | `docs/MANUAL.md` para el cliente, monitorización, copias de seguridad, actualizaciones de dependencias |

## 2. Control de versiones

- **Conventional Commits** en español: `feat(catalogo): filtros por material`, `fix(carrito): total con cupón`, `refactor(header): extraer MegaMenu`, `test(precios): cálculo con envío`, `docs: runbook`.
- **Un commit por paso** de la Fase 3, con el número del paso: `feat(paso-4): login con sesión rotada`. Cada commit es un punto de restauración: `deshaz` revierte el último paso y `vuelve al paso N` regresa al commit de ese paso.
- Con repositorio remoto: una rama por paso o funcionalidad (`feat/catalogo-filtros`) y pull request con la CI en verde antes de unir a `main`. `main` siempre desplegable.
- Nunca se suben secretos: `.env*` en `.gitignore` excepto `.env.example`.

## 3. Pruebas (pirámide mínima)

| Nivel | Herramienta | Qué cubre como mínimo |
|---|---|---|
| Unitarias | Vitest / Jest / Pytest | Cálculo de precios, totales, cupones y envío; permisos por rol; validación de esquemas; utilidades |
| Integración | Vitest + base de datos de prueba o MSW | Cada endpoint: entrada válida, campo manipulado (precio, rol), sin sesión (401), recurso ajeno (403), límite (429) |
| Extremo a extremo | Playwright | Recorrido crítico: home → catálogo → ficha → carrito → pago en modo prueba; login; formulario de contacto; menú en móvil |

- Cada paso de la Fase 3 que añade lógica añade sus pruebas en el mismo paso.
- Las pruebas de manipulación de `references/backend.md` se automatizan como pruebas de integración.

## 4. Integración continua (CI)

`assets/ci.yml` → `.github/workflows/ci.yml`. En cada push y pull request: instalar con lockfile → lint → tipos → `check-modularidad` → pruebas → build → Lighthouse CI (presupuesto D) y `npm audit`. Si algo falla, no se une a `main` ni se despliega.

## 5. Versiones y entornos

- **SemVer:** `v1.0.0` en el primer despliegue; `MINOR` para funcionalidades nuevas, `PATCH` para arreglos. Cada versión con su entrada en `CHANGELOG.md` (Keep a Changelog).
- **Entornos:** local → preview (una URL por pull request en Vercel, Netlify o Cloudflare) → producción. Variables de entorno distintas por entorno; datos de prueba nunca en producción.
- **Volver atrás:** cada despliegue se puede revertir al anterior en un paso (documentado en `docs/RUNBOOK.md`).

## 6. Fase 6 — Operación y mantenimiento

| Área | Mínimo |
|---|---|
| Errores | Captura de errores de frontend y backend (Sentry o similar) con alertas; sin datos personales en los eventos |
| Disponibilidad | Monitor de uptime (cada 5 min) con aviso por correo o WhatsApp |
| Analítica | Herramienta respetuosa con la privacidad (Plausible, Umami o GA4 con consentimiento) |
| Copias de seguridad | Base de datos diaria con retención de 7–30 días; restauración probada una vez y documentada |
| Dependencias | Dependabot o Renovate semanal; parches de seguridad en ≤7 días |
| Rendimiento | Lighthouse CI o informe de Core Web Vitals mensual frente al presupuesto D |
| Cliente | `docs/MANUAL.md`: editar textos y productos en `content/`, cambiar el número de WhatsApp, subir imágenes en PNG, ver analítica y a quién llamar |

**Cambios futuros:** cada mejora vuelve a una mini Fase 1 (qué y para quién) → blueprint del cambio → pasos → QA → nueva versión. Nada se cambia directamente en producción.
