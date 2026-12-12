<?php

try {
    require "conexion.php";
    $conexion->query("SELECT 1");
    echo "OK";
} catch (Throwable $e) {
    http_response_code(503);
    echo "ERROR";
}
