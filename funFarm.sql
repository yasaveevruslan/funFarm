-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Июн 14 2026 г., 22:31
-- Версия сервера: 8.0.30
-- Версия PHP: 8.0.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `funFarm`
--

-- --------------------------------------------------------

--
-- Структура таблицы `stickers`
--

CREATE TABLE `stickers` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `stickers`
--

INSERT INTO `stickers` (`id`, `title`, `description`, `image_path`, `created_at`) VALUES
(7, 'Семейный пирог', 'Вкусно приготовленной испекшийся пирог', 'uploads/1781465027_стикер 6.png', '2026-06-14 15:56:33'),
(8, 'Трактор', 'Починим трактор и соберем яблоки', 'uploads/1781465012_стикер 5.png', '2026-06-13 23:49:49'),
(9, 'Хитрая лиса', 'Рыжая воровка охотится за курами', 'uploads/1781465043_стикер 4.png', '2026-06-14 15:55:57'),
(10, 'Поле чудес', 'Витаминная награда за заботу о грядках', 'uploads/1781465058_стикер 3.png', '2026-06-14 15:54:57'),
(11, 'Упрямая корова', 'Главная помощница трудолюбивого фермера', 'uploads/1781464996_стикер 2.png', '2026-06-14 15:54:30'),
(12, 'Куриный переполох', 'Символ раннего утра и свежего яйца на ферме', 'uploads/1781454746_стикер 1.png', '2026-06-14 15:54:01');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'tetst', 'test@mail.ru', '$2y$10$GjBzmnsvxv7t8.a9HlTTXuJffmXi0VNBn7nluEolqS7oBUD3B7l..', 'admin', '2026-06-13 22:58:06'),
(2, 'Мингараева Аделя Наилевна', 'adelamingaraeva220606@mail.ru', '$2y$10$J9qnC/Kjoy/S7HJF9ZikPuxKEMcIHZdAQSWWgMbGsL4cCwmhpiSPu', 'user', '2026-06-14 11:43:36');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `stickers`
--
ALTER TABLE `stickers`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_email` (`email`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `stickers`
--
ALTER TABLE `stickers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
