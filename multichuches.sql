CREATE DATABASE tiendecitaMultichuches;
USE tiendecitaMultichuches;

CREATE TABLE ARTICULO (
    id_articulo INT PRIMARY KEY AUTO_INCREMENT,
    descripcion VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    cantidad INT NOT NULL
);

CREATE TABLE TICKET (
    id_ticket INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL
);

CREATE TABLE INCLUYE (
    id_ticket INT,
    id_articulo INT,
    cantidad INT NOT NULL,
    PRIMARY KEY (id_ticket, id_articulo),
    FOREIGN KEY (id_ticket) REFERENCES TICKET(id_ticket) ON DELETE CASCADE,
    FOREIGN KEY (id_articulo) REFERENCES ARTICULO(id_articulo) ON DELETE CASCADE
);

SHOW CREATE TABLE articulo;
