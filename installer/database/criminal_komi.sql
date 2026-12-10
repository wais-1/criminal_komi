-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: localhost:8889
-- Время создания: Дек 05 2026 г., 13:26
-- Версия сервера: 8.0.44
-- Версия PHP: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `criminal_komi`
--

-- --------------------------------------------------------

--
-- Структура таблицы `api_cache`
--

CREATE TABLE `api_cache` (
  `id` int NOT NULL,
  `cache_key` varchar(255) NOT NULL,
  `data` json NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime NOT NULL,
  `status` varchar(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `api_settings`
--

CREATE TABLE `api_settings` (
  `id` int NOT NULL,
  `api_name` varchar(50) NOT NULL,
  `url` varchar(500) NOT NULL,
  `timeout` int DEFAULT '10',
  `retry_count` int DEFAULT '3',
  `token_encrypted` text,
  `secret_encrypted` text,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `api_settings`
--

INSERT INTO `api_settings` (`id`, `api_name`, `url`, `timeout`, `retry_count`, `token_encrypted`, `secret_encrypted`, `updated_at`) VALUES
(1, 'DaData', 'https://cleaner.dadata.ru/api/v1/clean/address', 10, 3, NULL, NULL, '2026-12-02 21:56:36');

-- --------------------------------------------------------

--
-- Структура таблицы `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity` varchar(100) NOT NULL,
  `entity_id` int DEFAULT NULL,
  `details` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `audit_log`
--

INSERT INTO `audit_log` (`id`, `user_id`, `action`, `entity`, `entity_id`, `details`, `created_at`) VALUES
(1, 1, 'Экспорт данных в PDF', 'users', NULL, '{\"filename\": \"/Applications/MAMP/htdocs/criminal11/users_pdf.pdf\", \"records_count\": 5, \"format\": \"PDF\"}', '2026-12-05 09:42:48'),
(2, 1, 'Экспорт данных в CSV', 'users', NULL, '{\"filename\": \"/Users/daria/Desktop/qwe.csv\", \"records_count\": 1, \"format\": \"CSV\"}', '2026-12-05 09:46:03'),
(3, 1, 'Изменение статуса процесса', 'crime', 4, '{\"new_status\": \"Завершён\"}', '2026-12-05 09:47:58'),
(4, 1, 'Экспорт данных в PDF', 'users', NULL, '{\"filename\": \"/Users/daria/Desktop/users.pdf\", \"records_count\": 5, \"format\": \"PDF\"}', '2026-12-05 09:52:49'),
(5, 1, 'Разблокировка пользователя', 'user', 8, '{\"status\": \"Разблокирован\"}', '2026-12-05 09:55:28'),
(6, 1, 'Блокировка пользователя', 'user', 8, '{\"status\": \"Заблокирован\"}', '2026-12-05 10:01:02'),
(7, 1, 'Разблокировка пользователя', 'user', 8, '{\"status\": \"Разблокирован\"}', '2026-12-05 10:01:11'),
(8, 1, 'Блокировка пользователя', 'user', 7, '{\"status\": \"Заблокирован\"}', '2026-12-05 11:33:21');

-- --------------------------------------------------------

--
-- Структура таблицы `clue`
--

CREATE TABLE `clue` (
  `id` int NOT NULL COMMENT 'id улики',
  `name` varchar(100) DEFAULT NULL COMMENT 'название',
  `date` datetime DEFAULT NULL COMMENT 'дата нахождения',
  `type` enum('файлы и документы','сетевые логи','данные устройств','сообщения и переписки','геолокация') DEFAULT NULL COMMENT 'тип улики',
  `description` varchar(1000) DEFAULT NULL COMMENT 'описание',
  `id_crime` int NOT NULL COMMENT 'id преступления',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by_crime_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='улика';

--
-- Дамп данных таблицы `clue`
--

INSERT INTO `clue` (`id`, `name`, `date`, `type`, `description`, `id_crime`, `is_deleted`, `deleted_at`, `deleted_by_crime_id`) VALUES
(1, 'Запись с камеры домофона', '2026-02-14 00:00:00', 'данные устройств', 'Силуэты двух мужчин, выносящих тяжелый прямоугольный предмет в Сыктывкаре.', 1, 0, NULL, NULL),
(2, 'Распечатка звонков', '2026-03-02 00:00:00', 'сообщения и переписки', 'Детализация переговоров подозреваемого за час до налета в Воркуте.', 2, 0, NULL, NULL),
(3, 'Логи GPS-трекера', '2025-11-12 00:00:00', 'геолокация', 'Данные с бортового компьютера брошенного в лесу трактора под Ухтой.', 3, 0, NULL, NULL),
(4, 'Видеозапись из вокзала', '2026-05-21 00:00:00', 'данные устройств', 'Запись с камер наблюдения на перроне вокзала Печоры.', 4, 0, NULL, NULL),
(7, 'test', '2026-01-02 00:00:00', 'сообщения и переписки', 'test', 8, 1, '2026-12-05 15:18:55', 8);

-- --------------------------------------------------------

--
-- Структура таблицы `crime`
--

CREATE TABLE `crime` (
  `id` int NOT NULL COMMENT 'id преступления',
  `name` varchar(50) NOT NULL COMMENT 'название',
  `mini_description` varchar(100) DEFAULT NULL COMMENT 'краткое описание для карточки',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT 'описание для страницы',
  `date` datetime DEFAULT NULL COMMENT 'дата и время',
  `status` enum('открыто','закрыто','приостановлено') NOT NULL COMMENT 'статус дела',
  `type` enum('против личности','против собственности','в сфере экономики','против общественной деятельности','против здоровья населения','киберпреступления','государственные и должностные','военные преступления') NOT NULL COMMENT 'тип',
  `security_level` enum('особой важности','совершенно секретно','секретно','для служебного пользования','несекретно') NOT NULL COMMENT 'уровень секретности',
  `id_crime_location` int DEFAULT NULL COMMENT 'id места преступления',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` datetime DEFAULT NULL,
  `business_status` enum('Новый','В работе','Завершён') DEFAULT 'Новый'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='преступление';

--
-- Дамп данных таблицы `crime`
--

INSERT INTO `crime` (`id`, `name`, `mini_description`, `description`, `date`, `status`, `type`, `security_level`, `id_crime_location`, `is_deleted`, `deleted_at`, `business_status`) VALUES
(1, 'Кража в особо крупном', 'Похищение сейфа из квартиры', 'Объектом преступного посягательства стал небольшой металлический сейф, принадлежавший местному жителю. Мужчина временно хранил свои сбережения в квартире своей матери, рассчитывая на безопасность родительского дома. О наличии тайника и его содержимом достоверно знала 36-летняя бывшая супруга потерпевшего, ранее уже имевшая судимость. Из-за накопившихся долговых обязательств женщина решилась на спланированное ограбление.\nДля реализации умысла злоумышленница использовала доверие родственников. Она встретилась со своей падчерицей и обманным путем выведала у нее ключи от квартиры бывшей свекрови.Выбрав момент, когда пожилая женщина отсутствовала дома, фигурантка беспрепятственно открыла входную дверь чужими ключами и проникла в жилище. Из-за небольших габаритов сейфа ей не пришлось вскрывать его на месте: она просто вынесла его из квартиры, незаметно покинув многоэтажку.\nОказавшись на улице с закрытым металлическим ящиком, сыктывкарка столкнулась со сложной технической задачей. Не имея навыков взлома, она решила привлечь профессионала «втемную»:\n1. Поиск мастера: Через интернет-объявления она нашла специалиста по аварийному вскрытию замков.\n2. Легенда: Мастеру женщина заявила, что сейф принадлежит лично ей, а ключи или код от него утеряны.\n3. Вскрытие: Ничего не подозревающий специалист за денежное вознаграждение открыл запирающий механизм и уехал.\nВнутри сейфа находились личные накопления экс-супруга в размере 248 000 рублей.', '2026-02-14 03:20:00', 'открыто', 'против собственности', 'несекретно', 1, 0, NULL, 'Завершён'),
(2, 'Ограбление ювелирного', 'Налет на салон Золото Ямала', 'Вооруженное нападение двух лиц в масках на торговый павильон в Воркуте.', '2026-03-01 19:45:00', 'открыто', 'против собственности', 'для служебного пользования', 2, 0, NULL, 'В работе'),
(3, 'Незаконная добыча сырья', 'Незаконная вырубка леса под Ухтой', 'Обнаружена нелегальная делянка ценных пород древесины промышленного масштаба.', '2025-11-10 10:00:00', 'приостановлено', 'в сфере экономики', 'несекретно', 3, 0, NULL, 'Завершён'),
(4, 'Похищение человека', 'Задержание на перроне Печоры', 'Принудительное удержание и транспортировка свидетеля по крупному делу.', '2026-05-20 14:15:00', 'закрыто', 'против личности', 'секретно', 4, 0, NULL, 'Завершён'),
(8, 'test', 'testtesttest', 'testtesttesttesttesttesttest', '2026-01-01 00:00:00', 'закрыто', 'военные преступления', 'несекретно', 6, 1, '2026-12-05 15:18:55', 'Завершён'),
(9, 'Кража', 'Кража имущества', 'Совершена кража личного имущества', '2026-12-01 00:00:00', 'открыто', 'против личности', 'особой важности', NULL, 0, NULL, 'Новый');

-- --------------------------------------------------------

--
-- Структура таблицы `crime_location`
--

CREATE TABLE `crime_location` (
  `id` int NOT NULL,
  `coordinates` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `district` varchar(100) NOT NULL,
  `object_type` enum('Жилые помещения','Коммерческие и общественные объекты','Открытая местность','Транспортная инфраструктура и транспорт','Виртуальное пространство') NOT NULL,
  `deleted_by_crime_id` int DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='место преступления';

--
-- Дамп данных таблицы `crime_location`
--

INSERT INTO `crime_location` (`id`, `coordinates`, `address`, `district`, `object_type`, `deleted_by_crime_id`, `is_deleted`, `deleted_at`) VALUES
(1, '61.6688, 50.8364', 'г. Сыктывкар, ул. Коммунистическая, д. 25', 'Центральный', 'Жилые помещения', NULL, 0, NULL),
(2, '67.5004, 64.0487', 'г. Воркута, ул. Ленина, д. 38', 'Шахтерский район', 'Коммерческие и общественные объекты', NULL, 0, NULL),
(3, '63.5642, 53.6828', 'г. Ухта, лесной массив вблизи речного порта', 'Пригородный', 'Открытая местность', NULL, 0, NULL),
(4, '65.1322, 57.2185', 'г. Печора, ж/д станция Печора-1', 'Привокзальный', 'Транспортная инфраструктура и транспорт', NULL, 0, NULL),
(5, 'wert', 'wewf', 'rfrf', 'Открытая местность', 5, 1, '2026-10-30 11:51:13'),
(6, 'test', 'test', 'test', 'Транспортная инфраструктура и транспорт', 8, 1, '2026-12-05 15:18:55');

-- --------------------------------------------------------

--
-- Структура таблицы `criminal_case`
--

CREATE TABLE `criminal_case` (
  `id` int NOT NULL COMMENT 'id УД',
  `case_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'номер дела',
  `opening_date` datetime DEFAULT NULL COMMENT 'дата открытия',
  `closing_date` datetime DEFAULT NULL COMMENT 'дата закрытия',
  `article` varchar(200) DEFAULT NULL COMMENT 'статья',
  `id_interrogation_record` int DEFAULT NULL COMMENT 'id протокола допроса',
  `id_investigator` int DEFAULT NULL COMMENT 'id следователя',
  `id_crime` int DEFAULT NULL COMMENT 'id преступления',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by_crime_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='уголовное дело';

--
-- Дамп данных таблицы `criminal_case`
--

INSERT INTO `criminal_case` (`id`, `case_number`, `opening_date`, `closing_date`, `article`, `id_interrogation_record`, `id_investigator`, `id_crime`, `is_deleted`, `deleted_at`, `deleted_by_crime_id`) VALUES
(1, '126/01', '2026-02-14 00:00:00', NULL, 'ст. 158 ч. 4 УК РФ (Кража)', 1, 1, 1, 0, NULL, NULL),
(2, '126/02', '2026-03-01 00:00:00', NULL, 'ст. 162 ч. 2 УК РФ (Разбой)', 2, 2, 2, 0, NULL, NULL),
(3, '125/48', '2025-11-11 00:00:00', NULL, 'ст. 260 ч. 3 УК РФ (Незаконная рубка)', 3, 3, 3, 0, NULL, NULL),
(4, '126/19', '2026-05-21 00:00:00', '2026-08-10 00:00:00', 'ст. 126 ч. 2 УК РФ (Похищение)', 4, 4, 4, 0, NULL, NULL),
(6, '345/8', '2021-09-12 00:00:00', '2022-06-13 00:00:00', 'qwertyuiop', NULL, NULL, NULL, 0, NULL, NULL),
(8, 'test', '2000-01-01 00:00:00', '2000-01-01 00:00:00', 'test', NULL, NULL, NULL, 0, NULL, NULL),
(9, '123/45', '2026-01-02 00:00:00', '2026-01-05 00:00:00', 'test', NULL, 4, 8, 1, '2026-12-05 15:18:55', 8);

-- --------------------------------------------------------

--
-- Структура таблицы `import_history`
--

CREATE TABLE `import_history` (
  `id` int NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `imported_count` int NOT NULL DEFAULT '0',
  `error_count` int NOT NULL DEFAULT '0',
  `imported_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `interrogation_record`
--

CREATE TABLE `interrogation_record` (
  `id` int NOT NULL COMMENT 'id протокола',
  `text` varchar(1000) DEFAULT NULL COMMENT 'текст показаний',
  `audio_url` varchar(512) DEFAULT NULL COMMENT 'путь к аудио файлу',
  `video_url` varchar(512) DEFAULT NULL COMMENT 'путь к видео файлу',
  `date` datetime DEFAULT NULL COMMENT 'дата и время',
  `id_witness` int DEFAULT NULL,
  `id_victim` int DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by_crime_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='протокол допроса';

--
-- Дамп данных таблицы `interrogation_record`
--

INSERT INTO `interrogation_record` (`id`, `text`, `audio_url`, `video_url`, `date`, `id_witness`, `id_victim`, `is_deleted`, `deleted_at`, `deleted_by_crime_id`) VALUES
(1, 'Свидетель Томов подтверждает, что видел Бабикова около подъезда потерпевшего Морозова в ночь кражи.', 'audios/int_01.mp3', 'videos/int_01.mp4', '2026-02-15 11:00:00', 1, 1, 0, NULL, NULL),
(2, 'Потерпевшая Попова детально описала комплекцию нападавшего на ювелирный салон.', 'audios/int_02.mp3', NULL, '2026-03-02 14:30:00', NULL, 2, 0, NULL, NULL),
(3, 'Свидетель Дуркин путается в показаниях относительно номеров лесовозов под Ухтой.', 'audios/int_03.mp3', 'videos/int_03.mp4', '2025-11-15 16:20:00', 3, NULL, 0, NULL, NULL),
(4, 'Потерпевший Габов опознал Куратова как организатора его захвата на станции Печора.', 'audios/int_04.mp3', 'videos/int_04.mp4', '2026-05-22 09:15:00', NULL, 4, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `investigator`
--

CREATE TABLE `investigator` (
  `id` int NOT NULL COMMENT 'id следователя',
  `full_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'ФИО',
  `id_card_number` varchar(100) DEFAULT NULL COMMENT 'номер удостоверения',
  `department` varchar(100) DEFAULT NULL COMMENT 'отдел',
  `job_title` varchar(100) DEFAULT NULL COMMENT 'должность',
  `rank` varchar(100) DEFAULT NULL COMMENT 'звание',
  `id_user` int NOT NULL COMMENT 'id пользователя для входа'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='следователь';

--
-- Дамп данных таблицы `investigator`
--

INSERT INTO `investigator` (`id`, `full_name`, `id_card_number`, `department`, `job_title`, `rank`, `id_user`) VALUES
(1, 'Пыстин Александр Иванович', 'УД-112233', 'СУ СК РФ по Республике Коми', 'Старший следователь по ОВД', 'Майор юстиции', 2),
(2, 'Чупрова Анна Владимировна', 'УД-445566', 'ОМВД России по г. Воркуте', 'Следователь', 'Капитан юстиции', 2),
(3, 'Немчинов Егор Михайлович', 'УД-778899', 'СУ СК РФ по г. Ухта', 'Следователь-криминалист', 'Старший лейтенант юстиции', 2),
(4, 'Рочева Ольга Алексеевна', 'УД-001122', 'Печорский линейный отдел МВД', 'Старший следователь', 'Подполковник юстиции', 2);

-- --------------------------------------------------------

--
-- Структура таблицы `notification_settings`
--

CREATE TABLE `notification_settings` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `system_notifications` tinyint(1) DEFAULT '1',
  `error_notifications` tinyint(1) DEFAULT '1',
  `data_notifications` tinyint(1) DEFAULT '1',
  `api_notifications` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `notification_settings`
--

INSERT INTO `notification_settings` (`id`, `user_id`, `system_notifications`, `error_notifications`, `data_notifications`, `api_notifications`) VALUES
(1, 1, 1, 1, 1, 1),
(4, 6, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `password_reset_requests`
--

CREATE TABLE `password_reset_requests` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `status` enum('pending','completed') DEFAULT 'pending',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `password_reset_requests`
--

INSERT INTO `password_reset_requests` (`id`, `user_id`, `status`, `created_at`, `completed_at`) VALUES
(1, 9, 'completed', '2026-11-21 00:28:37', '2026-11-21 18:21:49');

-- --------------------------------------------------------

--
-- Структура таблицы `processes`
--

CREATE TABLE `processes` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` enum('Новый','В работе','Завершён') DEFAULT 'Новый',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `processes`
--

INSERT INTO `processes` (`id`, `name`, `status`, `created_at`) VALUES
(1, 'Обработка заявления', 'Новый', '2026-11-30 13:37:50'),
(2, 'Расследование преступления', 'Новый', '2026-11-30 13:37:50'),
(3, 'Проверка данных', 'Новый', '2026-11-30 13:37:50'),
(4, 'Закрытие дела', 'Новый', '2026-11-30 13:37:50');

-- --------------------------------------------------------

--
-- Структура таблицы `role`
--

CREATE TABLE `role` (
  `id` int NOT NULL COMMENT 'id роли',
  `name` varchar(50) NOT NULL COMMENT 'название'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='роль пользователя';

--
-- Дамп данных таблицы `role`
--

INSERT INTO `role` (`id`, `name`) VALUES
(1, 'Администратор'),
(2, 'Следователь'),
(5, 'user');

-- --------------------------------------------------------

--
-- Структура таблицы `role_requests`
--

CREATE TABLE `role_requests` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `requested_role_id` int NOT NULL,
  `status` enum('pending','completed','rejected') DEFAULT 'pending',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `role_requests`
--

INSERT INTO `role_requests` (`id`, `user_id`, `requested_role_id`, `status`, `created_at`, `completed_at`) VALUES
(1, 6, 2, 'completed', '2026-11-21 18:19:14', '2026-11-21 18:40:10'),
(2, 6, 2, 'completed', '2026-11-21 19:23:46', '2026-11-21 19:24:17'),
(3, 6, 5, 'completed', '2026-11-21 19:31:44', '2026-11-21 19:32:10');

-- --------------------------------------------------------

--
-- Структура таблицы `schema_migrations`
--

CREATE TABLE `schema_migrations` (
  `id` int NOT NULL,
  `version` varchar(100) NOT NULL,
  `applied_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `schema_migrations`
--

INSERT INTO `schema_migrations` (`id`, `version`, `applied_at`) VALUES
(1, '001_initial_schema.sql', '2026-12-05 15:31:39'),
(2, '002_add_import_history.sql', '2026-12-05 15:37:24'),
(3, '003_add_api_cache.sql', '2026-12-05 15:37:24');

-- --------------------------------------------------------

--
-- Структура таблицы `suspect`
--

CREATE TABLE `suspect` (
  `id` int NOT NULL COMMENT 'id подозреваемого',
  `full_name` varchar(100) DEFAULT NULL COMMENT 'ФИО',
  `img_url` varchar(200) DEFAULT NULL COMMENT 'фото',
  `birth_date` date DEFAULT NULL COMMENT 'дата рождения',
  `distinguishing_marks` varchar(200) DEFAULT NULL COMMENT 'особые приметы',
  `status` enum('в розыске','задержан','осужден') DEFAULT NULL COMMENT 'статус'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='подозреваемый';

--
-- Дамп данных таблицы `suspect`
--

INSERT INTO `suspect` (`id`, `full_name`, `img_url`, `birth_date`, `distinguishing_marks`, `status`) VALUES
(1, 'Бабиков Илья Сергеевич', 'http://mvd-komi.ru', '1992-05-14', 'Татуировка в виде волка на левом плече, шрам над правой бровью.', 'в розыске'),
(2, 'Рочев Николай Валерьевич', 'http://mvd-komi.ru', '1988-11-23', 'Хромает на правую ногу, носит крупные оптические очки.', 'задержан'),
(3, 'Шуктомов Петр Алексеевич', 'http://mvd-komi.ru', '1995-01-07', 'Рост около 195 см, отсутствует фаланга указательного пальца правой руки.', 'в розыске'),
(4, 'Куратов Андрей Дмитриевич', 'http://mvd-komi.ru', '1981-08-30', 'Седые виски, шрам от ожога на левой кисти.', 'осужден'),
(6, 'Иванов Иван Иванович', '', '1999-06-23', 'татуировка на лице над бровью в виде трех шестерок', 'задержан'),
(7, 'qwerty', '', '2000-01-01', 'qwerty', 'задержан'),
(8, 'test test test', '', '1999-04-12', 'test', 'задержан');

-- --------------------------------------------------------

--
-- Структура таблицы `suspect_crime`
--

CREATE TABLE `suspect_crime` (
  `id_suspect` int NOT NULL COMMENT 'id подозреваемого',
  `id_crime` int NOT NULL COMMENT 'id преступления',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by_crime_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='преступления подозреваемого';

--
-- Дамп данных таблицы `suspect_crime`
--

INSERT INTO `suspect_crime` (`id_suspect`, `id_crime`, `is_deleted`, `deleted_at`, `deleted_by_crime_id`) VALUES
(1, 1, 0, NULL, NULL),
(2, 2, 0, NULL, NULL),
(3, 3, 0, NULL, NULL),
(4, 4, 0, NULL, NULL),
(8, 8, 1, '2026-12-05 15:18:55', 8);

-- --------------------------------------------------------

--
-- Структура таблицы `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL COMMENT 'id пользователя',
  `login` varchar(100) NOT NULL COMMENT 'логин',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'пароль',
  `id_role` int NOT NULL COMMENT 'id роли',
  `totp_secret` text,
  `totp_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `must_change_password` tinyint(1) NOT NULL DEFAULT '0',
  `failed_attempts` int NOT NULL DEFAULT '0',
  `locked_until` datetime DEFAULT NULL,
  `is_blocked` int NOT NULL COMMENT 'заблокирован или нет'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='пользователь';

--
-- Дамп данных таблицы `user`
--

INSERT INTO `user` (`id`, `login`, `password`, `id_role`, `totp_secret`, `totp_enabled`, `must_change_password`, `failed_attempts`, `locked_until`, `is_blocked`) VALUES
(1, 'admin_komi', '$argon2id$v=19$m=65536,t=3,p=4$7qYUD0U/+Yh9aMLAkoDpUw$tZFMWEu4WpPDK40l+jeh0wvrBYA1Lawqpq3bvYWcDgU', 1, 'LDF3GJ3XVVTZ5AUHCOFT3XQPY7QGHV6P', 1, 0, 0, NULL, 0),
(2, 'pystin_inv', '$argon2id$v=19$m=65536,t=3,p=4$UtmGsjdg1jeje+XNoVuekA$MuF2gk2z89a5XDOnKkPl9Bo22XaPndiW8kNw1EO0RaQ', 2, 'HMTFZ5MHGROQESOVGEMO5CTRVXJGTUPK', 1, 0, 0, NULL, 0),
(5, 'test_user', '$argon2id$v=19$m=65536,t=3,p=4$Hx52MngjzNaEW4HMP3AhYw$hthJFthQel5eYG5+Y2snCgOFirbAYXHyO66eAz8O1zQ', 5, NULL, 0, 0, 0, NULL, 0),
(6, 'qwe', '$argon2id$v=19$m=65536,t=3,p=4$LKzQ485nguT0KV/aGiTu9w$Uvi2SiKp7Zz5WhQlPkBRvpekqkleb9STSgTm0EguZf4', 5, '5VUZNNPLS4B5AGL26WRMUPQQQEU6DZHN', 1, 0, 0, NULL, 0),
(7, 'qwerty', '$argon2id$v=19$m=65536,t=3,p=4$lH2GxvwDvJADmX/eayCUQQ$aZ1hHaGfovvl+WXTyr9ZBt7VahlvhvJ8OnToaJHlmdw', 5, NULL, 0, 0, 0, NULL, 1),
(8, 'test_user_2', '$argon2id$v=19$m=65536,t=3,p=4$8JUDz0iYckZ23NXgFKkR8w$Uin5ib2EcFl/V+4QnNwSMZ3Chhu7KU5najEcVhV1SP4', 5, NULL, 0, 0, 0, NULL, 0),
(9, 'qwerty_test', '$argon2id$v=19$m=65536,t=3,p=4$0BPbYoFQalMh6Mb6YqbvaQ$U04EL/oE/r0xXa/rbw3e1nLwFoLjoTz+7vtCXWtjidI', 5, NULL, 0, 0, 0, NULL, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `user_recovery_codes`
--

CREATE TABLE `user_recovery_codes` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `code_hash` varchar(255) NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `user_recovery_codes`
--

INSERT INTO `user_recovery_codes` (`id`, `user_id`, `code_hash`, `used_at`, `created_at`) VALUES
(1, 6, '$argon2id$v=19$m=65536,t=3,p=4$pwdPERfG+Nd/ykrmi0+fmA$rz3IAH3rXva/qwT20e/ZKLBy4QBLPouk8VyKyhn+IS4', '2026-11-20 23:55:09', '2026-11-20 23:49:06'),
(2, 6, '$argon2id$v=19$m=65536,t=3,p=4$kzTqsRdtoloHVLzb8qznSQ$O66rt7ZSE8sgJqeCK4d42WFvzP1uvPbY0gjETcNjbls', NULL, '2026-11-20 23:49:06'),
(3, 6, '$argon2id$v=19$m=65536,t=3,p=4$Gz+echgTkf2mRoyWmj5isg$yraSGT9bVQFAd8dRpYSdwwMDcULa83sggJ+vsuPwDPk', NULL, '2026-11-20 23:49:06'),
(4, 6, '$argon2id$v=19$m=65536,t=3,p=4$kg49W7PBTKGrykEHOGgxhw$79/Hu9mLjMus9dilni2POwlDBCI8Wcjv4w0G/LUc1+E', NULL, '2026-11-20 23:49:06'),
(5, 6, '$argon2id$v=19$m=65536,t=3,p=4$5rCtUqBhV+tajUPA4HNouw$GWC1LU8m4riPmMGbWF/y4XmJRoixJ6XUA98kgDPhPxo', NULL, '2026-11-20 23:49:06'),
(6, 6, '$argon2id$v=19$m=65536,t=3,p=4$anUuC/q9qOvUA9keVZlx1w$/fAug30XAOb3tqgcjcA9sxxbjx9hlb131lSCLKojkFs', NULL, '2026-11-20 23:49:06'),
(7, 6, '$argon2id$v=19$m=65536,t=3,p=4$YTNegdGtDRZoechFcwygEA$JYgzpgYN2utktlQqJi8SBBYBjV+67GD5+jvCeFrmXVc', NULL, '2026-11-20 23:49:07'),
(8, 6, '$argon2id$v=19$m=65536,t=3,p=4$ludE1gUo3I6mssF8IAx2QQ$AbNwRBtc9AEK9pP8Hn/J2hxEwA1PnSdMBSFFpxqqPek', NULL, '2026-11-20 23:49:07'),
(9, 6, '$argon2id$v=19$m=65536,t=3,p=4$Y7Q6v8BreteOE6eygx6uDw$FWWqhvVw6S0Klpwv0tyKiKmy/4NmH6mLvop/NKc4T6c', NULL, '2026-11-20 23:49:07'),
(10, 6, '$argon2id$v=19$m=65536,t=3,p=4$Hx5FIBrQqD7FliXtCCYYgg$P9KsRZ7tNmmcCJGSru8yEtq3eK5YAAr66efBKFtDATU', NULL, '2026-11-20 23:49:07');

-- --------------------------------------------------------

--
-- Структура таблицы `victim`
--

CREATE TABLE `victim` (
  `id` int NOT NULL COMMENT 'id потерпевшего',
  `full_name` varchar(100) DEFAULT NULL COMMENT 'ФИО',
  `birth_date` datetime DEFAULT NULL COMMENT 'дата рождения',
  `severity` varchar(50) DEFAULT NULL COMMENT 'степень тяжести',
  `protection_statuses` enum('На рассмотрении','Активен (Под защитой)','Приостановлен','Завершен (Меры сняты)','Отказано') DEFAULT NULL COMMENT 'статус защиты'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='потерпевший';

--
-- Дамп данных таблицы `victim`
--

INSERT INTO `victim` (`id`, `full_name`, `birth_date`, `severity`, `protection_statuses`) VALUES
(1, 'Морозов Артур Витальевич', '1974-03-12 00:00:00', 'Материальный ущерб', 'Отказано'),
(2, 'Попова Елена Николаевна', '1985-09-18 00:00:00', 'Психологическая травма', 'На рассмотрении'),
(3, 'Министерство природных ресурсов РК', '1991-01-01 00:00:00', 'Крупный экологический ущерб', 'Отказано'),
(4, 'Габов Леонид Аркадьевич', '2001-06-25 00:00:00', 'Легкий вред здоровью', 'Завершен (Меры сняты)'),
(5, 'Polina', '2000-01-01 00:00:00', '', 'Отказано');

-- --------------------------------------------------------

--
-- Структура таблицы `witness`
--

CREATE TABLE `witness` (
  `id` int NOT NULL COMMENT 'id свидетеля',
  `full_name` varchar(100) DEFAULT NULL COMMENT 'ФИО',
  `witness_reliability_levels` enum('Абсолютно надежный','Условно надежный','Низкий уровень надежности','Свидетель «с чужих слов»','Скомпрометированный') DEFAULT NULL COMMENT 'уровень надежности',
  `program_stages` enum('Инициирование','Активная фаза','Адаптация','Экстренная эвакуация','Завершение') DEFAULT NULL COMMENT 'программа защиты'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='свидетель';

--
-- Дамп данных таблицы `witness`
--

INSERT INTO `witness` (`id`, `full_name`, `witness_reliability_levels`, `program_stages`) VALUES
(1, 'Томов Василий Петрович', 'Абсолютно надежный', 'Активная фаза'),
(2, 'Канева Мария Игоревна', 'Условно надежный', 'Инициирование'),
(3, 'Дуркин Алексей Федорович', 'Низкий уровень надежности', 'Завершение'),
(4, 'Терентьев Семен Степанович', 'Свидетель «с чужих слов»', 'Экстренная эвакуация'),
(5, 'qwerty', 'Свидетель «с чужих слов»', 'Адаптация');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `api_cache`
--
ALTER TABLE `api_cache`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cache_key` (`cache_key`);

--
-- Индексы таблицы `api_settings`
--
ALTER TABLE `api_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `api_name` (`api_name`);

--
-- Индексы таблицы `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `clue`
--
ALTER TABLE `clue`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_crime` (`id_crime`);

--
-- Индексы таблицы `crime`
--
ALTER TABLE `crime`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_crime_location` (`id_crime_location`),
  ADD KEY `idx_crime_date` (`date`),
  ADD KEY `idx_crime_type` (`type`),
  ADD KEY `idx_crime_status` (`status`),
  ADD KEY `idx_crime_is_deleted` (`is_deleted`),
  ADD KEY `idx_crime_name` (`name`);

--
-- Индексы таблицы `crime_location`
--
ALTER TABLE `crime_location`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_crime_location_district` (`district`);

--
-- Индексы таблицы `criminal_case`
--
ALTER TABLE `criminal_case`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_interrogation_record` (`id_interrogation_record`),
  ADD KEY `id_investigator` (`id_investigator`),
  ADD KEY `id_criminal_case` (`id_crime`);

--
-- Индексы таблицы `import_history`
--
ALTER TABLE `import_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `interrogation_record`
--
ALTER TABLE `interrogation_record`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_witness` (`id_witness`),
  ADD KEY `id_victim` (`id_victim`);

--
-- Индексы таблицы `investigator`
--
ALTER TABLE `investigator`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`);

--
-- Индексы таблицы `notification_settings`
--
ALTER TABLE `notification_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Индексы таблицы `password_reset_requests`
--
ALTER TABLE `password_reset_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `processes`
--
ALTER TABLE `processes`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `role_requests`
--
ALTER TABLE `role_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `requested_role_id` (`requested_role_id`);

--
-- Индексы таблицы `schema_migrations`
--
ALTER TABLE `schema_migrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `version` (`version`);

--
-- Индексы таблицы `suspect`
--
ALTER TABLE `suspect`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_suspect_status` (`status`);

--
-- Индексы таблицы `suspect_crime`
--
ALTER TABLE `suspect_crime`
  ADD KEY `id_suspect` (`id_suspect`),
  ADD KEY `id_crime` (`id_crime`);

--
-- Индексы таблицы `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_role` (`id_role`);

--
-- Индексы таблицы `user_recovery_codes`
--
ALTER TABLE `user_recovery_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `victim`
--
ALTER TABLE `victim`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `witness`
--
ALTER TABLE `witness`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `api_cache`
--
ALTER TABLE `api_cache`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `api_settings`
--
ALTER TABLE `api_settings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `clue`
--
ALTER TABLE `clue`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id улики', AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `crime`
--
ALTER TABLE `crime`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id преступления', AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT для таблицы `crime_location`
--
ALTER TABLE `crime_location`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `criminal_case`
--
ALTER TABLE `criminal_case`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id УД', AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT для таблицы `import_history`
--
ALTER TABLE `import_history`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `interrogation_record`
--
ALTER TABLE `interrogation_record`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id протокола', AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `investigator`
--
ALTER TABLE `investigator`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id следователя', AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `notification_settings`
--
ALTER TABLE `notification_settings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `password_reset_requests`
--
ALTER TABLE `password_reset_requests`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `processes`
--
ALTER TABLE `processes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `role`
--
ALTER TABLE `role`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id роли', AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `role_requests`
--
ALTER TABLE `role_requests`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `schema_migrations`
--
ALTER TABLE `schema_migrations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `suspect`
--
ALTER TABLE `suspect`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id подозреваемого', AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id пользователя', AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT для таблицы `user_recovery_codes`
--
ALTER TABLE `user_recovery_codes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT для таблицы `victim`
--
ALTER TABLE `victim`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id потерпевшего', AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `witness`
--
ALTER TABLE `witness`
  MODIFY `id` int NOT NULL AUTO_INCREMENT COMMENT 'id свидетеля', AUTO_INCREMENT=6;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL;

--
-- Ограничения внешнего ключа таблицы `clue`
--
ALTER TABLE `clue`
  ADD CONSTRAINT `clue_ibfk_1` FOREIGN KEY (`id_crime`) REFERENCES `crime` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `crime`
--
ALTER TABLE `crime`
  ADD CONSTRAINT `crime_ibfk_1` FOREIGN KEY (`id_crime_location`) REFERENCES `crime_location` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `criminal_case`
--
ALTER TABLE `criminal_case`
  ADD CONSTRAINT `criminal_case_ibfk_1` FOREIGN KEY (`id_interrogation_record`) REFERENCES `interrogation_record` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `criminal_case_ibfk_2` FOREIGN KEY (`id_investigator`) REFERENCES `investigator` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `criminal_case_ibfk_3` FOREIGN KEY (`id_crime`) REFERENCES `crime` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `import_history`
--
ALTER TABLE `import_history`
  ADD CONSTRAINT `import_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL;

--
-- Ограничения внешнего ключа таблицы `interrogation_record`
--
ALTER TABLE `interrogation_record`
  ADD CONSTRAINT `interrogation_record_ibfk_1` FOREIGN KEY (`id_victim`) REFERENCES `victim` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `interrogation_record_ibfk_2` FOREIGN KEY (`id_witness`) REFERENCES `witness` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `investigator`
--
ALTER TABLE `investigator`
  ADD CONSTRAINT `investigator_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `notification_settings`
--
ALTER TABLE `notification_settings`
  ADD CONSTRAINT `notification_settings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `password_reset_requests`
--
ALTER TABLE `password_reset_requests`
  ADD CONSTRAINT `password_reset_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);

--
-- Ограничения внешнего ключа таблицы `role_requests`
--
ALTER TABLE `role_requests`
  ADD CONSTRAINT `role_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `role_requests_ibfk_2` FOREIGN KEY (`requested_role_id`) REFERENCES `role` (`id`);

--
-- Ограничения внешнего ключа таблицы `suspect_crime`
--
ALTER TABLE `suspect_crime`
  ADD CONSTRAINT `suspect_crime_ibfk_1` FOREIGN KEY (`id_crime`) REFERENCES `crime` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `suspect_crime_ibfk_2` FOREIGN KEY (`id_suspect`) REFERENCES `suspect` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `user_ibfk_1` FOREIGN KEY (`id_role`) REFERENCES `role` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `user_recovery_codes`
--
ALTER TABLE `user_recovery_codes`
  ADD CONSTRAINT `user_recovery_codes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
