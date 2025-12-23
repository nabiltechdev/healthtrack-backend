-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2025 at 06:31 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `healthtrack`
--

-- --------------------------------------------------------

--
-- Table structure for table `achievements`
--

CREATE TABLE `achievements` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `achievement_type` varchar(50) NOT NULL,
  `achievement_name` varchar(100) NOT NULL,
  `achievement_description` text DEFAULT NULL,
  `earned_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `type` varchar(100) NOT NULL,
  `details` text DEFAULT NULL,
  `date` date NOT NULL,
  `time` time DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `calories` int(11) DEFAULT NULL,
  `protein` decimal(10,2) DEFAULT NULL,
  `carbs` decimal(10,2) DEFAULT NULL,
  `fat` decimal(10,2) DEFAULT NULL,
  `water_ml` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `mood` varchar(50) DEFAULT NULL,
  `category` varchar(100) DEFAULT 'General',
  `subcategory` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `type`, `details`, `date`, `time`, `user_id`, `calories`, `protein`, `carbs`, `fat`, `water_ml`, `notes`, `mood`, `category`, `subcategory`, `created_at`, `updated_at`) VALUES
(6, 'Exercise', 'ran 5  km ', '2025-12-10', NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Exercise', NULL, '2025-12-10 15:29:32', '2025-12-10 15:29:32'),
(9, 'Water', 'Afternoon hydration', '2025-12-10', '15:00:00', 10, 0, 0.00, 0.00, 0.00, 700, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:34:32', '2025-12-10 21:34:32'),
(10, 'Meal', 'Dinner', '2025-12-10', '19:00:00', 10, 500, 36.00, 46.00, 18.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:34:32', '2025-12-10 21:34:32'),
(11, 'Exercise', 'Morning run 5km', '2025-09-12', '07:00:00', 10, 350, 0.00, 0.00, 0.00, 0, 'Great start', 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(12, 'Meal', 'Protein smoothie', '2025-09-12', '08:00:00', 10, 280, 25.00, 35.00, 8.00, 0, 'Delicious', 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(13, 'Water', 'Morning hydration', '2025-09-12', '09:00:00', 10, 0, 0.00, 0.00, 0.00, 500, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(14, 'Meal', 'Chicken salad', '2025-09-12', '12:30:00', 10, 450, 35.00, 40.00, 15.00, 0, 'Healthy', 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(15, 'Exercise', 'Evening yoga', '2025-09-12', '18:00:00', 10, 150, 0.00, 0.00, 0.00, 0, 'Stress relief', 'Relaxed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(16, 'Meal', 'Grilled salmon', '2025-09-12', '19:00:00', 10, 520, 42.00, 30.00, 22.00, 0, 'Omega-3 rich', 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(17, 'Exercise', 'Gym workout', '2025-09-13', '06:30:00', 10, 400, 0.00, 0.00, 0.00, 0, NULL, 'Motivated', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(18, 'Meal', 'Oatmeal', '2025-09-13', '08:00:00', 10, 320, 12.00, 55.00, 8.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(19, 'Water', 'Morning water', '2025-09-13', '09:00:00', 10, 0, 0.00, 0.00, 0.00, 600, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(20, 'Meal', 'Turkey sandwich', '2025-09-13', '13:00:00', 10, 380, 28.00, 45.00, 12.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(21, 'Meditation', 'Morning meditation', '2025-09-14', '06:00:00', 10, 0, 0.00, 0.00, 0.00, 0, NULL, 'Calm', 'Meditation', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(22, 'Exercise', 'Cycling 10km', '2025-09-14', '07:00:00', 10, 380, 0.00, 0.00, 0.00, 0, NULL, 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(23, 'Meal', 'Greek yogurt', '2025-09-14', '08:30:00', 10, 290, 18.00, 42.00, 9.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(24, 'Meal', 'Quinoa bowl', '2025-09-14', '12:30:00', 10, 480, 38.00, 52.00, 14.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(25, 'Exercise', 'Swimming', '2025-09-14', '17:00:00', 10, 320, 0.00, 0.00, 0.00, 0, NULL, 'Refreshed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(26, 'Exercise', 'Morning walk', '2025-09-15', '06:30:00', 10, 180, 0.00, 0.00, 0.00, 0, NULL, 'Peaceful', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(27, 'Meal', 'Scrambled eggs', '2025-09-15', '08:00:00', 10, 340, 22.00, 38.00, 14.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(28, 'Meal', 'Sushi lunch', '2025-09-15', '13:00:00', 10, 420, 24.00, 62.00, 8.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(29, 'Exercise', 'Pilates', '2025-09-15', '18:00:00', 10, 200, 0.00, 0.00, 0.00, 0, NULL, 'Relaxed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(30, 'Exercise', 'HIIT workout', '2025-09-16', '06:00:00', 10, 450, 0.00, 0.00, 0.00, 0, NULL, 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(31, 'Meal', 'Protein pancakes', '2025-09-16', '08:00:00', 10, 380, 28.00, 48.00, 12.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(32, 'Meal', 'Burrito bowl', '2025-09-16', '12:30:00', 10, 520, 32.00, 58.00, 20.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(33, 'Water', 'Afternoon water', '2025-09-16', '15:00:00', 10, 0, 0.00, 0.00, 0.00, 600, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(34, 'Exercise', 'Basketball', '2025-09-17', '10:00:00', 10, 480, 0.00, 0.00, 0.00, 0, NULL, 'Excited', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(35, 'Meal', 'Breakfast burrito', '2025-09-17', '11:30:00', 10, 450, 24.00, 52.00, 18.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(36, 'Water', 'Post-workout', '2025-09-17', '12:00:00', 10, 0, 0.00, 0.00, 0.00, 800, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(37, 'Meal', 'Pizza and salad', '2025-09-17', '14:00:00', 10, 520, 22.00, 64.00, 22.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(38, 'Meditation', 'Sunday meditation', '2025-09-18', '08:00:00', 10, 0, 0.00, 0.00, 0.00, 0, NULL, 'Peaceful', 'Meditation', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(39, 'Exercise', 'Yoga flow', '2025-09-18', '09:00:00', 10, 220, 0.00, 0.00, 0.00, 0, NULL, 'Relaxed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(40, 'Meal', 'Avocado toast', '2025-09-18', '11:00:00', 10, 420, 16.00, 48.00, 22.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(41, 'Social', 'Coffee with friends', '2025-09-18', '15:00:00', 10, 150, 4.00, 20.00, 6.00, 0, NULL, 'Happy', 'Social', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(42, 'Exercise', 'Morning jog', '2025-11-10', '07:00:00', 10, 300, 0.00, 0.00, 0.00, 0, NULL, 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(43, 'Meal', 'Healthy breakfast', '2025-11-10', '08:30:00', 10, 350, 20.00, 45.00, 12.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(44, 'Water', 'Morning water', '2025-11-10', '10:00:00', 10, 0, 0.00, 0.00, 0.00, 500, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(45, 'Exercise', 'Gym session', '2025-11-11', '06:30:00', 10, 420, 0.00, 0.00, 0.00, 0, NULL, 'Motivated', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(46, 'Meal', 'Lunch', '2025-11-11', '12:00:00', 10, 480, 32.00, 52.00, 18.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(47, 'Exercise', 'Swimming', '2025-11-12', '17:00:00', 10, 350, 0.00, 0.00, 0.00, 0, NULL, 'Refreshed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(48, 'Meal', 'Dinner', '2025-11-12', '19:00:00', 10, 520, 38.00, 48.00, 22.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(49, 'Exercise', 'Running', '2025-11-14', '07:00:00', 10, 380, 0.00, 0.00, 0.00, 0, NULL, 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(50, 'Meal', 'Breakfast', '2025-11-14', '08:00:00', 10, 320, 18.00, 42.00, 10.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(51, 'Water', 'Hydration', '2025-11-14', '10:00:00', 10, 0, 0.00, 0.00, 0.00, 600, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(52, 'Exercise', 'Yoga', '2025-11-15', '18:00:00', 10, 180, 0.00, 0.00, 0.00, 0, NULL, 'Relaxed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(53, 'Meal', 'Healthy dinner', '2025-11-15', '19:30:00', 10, 440, 35.00, 40.00, 16.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(54, 'Exercise', 'Morning run', '2025-12-03', '06:30:00', 10, 340, 0.00, 0.00, 0.00, 0, NULL, 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(55, 'Meal', 'Breakfast smoothie', '2025-12-03', '08:00:00', 10, 280, 22.00, 38.00, 8.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(56, 'Water', 'Morning hydration', '2025-12-03', '09:00:00', 10, 0, 0.00, 0.00, 0.00, 500, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(57, 'Meal', 'Lunch', '2025-12-03', '12:30:00', 10, 450, 30.00, 48.00, 16.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(58, 'Meal', 'Dinner', '2025-12-03', '19:00:00', 10, 520, 40.00, 45.00, 20.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(59, 'Exercise', 'Gym workout', '2025-12-04', '07:00:00', 10, 400, 0.00, 0.00, 0.00, 0, NULL, 'Motivated', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(60, 'Meal', 'Breakfast', '2025-12-04', '08:30:00', 10, 360, 24.00, 42.00, 12.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(61, 'Water', 'Hydration', '2025-12-04', '10:00:00', 10, 0, 0.00, 0.00, 0.00, 600, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(62, 'Meal', 'Lunch', '2025-12-04', '13:00:00', 10, 480, 32.00, 52.00, 18.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(63, 'Meal', 'Dinner', '2025-12-04', '19:30:00', 10, 500, 38.00, 48.00, 20.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(64, 'Meditation', 'Morning meditation', '2025-12-05', '06:00:00', 10, 0, 0.00, 0.00, 0.00, 0, NULL, 'Calm', 'Meditation', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(65, 'Exercise', 'Cycling', '2025-12-05', '07:00:00', 10, 360, 0.00, 0.00, 0.00, 0, NULL, 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(66, 'Meal', 'Breakfast', '2025-12-05', '08:30:00', 10, 340, 20.00, 44.00, 11.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(67, 'Meal', 'Lunch', '2025-12-05', '12:30:00', 10, 460, 28.00, 50.00, 17.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(68, 'Meal', 'Dinner', '2025-12-05', '19:00:00', 10, 510, 36.00, 46.00, 19.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(69, 'Exercise', 'Swimming', '2025-12-06', '17:00:00', 10, 330, 0.00, 0.00, 0.00, 0, NULL, 'Refreshed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(70, 'Meal', 'Breakfast', '2025-12-06', '08:00:00', 10, 320, 18.00, 40.00, 10.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(71, 'Meal', 'Lunch', '2025-12-06', '13:00:00', 10, 440, 30.00, 48.00, 15.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(72, 'Meal', 'Dinner', '2025-12-06', '19:30:00', 10, 490, 34.00, 44.00, 18.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(73, 'Exercise', 'Morning walk', '2025-12-07', '06:30:00', 10, 200, 0.00, 0.00, 0.00, 0, NULL, 'Peaceful', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(74, 'Meal', 'Breakfast', '2025-12-07', '08:00:00', 10, 350, 22.00, 42.00, 12.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(75, 'Water', 'Hydration', '2025-12-07', '10:00:00', 10, 0, 0.00, 0.00, 0.00, 600, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(76, 'Meal', 'Lunch', '2025-12-07', '12:30:00', 10, 470, 32.00, 50.00, 16.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(77, 'Exercise', 'Evening yoga', '2025-12-07', '18:00:00', 10, 170, 0.00, 0.00, 0.00, 0, NULL, 'Relaxed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(78, 'Meal', 'Dinner', '2025-12-07', '19:30:00', 10, 500, 36.00, 46.00, 19.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(79, 'Exercise', 'HIIT workout', '2025-12-08', '06:00:00', 10, 440, 0.00, 0.00, 0.00, 0, NULL, 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(80, 'Meal', 'Breakfast', '2025-12-08', '08:00:00', 10, 370, 26.00, 44.00, 13.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(81, 'Water', 'Morning hydration', '2025-12-08', '09:00:00', 10, 0, 0.00, 0.00, 0.00, 500, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(82, 'Meal', 'Lunch', '2025-12-08', '13:00:00', 10, 490, 34.00, 52.00, 18.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(83, 'Meal', 'Dinner', '2025-12-08', '19:00:00', 10, 520, 40.00, 48.00, 20.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(84, 'Exercise', 'Morning run', '2025-12-09', '07:00:00', 10, 350, 0.00, 0.00, 0.00, 0, NULL, 'Energetic', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(85, 'Meal', 'Breakfast', '2025-12-09', '08:30:00', 10, 360, 24.00, 42.00, 12.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(86, 'Water', 'Morning water', '2025-12-09', '10:00:00', 10, 0, 0.00, 0.00, 0.00, 500, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(87, 'Meal', 'Lunch', '2025-12-09', '12:30:00', 10, 480, 32.00, 50.00, 17.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(88, 'Exercise', 'Evening walk', '2025-12-09', '18:00:00', 10, 180, 0.00, 0.00, 0.00, 0, NULL, 'Relaxed', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(89, 'Meal', 'Dinner', '2025-12-09', '19:30:00', 10, 510, 38.00, 46.00, 19.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(90, 'Exercise', 'Morning workout', '2025-12-10', '06:30:00', 10, 380, 0.00, 0.00, 0.00, 0, NULL, 'Motivated', 'Exercise', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(91, 'Meal', 'Breakfast', '2025-12-10', '08:00:00', 10, 340, 20.00, 40.00, 11.00, 0, NULL, 'Happy', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(92, 'Water', 'Morning hydration', '2025-12-10', '09:30:00', 10, 0, 0.00, 0.00, 0.00, 600, NULL, 'Neutral', 'Water', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56'),
(93, 'Meal', 'Lunch', '2025-12-10', '12:30:00', 10, 460, 30.00, 48.00, 16.00, 0, NULL, 'Satisfied', 'Meal', NULL, '2025-12-10 21:36:56', '2025-12-10 21:36:56');

-- --------------------------------------------------------

--
-- Table structure for table `activity_categories`
--

CREATE TABLE `activity_categories` (
  `id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `color_code` varchar(7) DEFAULT '#3B82F6',
  `icon_name` varchar(50) DEFAULT NULL,
  `is_custom` tinyint(1) DEFAULT 0,
  `user_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_categories`
