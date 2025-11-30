-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 24-05-2024 a las 09:10:57
-- Versión del servidor: 8.0.35-0ubuntu0.23.04.1
-- Versión de PHP: 8.1.12-1ubuntu4.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `borsatreball`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `administradors`
--

CREATE TABLE `administradors` (
  `admin_id` bigint UNSIGNED NOT NULL,
  `nom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contrasenya` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correu_electronic` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnes`
--

CREATE TABLE `alumnes` (
  `alumne_id` bigint UNSIGNED NOT NULL,
  `nom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `primer_cognom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `segon_cognom` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dni` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `adreca` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codi_postal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `municipi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provincia` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_naixement` date NOT NULL,
  `primer_telefon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `segon_telefon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `carnet_conduir` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idioma1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idioma2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idioma3` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idioma4` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacions` text COLLATE utf8mb4_unicode_ci,
  `usuari_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `alumnes`
--

INSERT INTO `alumnes` (`alumne_id`, `nom`, `primer_cognom`, `segon_cognom`, `dni`, `adreca`, `codi_postal`, `municipi`, `provincia`, `data_naixement`, `primer_telefon`, `segon_telefon`, `carnet_conduir`, `idioma1`, `idioma2`, `idioma3`, `idioma4`, `observacions`, `usuari_id`, `created_at`, `updated_at`) VALUES
(3, 'Aleix', 'Guenfoudi', 'Moussa', '55262231Q', 'adwadawd', '25250', 'dadawda', 'dwadawd', '2024-05-08', NULL, '4124124', '0', 'wadawdwa', 'dwadwadwa', 'wadadwdwa', 'wdadawdwa', 'awdwadwa', 10, '2024-05-02 13:01:56', '2024-05-24 07:45:13');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnesestudis`
--

CREATE TABLE `alumnesestudis` (
  `empreses_id` bigint UNSIGNED NOT NULL,
  `alumne_id` bigint UNSIGNED NOT NULL,
  `estudi_id` bigint UNSIGNED NOT NULL,
  `any_finalitzacio` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `alumnesestudis`
--

INSERT INTO `alumnesestudis` (`empreses_id`, `alumne_id`, `estudi_id`, `any_finalitzacio`, `created_at`, `updated_at`) VALUES
(2, 3, 1, 2021, '2024-05-23 11:52:29', '2024-05-23 11:52:29'),
(2, 3, 2, 2021, '2024-05-23 12:32:33', '2024-05-23 12:32:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnesofertes`
--

CREATE TABLE `alumnesofertes` (
  `alumne_id` bigint UNSIGNED NOT NULL,
  `oferta_id` bigint UNSIGNED NOT NULL,
  `data_interes` date DEFAULT NULL,
  `vist_empresa` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `alumnesofertes`
--

INSERT INTO `alumnesofertes` (`alumne_id`, `oferta_id`, `data_interes`, `vist_empresa`, `created_at`, `updated_at`) VALUES
(3, 1, '2024-07-18', 0, '2024-05-23 19:49:28', '2024-05-24 01:56:58'),
(3, 2, '2024-05-23', 0, '2024-05-23 23:10:41', '2024-05-24 01:56:58'),
(3, 11, '2024-05-23', 0, '2024-05-23 23:11:05', '2024-05-24 01:56:58'),
(3, 12, '2026-05-14', 0, '2024-05-23 19:49:28', '2024-05-24 01:56:58'),
(3, 13, '2024-05-24', 0, '2024-05-24 09:05:22', '2024-05-24 09:05:22'),
(3, 17, '2024-05-24', 0, '2024-05-24 03:37:08', '2024-05-24 03:37:08'),
(3, 18, '2024-05-24', 1, '2024-05-24 07:44:02', '2024-05-24 07:44:02'),
(3, 19, '2024-05-24', 0, '2024-05-24 01:06:51', '2024-05-24 01:56:58'),
(3, 24, '2025-05-23', 1, '2024-05-23 19:49:28', '2024-05-24 01:56:58');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empreses`
--

CREATE TABLE `empreses` (
  `empresa_id` bigint UNSIGNED NOT NULL,
  `nif` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `persona_contacte` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `primer_telefon_contacte` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `segon_telefon_contacte` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adreca` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codi_postal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `municipi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provincia` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `validada` tinyint(1) NOT NULL DEFAULT '0',
  `usuari_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `empreses`
--

INSERT INTO `empreses` (`empresa_id`, `nif`, `nom`, `persona_contacte`, `primer_telefon_contacte`, `segon_telefon_contacte`, `adreca`, `codi_postal`, `municipi`, `provincia`, `validada`, `usuari_id`, `created_at`, `updated_at`) VALUES
(2, '12345678A', 'Beatify S.L', 'Juan Pérez', '987654321', '123456789', 'Calle Principal, 123', '08001', 'Barcelona', 'Barcelona', 1, 4, '2024-05-16 12:11:24', '2024-05-23 21:16:45'),
(3, '13123123X', 'Zakaria', 'Zakaria', '602648336', '602648336', 'La Vall 2', '25250', 'CXAWDWAD', 'Lleida', 1, 10, '2024-05-22 09:43:37', '2024-05-22 21:35:00'),
(4, '13123163X', 'Angel', 'Angel', '666666666', '666666666', 'La Vall 2', '25250', 'CXAWDWAD', 'Tarragona', 1, 11, '2024-05-22 10:44:10', '2024-05-22 21:54:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudis`
--

CREATE TABLE `estudis` (
  `estudi_id` bigint UNSIGNED NOT NULL,
  `nom` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcio` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `estudis`
--

INSERT INTO `estudis` (`estudi_id`, `nom`, `descripcio`, `created_at`, `updated_at`) VALUES
(1, 'Ingeniería Informática', 'Estudio enfocado en la programación, sistemas y redes.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(2, 'Medicina', 'Estudio dedicado a la formación de médicos y profesionales de la salud.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(3, 'Derecho', 'Estudio centrado en el conocimiento y la aplicación de las leyes.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(4, 'Economía', 'Estudio sobre la producción, distribución y consumo de bienes y servicios.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(5, 'Psicología', 'Estudio de la mente y el comportamiento humano.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(6, 'Ingeniería Mecánica', 'Estudio de la mecánica aplicada, la fabricación y el diseño de máquinas.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(7, 'Arquitectura', 'Estudio del diseño y la construcción de edificios y otras estructuras.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(8, 'Biología', 'Estudio de los seres vivos y sus procesos vitales.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(9, 'Química', 'Estudio de la composición, estructura y propiedades de la materia.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(10, 'Historia', 'Estudio del pasado humano desde la prehistoria hasta la actualidad.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(11, 'Filología Hispánica', 'Estudio de la lengua y la literatura en español.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(12, 'Matemáticas', 'Estudio de las cantidades, las estructuras, los espacios y los cambios.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(13, 'Educación Primaria', 'Formación de maestros para la enseñanza en primaria.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(14, 'Periodismo', 'Estudio del proceso de recopilación y difusión de información.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(15, 'Ciencias Políticas', 'Estudio del gobierno, las políticas públicas y los sistemas políticos.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(16, 'Administración y Dirección de Empresas', 'Estudio de la gestión y administración de organizaciones.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(17, 'Ciclo Formativo de Grado Superior en Desarrollo de Aplicaciones Multiplataforma', 'Formación profesional en el desarrollo de software para diferentes plataformas.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(18, 'Ciclo Formativo de Grado Superior en Administración de Sistemas Informáticos en Red', 'Formación profesional en la administración y gestión de redes y sistemas informáticos.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(19, 'Ciclo Formativo de Grado Medio en Gestión Administrativa', 'Formación en tareas administrativas y de oficina.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(20, 'Ciclo Formativo de Grado Medio en Electromecánica de Vehículos Automóviles', 'Formación en mantenimiento y reparación de vehículos automóviles.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(21, 'Ciclo Formativo de Grado Superior en Marketing y Publicidad', 'Formación profesional en marketing, publicidad y comunicación.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(22, 'Ciclo Formativo de Grado Superior en Laboratorio de Análisis y de Control de Calidad', 'Formación en técnicas de análisis y control de calidad en laboratorios.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(23, 'Ciclo Formativo de Grado Superior en Comercio Internacional', 'Formación en comercio exterior y operaciones internacionales.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(24, 'Ciclo Formativo de Grado Medio en Cuidados Auxiliares de Enfermería', 'Formación en el cuidado de pacientes y apoyo a personal sanitario.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(25, 'Ciclo Formativo de Grado Superior en Educación Infantil', 'Formación en el cuidado y la educación de niños en edad preescolar.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(26, 'Ciclo Formativo de Grado Superior en Desarrollo de Aplicaciones Web', 'Formación en el desarrollo y mantenimiento de sitios web.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(27, 'Ciclo Formativo de Grado Medio en Instalaciones Eléctricas y Automáticas', 'Formación en la instalación y mantenimiento de sistemas eléctricos.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(28, 'Ciclo Formativo de Grado Medio en Sistemas Microinformáticos y Redes', 'Formación en la instalación y mantenimiento de sistemas informáticos y redes.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(29, 'Ciclo Formativo de Grado Superior en Proyectos de Edificación', 'Formación en la realización de proyectos de construcción y edificación.', '2024-05-23 12:00:00', '2024-05-23 12:00:00'),
(30, 'Ciclo Formativo de Grado Superior en Higiene Bucodental', 'Formación en la prevención y tratamiento de enfermedades bucodentales.', '2024-05-23 12:00:00', '2024-05-23 12:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_04_24_114541_usuaris', 1),
(6, '2024_02_01_132839_create_administradors_table', 1),
(7, '2024_02_01_132839_create_alumnes_table', 1),
(8, '2024_02_01_132839_create_empreses_table', 1),
(9, '2024_02_01_132839_create_estudis_table', 1),
(10, '2024_02_01_132839_create_ofertes_table', 1),
(11, '2024_02_01_132840_create_alumnesestudis_table', 1),
(12, '2024_02_01_132840_create_alumnesofertes_table', 1),
(13, '2024_02_01_132840_create_ofertaestudis_table', 1),
(14, '2024_04_17_220750_administradors_cambiar_nom_usuari_a_nom', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ofertaestudis`
--

CREATE TABLE `ofertaestudis` (
  `oferta_id` bigint UNSIGNED NOT NULL,
  `estudi_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ofertaestudis`
--

INSERT INTO `ofertaestudis` (`oferta_id`, `estudi_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2024-05-23 08:51:58', '2024-05-23 08:51:58'),
(1, 3, '2024-05-23 08:51:58', '2024-05-23 08:51:58'),
(2, 2, '2024-05-23 08:51:58', '2024-05-23 08:51:58'),
(2, 4, '2024-05-23 08:51:58', '2024-05-23 08:51:58'),
(2, 5, '2024-05-23 08:51:58', '2024-05-23 08:51:58'),
(15, 1, '2024-05-23 09:31:38', '2024-05-23 09:31:38'),
(15, 2, '2024-05-23 09:31:38', '2024-05-23 09:31:38'),
(15, 3, '2024-05-23 09:31:38', '2024-05-23 09:31:38'),
(16, 1, '2024-05-23 09:40:24', '2024-05-23 09:40:24'),
(17, 1, '2024-05-23 09:40:51', '2024-05-23 09:40:51'),
(18, 1, '2024-05-23 09:58:07', '2024-05-23 09:58:07'),
(18, 2, '2024-05-23 09:58:07', '2024-05-23 09:58:07'),
(18, 3, '2024-05-23 09:58:07', '2024-05-23 09:58:07'),
(19, 1, '2024-05-24 01:21:44', '2024-05-24 01:21:44'),
(19, 2, '2024-05-24 01:21:44', '2024-05-24 01:21:44'),
(19, 3, '2024-05-24 01:21:44', '2024-05-24 01:21:44'),
(24, 2, '2024-05-24 07:41:33', '2024-05-24 07:41:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ofertes`
--

CREATE TABLE `ofertes` (
  `oferta_id` bigint UNSIGNED NOT NULL,
  `horari` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `incorporacio` date NOT NULL,
  `sou` decimal(10,2) NOT NULL,
  `edat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `idioma1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idioma2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idioma3` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idioma4` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipus_contracte` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caducitat_oferta` date NOT NULL,
  `descripcio` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `empreses_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ofertes`
--

INSERT INTO `ofertes` (`oferta_id`, `horari`, `incorporacio`, `sou`, `edat`, `idioma1`, `idioma2`, `idioma3`, `idioma4`, `tipus_contracte`, `caducitat_oferta`, `descripcio`, `empreses_id`, `created_at`, `updated_at`) VALUES
(1, 'Mati', '2024-05-15', 2000.00, '24', 'Español', 'Xino', 'Aleman', 'Nose', 'No cobras', '2024-05-16', 'DESPROCIPIO', 2, '2024-05-21 12:50:41', '2024-05-15 12:50:41'),
(2, 'Mati', '2024-06-01', 2500.00, '25', 'English', 'French', NULL, NULL, 'Permanent', '2023-05-24', 'Join our team as a full-time language specialist. Competitive salary and benefits offered.', 2, '2024-05-22 10:00:00', '2024-05-24 07:40:46'),
(3, 'Mati', '2024-06-10', 1800.00, '20', 'German', NULL, NULL, NULL, 'Temporary', '2024-06-30', 'We are hiring part-time language tutors for our summer program. Apply now!', 4, '2024-05-22 11:00:00', '2024-05-22 11:00:00'),
(4, 'Mati', '2024-06-05', 3000.00, '28', 'Spanish', 'Italian', NULL, NULL, 'Permanent', '2023-05-23', 'Looking for experienced translators for a full-time position. Competitive salary offered.', 2, '2024-05-22 12:00:00', '2024-05-23 23:56:22'),
(5, 'Mati', '2024-06-15', 2000.00, '22', 'Chinese', 'Japanese', NULL, NULL, 'Temporary', '2024-07-15', 'Join our team as a language support specialist. Flexible schedules available.', 4, '2024-05-22 13:00:00', '2024-05-22 13:00:00'),
(6, 'Mati', '2024-06-20', 2800.00, '30', 'English', 'Spanish', NULL, NULL, 'Permanent', '2024-07-20', 'Seeking bilingual administrative assistants for full-time positions.', 4, '2024-05-22 14:00:00', '2024-05-22 14:00:00'),
(8, 'Mati', '2024-06-30', 3200.00, '35', 'English', 'Mandarin', 'Spanish', NULL, 'Permanent', '2024-08-15', 'Join our sales team as a multilingual representative. Competitive salary and benefits offered.', 4, '2024-05-22 16:00:00', '2024-05-22 16:00:00'),
(9, 'Mati', '2024-07-05', 2200.00, '26', 'Japanese', 'Korean', NULL, NULL, 'Temporary', '2023-05-23', 'Looking for language teachers for flexible schedules. Apply now!', 2, '2024-05-22 17:00:00', '2024-05-23 23:55:27'),
(10, 'Mati', '2024-07-10', 3500.00, '32', 'Spanish', 'Portuguese', NULL, NULL, 'Permanent', '2024-09-15', 'Seeking experienced language specialists for full-time positions.', 4, '2024-05-22 18:00:00', '2024-05-22 18:00:00'),
(11, 'Mati', '2024-07-15', 1700.00, '21', 'English', 'French', NULL, NULL, 'Temporary', '2024-09-30', 'We are hiring part-time language tutors for the upcoming semester.', 2, '2024-05-22 19:00:00', '2024-05-22 19:00:00'),
(12, 'Mati', '2024-05-16', 12334123.00, '18', 'Catala', 'Castella', 'Angles', 'Frances', 'Jornada Completa', '2024-05-24', 'hola', 2, '2024-05-23 09:21:39', '2024-05-23 09:21:39'),
(13, 'Mati', '2024-05-16', 12334123.00, '18', 'Catala', 'Castella', 'Angles', 'Frances', 'Jornada Completa', '2024-05-24', 'hola', 2, '2024-05-23 09:25:36', '2024-05-23 09:25:36'),
(14, 'Mati', '2024-05-16', 12334123.00, '18', 'Catala', 'Castella', 'Angles', 'Frances', 'Jornada Completa', '2024-05-24', 'hola', 2, '2024-05-23 09:26:05', '2024-05-23 09:26:05'),
(15, 'Mati', '2024-05-09', 123123.00, '18', 'Catala', 'Castella', NULL, 'Frances', 'Jornada Completa', '2024-05-22', 'dawdwaddwdwdawdawd', 2, '2024-05-23 09:31:38', '2024-05-23 09:31:38'),
(16, 'Mati', '2024-05-26', 1244444.00, '18', 'Catala', 'Castella', 'Angles', 'Frances', 'Jornada Completa', '2024-06-01', 'Adios', 2, '2024-05-23 09:40:24', '2024-05-23 09:40:24'),
(17, 'Mati', '2024-05-26', 1244444.00, '18', 'Catala', 'Castella', 'Angles', 'Frances', 'Jornada Completa', '2024-06-01', 'Adios', 2, '2024-05-23 09:40:51', '2024-05-23 09:40:51'),
(18, 'Mati', '2024-05-26', 1244444.00, '18', 'Catala', 'Castella', 'Angles', 'Frances', 'Jornada Completa', '2024-06-01', 'Adios', 2, '2024-05-23 09:58:07', '2024-05-23 09:58:07'),
(19, 'Tarda', '2024-05-26', 1244444.00, '18', 'Catala', 'Castella', 'Angles', 'Aleman', 'Jornada Completa', '2024-06-01', 'Adios', 2, '2024-05-23 10:01:32', '2024-05-24 01:21:44'),
(24, 'Tarda', '2024-05-17', 12343214.00, '18', 'Catala', 'Castella', NULL, NULL, 'Mitja jornada', '2026-02-24', 'Segarra', 2, '2024-05-23 11:56:13', '2024-05-24 07:41:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuaris`
--

CREATE TABLE `usuaris` (
  `usuari_id` bigint UNSIGNED NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rol` enum('Alumnes','Empreses','Administradors') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuaris`
--

INSERT INTO `usuaris` (`usuari_id`, `email`, `password`, `remember_token`, `rol`, `created_at`, `updated_at`) VALUES
(4, 'aleix@gmail.com', '$2y$12$gpGAyxnkRkim3JrvrakTV.udS7fjdSU5nMtB6GD8tICK9Mt.QW4WC', NULL, 'Empreses', '2024-05-08 11:32:33', '2024-05-24 08:58:52'),
(5, 'aleix2@gmail.com', '$2y$12$N48mquaItjs4MlCBdwYKFO8WVhpIhgkZfoqxhcJKzQnSg3.lNq9/O', NULL, 'Empreses', '2024-05-08 12:03:04', '2024-05-10 08:44:16'),
(10, 'zakaria.guenfoudi.moussa@gmail.com', '$2y$12$KH3sfbJXdVIoXOUj0GAgne/Izj6Ca5TP41YtrGbU1/ZzRtBSqqPTW', NULL, 'Alumnes', '2024-05-22 09:43:37', '2024-05-24 08:52:05'),
(11, 'angel@gmail.com', '$2y$12$KvS9.TYMtnQUuQOGHvIQOeSUDNIYJef08ZquwdOLG7pF3yC.aD4vK', NULL, 'Administradors', '2024-05-22 10:44:10', '2024-05-23 07:21:30');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `administradors`
--
ALTER TABLE `administradors`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indices de la tabla `alumnes`
--
ALTER TABLE `alumnes`
  ADD PRIMARY KEY (`alumne_id`),
  ADD KEY `alumnes_usuari_id_foreign` (`usuari_id`);

--
-- Indices de la tabla `alumnesestudis`
--
ALTER TABLE `alumnesestudis`
  ADD PRIMARY KEY (`alumne_id`,`estudi_id`),
  ADD KEY `alumnesestudis_empreses_id_foreign` (`empreses_id`),
  ADD KEY `alumnesestudis_estudi_id_foreign` (`estudi_id`);

--
-- Indices de la tabla `alumnesofertes`
--
ALTER TABLE `alumnesofertes`
  ADD PRIMARY KEY (`alumne_id`,`oferta_id`),
  ADD KEY `alumnesofertes_oferta_id_foreign` (`oferta_id`);

--
-- Indices de la tabla `empreses`
--
ALTER TABLE `empreses`
  ADD PRIMARY KEY (`empresa_id`),
  ADD KEY `empreses_usuari_id_foreign` (`usuari_id`);

--
-- Indices de la tabla `estudis`
--
ALTER TABLE `estudis`
  ADD PRIMARY KEY (`estudi_id`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `ofertaestudis`
--
ALTER TABLE `ofertaestudis`
  ADD PRIMARY KEY (`oferta_id`,`estudi_id`),
  ADD KEY `ofertaestudis_estudi_id_foreign` (`estudi_id`);

--
-- Indices de la tabla `ofertes`
--
ALTER TABLE `ofertes`
  ADD PRIMARY KEY (`oferta_id`),
  ADD KEY `ofertes_empreses_id_foreign` (`empreses_id`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indices de la tabla `usuaris`
--
ALTER TABLE `usuaris`
  ADD PRIMARY KEY (`usuari_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `administradors`
--
ALTER TABLE `administradors`
  MODIFY `admin_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `alumnes`
--
ALTER TABLE `alumnes`
  MODIFY `alumne_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `empreses`
--
ALTER TABLE `empreses`
  MODIFY `empresa_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `estudis`
--
ALTER TABLE `estudis`
  MODIFY `estudi_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `ofertes`
--
ALTER TABLE `ofertes`
  MODIFY `oferta_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuaris`
--
ALTER TABLE `usuaris`
  MODIFY `usuari_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alumnes`
--
ALTER TABLE `alumnes`
  ADD CONSTRAINT `alumnes_usuari_id_foreign` FOREIGN KEY (`usuari_id`) REFERENCES `usuaris` (`usuari_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `alumnesestudis`
--
ALTER TABLE `alumnesestudis`
  ADD CONSTRAINT `alumnesestudis_alumne_id_foreign` FOREIGN KEY (`alumne_id`) REFERENCES `alumnes` (`alumne_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `alumnesestudis_empreses_id_foreign` FOREIGN KEY (`empreses_id`) REFERENCES `empreses` (`empresa_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `alumnesestudis_estudi_id_foreign` FOREIGN KEY (`estudi_id`) REFERENCES `estudis` (`estudi_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `alumnesofertes`
--
ALTER TABLE `alumnesofertes`
  ADD CONSTRAINT `alumnesofertes_alumne_id_foreign` FOREIGN KEY (`alumne_id`) REFERENCES `alumnes` (`alumne_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `alumnesofertes_oferta_id_foreign` FOREIGN KEY (`oferta_id`) REFERENCES `ofertes` (`oferta_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `empreses`
--
ALTER TABLE `empreses`
  ADD CONSTRAINT `empreses_usuari_id_foreign` FOREIGN KEY (`usuari_id`) REFERENCES `usuaris` (`usuari_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `ofertaestudis`
--
ALTER TABLE `ofertaestudis`
  ADD CONSTRAINT `ofertaestudis_estudi_id_foreign` FOREIGN KEY (`estudi_id`) REFERENCES `estudis` (`estudi_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ofertaestudis_oferta_id_foreign` FOREIGN KEY (`oferta_id`) REFERENCES `ofertes` (`oferta_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `ofertes`
--
ALTER TABLE `ofertes`
  ADD CONSTRAINT `ofertes_empreses_id_foreign` FOREIGN KEY (`empreses_id`) REFERENCES `empreses` (`empresa_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
