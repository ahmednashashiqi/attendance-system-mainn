-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 03, 2025 at 04:41 PM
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
-- Database: `attendance-system-main`
--

-- --------------------------------------------------------

--
-- Table structure for table `advisor`
--

CREATE TABLE `advisor` (
  `advisor_ID` int(11) NOT NULL,
  `Password` text NOT NULL,
  `First_Name` text NOT NULL,
  `Last_Name` text NOT NULL,
  `Email` text NOT NULL,
  `Phone` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `advisor`
--

INSERT INTO `advisor` (`advisor_ID`, `Password`, `First_Name`, `Last_Name`, `Email`, `Phone`) VALUES
(987654, '3342', 'Riley', 'Chen', 'riley.chen@email.com', '(555) 123-4567'),
(789012, '3434', 'Avery', 'Jackson', 'avery.jackson@email.com', '(555) 234-5678');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_student`
--

CREATE TABLE `attendance_student` (
  `Student_ID` int(11) NOT NULL,
  `class_ID` int(11) NOT NULL,
  `Courses_ID` int(11) NOT NULL,
  `status` text NOT NULL,
  `attendance_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance_student`
--

INSERT INTO `attendance_student` (`Student_ID`, `class_ID`, `Courses_ID`, `status`, `attendance_date`) VALUES
(99887766, 0, 3030, 'Absent', '2024-11-21'),
(12345678, 0, 1232, 'Absent', '2024-11-25'),
(55667788, 0, 1232, 'Present', '2024-11-25'),
(99887766, 0, 1232, 'Present', '2024-11-25'),
(99887766, 0, 3030, 'Absent', '2024-11-28'),
(44332211, 0, 20202, 'Absent', '2024-12-02'),
(10101, 0, 20202, 'Absent', '2024-12-02'),
(11223344, 0, 20202, 'Absent', '2024-12-02'),
(12345678, 0, 20202, 'Absent', '2024-12-02'),
(55667788, 0, 20202, 'Absent', '2024-12-02'),
(12345678, 0, 1232, 'Absent', '2024-12-02'),
(55667788, 0, 1232, 'Present', '2024-12-02'),
(99887766, 0, 1232, 'Present', '2024-12-02'),
(12345678, 0, 1232, 'Absent', '2024-12-02'),
(55667788, 0, 1232, 'Present', '2024-12-02'),
(99887766, 0, 1232, 'Present', '2024-12-02'),
(10101, 0, 20202, 'Present', '2024-12-02'),
(11223344, 0, 20202, 'Present', '2024-12-02'),
(12345678, 0, 20202, 'Present', '2024-12-02'),
(55667788, 0, 20202, 'Absent', '2024-12-02'),
(99887766, 0, 3030, 'Absent', '2024-12-02'),
(12345678, 0, 1232, 'Present', '2024-12-03'),
(55667788, 0, 1232, 'Present', '2024-12-03'),
(99887766, 0, 1232, 'Absent', '2024-12-03'),
(99887766, 0, 3030, 'Absent', '2024-12-23'),
(99887766, 0, 3030, 'Absent', '2025-03-19');

-- --------------------------------------------------------

--
-- Table structure for table `class`
--

CREATE TABLE `class` (
  `Class_ID` int(11) NOT NULL,
  `Courses_ID` int(11) NOT NULL,
  `Start_Time` text NOT NULL,
  `End_Time` text NOT NULL,
  `Day` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `class`
--

INSERT INTO `class` (`Class_ID`, `Courses_ID`, `Start_Time`, `End_Time`, `Day`) VALUES
(101, 20202, '09:00 AM', '10:30 AM', '2 1'),
(102, 60606, '11:00 AM', '12:30 PM', '3 5'),
(103, 1232, '8:00AM', '8:50AM', '1 3'),
(105, 3030, '1:00PM', '2:50PM', '3 5'),
(205, 3412, '3:00PM', '4:50PM', '2 4');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `Courses_ID` int(11) NOT NULL,
  `Courses_Name` text NOT NULL,
  `Courses_code` int(11) NOT NULL,
  `instructor_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`Courses_ID`, `Courses_Name`, `Courses_code`, `instructor_ID`) VALUES
(1232, 'Database', 600, 2002),
(3030, 'Calculus I', 0, 1001),
(3412, 'Software Engineering', 0, 2002),
(20202, 'Calculus I', 0, 1001);

-- --------------------------------------------------------

