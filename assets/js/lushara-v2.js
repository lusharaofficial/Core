/* ============================================================
   Lushara v2 — Main JavaScript
   ============================================================ */

(function () {
  'use strict';

  /* ── Custom Cursor ── */
  const dot  = document.querySelector('.cursor-dot');
  const ring = document.querySelector('.cursor-ring');

  if (dot && ring) {
    let mx = 0, my = 0, rx = 0, ry = 0;

    document.addEventListener('mousemove', e => { mx = e.clientX; my = e.clientY; });

    (function animCursor() {
      rx += (mx - rx) * 0.12;
      ry += (my - ry) * 0.12;
      dot.style.left  = mx + 'px';
      dot.style.top   = my + 'px';
      ring.style.left = rx + 'px';
      ring.style.top  = ry + 'px';
      requestAnimationFrame(animCursor);
    })();

    document.querySelectorAll('a, button, .collection-card, .product-card, .pillar, .testi-card')
      .forEach(el => {
        el.addEventListener('mouseenter', () => {
          ring.style.width  = '52px';
          ring.style.height = '52px';
          ring.style.borderColor = 'var(--blush-deep)';
        });
        el.addEventListener('mouseleave', () => {
          ring.style.width  = '36px';
          ring.style.height = '36px';
          ring.style.borderColor = 'var(--gold)';
        });
      });
  }

  /* ── Sticky nav scroll effect ── */
  const navbar = document.querySelector('nav');
  if (navbar) {
    window.addEventListener('scroll', () => {
      navbar.classList.toggle('scrolled', window.scrollY > 60);
    }, { passive: true });
  }

  /* ── Scroll Reveal ── */
  const revealEls = document.querySelectorAll('.reveal');
  if (revealEls.length) {
    const io = new IntersectionObserver(entries => {
      entries.forEach((entry, i) => {
        if (entry.isIntersecting) {
          setTimeout(() => entry.target.classList.add('visible'), i * 90);
          io.unobserve(entry.target);
        }
      });
    }, { threshold: 0.1 });
    revealEls.forEach(el => io.observe(el));
  }

  /* ── Wishlist toggle ── */
  document.querySelectorAll('.wishlist-btn').forEach(btn => {
    btn.addEventListener('click', e => {
      e.stopPropagation();
      const active = btn.dataset.active === 'true';
      btn.dataset.active = String(!active);
      btn.textContent    = active ? '♡' : '♥';
      btn.style.color    = active ? '' : 'var(--gold)';
    });
  });

  /* ── Demo: Populate products grid via JS (best sellers) ──
     Replace with real API / PHP data as needed.            */
  const demoProducts = [
    { name: 'Aurora Solitaire Ring',  sub: 'Anti-Tarnish · Gold Plated', price: '₹ 1,299', badge: 'Bestseller', emoji: '💍' },
    { name: 'Celestia Chain',         sub: 'Anti-Tarnish · 22K Finish',  price: '₹ 1,899', badge: 'New In',     emoji: '📿' },
    { name: 'Lumina Stud Earrings',   sub: 'Anti-Tarnish · Rose Gold',   price: '₹ 899',   badge: 'Top Rated',  emoji: '💛' },
  ];

  const jsGrids = document.querySelectorAll('.products .products-grid');
  jsGrids.forEach(grid => {
    if (grid.children.length > 0) return; // already populated by PHP
    demoProducts.forEach(p => {
      grid.insertAdjacentHTML('beforeend', `
        <div class="product-card reveal">
          <div class="product-img">
            <span class="p-emoji">${p.emoji}</span>
            <span class="product-badge">${p.badge}</span>
            <button class="wishlist-btn" aria-label="Wishlist">♡</button>
          </div>
          <div class="product-name">${p.name}</div>
          <div class="product-sub">${p.sub}</div>
          <div class="product-price">${p.price}</div>
        </div>`);
    });
    // Re-observe newly added cards
    grid.querySelectorAll('.reveal').forEach(el => {
      const io2 = new IntersectionObserver(entries => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            entry.target.classList.add('visible');
            io2.unobserve(entry.target);
          }
        });
      }, { threshold: 0.1 });
      io2.observe(el);
    });
  });

})();