--

INSERT INTO `activity_categories` (`id`, `category_name`, `color_code`, `icon_name`, `is_custom`, `user_id`, `created_at`) VALUES
(1, 'Exercise', '#10B981', 'FaDumbbell', 0, NULL, '2025-12-09 18:37:26'),
(2, 'Meal', '#F59E0B', 'FaUtensils', 0, NULL, '2025-12-09 18:37:26'),
(3, 'Sleep', '#8B5CF6', 'FaBed', 0, NULL, '2025-12-09 18:37:26'),
(4, 'Meditation', '#EC4899', 'FaSpa', 0, NULL, '2025-12-09 18:37:26'),
(5, 'Water', '#06B6D4', 'FaTint', 0, NULL, '2025-12-09 18:37:26'),
(6, 'Work', '#6366F1', 'FaBriefcase', 0, NULL, '2025-12-09 18:37:26'),
(7, 'Social', '#F97316', 'FaUsers', 0, NULL, '2025-12-09 18:37:26'),
(8, 'Other', '#6B7280', 'FaEllipsisH', 0, NULL, '2025-12-09 18:37:26');

-- --------------------------------------------------------

--
-- Table structure for table `activity_subcategories`
--

CREATE TABLE `activity_subcategories` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `subcategory_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_subcategories`
--

