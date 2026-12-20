# Checklist anti-diseño genérico de IA

Repásala antes de cerrar cada paso con interfaz y antes del handoff. Cada punto que aparezca en el resultado se corrige antes de seguir.

Rechaza y sustituye:
- Degradados morado/azul o brillos neón sin justificación de marca.
- `#000`/`#FFF` puros cuando un neutro tintado funciona.
- Fuente por defecto sin justificar (Inter/Roboto "porque sí").
- `card-soup`: tarjeta con borde + sombra + radio grande para cada elemento (el resumen bento y la tarjeta de producto en cristal no cuentan).
- Tarjetas de producto con borde de 1 px, cristal sobre fondo plano (sin manchas de luz detrás) o degradados ajenos a la paleta.
- Diseño sin estilo declarado o sin rasgo firma; mezclar más de 2 estilos del catálogo.
- Copiar logos, imágenes, textos, layouts exactos o fuentes propietarias de Apple, Google, Samsung u otra marca.
- Hero centrado + rejilla de 3 tarjetas idénticas con el mismo icono.
- Más de un CTA primario por vista.
- Párrafos centrados de más de 2 líneas.
- Emojis como iconos o iconos en círculos pastel.
- Bordes redondeados distintos en cada componente.
- Botón secundario como texto subrayado, o pareja de CTA con formas o altos distintos.
- Menú que solo salta a anclas de la misma página; entradas sin submenú cuando hay subpáginas; enlaces del menú que llevan a páginas inexistentes.
- Web estática sin movimiento, o al revés: todo animado, cortinas en cada clic y transiciones entre páginas de más de 450 ms.
- Entrada lenta: hero de más de 200 KB, PNG sin convertir, fuentes de 3+ familias, contenido pintado con `fetch` en el navegador o páginas en blanco mientras cargan.
- Contenido oculto hasta que carga el JS; LCP que empieza invisible.
- Controles decorativos: icono de búsqueda, carrito, tema o idioma que no hace nada; botones con `href="#"` o "próximamente".
- Textos de negocio escritos a mano dentro de los componentes en vez de salir de datos.
- Hero escaparate estático: producto inmóvil sin luz ni profundidad, cambio de pieza con un simple fundido teniendo capa cinematográfica disponible.
- PNG con restos de fondo, halos o sombra pintada que no encaja con el fondo de la web.
- Producto encerrado en tarjeta, marco, cápsula o panel en el hero; foto con fondo de estudio cuadrado cuando hay PNG recortado.
- Recuadros vacíos o mensajes "sube tu imagen" visibles en la web pública.
- Lorem ipsum o nombres clónicos.

Y el aspecto de plantilla antigua (WordPress 2016):
- Slider de banners con flechas grandes, puntos y textos encima, sin pausa (el escaparate de producto de `references/hero.md` sí está permitido), sidebar con widgets, "Leer más" repetido en cada bloque.
- Botones con degradado, sombra o biselado; secundario idéntico al primario.
- Espaciados inconsistentes o fuera de escala; secciones pegadas sin aire.
- Página eterna con 10+ secciones apiladas; catálogos con scroll infinito.
- Formularios verticales de 10 campos en una sola pantalla.
- Footer de 4+ columnas, iconos de redes a color, mapa gigante embebido.
