CREATE TABLE clientes (
id SERIAL PRIMARY KEY,
nombre VARCHAR (100) NOT NULL,
correo VARCHAR (100) UNIQUE NOT NULL


);

CREATE TABLE pedidos (
id SERIAL PRIMARY KEY,
cliente_id INT NOT NULL,
total INT NOT NULL CHECK (total > 0),
FOREIGN KEY (cliente_id) REFERENCES clientes(id)

);


INSERT INTO clientes (nombre, correo)
VALUES
('Pedro', 'pedro@test.com'),
('Maria', 'maria@test.com'),
('Carlos', 'carlos@test.com');

INSERT INTO pedidos (cliente_id, total)
VALUES
(1, 25000),
(2, 35000),
(1, 15000);
