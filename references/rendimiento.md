# Rendimiento y agilidad (sección D del blueprint)

Presupuesto obligatorio y decisiones que lo cumplen. Lo usan la Fase 2 (sección D), la Fase 3 (cada paso lo respeta) y la Fase 4 (se mide).

- **Presupuesto obligatorio** (móvil 4G de gama media), en tabla `métrica | objetivo`:
  | Métrica | Objetivo |
  |---|---|
  | LCP (carga de la entrada) | ≤2,0 s |
  | INP (respuesta al tocar) | ≤200 ms |
  | CLS (saltos) | ≤0,05 |
  | TTFB | ≤400 ms (HTML desde CDN) |
  | Cambio de página percibido | ≤300 ms |
  | JS inicial | ≤120 KB gzip |
  | CSS inicial | ≤40 KB gzip |
  | Fuentes | ≤2 familias, ≤100 KB woff2 en subconjunto |
  | Imagen del hero | ≤200 KB (≤120 KB en móvil) |
  | Peso total sobre el pliegue | ≤500 KB |
- **Render:** páginas estáticas (SSG/ISR) o en servidor y servidas desde CDN con caché. El contenido de `content/` se lee al compilar o en el servidor, **nunca con `fetch` en el navegador** para pintar la página.
- **Cambio de página casi instantáneo:**
  - Prerender de las páginas probables con Speculation Rules (código listo: `assets/speculation-rules.html`) o el prefetch del framework (`<Link>` de Next/Nuxt, `prefetch` de Astro).
  - El header, el menú y el footer se mantienen; solo cambia el contenido.
  - La transición nunca retrasa la navegación: la página nueva ya está lista cuando la animación termina.
- Imágenes AVIF/WebP responsivas (`srcset` + `sizes`) con `width`/`height`; solo la imagen LCP con `fetchpriority="high"`; el resto `loading="lazy"` y `decoding="async"`. Nunca servir el PNG original.
- Fuentes autoalojadas, subconjunto latino, `font-display: swap`, `preload` solo de la principal y `size-adjust` en la de respaldo para no mover el texto.
- JS mínimo: componentes de servidor o islas, code-splitting por página, terceros (analítica, chat, mapas) diferidos hasta la interacción o con `requestIdleCallback`; librerías de movimiento solo del stack aprobado de `vibe-ui-designer` y del nivel elegido, con su peso sumado al presupuesto (GSAP solo en las páginas que lo usan, con `import()` dinámico).
- HTML semántico, contraste AA, `label` en inputs, `alt` en imágenes.
- Usa lo que trae el framework en vez de reinventarlo: Next.js → `next/image`, `next/font`, Server Components por defecto; Astro → `<Image>`, islas; Nuxt → `@nuxt/image`, `@nuxt/fonts`.
