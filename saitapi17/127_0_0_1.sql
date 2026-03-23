-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Мар 19 2026 г., 11:59
-- Версия сервера: 8.0.24
-- Версия PHP: 8.1.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `animal_shelter`
--
CREATE DATABASE IF NOT EXISTS `animal_shelter` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `animal_shelter`;

-- --------------------------------------------------------

--
-- Структура таблицы `adoption_applications`
--

CREATE TABLE `adoption_applications` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `animal_id` int NOT NULL,
  `application_text` text,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `animals`
--

CREATE TABLE `animals` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` enum('cat','dog','other') NOT NULL,
  `breed` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` enum('male','female') DEFAULT NULL,
  `size` enum('small','medium','large') DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `description` text,
  `status` enum('available','reserved','adopted') DEFAULT 'available',
  `vaccination` tinyint(1) DEFAULT '0',
  `sterilized` tinyint(1) DEFAULT '0',
  `special_needs` tinyint(1) DEFAULT '0',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `animals`
--

INSERT INTO `animals` (`id`, `name`, `type`, `breed`, `age`, `gender`, `size`, `color`, `description`, `status`, `vaccination`, `sterilized`, `special_needs`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Барсик', 'cat', 'Дворовая', 3, 'male', 'medium', 'Рыжий', 'Ласковый и игривый котик, любит играть с игрушками и спать на диване.', 'available', 1, 1, 0, NULL, '2026-02-25 07:52:46', '2026-02-25 07:52:46'),
(2, 'Белла', 'dog', 'Лабрадор', 2, 'female', 'large', 'Чёрный', 'Энергичная и добрая собака, обожает прогулки и игры на свежем воздухе.', 'available', 1, 1, 0, NULL, '2026-02-25 07:52:46', '2026-02-25 07:52:46'),
(3, 'Мурка', 'cat', 'Сиамская', 1, 'female', 'small', 'Белый', 'Молодая кошечка с нежным характером. Любит ласку и спокойную обстановку.', 'available', 1, 1, 0, NULL, '2026-02-25 07:52:46', '2026-02-25 07:52:46'),
(4, 'Рекс', 'dog', 'Немецкая овчарка', 4, 'male', 'large', 'Чёрно-коричневый', 'Спокойный и умный пес, идеальный для семьи с детьми.', 'available', 1, 1, 0, NULL, '2026-02-25 07:52:46', '2026-02-25 07:52:46');

-- --------------------------------------------------------

--
-- Структура таблицы `animal_photos`
--

CREATE TABLE `animal_photos` (
  `id` int NOT NULL,
  `animal_id` int NOT NULL,
  `photo_path` varchar(255) NOT NULL,
  `is_main` tinyint(1) DEFAULT '0',
  `uploaded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `animal_photos`
--

INSERT INTO `animal_photos` (`id`, `animal_id`, `photo_path`, `is_main`, `uploaded_at`) VALUES
(1, 1, 'animals/cat1.jpg', 1, '2026-02-25 07:52:46'),
(2, 2, 'animals/dog1.jpg', 1, '2026-02-25 07:52:46'),
(3, 3, 'animals/cat2.jpg', 1, '2026-02-25 07:52:46'),
(4, 4, 'animals/dog2.jpg', 1, '2026-02-25 07:52:46');

-- --------------------------------------------------------

--
-- Структура таблицы `donations`
--

CREATE TABLE `donations` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) DEFAULT 'RUB',
  `donation_type` varchar(50) DEFAULT NULL,
  `message` text,
  `status` enum('pending','completed','failed') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `needed_items`
--

CREATE TABLE `needed_items` (
  `id` int NOT NULL,
  `item_name` varchar(200) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `quantity` int DEFAULT '1',
  `description` text,
  `priority` enum('high','medium','low') DEFAULT 'medium',
  `is_fulfilled` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `needed_items`
--

INSERT INTO `needed_items` (`id`, `item_name`, `category`, `quantity`, `description`, `priority`, `is_fulfilled`, `created_at`) VALUES
(1, 'Корм для кошек', 'Еда', 50, 'Сухой корм премиум класса', 'high', 0, '2026-02-25 07:52:46'),
(2, 'Корм для собак', 'Еда', 30, 'Консервы для взрослых собак', 'high', 0, '2026-02-25 07:52:46'),
(3, 'Подстилки', 'Инвентарь', 20, 'Мягкие подстилки для вольеров', 'medium', 0, '2026-02-25 07:52:46'),
(4, 'Игрушки', 'Развлечения', 15, 'Мячики и когтеточки', 'low', 0, '2026-02-25 07:52:46'),
(5, 'Лекарства', 'Медицина', 10, 'Витамины и антипаразитарные средства', 'high', 0, '2026-02-25 07:52:46');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text,
  `city` varchar(50) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `full_name`, `phone`, `address`, `city`, `avatar`, `role`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@shelter.ru', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Администратор', NULL, NULL, NULL, NULL, 'admin', '2026-02-25 07:52:45', '2026-02-25 07:52:45');

-- --------------------------------------------------------

--
-- Структура таблицы `volunteers`
--

CREATE TABLE `volunteers` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `skills` text,
  `availability` varchar(100) DEFAULT NULL,
  `experience` text,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `adoption_applications`
--
ALTER TABLE `adoption_applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `animal_id` (`animal_id`);

--
-- Индексы таблицы `animals`
--
ALTER TABLE `animals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Индексы таблицы `animal_photos`
--
ALTER TABLE `animal_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `animal_id` (`animal_id`);

--
-- Индексы таблицы `donations`
--
ALTER TABLE `donations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `needed_items`
--
ALTER TABLE `needed_items`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Индексы таблицы `volunteers`
--
ALTER TABLE `volunteers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `adoption_applications`
--
ALTER TABLE `adoption_applications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `animals`
--
ALTER TABLE `animals`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `animal_photos`
--
ALTER TABLE `animal_photos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `donations`
--
ALTER TABLE `donations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `needed_items`
--
ALTER TABLE `needed_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `volunteers`
--
ALTER TABLE `volunteers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `adoption_applications`
--
ALTER TABLE `adoption_applications`
  ADD CONSTRAINT `adoption_applications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `adoption_applications_ibfk_2` FOREIGN KEY (`animal_id`) REFERENCES `animals` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `animals`
--
ALTER TABLE `animals`
  ADD CONSTRAINT `animals_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ограничения внешнего ключа таблицы `animal_photos`
--
ALTER TABLE `animal_photos`
  ADD CONSTRAINT `animal_photos_ibfk_1` FOREIGN KEY (`animal_id`) REFERENCES `animals` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `donations`
--
ALTER TABLE `donations`
  ADD CONSTRAINT `donations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ограничения внешнего ключа таблицы `volunteers`
--
ALTER TABLE `volunteers`
  ADD CONSTRAINT `volunteers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
--
-- База данных: `avto`
--
CREATE DATABASE IF NOT EXISTS `avto` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `avto`;

-- --------------------------------------------------------

--
-- Структура таблицы `arenda`
--

CREATE TABLE `arenda` (
  `id` int NOT NULL,
  `brand` varchar(50) NOT NULL,
  `model` varchar(50) NOT NULL,
  `type` varchar(50) NOT NULL,
  `year` int NOT NULL,
  `price_per_day` decimal(10,2) NOT NULL,
  `image` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `arenda`
--

INSERT INTO `arenda` (`id`, `brand`, `model`, `type`, `year`, `price_per_day`, `image`, `description`, `created_at`, `status`) VALUES
(1, 'Toyota', 'Camry', 'Седан', 2022, '2500.00', 'https://d8a6a33f-3369-444b-9b5f-793c13ff0708.selcdn.net/uploads/projects/toyota_tradedealer/uploads/images/mob-1_tcm-3020-2215376.jpg', 'Комфортабельный седан бизнес-класса', '2025-11-24 11:30:01', ''),
(2, 'Hyundai', 'Solaris', 'Седан', 2023, '3000.00', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCQQJK3XUbL9ysh3pp4Gcptv858Wks2Irgeg&s', 'Современный седан для города', '2025-11-24 11:30:01', ''),
(3, 'BMW', 'X6', 'Внедорожник', 2021, '6000.00', 'https://aurum-motors.ru/wp-content/uploads/2024/12/BMW-X6-2021-8.jpg', 'Премиальный внедорожник', '2025-11-24 11:45:25', ''),
(4, 'Kia', 'K5', 'Седан', 2023, '2000.00', 'https://carsweek.ru/upload/iblock/632/48mndt3ebrkq3j0x7xx7vrazs052rcfd.jpg', 'Экономичный городской автомобиль', '2025-11-24 11:45:25', ''),
(5, 'Mersedes', 'C-klass', 'Седан', 2022, '5000.00', 'https://avatars.mds.yandex.net/get-verba/216201/2a0000017c37611a614352454282d71b9bb2/456x342', 'Роскошный седан премиум класса', '2025-11-25 12:14:27', ''),
(6, 'Volkswagen', 'Tuareg', 'Кроссовер', 2023, '3500.00', 'https://kolesa-uploads.ru/r/880x/0f9dcc91-6983-4fb1-a8ba-cdba7834277f/volkswagen-touareg-front1.jpg', 'Практичный семейный кроссовер', '2025-11-25 12:14:27', '');

-- --------------------------------------------------------

--
-- Структура таблицы `car_reviews`
--

CREATE TABLE `car_reviews` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `car_model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` tinyint(1) NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `approved` tinyint(1) DEFAULT '0' COMMENT '0=на модерации, 1=опубликовано'
) ;

--
-- Дамп данных таблицы `car_reviews`
--

INSERT INTO `car_reviews` (`id`, `name`, `car_model`, `rating`, `comment`, `created_at`, `approved`) VALUES
(7, 'Матвей', 'Mersedes C-klass', 4, 'Хорошо покатался один единственный минус подлокотника нема!', '2025-12-15 11:21:59', 1),
(10, 'eyelow12', 'Volkswagen Tuareg', 5, 'fadwd', '2025-12-16 12:41:32', 0),
(11, 'eyelow12', 'Volkswagen Tuareg', 5, 'fadwd', '2025-12-16 12:44:14', 0),
(12, 'eyelow12', 'Volkswagen Tuareg', 5, 'кернкркеркер', '2025-12-16 12:50:11', 0),
(13, 'CortezServer', 'Volkswagen Tuareg', 5, 'лнглнлнглд', '2025-12-16 12:50:39', 0),
(14, 'CortezServer', 'Volkswagen Tuareg', 5, 'лнглнлнглд', '2025-12-16 12:51:32', 0),
(15, 'CortezServer', 'Volkswagen Tuareg', 5, 'лнглнлнглд', '2025-12-16 12:55:33', 0);

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `car_id` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `pickup_location` varchar(100) NOT NULL,
  `return_location` varchar(100) NOT NULL,
  `additional_services` text,
  `total_cost` decimal(10,2) NOT NULL,
  `status` varchar(20) DEFAULT 'новая',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `car_id`, `start_date`, `end_date`, `pickup_location`, `return_location`, `additional_services`, `total_cost`, `status`, `created_at`) VALUES
(1, 10, 1, '2025-11-24', '2026-09-22', 'Аэропорт', 'Аэропорт', 'Страховка, GPS навигатор', '1147600.00', 'новая', '2025-11-24 11:32:30'),
(2, 11, 1, '2025-11-25', '2025-11-29', 'Аэропорт', 'Железнодорожный вокзал', 'Страховка, Детское кресло, GPS навигатор', '17200.00', 'новая', '2025-11-25 12:32:10'),
(3, 11, 1, '2025-11-28', '2025-11-29', 'Центральный офис', 'Центральный офис', 'Детское кресло', '3000.00', 'новая', '2025-11-25 12:54:11'),
(4, 12, 1, '2025-11-30', '2025-12-07', 'Центральный офис', 'Центральный офис', 'Страховка, Детское кресло, GPS навигатор', '30100.00', 'новая', '2025-11-27 13:04:54'),
(5, 12, 1, '2025-11-29', '2025-12-07', 'Центральный офис', 'Центральный офис', 'нет', '20000.00', 'новая', '2025-11-27 13:18:39'),
(6, 12, 3, '2025-12-27', '2025-12-31', 'Аэропорт', 'Центральный офис', 'Страховка, Детское кресло, GPS навигатор', '31200.00', 'новая', '2025-12-01 11:00:43'),
(7, 12, 1, '2025-12-07', '2025-12-20', 'Аэропорт', 'Центральный офис', 'Страховка', '45500.00', 'новая', '2025-12-01 11:26:37');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `email` varchar(120) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `role` enum('user','admin','moderator') DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `created_at`, `email`, `phone`, `role`) VALUES
(1, 'olo', 'gbshdgfhf', '2025-10-28 13:18:09', '', '', 'user'),
(2, 'lol', 'lol', '2025-10-28 13:19:43', '', '', 'user'),
(3, 'salfetka12', '123', '2025-10-28 14:20:55', '', '', 'user'),
(4, 'ngtrgr', 'grtr', '2025-11-17 11:25:37', '', '', 'user'),
(5, 'ngtrgr', 'grtr', '2025-11-17 11:31:19', '', '', 'user'),
(6, 'kl;iok;', ';oi;', '2025-11-17 11:31:32', '', '', 'user'),
(7, 'ghfh', 'thtyht', '2025-11-18 12:48:32', '', '', 'user'),
(8, '123', '$2y$10$qSptWYpJ82bdhiG6lBRCoeo1g2nHm6oIc62Bfrdym2OucTNN4rL/K', '2025-11-18 13:15:06', 'klimakov.jon@gmail.com', '123', 'user'),
(9, 'lol', '$2y$10$Zh3FgSe/BbIgcPG2cl33yulIx.uaJByAK6KK.74ON4ZMJwwRA/oBu', '2025-11-24 10:43:05', 'htrh66r@yandex.ru', '21334216574125', 'user'),
(10, 'huper', '$2y$10$fFWhy6ni/bK1DgGDsFarMejvhk4Z5QiqvdUkgNpHQAXctBfpkXe1K', '2025-11-24 10:55:36', 'lektordak2017@gmail.com', '799609822', 'user'),
(11, 'оеоеое', '$2y$10$k1RCbmq3K3so7tqeWUlNfustrvjgtckxmHn9GXxHK8fGt5XdM3vK6', '2025-11-25 12:08:34', 'lektordak20217@gmail.com', '79999458767', 'user'),
(12, 'kik', '$2y$10$UmlmE09iFdcn8oWT7pf7wu63edKjzPh/6w0cllNxyOS9C9XPZnCLe', '2025-11-27 12:35:19', 'kil@gmail.com', '88005553535', 'admin');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `arenda`
--
ALTER TABLE `arenda`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Индексы таблицы `car_reviews`
--
ALTER TABLE `car_reviews`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `car_reviews`
--
ALTER TABLE `car_reviews`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `arenda` (`id`) ON DELETE CASCADE;
--
-- База данных: `avtozapchasti`
--
CREATE DATABASE IF NOT EXISTS `avtozapchasti` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `avtozapchasti`;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `fullname` varchar(100) NOT NULL,
  `role` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;
--
-- База данных: `cinema`
--
CREATE DATABASE IF NOT EXISTS `cinema` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `cinema`;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(250) NOT NULL,
  `surname` varchar(255) NOT NULL,
  `patronymic` varchar(255) NOT NULL,
  `login` varchar(200) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);
--
-- База данных: `clicker_game`
--
CREATE DATABASE IF NOT EXISTS `clicker_game` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `clicker_game`;

-- --------------------------------------------------------

--
-- Структура таблицы `achievements`
--

CREATE TABLE `achievements` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `achievement_name` varchar(50) COLLATE utf8mb4_bin NOT NULL,
  `unlocked_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Дамп данных таблицы `achievements`
--

INSERT INTO `achievements` (`id`, `user_id`, `achievement_name`, `unlocked_at`) VALUES
(1, 1, 'first_click', '2026-01-18 22:06:11'),
(2, 1, 'auto_clicker', '2026-01-18 22:06:19'),
(3, 1, 'first_upgrade', '2026-01-18 22:06:19'),
(4, 1, 'click_10', '2026-01-18 22:06:22'),
(5, 2, 'first_click', '2026-01-18 22:20:59'),
(6, 2, 'click_10', '2026-01-18 22:21:08'),
(7, 3, 'first_click', '2026-01-18 22:28:29'),
(8, 3, 'click_10', '2026-01-18 22:28:30'),
(9, 4, 'first_click', '2026-01-18 22:28:49'),
(10, 4, 'click_10', '2026-01-18 22:28:50'),
(11, 4, 'first_upgrade', '2026-01-18 22:28:52'),
(12, 4, 'auto_clicker', '2026-01-18 22:28:52');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(20) COLLATE utf8mb4_bin NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `created_at` datetime NOT NULL,
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `created_at`, `last_login`) VALUES
(1, 'nikola', '$2y$12$4W8sX1/fm7Yu9YX//1sTz.1dObwRBshaqj1idLrjGNv7qYrExA6dK', '2026-01-18 22:06:07', '2026-01-20 11:37:26'),
(2, 'kok', '$2y$12$QaXzzCJlFY2cmyxo9H7q5ucD31Tq9Y0QCjBN9vl.WaPquZurrMiWy', '2026-01-18 22:20:49', '2026-01-19 11:45:48'),
(3, 'bak', '$2y$12$5RUMjWzhhqT0QOotoHrzAumeaG/cVynnyOkb/DIl/MTiHRvhg.4ym', '2026-01-18 22:28:25', NULL),
(4, 'kik', '$2y$12$ZgLcyfHtnRRWtUPHZnzLW.uKBQNIyVoMgPVgLdibKf3Vd8b.BS6J2', '2026-01-18 22:28:46', NULL);

--
-- Триггеры `users`
--
DELIMITER $$
CREATE TRIGGER `before_user_insert` BEFORE INSERT ON `users` FOR EACH ROW BEGIN
    IF LENGTH(NEW.username) < 3 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Username too short';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Структура таблицы `user_data`
--

CREATE TABLE `user_data` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `score` bigint DEFAULT '0',
  `clicks` int DEFAULT '0',
  `auto_clickers` int DEFAULT '0',
  `click_power` int DEFAULT '1',
  `auto_clicker_level` int DEFAULT '1',
  `click_power_level` int DEFAULT '1',
  `total_score` bigint DEFAULT '0',
  `created_at` datetime NOT NULL,
  `last_save` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Дамп данных таблицы `user_data`
--

INSERT INTO `user_data` (`id`, `user_id`, `score`, `clicks`, `auto_clickers`, `click_power`, `auto_clicker_level`, `click_power_level`, `total_score`, `created_at`, `last_save`) VALUES
(1, 1, 71, 65, 2, 1, 3, 1, 121, '2026-01-18 22:06:07', '2026-01-18 22:20:33'),
(2, 2, 61, 61, 0, 1, 1, 1, 61, '2026-01-18 22:20:49', '2026-01-18 22:27:51'),
(3, 3, 27, 27, 0, 1, 1, 1, 27, '2026-01-18 22:28:25', '2026-01-18 22:28:33'),
(4, 4, 37, 37, 0, 1, 1, 1, 37, '2026-01-18 22:28:46', '2026-01-18 22:29:19');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `achievements`
--
ALTER TABLE `achievements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_achievement` (`user_id`,`achievement_name`),
  ADD KEY `idx_user_achievements` (`user_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_username` (`username`);

--
-- Индексы таблицы `user_data`
--
ALTER TABLE `user_data`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `idx_total_score` (`DESC`),
  ADD KEY `idx_last_save` (`DESC`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `achievements`
--
ALTER TABLE `achievements`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `user_data`
--
ALTER TABLE `user_data`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `achievements`
--
ALTER TABLE `achievements`
  ADD CONSTRAINT `achievements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `user_data`
--
ALTER TABLE `user_data`
  ADD CONSTRAINT `user_data_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
--
-- База данных: `data_clicker`
--
CREATE DATABASE IF NOT EXISTS `data_clicker` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `data_clicker`;

-- --------------------------------------------------------

--
-- Структура таблицы `achievements`
--

CREATE TABLE `achievements` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `requirement_type` enum('score_reach','total_clicks','total_crafts','farm_level_reach','craft_farm_level_reach','buy_bonus_reach') COLLATE utf8mb4_general_ci NOT NULL,
  `requirement_value` int NOT NULL,
  `reward_score` int NOT NULL DEFAULT '0',
  `reward_buy_bonus` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `achievements`
--

INSERT INTO `achievements` (`id`, `name`, `description`, `requirement_type`, `requirement_value`, `reward_score`, `reward_buy_bonus`) VALUES
(1, 'Первый клик', 'Сделайте первый клик', 'total_clicks', 1, 10, 0),
(2, 'Кликер-мастер', 'Сделайте 1000 кликов', 'total_clicks', 1000, 500, 5),
(3, 'Богатый фермер', 'Наберите 10 000 score', 'score_reach', 10000, 2000, 0),
(4, 'Ферма уровня 10', 'Достигните 10 уровня обычной фермы', 'farm_level_reach', 10, 1000, 10),
(5, 'Мастер крафта', 'Скрафтите 50 предметов', 'total_crafts', 50, 3000, 0),
(6, 'Ферма крафтов lvl 5', 'Улучшите ферму крафтов до 5 уровня', 'craft_farm_level_reach', 5, 5000, 20);

-- --------------------------------------------------------

--
-- Структура таблицы `craft_recipes`
--

CREATE TABLE `craft_recipes` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text,
  `cost_score` int NOT NULL DEFAULT '0',
  `cost_food` int NOT NULL DEFAULT '0',
  `cost_metal` int NOT NULL DEFAULT '0',
  `cost_wood` int NOT NULL DEFAULT '0',
  `cost_stone` int NOT NULL DEFAULT '0',
  `effect_type` enum('buy_bonus','farm_production','craft_level','unlock_metal_farm','auto_craft','unlock_stone_farm','unlock_trade','quest_boost') NOT NULL,
  `effect_value` int NOT NULL DEFAULT '1',
  `required_craft_level` int NOT NULL DEFAULT '0',
  `max_level` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `craft_recipes`
--

INSERT INTO `craft_recipes` (`id`, `name`, `description`, `cost_score`, `cost_food`, `cost_metal`, `cost_wood`, `cost_stone`, `effect_type`, `effect_value`, `required_craft_level`, `max_level`) VALUES
(1, 'Улучшить кликер', ' +1 к бонусу за клик', 10, 0, 0, 0, 0, 'buy_bonus', 1, 0, 50),
(2, 'Улучшить производство фермы', '+1 очко/сек к ферме', 50, 20, 0, 0, 0, 'farm_production', 1, 0, 100),
(3, 'Построить мастерскую', 'Разблокирует крафт lvl 1', 200, 50, 0, 0, 0, 'craft_level', 1, 0, 5),
(4, 'Металлическая ферма', 'Разблокирует производство металла', 500, 100, 0, 0, 0, 'unlock_metal_farm', 1, 1, 1),
(5, 'Авто-крафтер', 'Автоматически крафтит базовые предметы', 1000, 200, 50, 0, 0, 'auto_craft', 1, 2, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `hamsters`
--

CREATE TABLE `hamsters` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `level` int NOT NULL DEFAULT '1',
  `production_per_sec` int NOT NULL DEFAULT '1' COMMENT 'Пассивное производство score/сек',
  `click_bonus` int NOT NULL DEFAULT '1' COMMENT 'Бонус за клик на хомяка',
  `status` enum('active','in_combat','resting') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active',
  `wins` int NOT NULL DEFAULT '0' COMMENT 'Количество побед в боях',
  `losses` int NOT NULL DEFAULT '0' COMMENT 'Количество поражений в боях'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `hamsters`
--

INSERT INTO `hamsters` (`id`, `user_id`, `name`, `level`, `production_per_sec`, `click_bonus`, `status`, `wins`, `losses`) VALUES
(9, 2, 'Hamster #3', 1, 1, 1, 'active', 0, 0),
(10, 4, 'Hamster #1', 1, 1, 1, 'active', 0, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `hamsterss`
--

CREATE TABLE `hamsterss` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `level` int NOT NULL DEFAULT '1',
  `production_per_sec` int NOT NULL DEFAULT '1' COMMENT 'Пассивное производство score/сек',
  `click_bonus` int NOT NULL DEFAULT '1' COMMENT 'Бонус за клик на хомяка',
  `status` enum('active','in_combat','resting') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `login` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `prestige` int UNSIGNED NOT NULL DEFAULT '0',
  `click_multiplier` decimal(10,2) NOT NULL DEFAULT '1.00',
  `game_mode` tinyint UNSIGNED NOT NULL DEFAULT '1',
  `local_clicks` bigint UNSIGNED NOT NULL DEFAULT '0',
  `score` int NOT NULL DEFAULT '0',
  `buy` int NOT NULL DEFAULT '0',
  `farm_level` int NOT NULL DEFAULT '0',
  `farm_cost` int NOT NULL DEFAULT '50',
  `farm_production` int NOT NULL DEFAULT '0',
  `last_active` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `food` int NOT NULL DEFAULT '0' COMMENT 'Ресурс: еда (производится базовой фермой)',
  `metal` int NOT NULL DEFAULT '0' COMMENT 'Ресурс: металл (требует апгрейда фермы)',
  `wood` int NOT NULL DEFAULT '0',
  `stone` int NOT NULL DEFAULT '0',
  `daily_quest_progress` int NOT NULL DEFAULT '0',
  `event_active_until` datetime DEFAULT NULL,
  `craft_level` int NOT NULL DEFAULT '0' COMMENT 'Уровень мастерской крафта (увеличивает бонусы)',
  `auto_craft` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Авто-крафт включён (1=да)',
  `craft_farm_level` int NOT NULL DEFAULT '0' COMMENT 'Уровень фермы крафтов',
  `craft_farm_cost` int NOT NULL DEFAULT '100' COMMENT 'Стоимость улучшения фермы крафтов',
  `craft_farm_upkeep` int NOT NULL DEFAULT '5' COMMENT 'Расход очков в секунду',
  `craft_farm_production` int NOT NULL DEFAULT '1' COMMENT 'Производство ресурсов крафта в секунду',
  `craft_points` int NOT NULL DEFAULT '0' COMMENT 'Очки крафта (автоматически накапливаются)',
  `craft_farm_levelS` int NOT NULL DEFAULT '0' COMMENT 'Уровень фермы крафтов',
  `craft_farm_costS` int NOT NULL DEFAULT '100' COMMENT 'Стоимость улучшения фермы крафтов',
  `craft_farm_upkeepS` int NOT NULL DEFAULT '5' COMMENT 'Расход очков в секунду',
  `craft_farm_productionS` int NOT NULL DEFAULT '1' COMMENT 'Производство ресурсов крафта в секунду',
  `craft_pointsS` int NOT NULL DEFAULT '0' COMMENT 'Очки крафта (автоматически накапливаются)',
  `total_clicks` bigint UNSIGNED NOT NULL DEFAULT '0' COMMENT 'Общее количество кликов',
  `total_crafts` int UNSIGNED NOT NULL DEFAULT '0' COMMENT 'Общее количество крафтов',
  `total_farms_bought` int UNSIGNED NOT NULL DEFAULT '0' COMMENT 'Общее количество купленных уровней фермы',
  `total_craft_farms_bought` int UNSIGNED NOT NULL DEFAULT '0' COMMENT 'Общее количество улучшений фермы крафтов',
  `total_hamster_clicks` bigint UNSIGNED NOT NULL DEFAULT '0' COMMENT 'Общее количество кликов на хомяков',
  `total_hamster_clickss` bigint UNSIGNED NOT NULL DEFAULT '0' COMMENT 'Общее количество кликов на хомяков',
  `total_hamster_clicksss` bigint UNSIGNED NOT NULL DEFAULT '0' COMMENT 'Общее количество кликов на хомяков',
  `energy` int NOT NULL DEFAULT '1000' COMMENT 'текущая энергия',
  `max_energy` int NOT NULL DEFAULT '1000' COMMENT 'максимальная энергия',
  `energy_recovery_rate` int NOT NULL DEFAULT '1' COMMENT 'восстановление энергии в сек',
  `last_daily_reward` date NOT NULL DEFAULT '1970-01-01' COMMENT 'дата последней ежедневной награды'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `login`, `password_hash`, `prestige`, `click_multiplier`, `game_mode`, `local_clicks`, `score`, `buy`, `farm_level`, `farm_cost`, `farm_production`, `last_active`, `food`, `metal`, `wood`, `stone`, `daily_quest_progress`, `event_active_until`, `craft_level`, `auto_craft`, `craft_farm_level`, `craft_farm_cost`, `craft_farm_upkeep`, `craft_farm_production`, `craft_points`, `craft_farm_levelS`, `craft_farm_costS`, `craft_farm_upkeepS`, `craft_farm_productionS`, `craft_pointsS`, `total_clicks`, `total_crafts`, `total_farms_bought`, `total_craft_farms_bought`, `total_hamster_clicks`, `total_hamster_clickss`, `total_hamster_clicksss`, `energy`, `max_energy`, `energy_recovery_rate`, `last_daily_reward`) VALUES
(1, 'qweasd233', '$2y$10$CndeuiqIMLX8kJn3VmwxKO1O3buDCjWvr27awmNgNHXotX.VIMt.W', 1, '1.50', 1, 120, 0, 60, 0, 14101, 0, '2026-01-13 13:06:39', 27950, 13428, 10337, 2942, 0, '2026-01-13 14:06:30', 2, 0, 0, 100, 5, 1, 0, 0, 100, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 1000, 1, '1970-01-01'),
(2, '3333', '$2y$10$xQhIOYlLCYRUYn9s3mjMDe.3GfZ928DeiQL/9rUpTGx1y6pN.CD.u', 1, '1.50', 1, 0, 206413, 8283, 0, 197215032, 3, '2026-01-20 12:43:43', 66030738, 33018345, 0, 0, 0, '2026-01-20 12:44:41', 22, 1, 30, 19232343, 1595, 61, 6, 0, 100, 5, 1, 0, 34, 52, 24, 8, 7, 0, 0, 1000, 1000, 1, '2026-01-20'),
(3, '1212', '$2y$10$faJTbr6daNoMA7bP0H6zfePHjRj5XxlPO2GBugkGu9DOEv4IBnL7y', 0, '1.00', 1, 0, 3311, 8, 7, 183, 7, '2026-01-16 13:16:21', 2622, 1214, 0, 0, 0, NULL, 0, 0, 0, 100, 5, 1, 0, 0, 100, 5, 1, 0, 7, 8, 7, 0, 0, 0, 0, 1000, 1000, 1, '2026-01-16'),
(4, '1414', '$2y$10$CZhnR0o.h/4s52mg0dpktuiKJNs/wFcD/DbUZvZVGaiIAGojgci46', 0, '1.00', 1, 0, 666659577, 31, 22, 2847, 26, '2026-01-20 12:47:37', 855, 262, 0, 0, 0, '2026-01-20 12:47:43', 1, 0, 5, 761, 15, 11, 890, 0, 100, 5, 1, 0, 5, 3, 22, 5, 0, 0, 0, 1000, 1000, 1, '2026-01-20');

-- --------------------------------------------------------

--
-- Структура таблицы `user_achievements`
--

CREATE TABLE `user_achievements` (
  `user_id` int NOT NULL,
  `achievement_id` int NOT NULL,
  `unlocked_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `user_achievements`
--

INSERT INTO `user_achievements` (`user_id`, `achievement_id`, `unlocked_at`) VALUES
(2, 1, '2026-01-16 12:28:09'),
(2, 3, '2026-01-15 11:57:08'),
(2, 4, '2026-01-15 11:57:08'),
(2, 5, '2026-01-16 13:07:41'),
(2, 6, '2026-01-15 11:57:08'),
(3, 1, '2026-01-16 13:09:24'),
(4, 1, '2026-01-20 12:44:44'),
(4, 3, '2026-01-20 12:46:24'),
(4, 4, '2026-01-20 12:47:06'),
(4, 6, '2026-01-20 12:46:50');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `achievements`
--
ALTER TABLE `achievements`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `craft_recipes`
--
ALTER TABLE `craft_recipes`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `hamsters`
--
ALTER TABLE `hamsters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `hamsterss`
--
ALTER TABLE `hamsterss`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_login` (`login`);

--
-- Индексы таблицы `user_achievements`
--
ALTER TABLE `user_achievements`
  ADD PRIMARY KEY (`user_id`,`achievement_id`),
  ADD KEY `achievement_id` (`achievement_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `achievements`
--
ALTER TABLE `achievements`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `craft_recipes`
--
ALTER TABLE `craft_recipes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `hamsters`
--
ALTER TABLE `hamsters`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT для таблицы `hamsterss`
--
ALTER TABLE `hamsterss`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `hamsters`
--
ALTER TABLE `hamsters`
  ADD CONSTRAINT `hamsters_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `hamsterss`
--
ALTER TABLE `hamsterss`
  ADD CONSTRAINT `hamsterss_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `user_achievements`
--
ALTER TABLE `user_achievements`
  ADD CONSTRAINT `user_achievements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_achievements_ibfk_2` FOREIGN KEY (`achievement_id`) REFERENCES `achievements` (`id`) ON DELETE CASCADE;
--
-- База данных: `fint`
--
CREATE DATABASE IF NOT EXISTS `fint` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `fint`;

-- --------------------------------------------------------

--
-- Структура таблицы `categories`
--

CREATE TABLE `categories` (
  `category_id` int NOT NULL,
  `category_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Смартфон'),
(2, 'Ноутбук');

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `order_id` int NOT NULL,
  `username` varchar(250) NOT NULL,
  `total_amount` int NOT NULL,
  `address` varchar(250) NOT NULL,
  `phone` int NOT NULL,
  `payment_method` varchar(150) NOT NULL,
  `status` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`order_id`, `username`, `total_amount`, `address`, `phone`, `payment_method`, `status`, `created_at`) VALUES
(1, 'lol', 400, 'mhgmjhyg', 127582, 'card', 'Hовый', '2025-11-10 13:47:56'),
(2, 'lol', 400, 'mhgmjhyg', 127582, 'card', 'Hовый', '2025-11-10 13:50:10'),
(3, 'lol', 400, 'mhgmjhyg', 127582, 'card', 'Hовый', '2025-11-10 13:51:06'),
(4, 'lol', 400, 'mhgmjhyg', 127582, 'card', 'Hовый', '2025-11-10 13:53:00'),
(5, 'lol', 80, 'jk,kj', 123456, 'card', 'Hовый', '2025-11-10 13:56:09'),
(6, 'lol', 80, 'asdasdsa', 2354235, 'cash', 'Hовый', '2025-11-10 14:12:26');

-- --------------------------------------------------------

--
-- Структура таблицы `order_items`
--

CREATE TABLE `order_items` (
  `item_id` int NOT NULL,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `order_items`
--

INSERT INTO `order_items` (`item_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 4, 3, 2, 80),
(2, 4, 4, 2, 120),
(3, 5, 3, 1, 80),
(4, 6, 3, 1, 80);

-- --------------------------------------------------------

--
-- Структура таблицы `products`
--

CREATE TABLE `products` (
  `id_product` int NOT NULL,
  `category_id` int NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `full_name` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `full_name`, `username`, `password`, `created_at`) VALUES
(13, '', 'lol', '123456', '2026-01-13 12:15:59'),
(14, '', 'lol', '123456', '2026-01-13 12:16:12'),
(15, '', 'lol', '123456', '2026-01-14 10:48:00'),
(16, '', '', '', '2026-02-26 05:34:58'),
(17, '', '', '', '2026-03-03 09:54:00'),
(18, '', '', '', '2026-03-03 09:58:30'),
(19, '', '', '', '2026-03-03 10:03:43'),
(20, '', '', '', '2026-03-03 10:04:07'),
(21, '', '', '', '2026-03-03 10:06:07'),
(22, '', '', '', '2026-03-03 10:08:07');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Индексы таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Индексы таблицы `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id_product`),
  ADD KEY `category_id` (`category_id`);

--
-- Индексы таблицы `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `order_items`
--
ALTER TABLE `order_items`
  MODIFY `item_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `products`
--
ALTER TABLE `products`
  MODIFY `id_product` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE;
--
-- База данных: `fitfuel`
--
CREATE DATABASE IF NOT EXISTS `fitfuel` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `fitfuel`;

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `fio` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `city` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `street` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `house` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `flat` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'completed',
  `total_amount` decimal(10,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `fio`, `phone`, `city`, `street`, `house`, `flat`, `comment`, `status`, `total_amount`, `created_at`) VALUES
(29, 6, 'Иванов Иван Иванович', '+7 (953) 956-47-67', 'Киров', 'Московская', '35', '56', '-', 'new', '490.00', '2025-12-09 13:37:58');

-- --------------------------------------------------------

--
-- Структура таблицы `order_items`
--

CREATE TABLE `order_items` (
  `id` int NOT NULL,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `qty` int NOT NULL DEFAULT '1',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `qty`, `price`) VALUES
(33, 29, 20, 1, '490.00');

-- --------------------------------------------------------

--
-- Структура таблицы `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `composition` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `usage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `products`
--

INSERT INTO `products` (`id`, `name`, `image`, `composition`, `description`, `usage`, `price`, `created_at`) VALUES
(7, 'GLYCINE', 'images/cart1.jpg', 'L-глицин – 3000 мг', 'Незаменимая аминокислота, играющая ключевую роль в поддержании оптимального функционирования нервной и иммунной систем. Обладая нейромодуляторными свойствами, глицин помогает снизить уровень стресса, улучшает качество сна, способствует повышению концентрации, памяти и когнитивной гибкости. Важен для синтеза белков, ускоряет процессы восстановления после физической нагрузки и способствует регенерации тканей. Кроме того, глицин активно участвует в метаболических процессах, способствует укреплению иммунитета и общему улучшению здоровья.', 'по 1 мерной ложке (3 г) 1–2 раза в день', '2490.00', '2025-11-16 15:31:26'),
(8, 'TMG (BETAINЕ)', 'images/cart2.jpg', 'Бетаин безводный – 1000 мг', 'Триметилглицин (бетаин) – Активный донатор метильных групп, играет ключевую роль в поддержании нормального уровня гомоцистеина, тем самым оказывая положительное влияние на здоровье сердечно-сосудистой системы. Способствует оптимизации энергетического обмена и поддерживает детоксикационные процессы в печени, также оказывает поддержку когнитивным функциям, способствует улучшению памяти и концентрации. Кроме того, повышает выносливость и физическую работоспособность, улучшая спортивные показатели.', 'по 1–2 таблетке 2–3 раза в день', '1290.00', '2025-11-16 15:31:26'),
(9, 'BLACK SEED OIL', 'images/cart3.jpg', 'Масло семян черного тмина\r\n– в том числе тимохинон и линолевая кислота', 'Nigella sativa (или масло черного тмина) является одним из самых значимых лекарственных растений в истории человечества, используется с древних времен и имеет сильное религиозное значение – оно упоминается в книгах ислама и христианства, а также в китайской и индийской традиционной медицине.\r\nТмин – это натуральный эликсир, улучшающий защитные функции организма и поддерживающий общую систему здоровья. Обладает мощным антиоксидантным эффектом, поддерживает иммунитет, помогает бороться с воспалительными процессами и улучшает состояние кожи и волос.\r\nНе упустите возможность укрепить своё здоровье и внешний вид с помощью капсул масла черного тмина!', 'по 2 капсулы 2 раза в день, запивая водой.', '1590.00', '2025-11-16 15:31:26'),
(10, 'JOINT HEALTH OPTIMIZER', 'images/cart4.jpg', 'Метилсульфонилметан – 1000 мг\r\n Экстракт босвеллии пильчатой – 200 мг', 'Для набора массы и энергии.', '1–2 порции в день.', '2990.00', '2025-11-16 15:31:26'),
(11, 'Pre-Workout Pump 250g', 'images/cart5.jpg', 'Кремний – 42 мг\r\n\r\n Биоперин – 2 мг', 'Натуральный элемент, жизненно необходимый для полноценного функционирования всех органов и систем организма. Он играет ключевую роль в синтезе коллагена, гликозаминогликана и других компонентов, важных для поддержания здоровья кожи, волос и ногтей. Способствует укреплению соединительной ткани, улучшает минеральную плотность костей и активно участвует в метаболизме кальция, что, в свою очередь, способствует укреплению и улучшению состояния костной системы.', 'по 1 капсуле 1–3 раза в день', '1490.00', '2025-11-16 15:31:26'),
(12, 'LION’S MANE', 'images/cart6.jpg', 'Экстракт мицелия – 200 мг\r\n Экстракт плодового тела – 100 мг\r\n Мицелий – 150 мг\r\n Плодовое тело – 150 мг\r\n Экстракт черного перца – 2,5 мг', 'Ежовик Гребенчатый является натуральным стимулятором выработки нейротрофического фактора. Способствует росту новых нейронов, улучшает как краткосрочную, так и долгосрочную память, а также усиливает когнитивные способности. Также в комплексной терапии может быть эффективен при борьбе с зависимостями.', 'по 1–2 капсулы 2 раза в день во время еды', '990.00', '2025-11-16 15:31:26'),
(13, 'BASE(D) CREATINE', 'images/cart7.jpg', 'Креатина моногидрат – 5000 мг', '100% микронизированный креатин состоит из мельчайших частиц, которые обеспечивают более быстрое усвоение. Способствует рециклированию аденозинтрифосфата (АТФ), ресинтезу его из аденозиндифосфата (АДФ), для удовлетворения возросших потребностей в энергии, в первую очередь в мышечной и мозговой тканях. Использование креатина увеличивает максимальную мощность, силу, производительность при высокоинтенсивной анаэробной работе и повышает мощность во время коротких и высокоинтенсивных упражнений. Доказано способствует улучшению восстановления и повышению работоспособности, а также оказывает благотворное влияние на функции мозга и когнитивные процессы', 'по 5 г порошка (1 мерная ложка) 1 раз в день, предварительно растворив в 200–250 мл воды.', '890.00', '2025-11-16 15:31:26'),
(14, 'PRINCESS REMEDY', 'images/cart8.jpg', 'Иноозитол – 350 мг\r\n Аскорбат натрия – 100 мг\r\nПантотеновая кислота – 50 мг\r\n Витамин Е – 200 МЕ\r\n Биотин – 2500 мкг\r\n Метилтетрагидрофолат – 250 мкг\r\n Витамин K2 – MK4 – 500 мкг\r\n Селен – 50 мкг', 'Клинически подобранный состав витаминов и микроэлементов, который улучшает состояние всех коллагеновых структур в организме, укрепляет иммунитет и повышает стрессоустойчивость. Может способствовать профилактике трихологических и дерматологических заболеваний.', 'по 1 капсуле 2 раза в день.', '690.00', '2025-11-16 15:31:26'),
(15, 'B-REAL', 'images/cart9.jpg', 'B1 — Тиамина гидрохлорид 100 мг\r\n B2 — Рибофлавин 30 мг\r\n B3 — Ниацинамид 30 мг\r\n B5 — Пантотеновая кислота 100 мг\r\n B6 — Пиридоксаль 5-фосфат 20 мг\r\n B8 — ИНОЗИТОЛ 100 мг\r\n B9 — Метилтетрагидрофолат глюкозаминовая соль 680 мкг\r\n B12 — Метилкобаламин 300 мкг\r\n B7 — Биотин 1000 мкг\r\n Биоперин — 2000 мкг', 'Комплекс активных и метилированных форм витаминов группы B, эффективно восполняющий их дефициты, понижающий уровень гомоцистеина и улучшающий как общий уровень энергии, так и состояние нервной системы.', '1 капсулу в первой половине дня', '2190.00', '2025-11-16 15:31:26'),
(16, 'OPTIMAL ZINC', 'images/cart10.jpg', 'Пиколинат цинка – 37 мг\r\n– в том числе элементарного цинка – 7,5 мг\r\nОротат цинка – 48 мг\r\n– в том числе элементарного цинка – 7,5 мг\r\nВитамин B6 (пиридоксина г/хл) – 6 мг', 'Цинк – незаменимый микроэлемент, представляющий собой ключевой компонент, играющий критически важную роль в широком спектре физиологических процессов организма. Имеет решающее значение для нескольких сотен ферментативных реакций, связанных с метаболизмом белков и углеводов, синтезом РНК и ДНК, а также межклеточной передачей сигналов. Жизненно необходим для нормального функционирования различных органов и систем, включая иммунную, костную, нервную и эндокринную системы, а также предстательной железы.', '1–2 капсулы в 1-й половине дня.', '1390.00', '2025-11-16 15:31:26'),
(17, 'DIO MAX', 'images/cart11.jpg', 'Диосмин – 300 мг\r\n Пикногенол – 25 мг\r\n Рутин – 100 мг\r\n Гесперидин – 50 мг\r\n Биофлаваноиды – 50 мг\r\n Аскорбат натрия – 50 мг', 'Уникальная формула, которая обладает ангиопротективными, венотонизирующими и антиоксидантными свойствами. Благотворно влияет на здоровье вен, сосудов и улучшает микроциркуляцию. Поддерживает тонус сосудистого эндотелия и таким образом препятствует возрастному расширению вен. Также помогает держать в норме синтез простагландинов, что важно для здоровья сосудов. Компоненты препарата способствуют непосредственно в венозных, венечных и капиллярных системах, благоприятно сказываясь как на их внешнем виде, так и на функционировании.', 'по 1 капсуле 2 раза в день во время еды', '1190.00', '2025-11-16 15:31:26'),
(18, 'FALCON VISION', 'images/cart12.jpg', 'Витамин B2 (Рибофлавин) – 70 мг\r\nЛютеин – 10 мг\r\nВитамин A (Ретинол) – 3000 МЕ\r\nСелен – 100 мкг', 'Комплекс витаминов, которые имеют клинически доказанную эффективность в борьбе с возрастным ухудшением зрения.\r\nКомплекс:\r\n• Защищает сетчатку глаза от вредного воздействия синего света\r\n• Является универсальным антиоксидантом для глаз\r\n• Предотвращает ухудшение зрения от чрезмерного использования цифровых устройств', 'по 2 капсулы 1 раз в день во время еды.', '2890.00', '2025-11-16 15:31:26'),
(19, 'NIACINAMIDE', 'images/cart13.jpg', 'Ниацинамид – 500 мг', 'Витамин B3, производное ниацина, не вызывающий «приливов», важен при производстве клеточной энергии и поддержания стабильности ДНК, мягко бустит серотонин, помогает метаболизировать углеводы.', '1–2 капсулы, 1–2 раза в день.', '1590.00', '2025-11-16 15:31:26'),
(20, 'RESVERATROL', 'images/cart14.jpg', 'Ресвератрол – 250 мг', 'Ресвератрол способствует хорошему углеводному обмену, помогает избавляться от конечных продуктов гликирования, положительно сказывается на здоровье сосудов.', 'по 1 капсуле 1 раз в день.', '490.00', '2025-11-16 15:31:26'),
(21, 'TAURINE', 'images/cart15.jpg', 'L-Таурин – 1000 мг', 'Таурин — одна из самых распространённых аминокислот в организме человека. Она содержится в большинстве тканей, включая сердце, печень, почки и мозг. Присутствие таурина связано с широким спектром преимуществ для здоровья, особенно для сердца и сердечно-сосудистой системы.', '1–2 капсулы 1–2 раза в день, независимо от приёма пищи.', '1690.00', '2025-11-16 15:31:26');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `login` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `login`, `email`, `password`, `created_at`) VALUES
(6, 'huper666', 'lektordak2017@gmail.com', '$2y$10$y.XGwgr8cQj6eai0ZD1p7O46.a8CbELCKZZNB3uXcHxhilpb8h6N2', '2025-12-09 13:36:33');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Индексы таблицы `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `login` (`login`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT для таблицы `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT для таблицы `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
--
-- База данных: `gamestore`
--
CREATE DATABASE IF NOT EXISTS `gamestore` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `gamestore`;

-- --------------------------------------------------------

--
-- Структура таблицы `games`
--

CREATE TABLE `games` (
  `id` int NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `genre` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `requirements` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `games`
--

INSERT INTO `games` (`id`, `title`, `description`, `price`, `image_path`, `genre`, `created_at`, `requirements`) VALUES
(1, 'Genshin Impact', 'Open-world adventure RPG', '0.00', 'images/genshin.png', 'RPG', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 7/8/10 64-bit\",\r\n        \"processor\": \"Intel Core i5-4460\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GTX 760\",\r\n        \"storage\": \"30 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i7-4770K\",\r\n        \"memory\": \"16 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GTX 1060\",\r\n        \"storage\": \"30 GB SSD\"\r\n    }\r\n}'),
(2, 'Cyberpunk 2077', ' dystopian action RPG', '59.99', 'images/cyberpunk.jpg', 'RPG', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 7/8/10 64-bit\",\r\n        \"processor\": \"Intel Core i7-6700\",\r\n        \"memory\": \"12 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GTX 780\",\r\n        \"storage\": \"70 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i7-8700K\",\r\n        \"memory\": \"16 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GTX 1080\",\r\n        \"storage\": \"70 GB SSD\"\r\n    }\r\n}'),
(3, 'Minecraft', 'Sandbox survival game', '29.99', 'images/maiecraft.jpg', 'Sandbox', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 7/8/10\",\r\n        \"processor\": \"Intel Core i3-3210\",\r\n        \"memory\": \"4 GB RAM\",\r\n        \"graphics\": \"Intel HD Graphics 4000\",\r\n        \"storage\": \"1 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10\",\r\n        \"processor\": \"Intel Core i5-4690\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce 700 Series\",\r\n        \"storage\": \"4 GB SSD\"\r\n    }\r\n}'),
(4, 'Fortnite', 'Battle royale shooter', '0.00', 'images/fortnite.jpg', 'Shooter', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 7/8/10 64-bit\",\r\n        \"processor\": \"Core i3-6300\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"Intel HD 4000\",\r\n        \"storage\": \"16 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Core i5-7300U\",\r\n        \"memory\": \"16 GB RAM\",\r\n        \"graphics\": \"NVIDIA GTX 660\",\r\n        \"storage\": \"20 GB SSD\"\r\n    }\r\n}'),
(5, 'Phasmophobia', 'Cooperative horror game where you and your team investigate haunted locations filled with paranormal activity.', '13.99', 'images/phasmophobia.jpg', 'Horror', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i5-4590\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GTX 970\",\r\n        \"storage\": \"15 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i7-7700K\",\r\n        \"memory\": \"16 GB RAM\",\r\n        \"graphics\": \"NVIDIA GTX 1080\",\r\n        \"storage\": \"15 GB SSD\"\r\n    }\r\n}'),
(6, 'Resident Evil Village', 'Survival horror game and the eighth major installment in the Resident Evil franchise.', '39.99', 'images/resident_evil.jpg', 'Horror', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"AMD Ryzen 3 1200 / Intel Core i5-7500\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"AMD Radeon RX 560 / NVIDIA GeForce GTX 1050 Ti\",\r\n        \"storage\": \"45 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"AMD Ryzen 5 3600 / Intel Core i7-8700\",\r\n        \"memory\": \"16 GB RAM\",\r\n        \"graphics\": \"AMD Radeon RX 5700 / NVIDIA GeForce GTX 1070\",\r\n        \"storage\": \"45 GB SSD\"\r\n    }\r\n}'),
(7, 'Ready or Not', 'Tactical first-person shooter where you lead an elite SWAT team through intense close-quarters combat scenarios.', '39.99', 'images/ready_or_not.jpg', 'Shooter', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i5-6600K\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GTX 960\",\r\n        \"storage\": \"50 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i7-8700K\",\r\n        \"memory\": \"16 GB RAM\",\r\n        \"graphics\": \"NVIDIA RTX 2060\",\r\n        \"storage\": \"50 GB SSD\"\r\n    }\r\n}'),
(8, 'Counter-Strike 2', 'The next evolution of the iconic team-based action gameplay that revolutionized the FPS genre.', '0.00', 'images/cs2.jpg', 'Shooter', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i5-750\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GTX 660\",\r\n        \"storage\": \"85 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i5-9600K\",\r\n        \"memory\": \"12 GB RAM\",\r\n        \"graphics\": \"NVIDIA GTX 1060\",\r\n        \"storage\": \"85 GB SSD\"\r\n    }\r\n}'),
(9, 'No More Room in Hell', 'Survival horror video game series where you play as a night security guard trying to survive against haunted animatronics.', '4.99', 'images/fnaf.jpg', 'Horror', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 7\",\r\n        \"processor\": \"2 GHz\",\r\n        \"memory\": \"2 GB RAM\",\r\n        \"graphics\": \"OpenGL 2.0 compatible\",\r\n        \"storage\": \"500 MB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10\",\r\n        \"processor\": \"2.5 GHz\",\r\n        \"memory\": \"4 GB RAM\",\r\n        \"graphics\": \"OpenGL 3.0 compatible\",\r\n        \"storage\": \"1 GB available space\"\r\n    }\r\n}'),
(10, '7 Days to Die', 'Survival horror game set in a post-apocalyptic world where players must gather resources, build shelters, and survive zombie hordes.', '24.99', 'images/7days.jpg', 'Survival', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i5-2400\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GTX 560\",\r\n        \"storage\": \"12 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i7-4790K\",\r\n        \"memory\": \"16 GB RAM\",\r\n        \"graphics\": \"NVIDIA GTX 1060\",\r\n        \"storage\": \"12 GB SSD\"\r\n    }\r\n}'),
(11, 'World of Tanks', 'Massively multiplayer online game focused on armored warfare in the mid-20th century.', '0.00', 'images/wot.jpg', 'MMO', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 7/8/10 64-bit\",\r\n        \"processor\": \"Intel Core i3-3220\",\r\n        \"memory\": \"4 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GT 660\",\r\n        \"storage\": \"60 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i5-6600K\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GTX 960\",\r\n        \"storage\": \"60 GB SSD\"\r\n    }\r\n}'),
(12, 'Euro Truck Simulator 2', 'Truck simulator game where you deliver cargo across European roads in realistic trucks.', '19.99', 'images/ets2.jpg', 'Simulator', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 7/8/10 64-bit\",\r\n        \"processor\": \"Dual core CPU 2.4 GHz\",\r\n        \"memory\": \"4 GB RAM\",\r\n        \"graphics\": \"GeForce GTS 450-class\",\r\n        \"storage\": \"12 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Quad core CPU 3.0 GHz\",\r\n        \"memory\": \"6 GB RAM\",\r\n        \"graphics\": \"GeForce GTX 760-class\",\r\n        \"storage\": \"12 GB SSD\"\r\n    }\r\n}'),
(13, 'Dota 2', 'Free-to-play multiplayer online battle arena (MOBA) game and one of the most popular esports titles in the world.', '0.00', 'images/dota2.jpg', 'MOBA', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 7/8/10 64-bit\",\r\n        \"processor\": \"Dual core 2.8 GHz\",\r\n        \"memory\": \"4 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce 8600/9600GT\",\r\n        \"storage\": \"15 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Quad core 3.0 GHz\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GTX 660\",\r\n        \"storage\": \"15 GB SSD\"\r\n    }\r\n}'),
(14, 'Stray', 'Adventure game where you play as a stray cat navigating a cybercity populated by robots, machines, and mutants.', '29.99', 'images/stray.jpg', 'Adventure', '2026-02-17 09:05:14', '{\r\n    \"minimum\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i5-2300\",\r\n        \"memory\": \"8 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GTX 750 Ti\",\r\n        \"storage\": \"10 GB available space\"\r\n    },\r\n    \"recommended\": {\r\n        \"os\": \"Windows 10 64-bit\",\r\n        \"processor\": \"Intel Core i7-4790\",\r\n        \"memory\": \"16 GB RAM\",\r\n        \"graphics\": \"NVIDIA GeForce GTX 1050 Ti\",\r\n        \"storage\": \"10 GB SSD\"\r\n    }\r\n}');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(34, 'hyhy', '', '$2y$10$8EFNbYgarQuDRVJwLKZPF.J1E/B6LWvUMY6FEY9mOq9Ga1wob3Iiy', '2026-02-19 05:39:18');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `games`
--
ALTER TABLE `games`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;
--
-- База данных: `laptop_parts`
--
CREATE DATABASE IF NOT EXISTS `laptop_parts` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `laptop_parts`;

-- --------------------------------------------------------

--
-- Структура таблицы `parts`
--

CREATE TABLE `parts` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `category` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `parts`
--

INSERT INTO `parts` (`id`, `name`, `price`, `category`, `stock`, `image`) VALUES
(1, '16GB DDR4 3200MHz RAM', '10000.00', 'ram', 50, 'operat.WEBP'),
(2, '1TB NVMe SSD Samsung 970', '7999.00', 'ssd', 30, 'ssd.jpg'),
(3, 'BoxIt 650W Original', '3999.00', 'battery', 20, 'bp.WEBP'),
(4, 'CPU Intel i7-12700H', '28999.00', 'cpu', 10, 'cp.WEBP'),
(5, 'Keyboard Lenovo black', '2499.00', 'keyboard', 40, 'klava.WEBP'),
(6, 'HyperX 32gb 3200 MHz RAM ', '20000.00', 'ram', 20, 'op2.WEBP'),
(8, '64GB Corsair 3200MHz RAM', '35000.00', 'ram', 10, 'op3.JPG'),
(9, '16GB KingMax DDR4 3200MHz RAM', '8000.00', 'ram', 40, 'op4.WEBP'),
(10, '32GB Trident 3200Mhz RAM', '25000.00', 'ram', 15, 'op5.WEBP'),
(11, '512GB NVMe SSD Gygabyte solid state', '4000.00', 'ssd', 25, 'nvme.WEBP'),
(12, '1TB NVMe SSD Kingstone gray', '7500.00', 'ssd', 26, 'nvme3.JPG'),
(13, '256GB SATA SSD WD BLUE Solid state', '3500.00', 'ssd', 40, 'nvme.WEBP'),
(14, '256GB SATA SSD Solidigm fast', '3000.00', 'ssd', 33, 'nvme.WEBP'),
(15, 'KCAS 750W power supply', '5500.00', 'battery', 24, 'bp2.WEBP'),
(16, 'KCAS PLUS 800W bronze', '6500.00', 'battery', 12, 'bp3.WEBMP'),
(17, 'Thermaltake 550W litepower', '3500.00', 'battery', 33, 'bp4.WEBP'),
(18, 'Exagate 600W Gold', '4500.00', 'battery', 22, 'bp5.WEBP'),
(19, 'CPU Intel core i9-11200H', '30000.00', 'cpu', 20, 'cpu2.JPG'),
(20, 'CPU Intel core i5-13100H', '25000.00', 'cpu', 23, 'cpu3.WEBP'),
(21, 'CPU Ryzen5 7600', '30000.00', 'cpu', 22, 'cpu4.JPG'),
(22, 'CPU Ryzen5 2600', '10000.00', 'cpu', 21, 'cpu5.WEBP'),
(23, 'Keyboard Oklick black', '500.00', 'keyboard', 30, 'klava2.WEBM'),
(24, 'keyboard Dialog black ', '700.00', 'keyboard', 24, 'klava3.WEBM'),
(25, 'Keyboard SVEN black', '750.00', 'keyboard', 31, 'klava4.WEBM'),
(26, 'Keyboard Harkoon RGB', '2000.00', 'keyboard', 21, 'klava5.WEBM');

-- --------------------------------------------------------

--
-- Структура таблицы `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int NOT NULL,
  `email` varchar(100) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `password_resets`
--

INSERT INTO `password_resets` (`id`, `email`, `token`, `expires`) VALUES
(1, 'lektordark2017@gmail.com', '911f57ae99178f72f41c', '2026-02-02 13:14:52');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reset_token` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `name`, `created_at`, `reset_token`, `reset_expires`) VALUES
(1, 'admin@test.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Админ', '2026-01-22 18:48:14', NULL, NULL),
(2, 'lektordark@yandex.ru', '$2y$10$CJ./FARACuPSg1gMReSoKum8D9hgZTfk9gdXYKGenHB6aEVgrmD.2', 'eyelow12', '2026-02-03 06:32:51', NULL, NULL);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `parts`
--
ALTER TABLE `parts`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `parts`
--
ALTER TABLE `parts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT для таблицы `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- База данных: `laravel`
--
CREATE DATABASE IF NOT EXISTS `laravel` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `laravel`;

-- --------------------------------------------------------

--
-- Структура таблицы `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `failed_jobs`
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
-- Структура таблицы `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_11_24_134837_create_categories_table', 2),
(6, '2025_11_24_135025_create_products_table', 3),
(7, '2025_11_27_134258_create_products_table', 4);

-- --------------------------------------------------------

--
-- Структура таблицы `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `personal_access_tokens`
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
-- Структура таблицы `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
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

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(5, 'hgjghj', 'htrhr@yandex.ru', NULL, '$2y$12$HuMJ9riEc3GvBV/ep/1TSen84ft80qqEhbiK/NaJfTAVSMDkUHMnu', NULL, '2025-11-20 11:44:13', '2025-11-20 11:44:13'),
(6, 'цвцй', 'kil@gmail.com', NULL, '$2y$12$lxkxzXU6I.DNVFf9T36CTOR7WVzkZATlb592mRJKsZdvHyAUYBV2O', NULL, '2025-12-01 09:05:13', '2025-12-01 09:05:13');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Индексы таблицы `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Индексы таблицы `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Индексы таблицы `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
--
-- База данных: `shelter_db`
--
CREATE DATABASE IF NOT EXISTS `shelter_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `shelter_db`;

-- --------------------------------------------------------

--
-- Структура таблицы `animals`
--

CREATE TABLE `animals` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('cat','dog','rabbit','other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` enum('male','female') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `breed` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `health` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('available','adopted','pending') COLLATE utf8mb4_unicode_ci DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `animals`
--

INSERT INTO `animals` (`id`, `name`, `type`, `age`, `gender`, `breed`, `description`, `health`, `image`, `status`, `created_at`) VALUES
(1, 'Бим', 'dog', '3 года', 'male', 'Лабрадор', 'Добрый и спокойный лабрадор. Любит прогулки и детей.', 'Здоров, привит', 'https://placehold.co/400x300/e8d5c4/5a4a42?text=Бим', 'available', '2026-03-13 14:17:06'),
(2, 'Мурка', 'cat', '4 месяца', 'female', 'Домашняя', 'Игривая и ласковая кошечка.', 'Здорова, привита', 'https://placehold.co/400x300/f5e6d3/7a5c4b?text=Мурка', 'available', '2026-03-13 14:17:06'),
(3, 'Пушок', 'rabbit', '1 год', 'male', 'Декоративный', 'Спокойный кролик, любит зелень.', 'Здоров', 'https://placehold.co/400x300/d4e8d4/3a5a3a?text=Пушок', 'available', '2026-03-13 14:17:06'),
(4, 'Роза', 'dog', '10 лет', 'female', 'Метис', 'Мудрая и нежная собачка. Нуждается в уходе.', 'Требует наблюдения', 'https://placehold.co/400x300/e8d5c4/5a4a42?text=Роза', 'available', '2026-03-13 14:17:06');

-- --------------------------------------------------------

--
-- Структура таблицы `applications`
--

CREATE TABLE `applications` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `animal_id` int DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `status` enum('new','approved','rejected') COLLATE utf8mb4_unicode_ci DEFAULT 'new',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('user','admin') COLLATE utf8mb4_unicode_ci DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `role`, `created_at`) VALUES
(1, 'Админ', 'admin@shelter.ru', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', '2026-03-13 14:17:07');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `animals`
--
ALTER TABLE `animals`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `animal_id` (`animal_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `animals`
--
ALTER TABLE `animals`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `applications`
--
ALTER TABLE `applications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `applications`
--
ALTER TABLE `applications`
  ADD CONSTRAINT `applications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `applications_ibfk_2` FOREIGN KEY (`animal_id`) REFERENCES `animals` (`id`);
--
-- База данных: `shop`
--
CREATE DATABASE IF NOT EXISTS `shop` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `shop`;

-- --------------------------------------------------------

--
-- Структура таблицы `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Электроника'),
(2, 'Одежда'),
(3, 'Товары дляыя дома'),
(4, 'Спорт');

-- --------------------------------------------------------

--
-- Структура таблицы `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `price` varchar(255) NOT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `price`, `description`) VALUES
(3, 2, 'Зимняя куртка', '14999', 'Зимняя куртка из водоотталкивающей ткани'),
(4, 3, 'Набор посуды на 6 персон', '7999', 'Качественная посуда из фарфора'),
(5, 4, 'Беговые кроссовки Nike', '9999', 'Комфортная обувь для бега и треенировок'),
(6, 1, 'Ноутбук MacBook Air', '129999', 'Легкий и производительный ноутбук для работы'),
(7, 2, 'Жилетка', '1999.00', 'Жилетка весенняя, не промокающая'),
(11, 1, 'Планшет', '23999.00', 'Мощный планшет, подходит для игр и просмотра сериалов');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
--
-- База данных: `store`
--
CREATE DATABASE IF NOT EXISTS `store` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `store`;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
