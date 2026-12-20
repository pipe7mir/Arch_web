# STATE — Estudio Prana (reservas de yoga)

**Actualizado:** 2026-12-18 · **Fase:** 3 Construcción · **Paso:** 4/9 · **Modo:** guiado

## Definición
- Objetivo: reservas de clases + área de alumnos.
- Audiencia: alumnos 25–55 años, 80 % móvil.
- Login: sí (email + contraseña) → OWASP activo.
- Restricciones: hosting gratuito, lanzamiento en 4 semanas.

## Decisiones
- Stack: Next.js + Postgres (Supabase) + Vercel.
- Auth: cookies HttpOnly/Secure/SameSite=Lax, Argon2id.
- Diseño: `styles/tokens.css` · Fraunces (titulares, calidez de taller) + Source Sans 3 (texto legible) · base 8 px.
- Imágenes: AVIF/WebP vía `next/image`.
- Ciclo de vida: repo GitHub · commit por paso · CI (lint, tipos, modularidad, Vitest, Playwright, Lighthouse) · docs/ BLUEPRINT, API, DECISIONES.
- Rate limiting: aplica — middleware Next.js + Upstash: `/api/login` 5/min por IP, `/api/reservas` 10/min por usuario, `/api/contacto` 3/min por IP.
- Funcionalidades: reservas, cuenta de alumno, cambio de tema, WhatsApp, búsqueda (quitada el 2026-12-15: pocas páginas).
- Paleta: base1 #F4EFE6 (60) · base2 #2F5D50 (30) · disruptivo #A8481B (10).
- WhatsApp: +57 300 000 0000 · L–S 8:00–19:00.
- Movimiento: nivel 2 (AOS integrado + Motion), transición entre páginas en fundido.
- UI Designer: activo · Estilo: Editorial cálido · Rasgo firma: fotografía de taller con luz natural y pies de foto

## Progreso
[x] 1 Estructura  [x] 2 Layout + tokens  [x] 3 Páginas públicas (UI)
[>] 4 Auth (lógica)  [ ] 5 Reservas (UI)  [ ] 6 Reservas (lógica)
[ ] 7 Área alumno  [ ] 8 QA  [ ] 9 Deploy + SEO
Progreso: 3/9 (33 %)

## OWASP
A01 ⏳ · A02 ⏳ · A03 ✅ · A04 ✅ · A05 ⏳ · A06 ✅ · A07 ⏳ · A08 — · A09 ⏳ · A10 ⏳

## Pendientes / bloqueos
- Confirmar con el cliente la política de cancelación de reservas.

## Siguiente paso
Paso 4: endpoint `POST /api/login` con validación Zod y rotación de sesión.
