-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 02-10-2025 a las 15:18:30
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `aeropuerto`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `peritaje`
--

CREATE TABLE `peritaje` (
  `id` int(11) NOT NULL,
  `placa` varchar(20) DEFAULT NULL,
  `fotos` varchar(255) DEFAULT NULL,
  `fecha_peritaje` datetime DEFAULT NULL,
  `numero_reserva` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `peritaje`
--

INSERT INTO `peritaje` (`id`, `placa`, `fotos`, `fecha_peritaje`, `numero_reserva`) VALUES
(61, NULL, 'iBRIDGE.jpg', '2025-05-10 15:22:20', 'B5B967'),
(62, NULL, 'cropped-image.png', '2025-05-14 11:55:54', 'B5B967');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `contraseña` varchar(255) NOT NULL,
  `rol` enum('administrativo','transportador') NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `correo`, `contraseña`, `rol`, `fecha_creacion`) VALUES
(44, 'carlos maestre', 'carlosm@empresa.com', 'scrypt:32768:8:1$2Yy1fjr1WbKIOD1L$91d68c4f58f820a2c744005d0f83d80abf6765ae8a24c9c25a0443e3bb8c5c44199075a6cc18bb5cf96d540f6c34dc3473d591482c4702ba8932330db667900c', 'administrativo', '2025-02-10 00:43:38'),
(45, 'Gabriel Sanchez', 'Gabriel@empresa.com', 'scrypt:32768:8:1$wHfb0zy0VJo10qla$2bb6ed32251ff50b6d9e6bd11155bc0ad1201914d39ff2393b6b2f7f8f7a5a13699c94265b0807c6dd5e61d328db647c992148f3a4248c0dd9a7866f8639421a', 'transportador', '2025-02-10 00:50:12'),
(46, 'gabriel', 'gabo@empresa.com', 'scrypt:32768:8:1$ZiWaorIeC2uDgT10$14b8e1944ca903397435350850d5bcfee0c659c5773d98f2a5908516e6fde6677c2ac60be513a3a13ef7316fb348d2258cf36b78413d81dee09581de1260ea7b', 'transportador', '2025-02-11 21:48:05'),
(47, 'jose', 'jose@empresa.com', 'scrypt:32768:8:1$AoBOrze8Hrr3RUvs$cd1311c1cb778824f2b5642ccc3e4c58964db968d664d167982a8464e5497d0ce7f6023a803b72bd85d1ea1ee4efd90761467866bac24ebf4141050cd9b1c59d', 'transportador', '2025-05-10 19:44:37');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `id` int(11) NOT NULL,
  `modelo` varchar(255) NOT NULL,
  `placa` varchar(50) NOT NULL,
  `ubicacion` varchar(255) DEFAULT 'Desconocida',
  `estado` enum('Recogida','Entrega','En entrega','En recogida','Recogido','Entregado') NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `fecha_recogida` date NOT NULL,
  `hora_recogida` time DEFAULT NULL,
  `fecha_entrega` date DEFAULT NULL,
  `hora_entrega` time DEFAULT NULL,
  `cliente_nombre` varchar(255) NOT NULL,
  `cliente_telefono` varchar(15) NOT NULL,
  `cliente_correo` varchar(255) DEFAULT 'N/A',
  `descripcion` text DEFAULT NULL,
  `usuario_entrega` int(11) DEFAULT NULL,
  `usuario_recogida` int(11) DEFAULT NULL,
  `comentarios` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT 0.00,
  `numero_vuelo` varchar(20) DEFAULT NULL,
  `numero_reserva` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculos`
--

INSERT INTO `vehiculos` (`id`, `modelo`, `placa`, `ubicacion`, `estado`, `usuario_id`, `fecha_recogida`, `hora_recogida`, `fecha_entrega`, `hora_entrega`, `cliente_nombre`, `cliente_telefono`, `cliente_correo`, `descripcion`, `usuario_entrega`, `usuario_recogida`, `comentarios`, `precio`, `numero_vuelo`, `numero_reserva`) VALUES
(338, 'Lexus', '2705FFR', 'Desconocida', 'Entregado', NULL, '2025-02-18', '05:30:00', '2025-02-25', '21:15:00', 'Lucio Gernaert Willmar Fabre', '+34 636177305', 'N/A', NULL, NULL, NULL, NULL, 25.00, NULL, 'H9MF257'),
(339, 'Dacia sandero', '7178MDW', 'Desconocida', 'Entregado', NULL, '2025-02-18', '17:00:00', '2025-02-27', '12:15:00', 'Jose garcia vilches', '+34 638726587', 'N/A', NULL, NULL, NULL, NULL, 25.00, NULL, 'B2XF9NH'),
(340, 'TOYOTA PRIUS', '3362DTG', 'Desconocida', 'Entregado', NULL, '2025-02-18', '05:00:00', '2025-02-21', '21:00:00', 'Maite Ricis Borrego', '+34 685552590', 'N/A', NULL, NULL, NULL, NULL, 20.00, NULL, 'B5GH75FB'),
(341, 'bmw X3', 'FG769GM', 'Desconocida', 'Entregado', NULL, '2025-02-18', '08:00:00', '2025-02-28', '09:30:00', 'NICOLAS VIDAL', '+33 0609831833', 'N/A', NULL, NULL, NULL, NULL, 27.50, NULL, '5GD738B'),
(342, 'VOLKSWAGEN T CROSS', 'FX233FF', 'Desconocida', 'Entregado', NULL, '2025-02-18', '07:00:00', '2025-03-01', '10:00:00', 'Le Bna ADLANI', '+33 631748374', 'N/A', NULL, NULL, NULL, NULL, 31.00, NULL, 'HFHFGBB'),
(343, 'Mercedes GLC COUPE', '1738LKV', 'Desconocida', 'Entregado', NULL, '2025-02-18', '05:45:00', '2025-02-26', '11:45:00', 'Montserrat Guindo Soldevila', '+34 600604488', 'N/A', NULL, NULL, NULL, NULL, 28.50, NULL, 'FXB4B2D'),
(344, 'Renault Twingo 2', 'AG750CT', 'Desconocida', 'Entregado', NULL, '2025-02-18', '08:00:00', '2025-03-10', '16:45:00', 'aurelien benefice', '+33 613068374', 'N/A', NULL, NULL, NULL, NULL, 52.50, NULL, 'LH3F26D'),
(345, 'LEXUS NX 300', '7109JTL', 'Desconocida', 'Entregado', NULL, '2025-02-18', '05:30:00', '2025-02-20', '00:45:00', 'Aitor fernandez', '+34 666453423', 'N/A', NULL, NULL, NULL, NULL, 18.50, NULL, 'B2LD827G'),
(346, 'RENAULT KANGOO', '0885GVH', 'Desconocida', 'Entregado', NULL, '2025-02-18', '14:30:00', '2025-02-22', '19:45:00', 'CRISTOPHER SANCHEZ PEPE', '+34 656852850', 'N/A', NULL, NULL, NULL, NULL, 25.50, NULL, 'LD3F45B'),
(347, 'Renault ', 'DW606VR', 'Desconocida', 'Entregado', NULL, '2025-02-18', '05:30:00', '2025-02-22', '00:00:00', 'Lionel Diaz', '+33 638893786', 'N/A', NULL, NULL, NULL, NULL, 22.00, NULL, '4HB2LB32B'),
(348, 'RENAULT CLIO 3', 'CG404WK', 'Desconocida', 'Entregado', NULL, '2025-02-18', '17:00:00', '2025-03-01', '15:00:00', 'Carine MIQUEL-CHABERT', '+33 679612427', 'N/A', NULL, NULL, NULL, NULL, 36.50, NULL, '5MD5R5B'),
(349, 'Citroen DS3', 'DX071RM', 'Desconocida', 'Entregado', NULL, '2025-02-18', '16:15:00', '2025-02-22', '01:15:00', 'Lenoir Jeremy', '+33 663314945', 'N/A', NULL, NULL, NULL, NULL, 22.50, NULL, '3916HF'),
(350, 'VOLKSWAGEN T-ROC', 'FY703YD', 'Desconocida', 'Entregado', NULL, '2025-02-18', '05:00:00', '2025-02-24', '01:30:00', 'santuré jean-luc', '+33 643638334', 'N/A', NULL, NULL, NULL, NULL, 24.00, NULL, '68H64HB'),
(351, 'Cupra Formentor', 'GN760ZF', 'Desconocida', 'Entregado', NULL, '2025-02-18', '11:00:00', '2025-02-21', '20:00:00', 'Arnaud CHEVRIER', '+33 689136018', 'N/A', NULL, NULL, NULL, NULL, 20.50, NULL, 'DRFB4L'),
(352, 'Peugeot 5008', 'FW446NX', 'Desconocida', 'Entregado', NULL, '2025-02-18', '06:00:00', '2025-03-13', '14:00:00', 'Fethi CH4', '+33 634434961', 'N/A', NULL, NULL, NULL, NULL, 57.00, NULL, '3F3F8MG'),
(353, 'Renault grand scenic', 'EL706LR', 'Desconocida', 'Entregado', NULL, '2025-02-18', '07:00:00', '2025-02-28', '12:00:00', 'sabine dauga', '+33 663609120', 'N/A', NULL, NULL, NULL, NULL, 33.00, NULL, '42976H'),
(354, 'BMW X3', 'FG769GM', 'Desconocida', 'Entregado', NULL, '2025-02-18', '08:00:00', '2025-02-28', '09:30:00', 'NICOLAS VIDAL', '+33 609831833', 'N/A', NULL, NULL, NULL, NULL, 33.00, NULL, '214GB6'),
(355, 'Hyundai i20', '2510JXY', 'Desconocida', 'Entregado', NULL, '2025-02-18', '05:30:00', '2025-02-22', '00:15:00', 'Mariona Tura Marmer', '+34 611770205', 'N/A', NULL, NULL, NULL, NULL, 24.00, NULL, 'BF6FDBX'),
(356, 'Fiat 500x', 'FG030VV', 'Desconocida', 'Entregado', NULL, '2025-02-18', '09:00:00', '2025-03-02', '17:00:00', 'Stephanie Drevet Bertrand', '+33 679644048', 'N/A', NULL, NULL, NULL, NULL, 48.00, NULL, 'H714DHB'),
(357, 'OPEL CROSSLAND', 'GG143WM', 't3', 'Entregado', NULL, '2025-02-18', '09:15:00', '2025-05-14', '01:15:00', 'Dorothée DOURIEZ', '+33 628322373', 'N/A', 'None', 46, NULL, 'fsdfsd', 39.00, 'None', 'B5B967');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `peritaje`
--
ALTER TABLE `peritaje`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_numero_reserva` (`numero_reserva`),
  ADD KEY `fk_usuario` (`usuario_id`),
  ADD KEY `fk_usuario_entrega` (`usuario_entrega`),
  ADD KEY `fk_usuario_recogida` (`usuario_recogida`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `peritaje`
--
ALTER TABLE `peritaje`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=358;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD CONSTRAINT `fk_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `fk_usuario_entrega` FOREIGN KEY (`usuario_entrega`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_usuario_recogida` FOREIGN KEY (`usuario_recogida`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
