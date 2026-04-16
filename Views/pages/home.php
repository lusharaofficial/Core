<?php
/**
 * Lushara v2 — Home Page
 * Place this file at: pages/home.php  (or wherever your router expects it)
 *
 * Expects the global layout (layouts/main.php) to echo $pageTitle,
 * $pageStyles, $pageScripts, and $content in the right places.
 */
require_once __DIR__ . '/../../config.php';

$pageTitle   = 'Lushara — Anti-Tarnish Fine Jewellery';
$pageStyles  = '<link rel="stylesheet" href="' . BASE_URL . 'assets/css/lushara-v2.css">';
$pageScripts = '<script src="' . BASE_URL . 'assets/js/lushara-v2.js" defer></script>';

/* Prevent the global layout from rendering its own header/footer
   if you have a flag for that; otherwise just omit. */
$skipLayoutHeaderFooter = true;

ob_start();
?>

<!-- ── Custom cursor (positioned via JS) ── -->
<div class="cursor-dot"  aria-hidden="true"></div>
<div class="cursor-ring" aria-hidden="true"></div>

<?php include_once COMPONENTS_PATH . '/header.php'; ?>

<!-- ── Hero ── -->
<section class="hero">
    <div class="hero-left">
        <div class="hero-eyebrow">
            <div class="hero-line"></div>
            <span>Anti-Tarnish Fine Jewellery</span>
        </div>

        <h1 class="hero-title">
            <span class="italic-line">Brilliance</span>
            <span class="solid-line">That Lasts Forever</span>
        </h1>

        <p class="hero-desc">
            Exquisite jewellery crafted to retain its radiance. Lushara's anti-tarnish
            technology ensures your pieces shine as brilliantly as the day you first wore them.
        </p>

        <div class="hero-actions">
            <a class="btn-hero-primary" href="https://www.smartbiz.in/Lushara" target="_blank" rel="noopener">
                <span>Explore Collection</span>
            </a>
            <a class="btn-hero-ghost" href="#promise">Our Craft →</a>
        </div>

        <div class="hero-stats">
            <div>
                <div class="hero-stat-num">12k+</div>
                <div class="hero-stat-label">Happy customers</div>
            </div>
            <div>
                <div class="hero-stat-num">2yr</div>
                <div class="hero-stat-label">Anti-tarnish guarantee</div>
            </div>
        </div>
    </div>

    <div class="hero-right">
        <!-- Decorative orbit rings -->
        <div class="hero-ring" aria-hidden="true"></div>
        <div class="hero-ring" aria-hidden="true"></div>
        <div class="hero-ring" aria-hidden="true"></div>

        <!-- Replace src with your actual hero/banner image -->
        <img
            src="<?= BASE_URL ?>assets/images/banners/Banner_2.png"
            alt="Lushara hero jewellery"
            width="520" height="620"
            loading="eager"
        >
        <div class="hero-scroll-hint">Scroll</div>
    </div>
</section>

<!-- ── Marquee Strip ── -->
<div class="marquee-strip" aria-hidden="true">
    <div class="marquee-inner">
        <span>Anti-Tarnish Technology</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Luxury Craftsmanship</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Timeless Beauty</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Ethically Sourced</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Lifetime Radiance</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Anti-Tarnish Technology</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Luxury Craftsmanship</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Timeless Beauty</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Ethically Sourced</span><span class="dot">&nbsp;✦&nbsp;</span>
        <span>Lifetime Radiance</span><span class="dot">&nbsp;✦&nbsp;</span>
    </div>
</div>

<!-- ── Our Promise ── -->
<section class="promise" id="promise">
    <div class="promise-visual reveal">
        <div class="promise-card">
            <div class="promise-card-icon">🛡️</div>
            <h3>Anti-Tarnish Guarantee</h3>
            <p>
                Every Lushara piece is treated with our proprietary anti-tarnish coating —
                an invisible shield that preserves your jewellery's brilliant finish against
                moisture, air, and daily wear.
            </p>
            <div class="promise-badge">
                <div class="num">2yr</div>
                <div class="lbl">Guarantee</div>
            </div>
        </div>
    </div>

    <div class="promise-content reveal">
        <div class="section-label">The Lushara Difference</div>
        <h2 class="section-title">Jewellery That <em>Remembers</em> Its Beauty</h2>
        <p class="section-body">
            We believe luxury isn't just about how something looks on day one — it's about
            how it endures. Every Lushara piece is engineered to maintain its brilliance
            for years to come.
        </p>

        <div class="pillars">
            <div class="pillar">
                <div class="pillar-icon">✨</div>
                <div>
                    <h4>Permanent Lustre</h4>
                    <p>Our nano-coating technology bonds at the molecular level, ensuring the sheen never fades even through years of wear.</p>
                </div>
            </div>
            <div class="pillar">
                <div class="pillar-icon">🌿</div>
                <div>
                    <h4>Skin-Safe Metals</h4>
                    <p>Hypoallergenic materials tested to the highest dermatological standards — safe for all skin types, all day, every day.</p>
                </div>
            </div>
            <div class="pillar">
                <div class="pillar-icon">🏆</div>
                <div>
                    <h4>Artisan-Crafted</h4>
                    <p>Each piece passes through the hands of skilled artisans before it reaches yours. No shortcuts, no compromises.</p>
                </div>
            </div>
        </div>

        <a href="https://www.smartbiz.in/Lushara" target="_blank" rel="noopener" class="btn-primary">
            <span>Discover Our Story</span>
        </a>
    </div>
