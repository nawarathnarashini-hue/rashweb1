<?php
/**
 * Session + role guard helpers
 * Include this AFTER db.php in any PHP page that needs login checks.
 */
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

function isLoggedIn() {
    return isset($_SESSION['user_id']);
}

function currentUser() {
    if (!isLoggedIn()) return null;
    return [
        'id'    => $_SESSION['user_id'],
        'name'  => $_SESSION['user_name'],
        'email' => $_SESSION['user_email'],
        'role'  => $_SESSION['user_role'],
    ];
}

/** Redirect to login.html if not logged in at all */
function requireLogin() {
    if (!isLoggedIn()) {
        header('Location: ../login.html');
        exit;
    }
}

/** Redirect away if logged-in user's role isn't in the allowed list */
function requireRole($roles) {
    requireLogin();
    if (!in_array($_SESSION['user_role'], (array) $roles)) {
        header('Location: ../index.html');
        exit;
    }
}

function escape($str) {
    return htmlspecialchars($str ?? '', ENT_QUOTES, 'UTF-8');
}