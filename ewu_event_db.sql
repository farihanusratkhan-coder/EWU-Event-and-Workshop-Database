-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 07:26 PM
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
-- Database: `ewu_event_db`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_events_by_club` (IN `p_club` VARCHAR(20))   BEGIN
    SELECT e.event_id, e.title, e.category, e.room_no, v.building,
           e.event_date, e.event_time, e.max_seats, e.status,
           e.created_by, e.approved_by,
           COUNT(r.ewu_id) AS booked,
           COUNT(r.ewu_id) AS registered_count
    FROM events e
    LEFT JOIN venues v ON e.room_no = v.room_no
    LEFT JOIN registrations r ON e.event_id = r.event_id
    WHERE e.club_short_name = p_club
    GROUP BY e.event_id
    ORDER BY e.event_date DESC, e.event_time DESC;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `clubs`
--

CREATE TABLE `clubs` (
  `short_name` varchar(20) NOT NULL,
  `club_name` varchar(100) NOT NULL,
  `moderator_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clubs`
--

INSERT INTO `clubs` (`short_name`, `club_name`, `moderator_name`) VALUES
('EWUBC', 'EWU Business Club', 'Mr. Shawkat Hossain'),
('EWUCoPC', 'EWU Computer Programming Club', 'Dr. Mohammad Manzurul Islam'),
('EWUDC', 'EWU Debating Club', 'Syeeda Raisa Maliha'),
('EWUEC', 'EWU Environmental & Social Club', 'Kamanashis Saha'),
('EWURC', 'EWU Robotics Club', 'Saddam Hossain Khan');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `category` enum('Event','Workshop') NOT NULL,
  `event_date` date NOT NULL,
  `event_time` time NOT NULL,
  `max_seats` int(11) NOT NULL CHECK (`max_seats` > 0),
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `club_short_name` varchar(20) NOT NULL,
  `room_no` varchar(50) NOT NULL,
  `created_by` varchar(15) NOT NULL,
  `approved_by` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `title`, `category`, `event_date`, `event_time`, `max_seats`, `status`, `club_short_name`, `room_no`, `created_by`, `approved_by`) VALUES
(1, 'Research Workshop', 'Workshop', '2026-12-10', '16:31:00', 150, 'Approved', 'EWURC', 'Auditorium', '2024-3-60-446', '2024-3-60-100');

--
-- Triggers `events`
--
DELIMITER $$
CREATE TRIGGER `after_event_delete` AFTER DELETE ON `events` FOR EACH ROW BEGIN
    INSERT INTO event_audit (event_id, title, club_short_name, room_no, event_date, status)
    VALUES (OLD.event_id, OLD.title, OLD.club_short_name, OLD.room_no, OLD.event_date, OLD.status);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `event_audit`
--

CREATE TABLE `event_audit` (
  `audit_id` int(11) NOT NULL,
  `event_id` int(11) DEFAULT NULL,
  `title` varchar(150) DEFAULT NULL,
  `club_short_name` varchar(20) DEFAULT NULL,
  `room_no` varchar(50) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `action_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `registrations`
--

CREATE TABLE `registrations` (
  `ewu_id` varchar(15) NOT NULL,
  `event_id` int(11) NOT NULL,
  `registered_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registrations`
--

INSERT INTO `registrations` (`ewu_id`, `event_id`, `registered_at`) VALUES
('2024-3-60-122', 1, '2026-12-08 17:41:58');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `ewu_id` varchar(15) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Participant','Organizer','Admin') NOT NULL
) ;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`ewu_id`, `name`, `email`, `password`, `role`) VALUES
('2024-3-60-100', 'Antu Chowdhury', '2024-3-60-100@ewubd.edu', '$2y$10$kkI9HHUKgx2ax6tb/M1aDOoDKTKXureAsB0AFfARAJHJoGPnGHZLS', 'Admin'),
('2024-3-60-122', 'Faiza Hasan', '2024-3-60-122@std.ewubd.edu', '$2y$10$HcsZFQSZySxzLfzaq1i0LeBX1DrkLuz7pcOs.AcZnOfwWguoXq1sW', 'Participant'),
('2024-3-60-400', 'Farhan Khan', '2024-3-60-400@std.ewubd.edu', '$2y$10$7lYrs5pYfQ.krxYXU9byT.wLmynCUDcgGpsJQAd97xl9GPpB1KA9q', 'Participant'),
('2024-3-60-446', 'Fariha Nusrat Khan', '2024-3-60-446@std.ewubd.edu', '$2y$10$RvHJscNVHudgbqoS37l2Y.8TsGa6x9W3vDD708AhERCEaHiccLrXa', 'Organizer'),
('2024-3-60-500', 'Fardin Khan', '2024-3-60-500@std.ewubd.edu', '$2y$10$SN1SfyrgGwHXlmrBig98guwYuEd03PLfxzaBUU.69uqwN5ph47RvS', 'Participant');

-- --------------------------------------------------------

--
-- Table structure for table `venues`
--

CREATE TABLE `venues` (
  `room_no` varchar(50) NOT NULL,
  `building` varchar(50) NOT NULL,
  `capacity` int(11) NOT NULL CHECK (`capacity` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `venues`
--

INSERT INTO `venues` (`room_no`, `building`, `capacity`) VALUES
('AB1-204', 'Academic Building 1', 45),
('Auditorium', 'Main Building', 300),
('FUB-301', 'Farasuddin Building', 60),
('FUB-402', 'Farasuddin Building', 50),
('S.M. Nousher Ali Lecture Gallery', 'Main Building', 150);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `clubs`
--
ALTER TABLE `clubs`
  ADD PRIMARY KEY (`short_name`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `club_short_name` (`club_short_name`),
  ADD KEY `room_no` (`room_no`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Indexes for table `event_audit`
--
ALTER TABLE `event_audit`
  ADD PRIMARY KEY (`audit_id`);

--
-- Indexes for table `registrations`
--
ALTER TABLE `registrations`
  ADD PRIMARY KEY (`ewu_id`,`event_id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ewu_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `venues`
--
ALTER TABLE `venues`
  ADD PRIMARY KEY (`room_no`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `event_audit`
--
ALTER TABLE `event_audit`
  MODIFY `audit_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`club_short_name`) REFERENCES `clubs` (`short_name`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `events_ibfk_2` FOREIGN KEY (`room_no`) REFERENCES `venues` (`room_no`) ON UPDATE CASCADE,
  ADD CONSTRAINT `events_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`ewu_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `events_ibfk_4` FOREIGN KEY (`approved_by`) REFERENCES `users` (`ewu_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `registrations`
--
ALTER TABLE `registrations`
  ADD CONSTRAINT `registrations_ibfk_1` FOREIGN KEY (`ewu_id`) REFERENCES `users` (`ewu_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `registrations_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