</section>

<!-- ── Collections ── -->
<section class="collections" id="collections">
    <div class="collections-header reveal">
        <div class="section-label center-label">Curated Collections</div>
        <h2 class="section-title">Jewellery for <em>Every Story</em></h2>
        <div class="gold-divider"></div>
    </div>

    <div class="collections-grid">
    <div class="collection-card reveal" onclick="window.location.href='<?= BASE_URL ?>Views/pages/rings.php'">
            <div class="collection-card-inner">
                <!-- Product image sourced from assets/images/products/Rings/ -->
                <img class="coll-emoji" src="<?= BASE_URL ?>assets/images/products/Rings/rings.jpg" alt="Forever Rings" loading="lazy">
                <div class="collection-info">
                    <h3>Forever Rings</h3>
                    <p>12 Designs Available</p>
                </div>
                <span class="collection-tag">Bestseller</span>
            </div>
        </div>

    <div class="collection-card reveal" onclick="window.location.href='<?= BASE_URL ?>Views/pages/necklaces.php'">
            <div class="collection-card-inner" style="background:linear-gradient(160deg,#f2e0d0 0%,#e8d5b0 100%);">
                <img class="coll-emoji" src="<?= BASE_URL ?>assets/images/products/Neckchains/necklaces.jpg" alt="Golden Chains" loading="lazy">
                <div class="collection-info">
                    <h3>Golden Chains</h3>
                    <p>8 Designs Available</p>
                </div>
                <span class="collection-tag">New In</span>
            </div>
        </div>

    <div class="collection-card reveal" onclick="window.location.href='<?= BASE_URL ?>Views/pages/bracelets.php'">
            <div class="collection-card-inner" style="background:linear-gradient(160deg,#eed5c5 0%,#dfc5a0 100%);">
                <img class="coll-emoji" src="<?= BASE_URL ?>assets/images/products/Bracelets/golden_leaf_1.jpg" alt="Shiny Bracelets" loading="lazy">
                <div class="collection-info">
                    <h3>Shiny Bracelets</h3>
                    <p>Matched Jewellery Sets</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ── Featured Products ── -->
<section class="featured" id="featured">
    <div class="featured-header reveal">
        <div>
            <div class="section-label">Handpicked For You</div>
            <h2 class="section-title">Most <em>Loved</em> Pieces</h2>
        </div>
        <a href="https://www.smartbiz.in/Lushara" target="_blank" rel="noopener" class="btn-ghost">
            View All <span class="arrow">→</span>
        </a>
    </div>

    <div class="products-grid">
        <?php
        // ── Replace this block with a real DB query ──────────────────────────
        $featured = [
            ['name'=>'Aurora Solitaire Ring',  'sub'=>'Anti-Tarnish · Gold Plated', 'price'=>'₹ 1,299', 'badge'=>'Bestseller', 'emoji'=>'💍'],
            ['name'=>'Celestia Chain',          'sub'=>'Anti-Tarnish · 22K Finish',  'price'=>'₹ 1,899', 'badge'=>'New In',     'emoji'=>'📿'],
            ['name'=>'Lumina Stud Earrings',    'sub'=>'Anti-Tarnish · Rose Gold',   'price'=>'₹ 899',   'badge'=>'Top Rated',  'emoji'=>'💛'],
            ['name'=>'Radiance Bracelet',       'sub'=>'Anti-Tarnish · Diamond Cut', 'price'=>'₹ 2,199', 'badge'=>'',           'emoji'=>'💎'],
        ];
        foreach ($featured as $p): ?>
            <div class="product-card reveal">
                <div class="product-img">
                    <span class="p-emoji"><?= $p['emoji'] ?></span>
                    <?php if ($p['badge']): ?>
                        <span class="product-badge"><?= htmlspecialchars($p['badge']) ?></span>
                    <?php endif; ?>
                    <button class="wishlist-btn" aria-label="Add to wishlist">♡</button>
                </div>
                <div class="product-name"><?= htmlspecialchars($p['name']) ?></div>
                <div class="product-sub"><?= htmlspecialchars($p['sub']) ?></div>
                <div class="product-price"><?= htmlspecialchars($p['price']) ?></div>
            </div>
        <?php endforeach; ?>
    </div>

    <div class="shop-all-wrap reveal">
        <a href="https://www.smartbiz.in/Lushara" target="_blank" rel="noopener" class="btn-primary">
            <span>Shop All on Amazon</span>
        </a>
    </div>
