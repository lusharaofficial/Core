<?php
require_once __DIR__ . '/../config.php';

$pageTitle = 'Lushara — Bracelets';
$pageStyles = '<link rel="stylesheet" href="' . BASE_URL . 'assets/css/lushara-v2.css">';
$pageScripts = '<script src="' . BASE_URL . 'assets/js/lushara-v2.js" defer></script>';

$skipLayoutHeaderFooter = false;

ob_start();
?>

<section class="hero" style="padding:80px 24px;background:var(--ivory);color:var(--dark);">
  <div style="max-width:1200px;margin:0 auto;">
    <h1 style="font-family: 'Playfair Display', serif;">Bracelets</h1>
    <p>From delicate chains to bold cuffs — explore bracelets crafted to complement every look.</p>

    <div class="products-grid" style="display:grid;grid-template-columns:repeat(3,1fr);gap:18px;margin-top:28px;">
      <div class="product-card">
        <div class="product-img" style="background:linear-gradient(145deg,#fdf2ee,#f2e5cc);height:220px;display:flex;align-items:center;justify-content:center;">
          <img src="<?= BASE_URL ?>assets/images/products/7.jpg" alt="Bracelet 1" style="max-width:160px;height:auto;">
        </div>
        <div class="product-name">Radiance Bracelet</div>
        <div class="product-price">₹ 2,199</div>
      </div>
      <div class="product-card">
        <div class="product-img" style="background:linear-gradient(145deg,#fff4e6,#f7ead0);height:220px;display:flex;align-items:center;justify-content:center;">
          <img src="<?= BASE_URL ?>assets/images/products/8.jpg" alt="Bracelet 2" style="max-width:160px;height:auto;">
        </div>
        <div class="product-name">Lattice Cuff</div>
        <div class="product-price">₹ 1,699</div>
      </div>
      <div class="product-card">
        <div class="product-img" style="background:linear-gradient(145deg,#f7efe6,#efe1c8);height:220px;display:flex;align-items:center;justify-content:center;">
          <img src="<?= BASE_URL ?>assets/images/products/9.jpg" alt="Bracelet 3" style="max-width:160px;height:auto;">
        </div>
        <div class="product-name">Serene Bangle</div>
        <div class="product-price">₹ 1,499</div>
      </div>
    </div>
  </div>
</section>

<?php
$content = ob_get_clean();
include_once LAYOUTS_PATH . '/main.php';
?>
