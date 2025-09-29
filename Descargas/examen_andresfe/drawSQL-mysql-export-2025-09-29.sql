CREATE TABLE `libros`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `tamaños` BIGINT NOT NULL,
    `precios` BIGINT NOT NULL,
    `nombre` BIGINT NOT NULL,
    `cantidad` BIGINT NOT NULL,
    `autor` BIGINT NOT NULL
);
CREATE TABLE `transsacciones`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `fecha` BIGINT NOT NULL,
    `numero` BIGINT NOT NULL,
    `nombre` BIGINT NOT NULL,
    `comentario` BIGINT NOT NULL
);
CREATE TABLE `autores`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre-del cliente` BIGINT NOT NULL,
    `id_autor` BIGINT NOT NULL,
    `nacimiento` BIGINT NOT NULL,
    `nacionalidad` BIGINT NOT NULL,
    `new_column` BIGINT NOT NULL
);
CREATE TABLE `pedidos`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `direccion` BIGINT NOT NULL,
    `valor_total` BIGINT NOT NULL,
    `estado` BIGINT NOT NULL,
    `fecha` BIGINT NOT NULL,
    `New column` BIGINT NOT NULL
);
CREATE TABLE `clientes`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `id_clientes` BIGINT NOT NULL,
    `ubicacion` BIGINT NOT NULL,
    `identidad` BIGINT NOT NULL,
    `teléfono` BIGINT NOT NULL,
    `correo_electrónico` BIGINT NOT NULL
);
CREATE TABLE `metodos_pagos`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` BIGINT NOT NULL
);
CREATE TABLE `detalle-pedido`(
    `id_pedido` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `id_libros` BIGINT NOT NULL,
    `cantidad` BIGINT NOT NULL,
    `precio_unitario` BIGINT NOT NULL
);
ALTER TABLE
    `metodos_pagos` ADD CONSTRAINT `metodos_pagos_nombre_foreign` FOREIGN KEY(`nombre`) REFERENCES `transsacciones`(`comentario`);
ALTER TABLE
    `pedidos` ADD CONSTRAINT `pedidos_estado_foreign` FOREIGN KEY(`estado`) REFERENCES `transsacciones`(`id`);
ALTER TABLE
    `pedidos` ADD CONSTRAINT `pedidos_direccion_foreign` FOREIGN KEY(`direccion`) REFERENCES `detalle-pedido`(`id_pedido`);
ALTER TABLE
    `autores` ADD CONSTRAINT `autores_id_autor_foreign` FOREIGN KEY(`id_autor`) REFERENCES `libros`(`id`);
ALTER TABLE
    `libros` ADD CONSTRAINT `libros_tamaños_foreign` FOREIGN KEY(`tamaños`) REFERENCES `clientes`(`id`);
ALTER TABLE
    `pedidos` ADD CONSTRAINT `pedidos_id_foreign` FOREIGN KEY(`id`) REFERENCES `clientes`(`id`);