</section>

<!-- ── Why Lushara ── -->
<section class="why">
    <div class="why-header reveal">
        <div class="section-label" style="justify-content:center;">Why Choose Us</div>
        <h2 class="section-title">The Marks of <em>True Luxury</em></h2>
    </div>
    <div class="why-grid">
        <div class="why-item reveal">
            <div class="why-num">01</div>
            <div class="why-title">Anti-Tarnish Science</div>
            <p class="why-text">Proprietary nano-coating forms an invisible, breathable barrier. Your jewellery stays brilliant through sweat, humidity, and daily life.</p>
        </div>
        <div class="why-item reveal">
            <div class="why-num">02</div>
            <div class="why-title">Premium Alloys</div>
            <p class="why-text">Sourced from certified metal suppliers. Every piece meets strict quality benchmarks before our artisans begin their craft.</p>
        </div>
        <div class="why-item reveal">
            <div class="why-num">03</div>
            <div class="why-title">Luxury Packaging</div>
            <p class="why-text">Every order arrives in a Lushara signature gift box — because the unboxing is the first chapter of your jewellery's story.</p>
        </div>
        <div class="why-item reveal">
            <div class="why-num">04</div>
            <div class="why-title">Trusted on Amazon</div>
            <p class="why-text">Shop with confidence through Amazon's buyer protections. Backed by thousands of five-star reviews from customers across India.</p>
        </div>
    </div>
</section>

<!-- ── Testimonials ── -->
<section class="testimonials" id="testimonials">
    <div class="testi-header reveal">
        <div class="section-label center-label">Customer Love</div>
        <h2 class="section-title">What Our <em>Customers Say</em></h2>
        <div class="gold-divider"></div>
    </div>

    <div class="testi-grid">
        <?php
        $reviews = [
            [
                'quote' => "\"I've had my Lushara ring for over 8 months and it still looks brand new. Not a single dark spot. Absolutely worth every rupee.\"",
                'name'  => 'Priya Sharma',
                'loc'   => 'Mumbai, Maharashtra',
                'emoji' => '🌸'
            ],
            [
                'quote' => "\"The packaging felt so luxurious — like receiving a gift from a high-end boutique. The chain is delicate yet incredibly sturdy.\"",
                'name'  => 'Aditi Menon',
                'loc'   => 'Bangalore, Karnataka',
                'emoji' => '🌺'
            ],
            [
                'quote' => "\"Finally, affordable jewellery that doesn't turn my skin green. Gifted a set to my sister and she was blown away.\"",
                'name'  => 'Kavya Reddy',
                'loc'   => 'Hyderabad, Telangana',
                'emoji' => '🌹'
            ],
        ];
        foreach ($reviews as $r): ?>
            <div class="testi-card reveal">
                <div class="stars">★★★★★</div>
                <p class="testi-quote"><?= htmlspecialchars($r['quote']) ?></p>
                <div class="testi-author">
                    <div class="testi-avatar"><?= $r['emoji'] ?></div>
                    <div>
                        <div class="testi-name"><?= htmlspecialchars($r['name']) ?></div>
                        <div class="testi-loc"><?= htmlspecialchars($r['loc']) ?></div>
                    </div>
                </div>
            </div>
        <?php endforeach; ?>
    </div>
</section>

<!-- ── Newsletter ── -->
<section class="newsletter">
    <h4>Join the Lushara Circle</h4>
    <p>Be first to know about new arrivals, exclusive offers, and jewellery care tips.</p>
    <form action="<?= BASE_URL ?>newsletter/subscribe" method="POST">
        <?php if (function_exists('csrf_field')) echo csrf_field(); ?>
        <input type="email" name="email" placeholder="Your email address" required>
        <button type="submit" class="btn-primary"><span>Subscribe</span></button>
    </form>
</section>

<!-- ── CTA Banner ── -->
<section class="cta-banner">
    <div class="section-label center-label reveal">Shop Now</div>
    <h2 class="cta-title reveal">Your Story Deserves <em>Lasting Beauty</em></h2>
    <p class="cta-sub reveal">
        Shop the full Lushara collection on Amazon and experience jewellery that shines
        as brilliantly as your most cherished moments.
    </p>
    <div class="cta-actions reveal">
        <a href="https://www.smartbiz.in/Lushara" target="_blank" rel="noopener" class="btn-primary">
            <span>Shop Now on Amazon</span>
        </a>
        <a href="#collections" class="btn-ghost">Browse Collections <span class="arrow">→</span></a>
    </div>
</section>

<?php include_once COMPONENTS_PATH . '/footer.php'; ?>

<?php
$content = ob_get_clean();
include_once LAYOUTS_PATH . '/main.php';
?>