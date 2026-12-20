# OWASP Top 10 (2025)

Obligatorio con login o datos privados. Aplícalo en la sección C1 del blueprint y compruébalo en la Fase 4.

| ID | Riesgo | Control mínimo |
|----|--------|----------------|
| A01 | Broken Access Control | Autorización en servidor por recurso, denegar por defecto, bloquear IDOR y SSRF (allowlist de URLs salientes). Con BaaS (Supabase/Firebase): RLS o Security Rules obligatorias en cada tabla/colección. |
| A02 | Security Misconfiguration | Headers CSP, HSTS, `X-Content-Type-Options`, `frame-ancestors`; CORS restrictivo; sin stack traces en producción. |
| A03 | Software Supply Chain Failures | Lockfile, `npm audit`/Dependabot, dependencias mínimas, SRI en scripts de CDN. |
| A04 | Cryptographic Failures | HTTPS en todo, Argon2id/bcrypt para contraseñas, secretos en variables de entorno. |
| A05 | Injection | Consultas parametrizadas/ORM, validación con esquema estricto (Zod `.strict()`/Pydantic `extra="forbid"`) que rechaza campos desconocidos y evita la asignación masiva, escape de salida contra XSS. |
| A06 | Insecure Design | Modelo de amenazas de 5 líneas, límites de negocio (cantidades, intentos). El servidor decide precios, totales, descuentos, roles y estados: nada de eso se acepta del cliente (`references/backend.md`). |
| A07 | Authentication Failures | Rate limit en login, cookies `HttpOnly; Secure; SameSite`, rotar sesión al autenticar, MFA opcional. |
| A08 | Software or Data Integrity Failures | Verificar webhooks (firma), no deserializar entrada no confiable, CI con secretos protegidos. |
| A09 | Logging & Alerting Failures | Registrar eventos de auth y acceso denegado, sin contraseñas ni tokens en logs. |
| A10 | Mishandling of Exceptional Conditions | Fallar cerrado, manejo central de errores, mensajes genéricos al cliente. |

No avances a Fase 5 con un control ❌ en esta tabla.
