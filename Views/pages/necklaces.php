<?php
require_once __DIR__ . '/../config.php';

$pageTitle = 'Lushara — Necklaces';
$pageStyles = '<link rel="stylesheet" href="' . BASE_URL . 'assets/css/lushara-v2.css">';
$pageScripts = '<script src="' . BASE_URL . 'assets/js/lushara-v2.js" defer></script>';

$skipLayoutHeaderFooter = false;

ob_start();
?>

<section class="hero" style="padding:80px 24px;background:var(--ivory);color:var(--dark);">
  <div style="max-width:1200px;margin:0 auto;">
    <h1 style="font-family: 'Playfair Display', serif;">Necklaces</h1>
    <p>Discover delicate chains and statement pendants — finished to resist tarnish and shine for years.</p>

    <div class="products-grid" style="display:grid;grid-template-columns:repeat(3,1fr);gap:18px;margin-top:28px;">
      <div class="product-card">
        <div class="product-img" style="background:linear-gradient(145deg,#fdf2ee,#f2e5cc);height:220px;display:flex;align-items:center;justify-content:center;">
          <img src="<?= BASE_URL ?>assets/images/products/4.jpg" alt="Necklace 1" style="max-width:160px;height:auto;">
        </div>
        <div class="product-name">Dawn Necklace</div>
        <div class="product-price">₹ 2,299</div>
      </div>
      <div class="product-card">
        <div class="product-img" style="background:linear-gradient(145deg,#fff4e6,#f7ead0);height:220px;display:flex;align-items:center;justify-content:center;">
          <img src="<?= BASE_URL ?>assets/images/products/5.jpg" alt="Necklace 2" style="max-width:160px;height:auto;">
        </div>
        <div class="product-name">Celestia Chain</div>
        <div class="product-price">₹ 1,899</div>
      </div>
      <div class="product-card">
        <div class="product-img" style="background:linear-gradient(145deg,#f7efe6,#efe1c8);height:220px;display:flex;align-items:center;justify-content:center;">
          <img src="<?= BASE_URL ?>assets/images/products/6.jpg" alt="Necklace 3" style="max-width:160px;height:auto;">
        </div>
        <div class="product-name">Lumen Pendant</div>
        <div class="product-price">₹ 1,199</div>
      </div>
    </div>
  </div>
</section>

<?php
$content = ob_get_clean();
include_once LAYOUTS_PATH . '/main.php';
?>
