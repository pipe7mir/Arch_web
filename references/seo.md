# Despliegue e indexación en Google (Fase 5)

Entrega `docs/SEO.md` con estos puntos y crea los archivos.

**Despliegue:** variables de entorno fuera del repo, HTTPS forzado, build de producción, dominio + redirección `www`/apex, plan de rollback.

**Documentación de indexación** (entregar como `docs/SEO.md` + archivos):

1. `robots.txt`
   ```
   User-agent: *
   Allow: /
   Sitemap: https://dominio.com/sitemap.xml
   ```
   Nunca listes rutas privadas (`/admin`, `/login`, `/cuenta`…) en robots.txt: revela su existencia e impide que Google lea el `noindex`. Protégelas con auth + cabecera `X-Robots-Tag: noindex`.
2. `sitemap.xml` solo con URLs públicas canónicas y `<lastmod>`. Genéralo desde el router (Next.js `app/sitemap.ts`, `@astrojs/sitemap`, `@nuxtjs/sitemap`) excluyendo las rutas protegidas.
3. Meta tags por página: `<title>` ≤60 car., `<meta name="description">` ≤155 car., `viewport`, `<html lang>`. Páginas privadas: `noindex`.
4. Canonical: `<link rel="canonical" href="https://dominio.com/ruta">` en cada página.
5. Open Graph: `og:title`, `og:description`, `og:image` (1200×630), `og:url`, `og:type`.
6. JSON-LD (`Organization`, `WebSite`, y `Product`/`Article`/`LocalBusiness` según el caso):
   ```html
   <script type="application/ld+json">
   {"@context":"https://schema.org","@type":"Organization","name":"Marca","url":"https://dominio.com","logo":"https://dominio.com/logo.png"}
   </script>
   ```
7. Search Console: verificar propiedad de dominio (DNS TXT) → enviar sitemap → inspeccionar URL principal → solicitar indexación.
