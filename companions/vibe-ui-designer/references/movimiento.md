# Sistema de movimiento

Lo usa el Paso 7. Código listo: `assets/aos-nativo.css`, `assets/aos-nativo.js` y `assets/aos-head.html`.

**Niveles de movimiento** (se eligen en el blueprint; modo guiado → opciones; modo automático → nivel 2):

| Nivel | Qué incluye | JS de movimiento inicial |
|---|---|---|
| **1 · Sutil** | Solo CSS nativo: scroll-driven animations, View Transitions, `@starting-style` | 0–2 KB |
| **2 · Dinámico** ⭐ | Nivel 1 + **AOS** (`data-aos`) en todas las páginas + **Motion** (antes Framer Motion) para entradas y salidas, gestos, escaparate y transiciones | ≤25 KB gzip |
| **3 · Cinematográfico** | Nivel 2 + **GSAP ScrollTrigger** (secciones fijadas, líneas de tiempo, scroll horizontal) + **Lenis** (scroll suave) + división de texto | ≤60 KB gzip; GSAP solo en las páginas que lo usan, con `import()` dinámico |

**Stack aprobado** (usa estas y no equivalentes; cada una suma su peso al presupuesto D de `arch-web`):

| Necesidad | Librería | Cómo se integra |
|---|---|---|
| Aparición al hacer scroll | **AOS** (API `data-aos`) | Ver "AOS integrado" abajo |
| Entradas, salidas, gestos, presencia, elemento compartido | **Motion** (`motion`) | React/Next: `motion/react` con `LazyMotion` + `m` y `domAnimation` cargado aparte; `AnimatePresence` para salidas (cambio de pieza, menús, toasts, páginas); `layoutId` para elemento compartido; `useScroll` + `useTransform` para efectos ligados al scroll; `MotionConfig reducedMotion="user"`. Vue/Nuxt: `motion-v`. Astro o HTML: `animate`, `scroll` e `inView` de `motion`. |
| Secciones fijadas, timelines, scroll horizontal | **GSAP + ScrollTrigger** | `gsap.matchMedia()` para separar escritorio, móvil y `prefers-reduced-motion`; `ScrollTrigger.refresh()` tras cargar imágenes; limpiar al desmontar. |
| Scroll suave | **Lenis** | `lerp: 0.1`, `autoRaf: true`, sin suavizado en táctil, desactivado con `prefers-reduced-motion`; anclas con `lenis.scrollTo(el, { offset: -altoHeader })`; con GSAP: `lenis.on('scroll', ScrollTrigger.update)`. Mantiene la barra de scroll, el teclado y la búsqueda del navegador. |
| Texto por líneas o letras | **GSAP SplitText** (o máscara CSS en nivel 2) | El texto original queda accesible (`aria-label` en el contenedor). |
| Carruseles | **Embla Carousel** | Con `scroll-snap` como respaldo sin JS. |
| Ilustraciones o iconos animados | **dotLottie** (`@lottiefiles/dotlottie-web`) | Carga al entrar en vista; nunca en el hero ni como LCP. |
| Listas que se reordenan (filtros, carrito) | **AutoAnimate** (`@formkit/auto-animate`) | Una línea por lista. |

**AOS integrado** (por defecto en niveles 2 y 3):
- Misma API que AOS: `data-aos="fade-up|fade-down|fade-left|fade-right|fade|zoom-in|zoom-out|slide-up|flip-up|reveal"`, `data-aos-delay`, `data-aos-duration`, `data-aos-mirror` (anima también al salir y se revierte al volver).
- Implementación nativa por defecto: `IntersectionObserver` + CSS, ≤1,5 KB y sin dependencias. Solo si el usuario pide el paquete `aos` (v2.3.4, ~14 KB, sin mantenimiento activo): `AOS.init({ offset: 80, duration: 600, easing: 'ease-out-cubic', mirror: true, disable: () => matchMedia('(prefers-reduced-motion: reduce)').matches })` y su CSS limitado a `.js` para no ocultar contenido.
- Uso: un `data-aos` por bloque, no por cada elemento; escalonado con `data-aos-delay` de 60 ms en máx. 4 elementos; nunca en el hero ni en el LCP (el hero tiene su secuencia propia); el texto de lectura no lleva `mirror`.
- **Código listo:** copia `assets/aos-head.html` en el `<head>`, `assets/aos-nativo.css` con el resto del CSS y `assets/aos-nativo.js` como módulo diferido. En apps con router, llama a `window.AOSNativo.refresh()` tras cada cambio de ruta.

**Reglas comunes:** anima solo `transform`, `opacity` y `clip-path` (este último en cortinas y revelados). Mejora progresiva: sin JS o sin soporte, todo el contenido se ve en su sitio. El elemento LCP (imagen o titular del hero) nunca empieza en `opacity: 0`.

