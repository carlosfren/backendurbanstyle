-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-12-2026 a las 05:18:46
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `urbanstyle_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `boletas`
--

CREATE TABLE `boletas` (
  `id` bigint(20) NOT NULL,
  `direccion_envio` varchar(255) DEFAULT NULL,
  `fecha` datetime(6) DEFAULT NULL,
  `total` float NOT NULL,
  `usuario_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `boletas`
--

INSERT INTO `boletas` (`id`, `direccion_envio`, `fecha`, `total`, `usuario_id`) VALUES
(1, 'mi casa en tel aviv (Tel: +56 9 5453 5935)', '2026-12-03 00:45:36.000000', 25980, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` bigint(20) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `nombre` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `descripcion`, `nombre`) VALUES
(1, 'Polerones oversize y hoodies urbanos', 'Polerones'),
(2, 'Poleras gráficas de algodón pesado', 'Poleras'),
(3, 'Snapbacks y dad hats streetwear', 'Gorras');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_boleta`
--

CREATE TABLE `detalle_boleta` (
  `id` bigint(20) NOT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `precio_unitario` float NOT NULL,
  `subtotal` float NOT NULL,
  `boleta_id` bigint(20) NOT NULL,
  `producto_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_boleta`
--

INSERT INTO `detalle_boleta` (`id`, `cantidad`, `precio_unitario`, `subtotal`, `boleta_id`, `producto_id`) VALUES
(1, 2, 12990, 25980, 1, 6);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` bigint(20) NOT NULL,
  `alt_imagen` varchar(255) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `nombre` varchar(255) NOT NULL,
  `precio` float NOT NULL,
  `stock` int(11) DEFAULT NULL,
  `url_imagen` varchar(255) DEFAULT NULL,
  `categoria_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `alt_imagen`, `descripcion`, `nombre`, `precio`, `stock`, `url_imagen`, `categoria_id`) VALUES
(1, 'Hoodie Oversize Shadow', 'Polerón algodón franela 400g negro lavado', 'Hoodie Oversize Shadow', 34990, 15, '/img/hoodie-shadow.jpg', 1),
(2, 'Polerón Crewneck Urban', 'Polerón cuello redondo gris melange', 'Polerón Crewneck Urban', 29990, 20, '/img/crewneck-urban.jpg', 1),
(3, 'Polera Boxy Graffiti', 'Polera corte boxy estampado trasero', 'Polera Boxy Graffiti', 18990, 25, '/img/polera-graffiti.jpg', 2),
(4, 'Polera Heavyweight Básica', 'Polera 100% algodón orgánico blanco hueso', 'Polera Heavyweight Básica', 15990, 30, '/img/polera-basica.jpg', 2),
(5, 'Gorra Snapback Street', 'Gorra visera plana bordado 3D', 'Gorra Snapback Street', 14990, 18, '/img/gorra-street.jpg', 3),
(6, 'Dad Hat Vintage Wash', 'Gorra curva efecto gastado', 'Dad Hat Vintage Wash', 12990, 20, '/img/dadhat-vintage.jpg', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` bigint(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('ADMIN','CLIENTE','VENDEDOR') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `email`, `nombre`, `password`, `rol`) VALUES
(1, 'admin@urbanstyle.cl', 'Administrador UrbanStyle', '$2a$10$rMC.FMSy8eelvC6Vl4ReieqWo3IC6QpHqbF5qPxalcMPqKgpeB5bq', 'ADMIN'),
(2, 'vendedor@urbanstyle.cl', 'Vendedor UrbanStyle', '$2a$10$PxY/a.b0EWrw7ozv1u2vfuuiadtOyJ4KPe6OoVTwjlEq/QRdUNC2m', 'VENDEDOR'),
(3, 'cliente@urbanstyle.cl', 'Cliente Demo', '$2a$10$He6MEVYKYWhPNul2IJMbO.2v2hJJqGuVmQyTSNqo4ayY8LFEpKdji', 'CLIENTE'),
(4, 'zack@urbanstyle.cl', 'ZACK', '$2a$10$LsPZ35lCOs0UkqXA0LHtlOaHyqNsG/s3AP8F.I6QSLW1n2.Y8inxW', 'CLIENTE');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `boletas`
--
ALTER TABLE `boletas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKsmgrkynp0wq7fqnbqbwgfsony` (`usuario_id`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKqcog8b7hps1hioi9onqwjdt6y` (`nombre`);

--
-- Indices de la tabla `detalle_boleta`
--
ALTER TABLE `detalle_boleta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKbqnyeybf0ll0otva5x0nmhnqb` (`boleta_id`),
  ADD KEY `FK8k5w29tceuw1ast5x498f32cf` (`producto_id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK2fwq10nwymfv7fumctxt9vpgb` (`categoria_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKkfsp0s1tflm1cwlj8idhqsad0` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `boletas`
--
ALTER TABLE `boletas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `detalle_boleta`
--
ALTER TABLE `detalle_boleta`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `boletas`
--
ALTER TABLE `boletas`
  ADD CONSTRAINT `FKsmgrkynp0wq7fqnbqbwgfsony` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `detalle_boleta`
--
ALTER TABLE `detalle_boleta`
  ADD CONSTRAINT `FK8k5w29tceuw1ast5x498f32cf` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `FKbqnyeybf0ll0otva5x0nmhnqb` FOREIGN KEY (`boleta_id`) REFERENCES `boletas` (`id`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `FK2fwq10nwymfv7fumctxt9vpgb` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
