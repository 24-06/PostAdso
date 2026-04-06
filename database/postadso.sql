-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 07-04-2026 a las 00:10:39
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
-- Base de datos: `postadso`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-0f0fa580e6eca429f3adad4dedb32d01', 'i:1;', 1775513357),
('laravel-cache-0f0fa580e6eca429f3adad4dedb32d01:timer', 'i:1775513357;', 1775513357);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Animi', 'animi', '2026-04-07 03:06:58', '2026-04-07 03:06:58'),
(2, 'Magnam', 'magnam', '2026-04-07 03:06:58', '2026-04-07 03:06:58'),
(3, 'In', 'in', '2026-04-07 03:06:58', '2026-04-07 03:06:58'),
(4, 'Qui', 'qui', '2026-04-07 03:06:58', '2026-04-07 03:06:58'),
(5, 'Cum', 'cum', '2026-04-07 03:06:58', '2026-04-07 03:06:58'),
(6, 'Base de datos', 'base-de-datos', '2026-04-07 03:08:54', '2026-04-07 03:08:54');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_14_170933_add_two_factor_columns_to_users_table', 1),
(5, '2026_02_17_202220_create_categories_table', 1),
(6, '2026_03_17_193933_create_posts_table', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `excerpt` text NOT NULL,
  `content` longtext NOT NULL,
  `img_path` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `posts`
--

INSERT INTO `posts` (`id`, `title`, `slug`, `excerpt`, `content`, `img_path`, `user_id`, `category_id`, `is_published`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 'Voluptates omnis nesciunt laboriosam perferendis natus unde.', 'voluptates-omnis-nesciunt-laboriosam-perferendis-natus-unde', 'Illo qui dolor id quae iure. Officiis et vel aliquid provident fugiat optio quia. Id nisi qui illo est repellendus debitis qui.', 'Minus qui impedit impedit sunt. Perspiciatis voluptatem voluptatibus quasi provident eaque et dolorem. Ex aut nisi sint. Commodi consequatur dignissimos laborum sunt voluptatem neque. Omnis delectus soluta a necessitatibus facere qui ipsam. Illo aut quia minima ipsa nihil aut. Est sint et molestias sint ipsam tenetur. Deserunt velit repellat quo commodi. Itaque fugiat magnam aut sequi beatae ea. Occaecati ut dignissimos sed laudantium est. Vel minima consequuntur labore quibusdam maxime voluptates. Cum a quis ut quis. Qui consequatur veniam dolor atque numquam. Repellat ea et ut nihil doloremque. Quo et et quia in magni sed. Fugit voluptate provident qui eum ratione iusto. Molestias pariatur dolorum ipsum quia consectetur voluptatem deserunt aspernatur. A soluta ullam vel. Distinctio qui aut aut qui molestiae cum ad quis. Numquam nesciunt temporibus dolorum quo cum rerum porro officiis. Harum explicabo fugit ipsa dolor esse eaque nostrum.', 'posts/', 1, 1, 1, '2026-04-07 03:06:58', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(2, 'Sed laboriosam voluptas ut.', 'sed-laboriosam-voluptas-ut', 'Dignissimos adipisci molestias officiis qui consequatur et facilis. Nulla ipsum ea quis nemo praesentium laudantium.', 'Vero cum cum ut sint et voluptas qui deleniti. Earum dolorum qui non ea. Repellendus eum deleniti non et qui molestiae tempora. Occaecati impedit et a omnis unde. In inventore accusamus illum. Quia consequatur suscipit consequatur minus odit. Modi quae quia veritatis at iure harum. Corporis similique laborum dignissimos sint. Maiores enim et ex sit. Ea dignissimos tempore ut vitae nam nesciunt. Non et ut et dolorum aperiam maiores. Quia dolorem veritatis quia nobis nulla dolor rerum. Eum magnam quidem sint vel. Ut est fugit illo est quo. Delectus maxime dolore deserunt dignissimos quis quis necessitatibus. Et sequi ea quisquam. Doloribus deleniti expedita aut repellat. Et laborum quis molestias aliquid et quis. Quis soluta sit temporibus. Nostrum omnis sit quo occaecati. Natus consequatur reprehenderit est ab est. Id adipisci sed at sint. Accusamus similique debitis saepe dolorem. Sed in dolor et culpa neque. Exercitationem omnis hic perferendis totam eos qui.', 'posts/', 1, 1, 0, '2026-04-07 03:06:59', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(3, 'Aspernatur consequatur omnis animi nulla excepturi voluptas.', 'aspernatur-consequatur-omnis-animi-nulla-excepturi-voluptas', 'Deserunt dolorem dolores cupiditate hic ipsa adipisci quam. Quas consectetur maiores aut deserunt provident cupiditate praesentium labore. Repellat et placeat fuga tenetur ipsum laudantium.', 'Commodi et iste qui explicabo. Nisi praesentium earum et voluptas dolorum eaque consequatur facere. Quos sit vitae saepe dolores. In ut ex est est quisquam atque. Repellat aut ducimus cumque dolorem similique veritatis cum est. Repudiandae beatae est ea vero ut enim. Iste aut dolores placeat fugit iste fugit maxime quia. Ullam quae illo adipisci ea atque. Repellat voluptate id mollitia quia est vel qui fugiat. Necessitatibus id velit id laudantium debitis debitis. Asperiores ut ut sint quia inventore non quis eum. Distinctio cum qui facere omnis. Id consectetur quam voluptate sit. Nihil nulla voluptatum reiciendis repudiandae. Dolorem et molestiae consequatur. Fugiat omnis vero laborum molestiae beatae blanditiis molestias. Qui quod atque ut. Dolorum rem labore enim ea impedit ut culpa. Temporibus nostrum est et soluta enim modi.', 'posts/', 1, 5, 1, '2026-04-07 03:06:59', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(4, 'Eveniet odio sit ratione laborum.', 'eveniet-odio-sit-ratione-laborum', 'Rem est voluptas eius natus dolores culpa. Deleniti reprehenderit cumque ex rerum nulla vero.', 'Ipsam nulla labore laboriosam. Id architecto corporis reprehenderit. Sed eos sint quis quo ut nesciunt quos. Ut et est corrupti. Unde ullam beatae nam sapiente est. Culpa mollitia laboriosam est atque aut. Quos fugiat enim rerum nihil in officiis. Mollitia quis eveniet et eius expedita velit. Et nam qui ducimus voluptates amet accusamus aut. Saepe occaecati possimus perspiciatis minima et voluptatem itaque. Eaque corrupti reprehenderit odio delectus minus. Impedit asperiores illum id. Molestiae pariatur vel autem vitae soluta. Nesciunt veniam ratione voluptatibus assumenda voluptate quos consequatur. Asperiores tempora eos id harum. Impedit quo aliquam sunt asperiores. Quia quia nostrum enim nam ipsum. Dolore itaque quod et fugiat exercitationem dolorem. Facilis error corrupti consequuntur et. Consequuntur inventore maxime aut dolorum fugiat et modi. Qui est rerum ut autem et officiis totam. Error vitae asperiores in ut pariatur voluptas corrupti.', 'posts/', 1, 1, 1, '2026-04-07 03:07:00', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(5, 'Atque laborum est quis deleniti enim nobis non.', 'atque-laborum-est-quis-deleniti-enim-nobis-non', 'Aliquam voluptate qui et ex. Consequatur possimus sint qui voluptatem qui aliquam nihil quidem. Esse quisquam natus est et quos et.', 'Consequuntur dolorum nam cupiditate. Qui labore pariatur eos aut voluptatibus illum error. Ipsam voluptatem eos voluptatem deserunt. Hic cupiditate aut facere id aut. Sed natus sint iusto beatae. Esse delectus ut qui saepe sequi et. Sit quidem maxime facere provident quo. Harum et maiores rerum adipisci aliquid. Autem nulla deleniti ut minima facilis veritatis. Repellat voluptas tempora sed. Enim esse provident aut rem error velit. Ratione necessitatibus praesentium consequatur esse in. Doloribus ipsam velit doloribus. Qui voluptates excepturi sit mollitia placeat nesciunt. Omnis nihil corrupti fuga necessitatibus. Sunt officia provident voluptatem laborum. Amet accusamus in natus nihil pariatur omnis sunt. Natus minima assumenda ut et. Sit vel quasi doloribus unde aliquid fugit. Pariatur expedita non cumque esse. Vel quia quis repudiandae vel nam exercitationem. Quas nostrum culpa blanditiis ut maxime cumque. Labore ad dolore et reprehenderit.', 'posts/', 1, 2, 1, '2026-04-07 03:07:00', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(6, 'Inventore nemo quia quia iure.', 'inventore-nemo-quia-quia-iure', 'Nihil expedita rerum est voluptate dolorem ut. Debitis soluta accusantium commodi qui deserunt dolor sit aut. Aut ea voluptatem quas vel explicabo alias ut.', 'Harum quas ipsum aperiam sit possimus. Architecto quaerat laboriosam quam animi architecto dolores omnis. Praesentium quasi soluta tenetur veniam veniam hic. Omnis est sed possimus quos cumque. Qui rem nisi ex nihil nihil eum. Voluptatem fuga quia quia ea ut veniam. Labore aut sequi voluptas sunt distinctio iure deserunt deleniti. Non blanditiis saepe nostrum. Vero voluptatibus est rerum quo consequuntur. Nisi placeat ducimus laboriosam nihil architecto quod. Debitis laboriosam molestiae dolor blanditiis. Occaecati neque odio voluptatem odit ipsam totam. Sunt molestiae nihil iure hic. Vel nesciunt dolorum dolore numquam. Est amet dolorum atque et suscipit. Numquam sint eum rerum distinctio ut. Veniam sit itaque velit numquam tenetur. Velit occaecati ab est inventore. Maiores nulla ut assumenda porro ad dolorum. Quaerat enim ullam voluptatem adipisci pariatur. Veritatis vero velit provident nemo doloribus laboriosam voluptatibus.', 'posts/', 1, 3, 1, '2026-04-07 03:07:00', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(7, 'Deleniti modi eum quo est.', 'deleniti-modi-eum-quo-est', 'Animi fuga omnis omnis quia. Sint consectetur numquam sint quod quos.', 'Minus omnis aut quo vitae alias. Quia doloribus eius harum. Ut reprehenderit natus maxime eos voluptatum odio eum. Dolores voluptas ex sint iure dolorem eum. Vel sed asperiores qui sint officiis tempore. Et minus ratione vel deleniti voluptatem laborum in. Exercitationem quas commodi blanditiis voluptatum. Adipisci culpa asperiores ut fuga. Aut nisi aliquid ut repellendus eum nemo. Voluptates animi dolorem aliquid quibusdam in ducimus iusto. Quae nemo quibusdam aut voluptas quod laborum. Neque ad cum unde dolore veritatis quidem deserunt. Nobis ut non est maxime magnam repellat. Blanditiis autem culpa eos quaerat harum. Facilis in libero omnis. Consequatur perspiciatis omnis odit culpa. Minus laborum aut ea eum itaque sapiente. Quia aut exercitationem et reiciendis non quia animi. Nihil cupiditate nobis soluta est tenetur possimus dolor. Magnam quas voluptatem sit nulla.', 'posts/', 1, 4, 1, '2026-04-07 03:07:01', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(8, 'Et dolore magnam qui molestias nisi quia.', 'et-dolore-magnam-qui-molestias-nisi-quia', 'Illum vel omnis vitae non. Maiores porro quisquam natus. In voluptas optio incidunt sit occaecati.', 'Ut enim dolorem quidem mollitia. Voluptates saepe quam est aspernatur placeat. Perferendis provident necessitatibus vel cupiditate. Error tenetur quaerat est. Iste assumenda minus voluptatem id qui veritatis dolor enim. Mollitia sint unde iste nobis error fugit architecto. Ratione ut illo dolores. Sequi rerum accusantium perspiciatis voluptatum laborum sit maxime fugiat. Architecto neque debitis et omnis. Reprehenderit et a porro deserunt non magnam. Officiis impedit suscipit illum molestiae est porro. Sint sunt sed eos sed qui impedit. Sed nihil id optio. Numquam pariatur animi sit veritatis accusantium aperiam. Optio est aut cumque dolores ut. Neque quas ut a ex temporibus rerum eaque voluptas. Et aut magnam magni consectetur porro fugiat voluptatem rerum. Ipsam accusantium enim enim soluta nobis omnis ipsam voluptate. Minus consequuntur asperiores voluptate praesentium non illo explicabo saepe.', 'posts/', 1, 2, 1, '2026-04-07 03:07:01', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(9, 'Necessitatibus enim dolorum reiciendis eum sit eum.', 'necessitatibus-enim-dolorum-reiciendis-eum-sit-eum', 'Quasi eius at quae cupiditate. Dignissimos voluptate laboriosam alias dignissimos.', 'Numquam voluptatem doloremque earum soluta. Recusandae harum non numquam. Harum consequatur voluptas esse. Et nemo ut quisquam a eligendi et totam consectetur. Totam totam quis qui qui rerum. Modi dolores sunt dolor totam est. Ipsum corrupti soluta sed tempora delectus id. Odio incidunt tempora vel et ullam. Molestias autem magni error laboriosam est neque molestias. Nisi est earum tempore consequatur quia. Voluptas aut consequuntur nulla alias. Vero reprehenderit facere numquam facilis. Laborum quis quaerat odio aut rerum fugit omnis. Porro ratione enim molestiae ut. Sapiente consequatur ut molestiae voluptatem. Commodi beatae totam sit doloribus qui enim eum quia. A sint minima assumenda soluta repellat mollitia sit est. Ea laboriosam suscipit odit reprehenderit deleniti in voluptate.', 'posts/', 1, 5, 1, '2026-04-07 03:07:02', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(10, 'Quidem eum aut delectus velit quam atque culpa.', 'quidem-eum-aut-delectus-velit-quam-atque-culpa', 'Et maiores est et. Quasi dolores animi et non natus.', 'Dolores qui est ab eum iure eos earum sequi. Cupiditate voluptas aut qui. Incidunt culpa assumenda quis quisquam quia maxime quidem. Delectus facilis ut est voluptas ea exercitationem aspernatur. Possimus et natus exercitationem aut quia. Possimus sit dolorem a consectetur cumque et. Vel voluptas officia ut debitis rerum. Placeat impedit modi suscipit ut quae sint quia ut. Architecto sint rerum quae aut at omnis. Sequi quasi cum optio id placeat. Est fuga necessitatibus ut voluptate non. Delectus distinctio qui nihil. Nihil qui et et quo facere eum ipsa. Earum cum exercitationem autem sequi voluptates eos. Eos explicabo nostrum aut illum aut. Voluptates sed et unde error doloribus quo. Rerum velit dolorem sint ut dolorum qui explicabo. Omnis aliquid ipsa omnis explicabo. Beatae quam et hic id distinctio ratione. Quo impedit et officia aut dicta et omnis. Tenetur laboriosam esse dignissimos nobis blanditiis rerum modi. Maiores aut ut animi eos officia.', 'posts/', 1, 1, 0, '2026-04-07 03:07:02', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(11, 'Non sed ipsum laudantium corporis.', 'non-sed-ipsum-laudantium-corporis', 'Et et illo sit architecto reiciendis. Voluptatem quis quaerat et. Rerum quis iure aut.', 'Temporibus quia et eum perspiciatis ducimus. Corrupti cumque quis ipsa ipsam totam et. Quasi nesciunt at fugit sequi voluptas omnis saepe in. Voluptatem praesentium aspernatur qui et iusto cum sint. Laborum voluptates optio eos dolor illum cupiditate. Nisi aut odit odio eius voluptatum. Id earum fugit ut perspiciatis eius in harum. Sed incidunt est architecto laboriosam incidunt nostrum. Et ut molestias alias vel. Dolores occaecati nostrum quidem ut est suscipit nostrum. Repudiandae et distinctio quidem eos. Et nemo dignissimos quo sit. Ut qui explicabo aliquam neque. Saepe velit beatae aliquid. Veniam voluptatibus ut nulla qui. Ipsa voluptatem nobis quam est et. Rem fuga laboriosam enim ad corporis rem. Hic veritatis excepturi dolor ad placeat. Esse maxime dolores natus voluptatum. Est nobis non deleniti dolorum accusantium quae aut. Voluptas minima voluptas libero et voluptatibus voluptatibus ipsum.', 'posts/', 1, 2, 1, '2026-04-07 03:07:03', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(12, 'Cumque libero ea ipsa tempora nemo.', 'cumque-libero-ea-ipsa-tempora-nemo', 'Consequatur at delectus ab vero velit explicabo recusandae. Labore deserunt accusantium temporibus sit placeat consequatur.', 'Laborum blanditiis eum culpa. Accusantium quasi veritatis ut qui accusamus et. Commodi consequatur dignissimos rerum laboriosam adipisci. Iusto nemo nulla et odit in. Saepe asperiores quia dolorem quam aut libero. Voluptatem est labore sunt praesentium distinctio. Voluptas maiores in et eos harum est. Et quisquam nisi perferendis alias velit debitis et neque. Culpa labore quis aut eligendi maxime facilis. Hic voluptatem est quis omnis. Consequatur nobis officiis vel sint velit est. Repellendus eum vel itaque rerum. Tempore nihil et eveniet explicabo est quae. Eum deleniti dolorum repellat facilis nobis minima est. Explicabo quam veritatis accusantium. Voluptatem accusantium voluptatem id consequatur expedita eius qui. Aperiam doloremque quasi facere necessitatibus.', 'posts/', 1, 4, 1, '2026-04-07 03:07:03', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(13, 'Distinctio laboriosam laborum vel nemo natus placeat aspernatur a.', 'distinctio-laboriosam-laborum-vel-nemo-natus-placeat-aspernatur-a', 'Quis et repellat et atque qui distinctio nemo quod. Ratione aspernatur nostrum asperiores.', 'Mollitia velit voluptates distinctio. Adipisci non similique perspiciatis ipsa quaerat porro. Ad blanditiis aperiam consequuntur odit repudiandae dignissimos voluptatem. Et quo odit necessitatibus corporis ipsam. Qui et modi et ea. Excepturi facere ullam quasi dignissimos. Odio architecto rerum beatae unde eum eum. Eveniet et quam voluptatum nostrum neque et. Est voluptatum esse suscipit sunt vitae qui doloremque. Culpa voluptatibus nulla culpa id maxime alias. Qui rerum beatae aut sint quas sit aliquid voluptatem. Sunt nostrum ipsa dolores id ullam. Omnis eligendi architecto similique sint est. Quaerat est voluptatem eos ut aliquid. Tenetur optio a pariatur et sit ad maxime. Maxime laboriosam sunt ut aut nihil ut vel. Quia excepturi dicta sunt quia sit velit nemo. Aut natus eum inventore ut incidunt. Recusandae quidem totam omnis eum rerum debitis ullam. Accusamus dolorum temporibus assumenda facere officiis consequatur voluptatem omnis.', 'posts/', 1, 4, 1, '2026-04-07 03:07:04', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(14, 'Fuga sint illo dicta accusamus autem perspiciatis in.', 'fuga-sint-illo-dicta-accusamus-autem-perspiciatis-in', 'Sit sit pariatur sapiente tenetur enim eveniet hic. Repellat ex tempore excepturi dicta ut.', 'Aut voluptas voluptas quo debitis est. Sed officia quaerat dolor aspernatur doloremque aspernatur. Laborum vitae dolore distinctio repellendus libero cumque. Quia et eos illo et. Magnam ullam veniam sit consequatur sit sit est. Beatae velit molestias odit iste et aperiam. Sit assumenda ut illo eos exercitationem consequatur saepe. Cumque ut non consequuntur in nihil sit. Non dolores autem aut molestias repudiandae. Neque quod et in quam laborum minima. Consequuntur aperiam quaerat aperiam quibusdam praesentium distinctio. Fuga facilis modi possimus ullam qui. Exercitationem non quibusdam inventore qui in velit delectus. Soluta error nihil tempora neque voluptas et voluptatem. Quaerat facere dolorem quia quas labore ut id. Numquam vitae ea odit eum quasi. Autem consequatur corporis error et non impedit sapiente esse. At impedit quia accusamus a error id. Ipsa cum quo dolore suscipit. Voluptatibus ratione quisquam voluptatibus ut nihil quis.', 'posts/', 1, 1, 1, '2026-04-07 03:07:04', '2026-04-07 03:07:05', '2026-04-07 03:07:05'),
(15, 'Delectus sit ut sit eveniet.', 'delectus-sit-ut-sit-eveniet', 'Vel ut earum quo at voluptatum. Ut neque quam nostrum laboriosam vel.', 'Dolorem ut maiores non atque natus ut ex. Atque est nemo aut magni est. Nihil voluptatum quod excepturi ut autem. Maxime tenetur asperiores est earum illum modi adipisci. Tempore inventore voluptas exercitationem aperiam. Maxime similique nam non magnam consectetur. Voluptates quisquam rem facilis totam est. Cum quos maxime rerum velit eum officia. Incidunt veniam harum ad doloribus et. Voluptatibus labore voluptatem sit sint consequuntur rerum sequi cumque. Veniam in maxime libero aut. Error impedit earum natus. Quia eos et est sunt est aperiam. Et dolorem nesciunt aut laboriosam facere est. Distinctio quia dolorem ea deleniti. Autem doloremque non voluptatem vitae unde modi sit. Aut placeat sunt qui tenetur possimus cum nihil. Repellendus harum veniam ducimus odit sunt delectus iste eligendi. Aliquid rerum eos ea. A rerum accusamus autem placeat a magni. Atque quibusdam ut sunt recusandae earum possimus. Voluptatem est repellat doloremque.', 'posts/', 1, 3, 1, '2026-04-07 03:07:05', '2026-04-07 03:07:05', '2026-04-07 03:07:05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('ZCXcukpO4w1Ay3BemzLBOVHTXfjzI0PkGU2t5fVL', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSG56b3ZUdzdId3ZOMXBZWllpV044RjVqSE9Cem9mYTJra3Y3M3hyTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9jYXRlZ29yaWVzIjtzOjU6InJvdXRlIjtzOjIyOiJhZG1pbi5jYXRlZ29yaWVzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1775513334);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'User', 'user@example.com', NULL, '$2y$12$RF3teBzc66DUmoEjwDOqJumUvEqut01UxlEdO1stJR6q6iwb0KuPe', NULL, NULL, NULL, NULL, '2026-04-07 03:06:57', '2026-04-07 03:06:57');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indices de la tabla `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`),
  ADD KEY `posts_user_id_foreign` (`user_id`),
  ADD KEY `posts_category_id_foreign` (`category_id`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
