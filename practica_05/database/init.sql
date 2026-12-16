CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    precio INT
);

INSERT INTO productos (nombre, precio)
VALUES ('Teclado', 15000),
       ('Mouse', 10000);
