-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 19-11-2025 a las 14:06:00
-- Versión del servidor: 9.1.0
-- Versión de PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sakura_bites`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito`
--

DROP TABLE IF EXISTS `carrito`;
CREATE TABLE IF NOT EXISTS `carrito` (
  `id_carrito` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int DEFAULT '1',
  `fecha_agregado` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_carrito`),
  KEY `id_producto` (`id_producto`),
  KEY `idx_carrito_usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `carrito`
--

INSERT INTO `carrito` (`id_carrito`, `id_usuario`, `id_producto`, `cantidad`, `fecha_agregado`) VALUES
(24, 3, 8, 1, '2025-07-18 06:13:17'),
(28, 6, 1, 1, '2025-07-18 22:09:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

DROP TABLE IF EXISTS `categorias`;
CREATE TABLE IF NOT EXISTS `categorias` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `activa` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre`, `descripcion`, `activa`) VALUES
(1, 'entrada', 'Aperitivos y entradas', 1),
(2, 'plato_principal', 'Platos principales', 1),
(3, 'postre', 'Postres tradicionales', 1),
(4, 'bebida', 'Bebidas y refrescos', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

DROP TABLE IF EXISTS `clientes`;
CREATE TABLE IF NOT EXISTS `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int DEFAULT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `direccion` text COLLATE utf8mb4_general_ci,
  `fecha_nacimiento` date DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `id_usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `id_usuario`, `nombre`, `telefono`, `direccion`, `fecha_nacimiento`) VALUES
(1, 2, 'Danna Dawkins', '64516323', NULL, NULL),
(2, 3, 'Abigail Koo', '6789-0987', NULL, NULL),
(3, NULL, 'Danna Dawkins', '6678-0912', NULL, NULL),
(4, NULL, 'Linette Bonilla', '6645-0231', NULL, NULL),
(5, 5, 'Steven Ampie', '66666666', NULL, NULL),
(6, 6, 'Hillary Bradley', '66778899', NULL, NULL),
(7, NULL, 'Saralyn Caceres', '64879087', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedidos`
--

DROP TABLE IF EXISTS `detalle_pedidos`;
CREATE TABLE IF NOT EXISTS `detalle_pedidos` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `notas_producto` text COLLATE utf8mb4_general_ci,
  PRIMARY KEY (`id_detalle`),
  KEY `id_producto` (`id_producto`),
  KEY `idx_detalle_pedido` (`id_pedido`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_pedidos`
--

INSERT INTO `detalle_pedidos` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`, `notas_producto`) VALUES
(1, 1, 2, 1, 4.99, 4.99, NULL),
(2, 1, 5, 1, 11.99, 11.99, NULL),
(3, 2, 6, 1, 6.99, 6.99, NULL),
(4, 2, 9, 1, 4.99, 4.99, NULL),
(5, 3, 4, 1, 10.99, 10.99, NULL),
(6, 3, 3, 1, 12.99, 12.99, NULL),
(7, 3, 8, 1, 3.99, 3.99, NULL),
(8, 4, 1, 1, 5.99, 5.99, NULL),
(9, 4, 10, 1, 1.99, 1.99, NULL),
(10, 5, 3, 1, 12.99, 12.99, NULL),
(11, 6, 6, 1, 6.99, 6.99, NULL),
(12, 7, 3, 1, 12.99, 12.99, NULL),
(13, 7, 6, 1, 6.99, 6.99, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

DROP TABLE IF EXISTS `empleados`;
CREATE TABLE IF NOT EXISTS `empleados` (
  `id_empleado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `cargo` enum('cocinero','cajero','entregas','admin') COLLATE utf8mb4_general_ci NOT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_contratacion` date DEFAULT NULL,
  `horas_semanales` int DEFAULT '40',
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id_empleado`, `nombre`, `cargo`, `telefono`, `email`, `fecha_contratacion`, `horas_semanales`, `activo`) VALUES
(1, 'Juan Pérez', 'cocinero', '6123-4567', 'juan@sakurabites.com', '2024-01-15', 40, 1),
(2, 'María González', 'cajero', '6987-6543', 'maria@sakurabites.com', '2024-01-15', 40, 1),
(3, 'Pedro López', 'cocinero', '6555-1234', 'pedro@sakurabites.com', '2024-02-01', 40, 1),
(4, 'Ana Martínez', 'cajero', '6777-9999', 'ana@sakurabites.com', '2024-02-01', 40, 1),
(5, 'Imanol Rodriguez', 'entregas', '6789-0934', 'imanol@sakura.com', '2025-07-17', 40, 1),
(6, 'Emiola Fagbemi', 'cocinero', '6890-8956', 'emiola@sakura.com', '2025-07-17', 40, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarios`
--

DROP TABLE IF EXISTS `horarios`;
CREATE TABLE IF NOT EXISTS `horarios` (
  `id_horario` int NOT NULL AUTO_INCREMENT,
  `id_empleado` int NOT NULL,
  `dia_semana` enum('lunes','martes','miercoles','jueves','viernes','sabado','domingo') COLLATE utf8mb4_general_ci NOT NULL,
  `hora_entrada` time NOT NULL,
  `hora_salida` time NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_horario`),
  KEY `idx_horarios_empleado` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `horarios`
--

INSERT INTO `horarios` (`id_horario`, `id_empleado`, `dia_semana`, `hora_entrada`, `hora_salida`, `fecha_inicio`, `fecha_fin`, `activo`) VALUES
(1, 1, 'lunes', '11:00:00', '19:00:00', '2024-01-15', NULL, 1),
(2, 1, 'martes', '11:00:00', '19:00:00', '2024-01-15', NULL, 1),
(3, 1, 'miercoles', '11:00:00', '19:00:00', '2024-01-15', NULL, 1),
(4, 1, 'jueves', '11:00:00', '19:00:00', '2024-01-15', NULL, 1),
(5, 1, 'viernes', '11:00:00', '21:00:00', '2024-01-15', NULL, 1),
(6, 2, 'lunes', '11:00:00', '19:00:00', '2024-01-15', NULL, 1),
(7, 2, 'martes', '11:00:00', '19:00:00', '2024-01-15', NULL, 1),
(8, 2, 'miercoles', '11:00:00', '19:00:00', '2024-01-15', NULL, 1),
(9, 2, 'jueves', '11:00:00', '19:00:00', '2024-01-15', NULL, 1),
(10, 2, 'viernes', '11:00:00', '21:00:00', '2024-01-15', NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajes_contacto`
--

DROP TABLE IF EXISTS `mensajes_contacto`;
CREATE TABLE IF NOT EXISTS `mensajes_contacto` (
  `id_mensaje` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int DEFAULT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `asunto` enum('consulta','pedido','sugerencia','reclamo','eventos') COLLATE utf8mb4_general_ci NOT NULL,
  `mensaje` text COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_envio` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `estado` enum('nuevo','leido','respondido') COLLATE utf8mb4_general_ci DEFAULT 'nuevo',
  `respuesta` text COLLATE utf8mb4_general_ci,
  `fecha_respuesta` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_mensaje`),
  KEY `id_cliente` (`id_cliente`),
  KEY `idx_mensajes_estado` (`estado`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mensajes_contacto`
--

INSERT INTO `mensajes_contacto` (`id_mensaje`, `id_cliente`, `nombre`, `email`, `telefono`, `asunto`, `mensaje`, `fecha_envio`, `estado`, `respuesta`, `fecha_respuesta`) VALUES
(1, 1, 'Danna Dawkins', 'danna.dawkins@utp.ac.pa', '64516323', 'consulta', 'hola, venderÃ¡n domplins?', '2025-07-16 21:21:39', 'nuevo', NULL, NULL),
(2, 2, 'Abigail Koo', 'abigail.koo@sakura.com', '6685-4068', 'reclamo', 'no me gusto el bulgogi', '2025-07-18 03:17:23', 'nuevo', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimientos_inventario`
--

DROP TABLE IF EXISTS `movimientos_inventario`;
CREATE TABLE IF NOT EXISTS `movimientos_inventario` (
  `id_movimiento` int NOT NULL AUTO_INCREMENT,
  `id_producto` int NOT NULL,
  `tipo_movimiento` enum('entrada','salida','ajuste') COLLATE utf8mb4_general_ci NOT NULL,
  `cantidad` int NOT NULL,
  `stock_anterior` int NOT NULL,
  `stock_nuevo` int NOT NULL,
  `motivo` text COLLATE utf8mb4_general_ci,
  `fecha` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_empleado` int DEFAULT NULL,
  PRIMARY KEY (`id_movimiento`),
  KEY `id_producto` (`id_producto`),
  KEY `id_empleado` (`id_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `noticias`
--

DROP TABLE IF EXISTS `noticias`;
CREATE TABLE IF NOT EXISTS `noticias` (
  `id_noticia` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `contenido` text COLLATE utf8mb4_general_ci NOT NULL,
  `enlace` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tipo` enum('articulo','video','promocion') COLLATE utf8mb4_general_ci DEFAULT 'articulo',
  `activa` tinyint(1) DEFAULT '1',
  `fecha_publicacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `orden` int DEFAULT '0',
  PRIMARY KEY (`id_noticia`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `noticias`
--

INSERT INTO `noticias` (`id_noticia`, `titulo`, `contenido`, `enlace`, `tipo`, `activa`, `fecha_publicacion`, `orden`) VALUES
(1, 'Cultura japonesa en auge', 'Descubre cómo la gastronomía japonesa ha conquistado el mundo', 'https://es.wikipedia.org/wiki/Gastronom%C3%ADa_de_Jap%C3%B3n', 'articulo', 1, '2025-07-16 19:14:09', 1),
(2, 'Street food: Tendencia mundial', 'Los food trucks están revolucionando la forma de disfrutar comida', 'https://es.wikipedia.org/wiki/Comida_callejera', 'articulo', 1, '2025-07-16 19:14:09', 2),
(3, '¿Qué es un Dango?', 'Aprende sobre este tradicional dulce japonés', 'https://www.youtube.com/watch?v=jGxgNvksb4Y', 'video', 1, '2025-07-16 19:14:09', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
CREATE TABLE IF NOT EXISTS `pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `cliente_id` int DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total` decimal(10,2) NOT NULL,
  `estado` enum('pendiente','en_preparacion','completado','cancelado') COLLATE utf8mb4_general_ci DEFAULT 'pendiente',
  `metodo_pago` enum('efectivo','tarjeta','transferencia') COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_pedido` enum('local','llevar','delivery') COLLATE utf8mb4_general_ci DEFAULT 'llevar',
  `direccion_entrega` text COLLATE utf8mb4_general_ci,
  `telefono` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `notas` text COLLATE utf8mb4_general_ci,
  PRIMARY KEY (`id_pedido`),
  KEY `idx_pedidos_cliente` (`cliente_id`),
  KEY `idx_pedidos_estado` (`estado`),
  KEY `idx_pedidos_fecha` (`fecha`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `cliente_id`, `fecha`, `total`, `estado`, `metodo_pago`, `tipo_pedido`, `direccion_entrega`, `telefono`, `notas`) VALUES
(1, 2, '2025-07-18 02:09:34', 16.98, 'pendiente', 'efectivo', 'llevar', '', '6789-0987', 'lol'),
(2, 3, '2025-07-18 03:29:13', 11.98, 'pendiente', 'transferencia', 'llevar', 'Lobby del Edificio 3, UTP', '6678-0912', 'Llevo camisa roja'),
(3, 2, '2025-07-18 04:24:59', 27.97, 'en_preparacion', 'efectivo', 'local', '', '6678-0912', 'Lol que mal'),
(4, 4, '2025-07-18 04:30:22', 7.98, 'completado', 'efectivo', 'llevar', '', '6645-0231', 'Alergico a nueces'),
(5, 5, '2025-07-18 17:35:17', 12.99, 'pendiente', 'efectivo', 'local', '', '66666666', 'Hola buenas :)'),
(6, 6, '2025-07-18 22:09:00', 6.99, 'completado', 'efectivo', 'delivery', 'Casa Real, Calle L', '66778899', 'Lol que mal'),
(7, 7, '2025-07-18 22:14:59', 19.98, 'pendiente', 'efectivo', 'llevar', 'Caimitillo', '64879087', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

DROP TABLE IF EXISTS `productos`;
CREATE TABLE IF NOT EXISTS `productos` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `precio` decimal(10,2) NOT NULL,
  `categoria` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `imagen` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `stock` int DEFAULT '0',
  `stock_minimo` int DEFAULT '10',
  `activo` tinyint(1) DEFAULT '1',
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_producto`),
  KEY `idx_productos_categoria` (`categoria`),
  KEY `idx_productos_activo` (`activo`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `descripcion`, `precio`, `categoria`, `imagen`, `stock`, `stock_minimo`, `activo`, `fecha_creacion`) VALUES
(1, 'Gyoza', 'Dumplings japoneses rellenos de cerdo y vegetales', 5.99, 'entrada', NULL, 50, 10, 1, '2025-07-16 19:14:09'),
(2, 'Edamame', 'Vainas de soja hervidas con sal marina', 5.99, 'entrada', NULL, 29, 10, 1, '2025-07-16 19:14:09'),
(3, 'Ramen Tonkotsu', 'Sopa japonesa con caldo de cerdo, fideos y huevo', 12.99, 'plato_principal', NULL, 28, 5, 1, '2025-07-16 19:14:09'),
(4, 'Sushi Roll California', 'Roll con cangrejo, aguacate y pepino', 10.99, 'plato_principal', NULL, 39, 10, 1, '2025-07-16 19:14:09'),
(5, 'Bibimbap', 'Bowl coreano con arroz, vegetales y carne', 10.99, 'plato_principal', NULL, 22, 5, 1, '2025-07-16 19:14:09'),
(6, 'Mochi', 'Pastelitos de arroz glutinoso rellenos', 6.99, 'postre', NULL, 19, 5, 1, '2025-07-16 19:14:09'),
(7, 'Dorayaki', 'Pancakes japoneses rellenos de anko', 5.99, 'postre', NULL, 15, 5, 1, '2025-07-16 19:14:09'),
(8, 'Té Verde', 'Té verde japonés tradicional', 3.99, 'bebida', NULL, 99, 20, 1, '2025-07-16 19:14:09'),
(9, 'Ramune', 'Refresco japonés gasificado', 4.99, 'bebida', NULL, 50, 15, 1, '2025-07-16 19:14:09'),
(10, 'Taiyaki', 'pastel japonÃ©s con forma de pez, tradicionalmente relleno con pasta de judÃ­as rojas dulces (anko)', 1.99, 'postre', NULL, 20, 5, 1, '2025-07-18 03:26:48');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `correo` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `clave` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_usuario` enum('cliente','admin') COLLATE utf8mb4_general_ci DEFAULT 'cliente',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `correo`, `clave`, `tipo_usuario`, `fecha_registro`, `activo`) VALUES
(1, 'admin@sakurabites.com', 'admin123', 'admin', '2025-07-16 19:14:08', 1),
(2, 'danna.dawkins@utp.ac.pa', 'hola123', 'cliente', '2025-07-16 20:37:51', 1),
(3, 'abigail.koo@sakura.com', 'abikoo', 'cliente', '2025-07-18 01:16:32', 1),
(4, 'joseabustamante29@gmail.com', 'flopero29', 'admin', '2025-07-18 03:20:18', 1),
(5, 'steven.ampie@gmail.com', 'password123', 'cliente', '2025-07-18 17:32:38', 1),
(6, 'hillary@sakura.com', 'lynxclub', 'cliente', '2025-07-18 22:06:36', 1);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_horarios_semanales`
-- (Véase abajo para la vista actual)
--
DROP VIEW IF EXISTS `vista_horarios_semanales`;
CREATE TABLE IF NOT EXISTS `vista_horarios_semanales` (
`empleado` varchar(100)
,`cargo` enum('cocinero','cajero','entregas','admin')
,`dia_semana` enum('lunes','martes','miercoles','jueves','viernes','sabado','domingo')
,`hora_entrada` time
,`hora_salida` time
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_pedidos_completos`
-- (Véase abajo para la vista actual)
--
DROP VIEW IF EXISTS `vista_pedidos_completos`;
CREATE TABLE IF NOT EXISTS `vista_pedidos_completos` (
`id_pedido` int
,`fecha` timestamp
,`cliente_nombre` varchar(100)
,`telefono` varchar(20)
,`total` decimal(10,2)
,`estado` enum('pendiente','en_preparacion','completado','cancelado')
,`metodo_pago` enum('efectivo','tarjeta','transferencia')
,`tipo_pedido` enum('local','llevar','delivery')
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_stock_bajo`
-- (Véase abajo para la vista actual)
--
DROP VIEW IF EXISTS `vista_productos_stock_bajo`;
CREATE TABLE IF NOT EXISTS `vista_productos_stock_bajo` (
`id_producto` int
,`nombre` varchar(100)
,`categoria` varchar(50)
,`stock` int
,`stock_minimo` int
);

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_horarios_semanales`
--
DROP TABLE IF EXISTS `vista_horarios_semanales`;

DROP VIEW IF EXISTS `vista_horarios_semanales`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_horarios_semanales`  AS SELECT `e`.`nombre` AS `empleado`, `e`.`cargo` AS `cargo`, `h`.`dia_semana` AS `dia_semana`, `h`.`hora_entrada` AS `hora_entrada`, `h`.`hora_salida` AS `hora_salida` FROM (`horarios` `h` join `empleados` `e` on((`h`.`id_empleado` = `e`.`id_empleado`))) WHERE ((`h`.`activo` = 1) AND (`e`.`activo` = 1)) ORDER BY field(`h`.`dia_semana`,'lunes','martes','miercoles','jueves','viernes','sabado','domingo') ASC, `h`.`hora_entrada` ASC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_pedidos_completos`
--
DROP TABLE IF EXISTS `vista_pedidos_completos`;

DROP VIEW IF EXISTS `vista_pedidos_completos`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_pedidos_completos`  AS SELECT `p`.`id_pedido` AS `id_pedido`, `p`.`fecha` AS `fecha`, `c`.`nombre` AS `cliente_nombre`, `c`.`telefono` AS `telefono`, `p`.`total` AS `total`, `p`.`estado` AS `estado`, `p`.`metodo_pago` AS `metodo_pago`, `p`.`tipo_pedido` AS `tipo_pedido` FROM (`pedidos` `p` join `clientes` `c` on((`p`.`cliente_id` = `c`.`id_cliente`))) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_stock_bajo`
--
DROP TABLE IF EXISTS `vista_productos_stock_bajo`;

DROP VIEW IF EXISTS `vista_productos_stock_bajo`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_stock_bajo`  AS SELECT `productos`.`id_producto` AS `id_producto`, `productos`.`nombre` AS `nombre`, `productos`.`categoria` AS `categoria`, `productos`.`stock` AS `stock`, `productos`.`stock_minimo` AS `stock_minimo` FROM `productos` WHERE ((`productos`.`stock` <= `productos`.`stock_minimo`) AND (`productos`.`activo` = 1)) ;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `carrito_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE CASCADE;

--
-- Filtros para la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD CONSTRAINT `clientes_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD CONSTRAINT `detalle_pedidos_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_pedidos_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `horarios`
--
ALTER TABLE `horarios`
  ADD CONSTRAINT `horarios_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`);

--
-- Filtros para la tabla `mensajes_contacto`
--
ALTER TABLE `mensajes_contacto`
  ADD CONSTRAINT `mensajes_contacto_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`);

--
-- Filtros para la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  ADD CONSTRAINT `movimientos_inventario_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  ADD CONSTRAINT `movimientos_inventario_ibfk_2` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id_cliente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
