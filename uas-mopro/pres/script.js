// ── Presentation Controller ──
(function () {
  const slider = document.getElementById('slider');
  const slides = slider.querySelectorAll('.slide');
  const total = slides.length;
  let current = 0;

  // Build progress indicators
  const dots = document.getElementById('dots');
  for (let i = 0; i < total; i++) {
    const dot = document.createElement('div');
    dot.className = 'dot';
    dot.addEventListener('click', function () { goTo(i); });
    dots.appendChild(dot);
  }

  function updateActive() {
    const dotEls = dots.querySelectorAll('.dot');
    dotEls.forEach(function (d, i) {
      d.classList.toggle('active', i === current);
    });

    slides.forEach(function (s, i) {
      s.classList.toggle('active', i === current);
    });
  }

  function goTo(index) {
    if (index < 0) index = 0;
    if (index >= total) index = total - 1;
    current = index;
    const slide = slides[current];
    slide.scrollIntoView({ behavior: 'smooth', block: 'start', inline: 'start' });
    updateActive();
  }

  function next() { goTo(current + 1); }
  function prev() { goTo(current - 1); }

  // Track which slide is in view
  const observer = new IntersectionObserver(
    function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          const idx = Array.from(slides).indexOf(entry.target);
          if (idx !== -1) {
            current = idx;
            updateActive();
          }
        }
      });
    },
    { threshold: 0.6 }
  );

  slides.forEach(function (s) { observer.observe(s); });

  // Keyboard navigation
  document.addEventListener('keydown', function (e) {
    if (e.key === 'ArrowRight' || e.key === 'ArrowDown' || e.key === ' ') {
      e.preventDefault();
      next();
    } else if (e.key === 'ArrowLeft' || e.key === 'ArrowUp') {
      e.preventDefault();
      prev();
    }
  });

  // Touch/swipe support
  let touchStartX = 0;
  let touchEndX = 0;

  slider.addEventListener('touchstart', function (e) {
    touchStartX = e.changedTouches[0].screenX;
  });

  slider.addEventListener('touchend', function (e) {
    touchEndX = e.changedTouches[0].screenX;
    const diff = touchStartX - touchEndX;
    if (Math.abs(diff) > 50) {
      if (diff > 0) next();
      else prev();
    }
  });

  // Expose for inline onclick handlers
  window.goTo = goTo;
  window.nextSlide = next;
  window.prevSlide = prev;

  // Initialize
  updateActive();
})();