--
-- Table structure for table `excuses`
--

CREATE TABLE `excuses` (
  `Excuse_ID` int(11) NOT NULL,
  `Student_ID` int(11) NOT NULL,
  `Courses_ID` int(11) NOT NULL,
  `Class_ID` int(11) NOT NULL,
  `Excuse_Text` text NOT NULL,
  `Excuse_Date` date NOT NULL,
  `Submitted_At` date NOT NULL,
  `Status` enum('Pending','Accepted','Rejected') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `excuses`
--

INSERT INTO `excuses` (`Excuse_ID`, `Student_ID`, `Courses_ID`, `Class_ID`, `Excuse_Text`, `Excuse_Date`, `Submitted_At`, `Status`) VALUES
(86, 99887766, 3030, 0, 'تعبان', '0000-00-00', '0000-00-00', 'Accepted'),
(87, 12345678, 1232, 0, 'aa', '0000-00-00', '0000-00-00', 'Accepted'),
(88, 99887766, 3030, 0, 'Aaa', '0000-00-00', '0000-00-00', 'Accepted'),
(89, 12345678, 1232, 0, 'cxd', '0000-00-00', '0000-00-00', 'Accepted'),
(90, 99887766, 3030, 0, 'medical', '0000-00-00', '0000-00-00', 'Accepted'),
(91, 99887766, 1232, 0, 'medical', '0000-00-00', '0000-00-00', 'Accepted'),
(92, 99887766, 3030, 0, 'ljkcnghkflgn', '0000-00-00', '0000-00-00', 'Accepted');

-- --------------------------------------------------------

--
-- Table structure for table `instructor`
--

CREATE TABLE `instructor` (
  `instructor_ID` int(11) NOT NULL,
  `First_Name` text NOT NULL,
  `Last_Name` text NOT NULL,
  `Email` text NOT NULL,
  `Password` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instructor`
--

INSERT INTO `instructor` (`instructor_ID`, `First_Name`, `Last_Name`, `Email`, `Password`) VALUES
(1001, 'Emma', 'Davis', 'emma.davis@university.edu', 123),
(2002, 'Liam', 'Patel', 'liam.patel@university.edu', 1244);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `Student_ID` int(11) NOT NULL,
  `Password` int(11) NOT NULL,
  `First_Name` text NOT NULL,
  `Last_Name` text NOT NULL,
  `Email` text NOT NULL,
  `Advisor_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`Student_ID`, `Password`, `First_Name`, `Last_Name`, `Email`, `Advisor_ID`) VALUES
(10101, 123456, 'Sophia', 'Miller', 'sophiamiller@example.com', 987654),
(11223344, 13443, 'Alex', 'Rivera', 'alex.rivera@university.edu', 987654),
(12345678, 123, 'Jamie', 'Thompson', ' jamie.thompson@university.edu', 987654),
(55667788, 44332, 'Casey', 'Brooks', 'casey.brooks@university.edu', 789012),
(87654321, 1344543, 'Taylor', 'Morgan', ' taylor.morgan@university.edu', 987654),
(99887766, 1343, 'Morgan', 'Lee', 'morgan.lee@university.edu', 789012);

-- --------------------------------------------------------

--
-- Table structure for table `student_course`
--

CREATE TABLE `student_course` (
  `Student_ID` int(11) NOT NULL,
  `Courses_ID` int(11) NOT NULL,
  `class_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_course`
--

INSERT INTO `student_course` (`Student_ID`, `Courses_ID`, `class_ID`) VALUES
(12345678, 1232, 103),
(55667788, 1232, 103),
(99887766, 1232, 103),
(44332211, 20202, 101),
(10101, 20202, 101),
(11223344, 20202, 101),
(12345678, 20202, 101),
(44332211, 20202, 101),
(55667788, 20202, 101),
(99887766, 3030, 105),
(99887766, 3412, 205);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `class`
--
ALTER TABLE `class`
  ADD PRIMARY KEY (`Class_ID`,`Courses_ID`);

--
-- Indexes for table `excuses`
--
ALTER TABLE `excuses`
  ADD PRIMARY KEY (`Excuse_ID`);

--
-- Indexes for table `instructor`
--
ALTER TABLE `instructor`
  ADD PRIMARY KEY (`instructor_ID`),
  ADD UNIQUE KEY `Password` (`Password`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`Student_ID`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `excuses`
--
ALTER TABLE `excuses`
  MODIFY `Excuse_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