INSERT INTO `activity_subcategories` (`id`, `category_id`, `subcategory_name`, `created_at`) VALUES
(1, 1, 'Cardio', '2025-12-09 18:37:26'),
(2, 1, 'Strength', '2025-12-09 18:37:26'),
(3, 1, 'Yoga', '2025-12-09 18:37:26'),
(4, 1, 'Sports', '2025-12-09 18:37:26'),
(5, 1, 'Walking', '2025-12-09 18:37:26'),
(6, 1, 'Running', '2025-12-09 18:37:26'),
(8, 2, 'Breakfast', '2025-12-09 18:37:26'),
(9, 2, 'Lunch', '2025-12-09 18:37:26'),
(10, 2, 'Dinner', '2025-12-09 18:37:26'),
(11, 2, 'Snack', '2025-12-09 18:37:26');

-- --------------------------------------------------------

--
-- Stand-in structure for view `daily_activity_summary`
-- (See below for the actual view)
--
CREATE TABLE `daily_activity_summary` (
`user_id` int(11)
,`date` date
,`activity_count` bigint(21)
,`total_calories` decimal(32,0)
,`total_protein` decimal(32,2)
,`total_carbs` decimal(32,2)
,`total_fat` decimal(32,2)
,`total_water` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Table structure for table `goals`
--

CREATE TABLE `goals` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `goal_type` varchar(50) NOT NULL,
  `target_value` int(11) NOT NULL,
  `current_value` int(11) DEFAULT 0,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` varchar(20) DEFAULT 'active',
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` int(11) NOT NULL,
  `activity_id` int(11) NOT NULL,
  `tag_name` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`) VALUES
(7, 'testuser2@example.com', '$2b$10$Mh6HMijXW2k6xKKnw4AotuLZHQoDPlVQtiastIGQkyGhfMhOILDHm'),
(8, 'anotheruser@test.com', '$2b$10$z0PXZsoFLC2wVV/1hExQh.UkXqC2WtsPkboOZhWWPgPnUMOK4n1bK'),
(9, 'test@example.com', '$2b$10$qwKpZMm9T8tTgKA2csVIf.pM0L6uJFVl4bv1ZhM52FxxVzBTtXDT.'),
(10, '82310010@students.liu.edu.lb', '$2b$10$BMm1Bq5le4Rq7bSbqjqyQ.69VzSxNQlHtC78Qx4lWISwJ3Cu/vyi2'),
(11, 'nibzzz12@gmail.com', '$2b$10$nHdEeZ/yuuTRoJas3A41n.OIU9w7.vo4Ht0Q563uemyiR9KSdwd3y');

-- --------------------------------------------------------

--
-- Stand-in structure for view `user_activity_stats`
-- (See below for the actual view)
--
CREATE TABLE `user_activity_stats` (
`user_id` int(11)
,`total_activities` bigint(21)
,`days_logged` bigint(21)
,`activities_with_nutrition` decimal(22,0)
,`total_calories` decimal(32,0)
,`avg_calories` decimal(14,4)
,`last_activity_date` date
,`first_activity_date` date
);

-- --------------------------------------------------------

--
-- Table structure for table `user_settings`
--

CREATE TABLE `user_settings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `theme` varchar(20) DEFAULT 'light',
  `daily_calorie_goal` int(11) DEFAULT 2000,
  `daily_protein_goal` int(11) DEFAULT 50,
  `daily_carbs_goal` int(11) DEFAULT 250,
  `daily_fat_goal` int(11) DEFAULT 70,
  `daily_water_goal` int(11) DEFAULT 2000,
  `daily_activity_goal` int(11) DEFAULT 3,
  `timezone` varchar(50) DEFAULT 'UTC',
  `notifications_enabled` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_settings`
--

INSERT INTO `user_settings` (`id`, `user_id`, `theme`, `daily_calorie_goal`, `daily_protein_goal`, `daily_carbs_goal`, `daily_fat_goal`, `daily_water_goal`, `daily_activity_goal`, `timezone`, `notifications_enabled`, `created_at`, `updated_at`) VALUES
(1, 10, 'light', 2000, 50, 250, 70, 2000, 3, 'UTC', 1, '2025-12-10 09:55:34', '2025-12-10 09:55:34');

-- --------------------------------------------------------

--
-- Structure for view `daily_activity_summary`
--
DROP TABLE IF EXISTS `daily_activity_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `daily_activity_summary`  AS SELECT `activities`.`user_id` AS `user_id`, `activities`.`date` AS `date`, count(0) AS `activity_count`, sum(coalesce(`activities`.`calories`,0)) AS `total_calories`, sum(coalesce(`activities`.`protein`,0)) AS `total_protein`, sum(coalesce(`activities`.`carbs`,0)) AS `total_carbs`, sum(coalesce(`activities`.`fat`,0)) AS `total_fat`, sum(coalesce(`activities`.`water_ml`,0)) AS `total_water` FROM `activities` GROUP BY `activities`.`user_id`, `activities`.`date` ORDER BY `activities`.`date` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `user_activity_stats`
--
DROP TABLE IF EXISTS `user_activity_stats`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `user_activity_stats`  AS SELECT `activities`.`user_id` AS `user_id`, count(0) AS `total_activities`, count(distinct `activities`.`date`) AS `days_logged`, sum(case when `activities`.`calories` is not null then 1 else 0 end) AS `activities_with_nutrition`, sum(coalesce(`activities`.`calories`,0)) AS `total_calories`, avg(coalesce(`activities`.`calories`,0)) AS `avg_calories`, max(`activities`.`date`) AS `last_activity_date`, min(`activities`.`date`) AS `first_activity_date` FROM `activities` GROUP BY `activities`.`user_id` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `achievements`
--
ALTER TABLE `achievements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_achievement` (`user_id`,`achievement_type`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_date` (`user_id`,`date`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_date` (`date`),
  ADD KEY `idx_activities_user_category` (`user_id`,`category`),
  ADD KEY `idx_activities_date_range` (`date`,`user_id`);

--
-- Indexes for table `activity_categories`
--
ALTER TABLE `activity_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_name` (`category_name`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `activity_subcategories`
--
ALTER TABLE `activity_subcategories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_category` (`category_id`);

--
-- Indexes for table `goals`
--
ALTER TABLE `goals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_status` (`user_id`,`status`),
  ADD KEY `idx_dates` (`start_date`,`end_date`),
  ADD KEY `idx_goals_user_type` (`user_id`,`goal_type`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_activity` (`activity_id`),
  ADD KEY `idx_tag_name` (`tag_name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_settings`
--
ALTER TABLE `user_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `achievements`
--
ALTER TABLE `achievements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `activity_categories`
--
ALTER TABLE `activity_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `activity_subcategories`
--
ALTER TABLE `activity_subcategories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `goals`
--
ALTER TABLE `goals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `user_settings`
--
ALTER TABLE `user_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `achievements`
--
ALTER TABLE `achievements`
  ADD CONSTRAINT `achievements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `activities`
--
ALTER TABLE `activities`
  ADD CONSTRAINT `activities_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `activity_categories`
--
ALTER TABLE `activity_categories`
  ADD CONSTRAINT `activity_categories_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `activity_subcategories`
--
ALTER TABLE `activity_subcategories`
  ADD CONSTRAINT `activity_subcategories_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `activity_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `goals`
--
ALTER TABLE `goals`
  ADD CONSTRAINT `goals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tags`
--
ALTER TABLE `tags`
  ADD CONSTRAINT `tags_ibfk_1` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_settings`
--
ALTER TABLE `user_settings`
  ADD CONSTRAINT `user_settings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
