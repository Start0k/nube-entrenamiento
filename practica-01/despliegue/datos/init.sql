USE inventario;
CREATE TABLE productos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  stock INT NOT NULL

);

INSERT INTO productos (nombre, precio, stock)
VALUES
('Teclado', 15000, 10),
('Mouse', 8000, 20),
('Monitos', 120000, 5);
