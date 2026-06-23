<?php

define('DB_HOST', 'localhost');
define('DB_NAME', 'travel_db');
define('DB_USER', 'root');
define('DB_PASS', 'Rashini@1.');

$conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);

if ($conn->connect_error) {
    die("Connection Failed: " . $conn->connect_error);
}

?>