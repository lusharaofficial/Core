<?php
require_once __DIR__ . '/../../config.php';

// Ensure COMPONENTS_PATH is defined (fallback if config.php wasn't loaded)
if (!defined('COMPONENTS_PATH')) {
  define('COMPONENTS_PATH', __DIR__ . '/../components');
}

$pageTitle = 'Lushara — Rings';
$pageStyles = '<link rel="stylesheet" href="' . BASE_URL . 'assets/css/lushara-v2.css">';
$pageScripts = '<script src="' . BASE_URL . 'assets/js/lushara-v2.js" defer></script>';

$skipLayoutHeaderFooter = false;

ob_start();
?>
<!-- ── Custom cursor (positioned via JS) ── -->
<div class="cursor-dot"  aria-hidden="true"></div>
<div class="cursor-ring" aria-hidden="true"></div>

<?php include_once COMPONENTS_PATH . '/header.php'; ?>

<section class="hero" style="padding:80px 24px;background:var(--ivory);color:var(--dark);grid-template-columns: unset;">
  <div style="margin:0 auto;">
    <div class="featured-header reveal">
      <div>
        <div class="section-label">Rings</div>
        <h2 class="section-title">Explore our curated selection of <em>rings</em> — handcrafted, anti-tarnish finishes and designed to last.</h2>
      </div>
    </div>

    <div class="products-grid" style="display:grid;grid-template-columns:repeat(3,1fr);gap:18px;margin-top:28px;" id="products-grid">
      <?php
      // Server-rendered product postcards. Replace this with DB/API-driven data when available.
      $products = [
          ['ID'=>1,'Product_Name'=>'Moonbeam Ring','Price'=>1299,'ImageUrl'=>BASE_URL . 'assets/images/products/1.jpg','Product_Status'=>'Bestseller','Material'=>'Anti-Tarnish · Gold Plated'],
          ['ID'=>2,'Product_Name'=>'Aurora Solitaire','Price'=>1899,'ImageUrl'=>BASE_URL . 'assets/images/products/2.jpg','Product_Status'=>'Top Rated','Material'=>'Anti-Tarnish · 22K Finish'],
          ['ID'=>3,'Product_Name'=>'Eternal Band','Price'=>899,'ImageUrl'=>BASE_URL . 'assets/images/products/3.jpg','Product_Status'=>'','Material'=>'Anti-Tarnish · Rose Gold'],
      ];

      foreach ($products as $p): ?>
        <div class="product-card reveal">
            <div class="product-img">
                <?php if (!empty($p['Product_Status'])): ?>
                    <span class="product-badge"><?= htmlspecialchars($p['Product_Status']) ?></span>
                <?php endif; ?>
                <button class="wishlist-btn" aria-label="Add to wishlist">♡</button>
                <img src="<?= htmlspecialchars($p['ImageUrl']) ?>" alt="<?= htmlspecialchars($p['Product_Name']) ?>" style="max-width:160px;height:auto;" loading="lazy">
            </div>
            <div class="product-name"><?= htmlspecialchars($p['Product_Name']) ?></div>
            <div class="product-sub"><?= htmlspecialchars($p['Material']) ?></div>
            <div class="product-price"><?= '₹ ' . number_format($p['Price'], 0) ?></div>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<?php
$content = ob_get_clean();
include_once LAYOUTS_PATH . '/main.php';
?>
