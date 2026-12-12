<?php

header("Content-Type: application/json");

try {
    require "conexion.php";

    $consulta = $conexion->query(
        "SELECT * FROM empleados ORDER BY id"
    );

    echo json_encode(
        $consulta->fetchAll(PDO::FETCH_ASSOC)
    );

} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode(["error" => "Error de BD"]);
}
