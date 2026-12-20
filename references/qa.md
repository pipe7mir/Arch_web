# QA rápido (Fase 4)

Checklist completa con comandos. Marca ✅/❌ y da el fix de cada ❌.

Checklist (marca ✅/❌ y da el fix de cada ❌):

- **Responsive:** 360, 768 y 1440 px; sin scroll horizontal; objetivos táctiles ≥44 px.
- **Consola:** 0 errores, 0 warnings, 0 peticiones 4xx/5xx inesperadas.
- **Movimiento:** sin saltos de layout (CLS ≤0,05) ni tirones al hacer scroll en móvil; con "reducir movimiento" activado en el sistema, todo se ve sin animaciones; sin JS, ningún contenido queda oculto.
- **Funcionalidades:** prueba cada una con su criterio "funciona de verdad" (tabla `funcionalidad | prueba | ✅/❌`). Recorre la interfaz: ningún botón, icono o enlace sin acción real.
- **Navegación:** cada enlace del menú, submenús y footer abre una página existente (ninguno a `#` ni a 404); el mega-menú se abre y cierra con ratón, teclado (`Tab`, `Enter`, `Esc`) y en móvil.
- **Lighthouse (móvil):** ≥90 en Performance, Accessibility, Best Practices y SEO. Si alguno <90: top 3 fixes por impacto.
- **Agilidad:** compara con el presupuesto D (LCP, INP, CLS, KB de JS, CSS, fuentes e imágenes) en una tabla `métrica | objetivo | medido | ✅/❌`. Navega por 5 páginas del menú: cada cambio se percibe en ≤300 ms y ninguna página muestra el contenido en blanco ni cargando. Con el hero animado: el LCP sigue en presupuesto, sin tareas largas (>50 ms) en el panel Performance y a 60 fps en móvil; los bucles se detienen al salir de pantalla.
- **Rate limiting — cada ruta de la tabla C2:** al superar el límite responde `429 Too Many Requests` con cabecera `Retry-After` y un mensaje claro para el usuario ("Demasiados intentos, prueba en 1 minuto"), sin stack traces, nombres de librerías ni claves internas.
  ```bash
  for i in $(seq 1 20); do curl -s -o /dev/null -w "%{http_code}\n" -X POST https://app/api/<ruta> -d 'x=y'; done  # esperado 429 al superar el límite
  curl -si -X POST https://app/api/<ruta> -d 'x=y' | grep -iE "^HTTP|retry-after"   # 429 + Retry-After
  ```
- **Modularidad y contenido:** `bash scripts/check-modularidad.sh src` sin ❌ (archivos dentro de límite, sin estilos en línea estáticos, sin texto escrito a mano en componentes). Revisa que todas las secciones usen `<Section>` con el mismo tratamiento bajo el pliegue.
- **Pruebas y CI:** unitarias, de integración y extremo a extremo en verde (`references/ciclo-de-vida.md` → sección 3); el último commit de `main` con la CI en verde.
- **Manipulación (si hay backend):** ejecuta las pruebas de `references/backend.md` → sección 4. Precio, total, descuento, rol o `userId` inyectados deben dar `400`/`403` o ser ignorados; un webhook sin firma no marca nada como pagado.
- **Solo si hay login:**
  ```bash
  curl -i https://app/api/privado                          # esperado 401
  curl -i -H "Authorization: Bearer <token_userA>" https://app/api/recurso/<id_userB>  # esperado 403
  curl -I https://app | grep -iE "strict-transport|content-security|x-content-type"
  ```