**1. Carga: secuencia de entrada del hero** (≤600 ms en total; nunca retrasa la lectura ni el primer clic)
- `0 ms`: el titular se revela por líneas con máscara (cada línea sube desde `translateY(100%)` dentro de un contenedor con `overflow: clip`), 450 ms, escalonado 60 ms.
- `120 ms`: subtítulo con `opacity` + `translateY(12px)`.
- `200 ms`: pareja de CTA y chip; los botones son clicables desde el primer instante.
- `0–500 ms` en paralelo: el visual entra con `scale(1.04)→1` (foto) o `translateY(16px)→0` (producto).
- Solo en la primera visita de la sesión; al volver a la home desde otra página, el hero aparece directamente.

**2. Scroll: entrada y salida, en ambos sentidos**
- Ligadas a la posición (scroll-driven), así que al volver a subir se revierten solas.
- **Entrada** (`animation-range: entry 10% cover 30%`): bloques con `opacity 0→1` + `translateY(24px)→0`; titulares de sección por líneas con máscara; imágenes con cortina (`clip-path: inset(100% 0 0 0)→inset(0)`) + `scale(1.1)→1`.
- **Salida** (`animation-range: exit 0% exit 100%`): solo hero, imágenes y titulares protagonistas suben `16–40px` y bajan a `opacity .3` o `scale(.96)`. El texto de lectura nunca se desvanece.
- Extras con propósito: cifras que cuentan al entrar (≤1,2 s), parallax ≤10 % en capas de imagen.
- **Sección fijada** opcional (máx. 1 por página, ≤200svh): un visual queda `sticky` y cambia (color, ángulo, pieza) mientras el texto pasa con el scroll normal. En móvil, secuencia normal sin fijar.
  ```css
  @supports (animation-timeline: view()) {
    .reveal { animation: reveal linear both; animation-timeline: view(); animation-range: entry 10% cover 30%; }
    .reveal-out { animation: fade-out linear both; animation-timeline: view(); animation-range: exit 0% exit 100%; }
  }
  @keyframes reveal { from { opacity: 0; transform: translateY(24px); } }
  @keyframes fade-out { to { opacity: .3; transform: translateY(-24px) scale(.98); } }
  ```

**3. Cortinas**
- **Entre páginas** (View Transitions; en multipágina `@view-transition { navigation: auto; }`), con la página siguiente ya precargada (ver presupuesto D de `arch-web`):
  - **Por defecto, fundido rápido:** 180–220 ms de fundido cruzado + elemento compartido (la foto del producto viaja de la tarjeta a la ficha con `view-transition-name`).
  - **Cortina de marca** solo si el estilo la pide: un panel del color de marca cubre y se retira en ≤450 ms en total (`--ease-curtain`). Se omite si la página nueva no está lista: nunca una cortina tapando una carga.
  - Solo al cambiar de página; nunca en anclas, pestañas ni filtros. Los saltos a secciones de la misma página usan `scroll-behavior: smooth` con `scroll-margin-top` igual al alto del header.
- **De imagen:** revelado con `clip-path` al entrar en vista (ver punto 2).
- **De sección:** la sección siguiente sube y tapa a la anterior, que queda `sticky` debajo. Máx. 2 por página.
- **Footer cortina** (opcional, si el footer ocupa ≤60svh): el footer está fijo detrás y se descubre al llegar al final.

**4. Microinteracciones (entrada y salida)**
- Botones: hover 150–200 ms, `active: scale(.98)`, foco visible.
- Menús, desplegables, diálogos y toasts entran y salen animados con `@starting-style` y `transition-behavior: allow-discrete` (salida ≈ 70 % de la duración de entrada).
- Escaparate del hero: 500–700 ms entre piezas; la saliente se va antes de que entre la nueva; sin cortes bruscos ni efectos 3D.
- Header que se oculta al bajar y reaparece con fondo translúcido al subir; barra de progreso de lectura solo en artículos largos.

**Prohibido:** scroll-jacking (bloquear la rueda, cambiar su dirección o saltar secciones a la fuerza); el scroll suave solo con Lenis configurado como en el stack; animar todo, rebotes, más de 10 elementos animándose a la vez, cortina en cada clic, transiciones entre páginas de más de 450 ms, contenido que tarda más de 400 ms en aparecer al entrar en vista.

**Obligatorio con `prefers-reduced-motion: reduce`:** sin cortinas (como mucho un fundido de 150 ms), sin parallax, sin secciones fijadas ni salidas; el contenido aparece directamente.
```css
@media (prefers-reduced-motion: reduce) { *, *::before, *::after { animation: none !important; transition-duration: .01ms !important; } ::view-transition-group(*) { animation: none !important; } }
```

> **Por que importa:** Un movimiento nativo, ligado al scroll y con cortinas solo entre páginas da sensación de producto moderno sin bajar los 60 fps ni el Lighthouse.
