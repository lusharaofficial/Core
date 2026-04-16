<?php
// Database configuration
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'jewelry_store');

// Site configuration
// Using XAMPP Apache document root path for local preview
// Use a path-relative BASE_URL to avoid accidental duplicated segments like /jewelry/jewelry
define('SITE_URL', 'http://localhost/jewelry');
define('BASE_URL', '/jewelry/');
define('SITE_NAME', 'Jewelry Store');

// Filesystem path for external/shared images (e.g. D:\\Lushara\)
define('BASE_URL_IMAGE', 'D:\\Lushara\\');

// Path configuration
define('ROOT_PATH', __DIR__);
define('VIEWS_PATH', ROOT_PATH . '/Views');
define('COMPONENTS_PATH', VIEWS_PATH . '/components');
define('LAYOUTS_PATH', VIEWS_PATH . '/layouts');
