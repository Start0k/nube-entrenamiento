USE empresa;

CREATE TABLE empleados (
id INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
cargo VARCHAR(100) NOT NULL,
sueldo INT NOT NULL
);

INSERT INTO empleados (nombre, cargo, sueldo)

VALUES
('Pedro', 'Administrador', 950000),
('Maria', 'Vendedora', 650000),
('Carlos', 'Soporte', 750000);
