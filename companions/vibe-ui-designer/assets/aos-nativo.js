// AOS nativo · ≤1,5 KB, sin dependencias. Cárgalo como módulo diferido:
//   <script type="module" src="/js/aos-nativo.js"></script>
// En apps con router (Next, Nuxt, React): llama a window.AOSNativo.refresh() tras cada cambio de ruta.
const seen = new WeakSet();
const io = new IntersectionObserver((entries) => {
  for (const { target: el, isIntersecting } of entries) {
    const mirror = el.hasAttribute('data-aos-mirror');
    if (isIntersecting) {
      el.classList.add('aos-animate');
      if (!mirror) io.unobserve(el);
    } else if (mirror) {
      el.classList.remove('aos-animate');
    }
  }
}, { rootMargin: '0px 0px -10% 0px' });

function refresh(root = document) {
  root.querySelectorAll('[data-aos]').forEach((el) => {
    if (seen.has(el)) return;
    seen.add(el);
    el.style.setProperty('--aos-delay', (Number(el.dataset.aosDelay) || 0) + 'ms');
    if (el.dataset.aosDuration) el.style.setProperty('--aos-dur', Number(el.dataset.aosDuration) + 'ms');
    io.observe(el);
  });
}

refresh();
window.AOSNativo = { refresh };
window.aosReady = true;
