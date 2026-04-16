<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo isset($pageTitle) ? $pageTitle : 'Jewellery Store'; ?></title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <?php if(defined('BASE_URL')): ?>
        <link href="<?php echo BASE_URL; ?>assets/css/style.css" rel="stylesheet">
    <?php else: ?>
        <link href="/assets/css/style.css" rel="stylesheet">
    <?php endif; ?>
    <!-- Page-specific styles (optional) -->
    <?php
    // Print page-specific styles if provided. If not, try a safe fallback to the Lushara v2 stylesheet
    // so pages that don't set $pageStyles still get the theme styles when the file exists.
    if (!empty($pageStyles)) {
        echo $pageStyles;
    } else {
        $lusharaPath = __DIR__ . '/../../assets/css/lushara-v2.css';
        if (file_exists($lusharaPath)) {
            // Use BASE_URL if defined so links work under XAMPP path
            $href = defined('BASE_URL') ? BASE_URL . 'assets/css/lushara-v2.css' : '/assets/css/lushara-v2.css';
            echo '<link rel="stylesheet" href="' . $href . '">';
        }
    }
    ?>
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <!-- Header -->
    <?php if (empty($skipLayoutHeaderFooter)) : ?>
        <?php include_once COMPONENTS_PATH . '/header.php'; ?>
    <?php endif; ?>

    <!-- Main Content -->
    <main class="container-fluid px-0">
        <?php echo $content ?? ''; ?>
    </main>

    <!-- Footer -->
    <?php if (empty($skipLayoutHeaderFooter)) : ?>
        <?php include_once COMPONENTS_PATH . '/footer.php'; ?>
    <?php endif; ?>

    <?php // Add global custom cursor elements for pages using the shared layout (avoid duplicating on pages that render their own cursor)
    if (empty($skipLayoutHeaderFooter)) : ?>
        <div class="cursor-dot" aria-hidden="true"></div>
        <div class="cursor-ring" aria-hidden="true"></div>
    <?php endif; ?>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Page-specific scripts (optional) -->
    <?php echo $pageScripts ?? ''; ?>
    <!-- Custom JS -->
    <?php if(defined('BASE_URL')): ?>
        <script src="<?php echo BASE_URL; ?>assets/js/main.js"></script>
    <?php else: ?>
        <script src="/assets/js/main.js"></script>
    <?php endif; ?>
</body>
</html>
