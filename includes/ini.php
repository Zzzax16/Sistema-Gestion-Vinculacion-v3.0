<?php
session_start();

$maxRequests = 100;
$timeWindow = 900;

if (!isset($_SESSION['requests'])) {
    $_SESSION['requests'] = [];
}

$now = time();
$_SESSION['requests'] = array_filter($_SESSION['requests'], function($timestamp) use ($now, $timeWindow) {
    return ($now - $timestamp) < $timeWindow;
});

if (count($_SESSION['requests']) >= $maxRequests) {
    http_response_code(429);
    die(json_encode(["error" => "Demasiadas peticiones, intenta más tarde."]));
}

$_SESSION['requests'][] = $now;
