-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-05-2026 a las 05:49:50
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
-- Base de datos: `db_dontono`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `imagen2` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `categoria`, `stock`, `imagen`, `imagen2`) VALUES
(1, 'Martillo', 'Martillo de acero resistente', 4.00, 'Herramientas', 20, 'hammer.png', NULL),
(2, 'Tornillo', 'Tornillo para madera', 0.25, 'Construcción', 200, 'screw.png', NULL),
(3, 'Llave Spanner', 'Llave ajustable', 15.00, 'Herramientas', 15, 'spanner.png', NULL),
(4, 'Woodburning Pen', 'Herramienta para grabado en madera', 25.00, 'Herramientas', 10, 'woodburning pen.png', NULL),
(5, 'Llave Wrench', 'Llave inglesa resistente', 18.00, 'Herramientas', 12, 'wrench.png', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sucursal`
--

CREATE TABLE `sucursal` (
  `sucursalID` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `lugar` varchar(255) DEFAULT NULL,
  `ubicacion` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `imagen2` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sucursal`
--

INSERT INTO `sucursal` (`sucursalID`, `nombre`, `lugar`, `ubicacion`, `descripcion`, `imagen`, `imagen2`) VALUES
(1, 'sucursal1', 'Santa Ana', '', 'Ferreteria tu mejor aliado', 'martillo.jpg', NULL),
(2, 'sucursal2', 'Sonsonate', '', 'Aqui podras encontrar todo lo que necesites', 'tornillo.jpg', NULL),
(3, 'sucursal3', 'Cabañas', '', 'Tenemos todo lo que deseas', 'llave_spanner.jpg', NULL),
(4, 'sucursal4', 'Izalco', '', 'Servicios 24/7', 'woodburning_pen.jpg', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `usuarioID` int(11) NOT NULL,
  `nombre` varchar(2) NOT NULL,
  `correo` varchar(25) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','usuario') DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`usuarioID`, `nombre`, `correo`, `password`, `rol`) VALUES
(2, 'Ya', 'yanderi08@gmail.com', '$2y$10$WGztBU58KzZ9uEtXbIs4oO2aRWL.knebp65IKKD2lNdPTet87wnPm', 'usuario'),
(3, 'Ch', 'chris8@gmail.com', '$2y$10$/fNUAIGM3rbnnLyzy1QpXudps.CXGMSFqVTZUHUqxyeDQi2oexZke', 'usuario'),
(4, 'ke', 'kev@mail.com', '$2y$10$XeyNVgV7t5AR.sy88Z9gCueBeNW3ByPZOhpgSqoVLDyRGs70ccgRq', 'usuario'),
(5, 'ya', 'yande.com@gmail', '$2y$10$3Ifo28b7LX6ojeU9vOJDv.6jvcL3sD/4vK0Idt19rlefCCBZqfRte', 'usuario'),
(6, 'Ya', 'yandy@gmail.com', '$2y$10$Uu7SooUjCFNsonN7rLamrOR.AMmmu6uUS4i0WBF7Hy/BbzgxZelnS', 'usuario'),
(7, 'ya', 'yandi10@gmail.com', '$2y$10$SHYKC0zueyILjIAk9a4wiO2pwDf4.htLLCX0zxQv/okLfXrKOzEY.', 'usuario'),
(8, 'be', 'beltran31@gmail.com', '$2y$10$ni0l4sY.JwLfZ5d3SBK.GuN8zMLY2WAnl3ioY7VOV20zA/k9CLQHm', 'usuario'),
(9, 'ad', 'admin@gmail.com', '$2y$10$ni0l4sY.JwLfZ5d3SBK.GuN8zMLY2WAnl3ioY7VOV20zA/k9CLQHm', 'admin'),
(10, 'ro', 'rose55@gmail.com', '$2y$10$qQ3w1peQLkio6OnRQR6g9eOLHnDmAm4YAPtBJj7Frz2xUhT2VaZF6', 'usuario');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sucursal`
--
ALTER TABLE `sucursal`
  ADD PRIMARY KEY (`sucursalID`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`usuarioID`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `sucursal`
--
ALTER TABLE `sucursal`
  MODIFY `sucursalID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `usuarioID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
