-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Май 15 2026 г., 11:10
-- Версия сервера: 5.6.43
-- Версия PHP: 7.3.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `центр`
--

-- --------------------------------------------------------

--
-- Структура таблицы `пользователи`
--

CREATE TABLE `пользователи` (
  `id` int(11) NOT NULL,
  `ФИО` varchar(100) NOT NULL,
  `Почта` varchar(254) NOT NULL,
  `Телефон` varchar(25) NOT NULL,
  `Пароль` varchar(100) NOT NULL,
  `Статус` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Структура таблицы `запрос на курс занятий`
--

CREATE TABLE `запрос на курс занятий` (
  `id` int(11) NOT NULL,
  `id пользователя` int(11) NOT NULL,
  `ФИО ребёнка` varchar(100) NOT NULL,
  `Название курса` varchar(100) NOT NULL,
  `Статус` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Структура таблицы `запрос на пробное занятие`
--

CREATE TABLE `запрос на пробное занятие` (
  `id` int(11) NOT NULL,
  `ФИО родителя` varchar(100) NOT NULL,
  `ФИО ребёнка` varchar(100) NOT NULL,
  `Возраст ребёнка` int(2) NOT NULL,
  `Телефон` varchar(25) NOT NULL,
  `Статус` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Структура таблицы `запрос на регистрацию личного кабинета`
--

CREATE TABLE `запрос на регистрацию личного кабинета` (
  `id` int(11) NOT NULL,
  `ФИО родителя` varchar(100) NOT NULL,
  `Почта` varchar(254) NOT NULL,
  `Телефон` int(25) NOT NULL,
  `Статус` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Структура таблицы `отзывы`
--

CREATE TABLE `отзывы` (
  `id` int(11) NOT NULL,
  `id пользователя` int(11) NOT NULL,
  `Текст отзыва` text NOT NULL,
  `Статус` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `пользователи`
--
ALTER TABLE `пользователи`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `запрос на курс занятий`
--
ALTER TABLE `запрос на курс занятий`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id пользователя` (`id пользователя`);

--
-- Индексы таблицы `запрос на пробное занятие`
--
ALTER TABLE `запрос на пробное занятие`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `запрос на регистрацию личного кабинета`
--
ALTER TABLE `запрос на регистрацию личного кабинета`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `отзывы`
--
ALTER TABLE `отзывы`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id пользователя` (`id пользователя`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `пользователи`
--
ALTER TABLE `пользователи`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `запрос на курс занятий`
--
ALTER TABLE `запрос на курс занятий`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `запрос на пробное занятие`
--
ALTER TABLE `запрос на пробное занятие`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `запрос на регистрацию личного кабинета`
--
ALTER TABLE `запрос на регистрацию личного кабинета`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `отзывы`
--
ALTER TABLE `отзывы`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `запрос на курс занятий`
--
ALTER TABLE `запрос на курс занятий`
  ADD CONSTRAINT `запрос на курс занятий_ibfk_1` FOREIGN KEY (`id пользователя`) REFERENCES `пользователи` (`id`);

--
-- Ограничения внешнего ключа таблицы `отзывы`
--
ALTER TABLE `отзывы`
  ADD CONSTRAINT `отзывы_ibfk_1` FOREIGN KEY (`id пользователя`) REFERENCES `пользователи` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
