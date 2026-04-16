<?php
// Set error reporting for development
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Define base path
define('BASE_PATH', __DIR__);

// Start the session
session_start();

// Redirect to home page
require_once __DIR__ . '/Views/pages/home.php';
