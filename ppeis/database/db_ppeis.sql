-- phpMyAdmin SQL Dump
-- version 4.0.4
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Jan 21, 2016 at 12:14 AM
-- Server version: 5.6.12-log
-- PHP Version: 5.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `db_ppeis`
--
CREATE DATABASE IF NOT EXISTS `db_ppeis` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `db_ppeis`;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_accounts`
--

CREATE TABLE IF NOT EXISTS `tbl_accounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(20) NOT NULL,
  `password` varchar(100) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `type` enum('0','1','','') NOT NULL,
  `status` enum('1','0','','') NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `tbl_accounts`
--

INSERT INTO `tbl_accounts` (`id`, `username`, `password`, `fullname`, `type`, `status`) VALUES
(1, 'admin', 'YWRtaW4=', 'Ruperto Robles', '0', '1'),
(7, 'jenie', 'YWRtaW4=', 'Jenie Lyn M. Buduan', '1', '1');

--
-- Triggers `tbl_accounts`
--
DROP TRIGGER IF EXISTS `trigger_accounts_system_settings`;
DELIMITER //
CREATE TRIGGER `trigger_accounts_system_settings` AFTER INSERT ON `tbl_accounts`
 FOR EACH ROW INSERT INTO tbl_system_settings (account_id) VALUES (NEW.id)
//
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_employee`
--

CREATE TABLE IF NOT EXISTS `tbl_employee` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `employee` varchar(150) NOT NULL,
  `position_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `position_id` (`position_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `tbl_employee`
--

INSERT INTO `tbl_employee` (`id`, `employee`, `position_id`) VALUES
(5, 'Maryanne E,R. Darauay', 1),
(6, 'Giovanni Maguddayao', 1),
(7, 'Jenie Lyn M. Buduan', 3),
(8, 'Engr. Ronilo H. Bulseco', 5),
(9, 'Ruperto Robles', 4);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_employee_position`
--

CREATE TABLE IF NOT EXISTS `tbl_employee_position` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `position` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `tbl_employee_position`
--

INSERT INTO `tbl_employee_position` (`id`, `position`) VALUES
(1, 'Regional Director'),
(2, 'Administrative Aide III'),
(3, 'Accountant'),
(4, 'Supply Officer I'),
(5, 'Chief, FAD'),
(6, 'Chief, PFPD'),
(7, 'Assistant Regional Director'),
(8, 'Senior Economic Development Specialist');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items`
--

CREATE TABLE IF NOT EXISTS `tbl_items` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(250) DEFAULT 'def.png',
  `name` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `particulars_id` int(11) NOT NULL DEFAULT '0',
  `serial_num` varchar(150) DEFAULT NULL,
  `property_num` varchar(100) NOT NULL,
  `unit_id` int(11) NOT NULL DEFAULT '0',
  `unit_val` decimal(19,2) NOT NULL,
  `on_hand_per_count` int(11) NOT NULL,
  `status_id` int(11) DEFAULT '0',
  `date_acquired` date NOT NULL,
  `date_declared_unserviceable` date NOT NULL,
  `date_of_depreciation` date NOT NULL,
  `rem_gen` varchar(255) NOT NULL,
  `rem_issued_to_id` int(11) NOT NULL DEFAULT '0',
  `place_id` int(11) NOT NULL DEFAULT '0',
  `account_id` int(11) NOT NULL DEFAULT '0',
  `fund_id` int(11) NOT NULL,
  `date_added` datetime NOT NULL,
  `approved_mode` enum('0','1','','') NOT NULL DEFAULT '0',
  `action_mode` enum('--','Add','Update','Delete') NOT NULL DEFAULT '--',
  PRIMARY KEY (`id`),
  UNIQUE KEY `property_num` (`property_num`),
  UNIQUE KEY `serial_num` (`serial_num`),
  KEY `unit_id` (`unit_id`),
  KEY `place_id` (`place_id`),
  KEY `status_id` (`status_id`),
  KEY `particulars_id` (`particulars_id`),
  KEY `rem_issued_to_id` (`rem_issued_to_id`),
  KEY `account_id` (`account_id`),
  KEY `fund_id` (`fund_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=404 ;

--
-- Dumping data for table `tbl_items`
--

INSERT INTO `tbl_items` (`id`, `image`, `name`, `description`, `particulars_id`, `serial_num`, `property_num`, `unit_id`, `unit_val`, `on_hand_per_count`, `status_id`, `date_acquired`, `date_declared_unserviceable`, `date_of_depreciation`, `rem_gen`, `rem_issued_to_id`, `place_id`, `account_id`, `fund_id`, `date_added`, `approved_mode`, `action_mode`) VALUES
(3, 'def.png', 'Lenovo', 'Laptop', 211, '3', '3', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '0', 'Delete'),
(4, 'def.png', 'Lenovo', 'Laptop', 211, '4', '4', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', ''),
(5, 'def.png', 'Lenovo', 'Laptop', 211, '5', '5', 2, '1000.00', 1, 3, '2015-03-12', '2016-01-20', '2016-01-13', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', ''),
(6, 'def.png', 'Lenovo', 'Laptop', 211, '6', '6', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(7, 'def.png', 'Lenovo', 'Laptop', 211, '7', '7', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(8, 'def.png', 'Lenovo', 'Laptop', 211, '8', '8', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(9, 'def.png', 'Lenovo', 'Laptop', 211, '9', '9', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(10, 'def.png', 'Lenovo', 'Laptop', 211, '10', '10', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(11, 'def.png', 'Lenovo', 'Laptop', 211, '11', '11', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(12, 'def.png', 'Lenovo', 'Laptop', 211, '12', '12', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(13, 'def.png', 'Lenovo', 'Laptop', 211, '13', '13', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(14, 'def.png', 'Lenovo', 'Laptop', 211, '14', '14', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(15, 'def.png', 'Lenovo', 'Laptop', 211, '15', '15', 2, '1000.00', 1, 3, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(16, 'def.png', 'Lenovo', 'Laptop', 211, '16', '16', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(17, 'def.png', 'Lenovo', 'Laptop', 211, '17', '17', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:47', '1', '--'),
(18, 'def.png', 'Lenovo', 'Laptop', 211, '18', '18', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(19, 'def.png', 'Lenovo', 'Laptop', 211, '19', '19', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(20, 'def.png', 'Lenovo', 'Laptop', 211, '20', '20', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(21, 'def.png', 'Lenovo', 'Laptop', 211, '21', '21', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(22, 'def.png', 'Lenovo', 'Laptop', 211, '22', '22', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(23, 'def.png', 'Lenovo', 'Laptop', 211, '23', '23', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(24, 'def.png', 'Lenovo', 'Laptop', 211, '24', '24', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(25, 'def.png', 'Lenovo', 'Laptop', 211, '25', '25', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(26, 'def.png', 'Lenovo', 'Laptop', 211, '26', '26', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(27, 'def.png', 'Lenovo', 'Laptop', 211, '27', '27', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(28, 'def.png', 'Lenovo', 'Laptop', 211, '28', '28', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(29, 'def.png', 'Lenovo', 'Laptop', 211, '29', '29', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(30, 'def.png', 'Lenovo', 'Laptop', 211, '30', '30', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(31, 'def.png', 'Lenovo', 'Laptop', 211, '31', '31', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(32, 'def.png', 'Lenovo', 'Laptop', 211, '32', '32', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(33, 'def.png', 'Lenovo', 'Laptop', 211, '33', '33', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(34, 'def.png', 'Lenovo', 'Laptop', 211, '34', '34', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(35, 'def.png', 'Lenovo', 'Laptop', 211, '35', '35', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(36, 'def.png', 'Lenovo', 'Laptop', 211, '36', '36', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(37, 'def.png', 'Lenovo', 'Laptop', 211, '37', '37', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(38, 'def.png', 'Lenovo', 'Laptop', 211, '38', '38', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(39, 'def.png', 'Lenovo', 'Laptop', 211, '39', '39', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(40, 'def.png', 'Lenovo', 'Laptop', 211, '40', '40', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(41, 'def.png', 'Lenovo', 'Laptop', 211, '41', '41', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:48', '1', '--'),
(42, 'def.png', 'Lenovo', 'Laptop', 211, '42', '42', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(43, 'def.png', 'Lenovo', 'Laptop', 211, '43', '43', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(44, 'def.png', 'Lenovo', 'Laptop', 211, '44', '44', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(45, 'def.png', 'Lenovo', 'Laptop', 211, '45', '45', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(46, 'def.png', 'Lenovo', 'Laptop', 211, '46', '46', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(47, 'def.png', 'Lenovo', 'Laptop', 211, '47', '47', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(48, 'def.png', 'Lenovo', 'Laptop', 211, '48', '48', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(49, 'def.png', 'Lenovo', 'Laptop', 211, '49', '49', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(50, 'def.png', 'Lenovo', 'Laptop', 211, '50', '50', 2, '1000.00', 1, 1, '2015-03-08', '2015-03-08', '2015-03-08', '', 6, 6, 1, 3, '2015-03-08 00:51:49', '1', '--'),
(303, 'def.png', 'Lenovo', 'Laptop', 222, '15296', '15296', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(304, 'def.png', 'Lenovo', 'Laptop', 222, '11971', '11971', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(305, 'def.png', 'Lenovo', 'Laptop', 222, '18152', '18152', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(306, 'def.png', 'Lenovo', 'Laptop', 222, '18570', '18570', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(307, 'def.png', 'Lenovo', 'Laptop', 222, '16452', '16452', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(308, 'def.png', 'Lenovo', 'Laptop', 222, '11100', '11100', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(309, 'def.png', 'Lenovo', 'Laptop', 222, '13907', '13907', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(310, 'def.png', 'Lenovo', 'Laptop', 222, '14057', '14057', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(311, 'def.png', 'Lenovo', 'Laptop', 222, '10166', '10166', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(312, 'def.png', 'Lenovo', 'Laptop', 222, '19118', '19118', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(313, 'def.png', 'Lenovo', 'Laptop', 222, '18316', '18316', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:44', '1', ''),
(314, 'def.png', 'Lenovo', 'Laptop', 222, '12649', '12649', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(315, 'def.png', 'Lenovo', 'Laptop', 222, '12377', '12377', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(316, 'def.png', 'Lenovo', 'Laptop', 222, '13208', '13208', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(317, 'def.png', 'Lenovo', 'Laptop', 222, '14813', '14813', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(318, 'def.png', 'Lenovo', 'Laptop', 222, '19035', '19035', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(319, 'def.png', 'Lenovo', 'Laptop', 222, '14022', '14022', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(320, 'def.png', 'Lenovo', 'Laptop', 222, '15560', '15560', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(321, 'def.png', 'Lenovo', 'Laptop', 222, '11838', '11838', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(322, 'def.png', 'Lenovo', 'Laptop', 222, '12900', '12900', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(323, 'def.png', 'Lenovo', 'Laptop', 222, '11037', '11037', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(324, 'def.png', 'Lenovo', 'Laptop', 222, '13361', '13361', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(325, 'def.png', 'Lenovo', 'Laptop', 222, '12828', '12828', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(326, 'def.png', 'Lenovo', 'Laptop', 222, '18935', '18935', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(327, 'def.png', 'Lenovo', 'Laptop', 222, '14361', '14361', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(328, 'def.png', 'Lenovo', 'Laptop', 222, '18800', '18800', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(329, 'def.png', 'Lenovo', 'Laptop', 222, '16221', '16221', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(330, 'def.png', 'Lenovo', 'Laptop', 222, '16824', '16824', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(331, 'def.png', 'Lenovo', 'Laptop', 222, '19932', '19932', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(332, 'def.png', 'Lenovo', 'Laptop', 222, '19063', '19063', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(333, 'def.png', 'Lenovo', 'Laptop', 222, '15453', '15453', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(334, 'def.png', 'Lenovo', 'Laptop', 222, '11256', '11256', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(335, 'def.png', 'Lenovo', 'Laptop', 222, '18685', '18685', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(336, 'def.png', 'Lenovo', 'Laptop', 222, '16336', '16336', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(337, 'def.png', 'Lenovo', 'Laptop', 222, '18963', '18963', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(338, 'def.png', 'Lenovo', 'Laptop', 222, '11919', '11919', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(339, 'def.png', 'Lenovo', 'Laptop', 222, '16560', '16560', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:45', '1', ''),
(340, 'def.png', 'Lenovo', 'Laptop', 222, '17810', '17810', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(341, 'def.png', 'Lenovo', 'Laptop', 222, '10186', '10186', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(342, 'def.png', 'Lenovo', 'Laptop', 222, '13500', '13500', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(343, 'def.png', 'Lenovo', 'Laptop', 222, '14493', '14493', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(344, 'def.png', 'Lenovo', 'Laptop', 222, '15670', '15670', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(345, 'def.png', 'Lenovo', 'Laptop', 222, '17564', '17564', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(346, 'def.png', 'Lenovo', 'Laptop', 222, '15686', '15686', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(347, 'def.png', 'Lenovo', 'Laptop', 222, '18423', '18423', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(348, 'def.png', 'Lenovo', 'Laptop', 222, '17104', '17104', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(349, 'def.png', 'Lenovo', 'Laptop', 222, '14530', '14530', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(350, 'def.png', 'Lenovo', 'Laptop', 222, '13165', '13165', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(351, 'def.png', 'Lenovo', 'Laptop', 222, '19286', '19286', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(352, 'def.png', 'Lenovo', 'Laptop', 222, '14300', '14300', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 08:59:46', '1', ''),
(353, 'def.png', 'Lenovo', 'Laptop', 222, '13403', '13403', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(354, 'def.png', 'Lenovo', 'Laptop', 222, '19976', '19976', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(355, 'def.png', 'Lenovo', 'Laptop', 222, '17479', '17479', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(356, 'def.png', 'Lenovo', 'Laptop', 222, '14630', '14630', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(357, 'def.png', 'Lenovo', 'Laptop', 222, '18954', '18954', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(358, 'def.png', 'Lenovo', 'Laptop', 222, '18109', '18109', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(359, 'def.png', 'Lenovo', 'Laptop', 222, '14661', '14661', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(360, 'def.png', 'Lenovo', 'Laptop', 222, '15528', '15528', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(361, 'def.png', 'Lenovo', 'Laptop', 222, '12375', '12375', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(362, 'def.png', 'Lenovo', 'Laptop', 222, '14192', '14192', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(363, 'def.png', 'Lenovo', 'Laptop', 222, '18307', '18307', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(364, 'def.png', 'Lenovo', 'Laptop', 222, '11092', '11092', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(365, 'def.png', 'Lenovo', 'Laptop', 222, '14605', '14605', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(366, 'def.png', 'Lenovo', 'Laptop', 222, '10411', '10411', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(367, 'def.png', 'Lenovo', 'Laptop', 222, '16856', '16856', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(368, 'def.png', 'Lenovo', 'Laptop', 222, '11013', '11013', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(369, 'def.png', 'Lenovo', 'Laptop', 222, '11581', '11581', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(370, 'def.png', 'Lenovo', 'Laptop', 222, '13955', '13955', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:11', '1', '--'),
(371, 'def.png', 'Lenovo', 'Laptop', 222, '13744', '13744', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(372, 'def.png', 'Lenovo', 'Laptop', 222, '19978', '19978', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(373, 'def.png', 'Lenovo', 'Laptop', 222, '14241', '14241', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(374, 'def.png', 'Lenovo', 'Laptop', 222, '17010', '17010', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(375, 'def.png', 'Lenovo', 'Laptop', 222, '17410', '17410', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(376, 'def.png', 'Lenovo', 'Laptop', 222, '17671', '17671', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(377, 'def.png', 'Lenovo', 'Laptop', 222, '18523', '18523', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(378, 'def.png', 'Lenovo', 'Laptop', 222, '16765', '16765', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(379, 'def.png', 'Lenovo', 'Laptop', 222, '11290', '11290', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(380, 'def.png', 'Lenovo', 'Laptop', 222, '18784', '18784', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(381, 'def.png', 'Lenovo', 'Laptop', 222, '15362', '15362', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(382, 'def.png', 'Lenovo', 'Laptop', 222, '15406', '15406', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(383, 'def.png', 'Lenovo', 'Laptop', 222, '13823', '13823', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(384, 'def.png', 'Lenovo', 'Laptop', 222, '13001', '13001', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(385, 'def.png', 'Lenovo', 'Laptop', 222, '10697', '10697', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(386, 'def.png', 'Lenovo', 'Laptop', 222, '10121', '10121', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(387, 'def.png', 'Lenovo', 'Laptop', 222, '18446', '18446', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(388, 'def.png', 'Lenovo', 'Laptop', 222, '15011', '15011', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(389, 'def.png', 'Lenovo', 'Laptop', 222, '15467', '15467', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(390, 'def.png', 'Lenovo', 'Laptop', 222, '13099', '13099', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(391, 'def.png', 'Lenovo', 'Laptop', 222, '13596', '13596', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(392, 'def.png', 'Lenovo', 'Laptop', 222, '14502', '14502', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(393, 'def.png', 'Lenovo', 'Laptop', 222, '15607', '15607', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:12', '1', '--'),
(394, 'def.png', 'Lenovo', 'Laptop', 222, '11525', '11525', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(395, 'def.png', 'Lenovo', 'Laptop', 222, '12711', '12711', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(396, 'def.png', 'Lenovo', 'Laptop', 222, '16161', '16161', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(397, 'def.png', 'Lenovo', 'Laptop', 222, '12056', '12056', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(398, 'def.png', 'Lenovo', 'Laptop', 222, '17589', '17589', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(399, 'def.png', 'Lenovo', 'Laptop', 222, '14228', '14228', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(400, 'def.png', 'Lenovo', 'Laptop', 222, '19676', '19676', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(401, 'def.png', 'Lenovo', 'Laptop', 222, '10751', '10751', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(402, 'def.png', 'Lenovo', 'Laptop', 222, '18477', '18477', 2, '1000.00', 1, 1, '2015-03-13', '2015-03-13', '2015-03-13', '', 6, 6, 1, 3, '2015-03-13 09:00:13', '1', '--'),
(403, 'def.png', 'Smart Tv', 'Samsung', 211, '00035152', 'RDC-0101', 1, '50000.00', 1, 1, '2015-03-11', '0000-00-00', '0000-00-00', '', 7, 1, 1, 3, '2015-03-13 15:17:16', '1', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items_funding`
--

CREATE TABLE IF NOT EXISTS `tbl_items_funding` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `fund` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `tbl_items_funding`
--

INSERT INTO `tbl_items_funding` (`id`, `fund`) VALUES
(3, 'NEDA'),
(4, 'RDC');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items_particulars`
--

CREATE TABLE IF NOT EXISTS `tbl_items_particulars` (
  `id` int(11) NOT NULL,
  `particulars` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_items_particulars`
--

INSERT INTO `tbl_items_particulars` (`id`, `particulars`) VALUES
(211, 'Office Equipments'),
(222, 'Furniture and Fixtures'),
(223, 'IT Equipments and Parts'),
(224, 'Books'),
(240, 'Office Heavy Equipment'),
(241, 'Office Vehicle Equipment'),
(250, 'Other Office Equipment');

--
-- Triggers `tbl_items_particulars`
--
DROP TRIGGER IF EXISTS `trigger_particulars_view`;
DELIMITER //
CREATE TRIGGER `trigger_particulars_view` AFTER INSERT ON `tbl_items_particulars`
 FOR EACH ROW INSERT INTO `tbl_items_view` (`particulars_id`) values(NEW.id)
//
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items_place`
--

CREATE TABLE IF NOT EXISTS `tbl_items_place` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `place` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `tbl_items_place`
--

INSERT INTO `tbl_items_place` (`id`, `place`) VALUES
(1, 'FAD'),
(5, 'PMED'),
(6, 'PFPD'),
(7, 'PDI'),
(8, 'ORD'),
(9, 'Library');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items_status`
--

CREATE TABLE IF NOT EXISTS `tbl_items_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `status` varchar(25) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `tbl_items_status`
--

INSERT INTO `tbl_items_status` (`id`, `status`) VALUES
(1, 'Serviceable'),
(3, 'Unserviceable'),
(4, 'Others');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items_unit`
--

CREATE TABLE IF NOT EXISTS `tbl_items_unit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit` varchar(25) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `tbl_items_unit`
--

INSERT INTO `tbl_items_unit` (`id`, `unit`) VALUES
(1, 'pcs'),
(2, 'unit');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items_view`
--

CREATE TABLE IF NOT EXISTS `tbl_items_view` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `number_of_items` int(11) DEFAULT '1',
  `particulars_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `particulars_id` (`particulars_id`),
  KEY `particulars_id_2` (`particulars_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `tbl_items_view`
--

INSERT INTO `tbl_items_view` (`id`, `number_of_items`, `particulars_id`) VALUES
(1, 30, 211),
(2, 10, 222),
(3, 10, 223),
(4, 1, 224),
(5, 3, 240),
(6, 3, 241),
(7, 3, 250);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_system`
--

CREATE TABLE IF NOT EXISTS `tbl_system` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(250) NOT NULL,
  `version` double NOT NULL,
  `copyright` varchar(25) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `tbl_system`
--

INSERT INTO `tbl_system` (`id`, `title`, `version`, `copyright`) VALUES
(1, 'PPEIS', 2, '2016');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_system_settings`
--

CREATE TABLE IF NOT EXISTS `tbl_system_settings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int(11) NOT NULL,
  `refresh_to_view` int(11) NOT NULL DEFAULT '0',
  `theme` enum('darkcodes','silentguy','','') NOT NULL DEFAULT 'darkcodes',
  PRIMARY KEY (`id`),
  KEY `account_id` (`account_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `tbl_system_settings`
--

INSERT INTO `tbl_system_settings` (`id`, `account_id`, `refresh_to_view`, `theme`) VALUES
(1, 1, 0, 'darkcodes'),
(2, 7, 0, 'darkcodes');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_items_year`
--
CREATE TABLE IF NOT EXISTS `view_items_year` (
`year` int(4)
);
-- --------------------------------------------------------

--
-- Stand-in structure for view `view_latest_item`
--
CREATE TABLE IF NOT EXISTS `view_latest_item` (
`id` int(11) unsigned
,`name` varchar(200)
,`description` text
);
-- --------------------------------------------------------

--
-- Stand-in structure for view `view_total_items`
--
CREATE TABLE IF NOT EXISTS `view_total_items` (
`total_items` bigint(21)
);
-- --------------------------------------------------------

--
-- Stand-in structure for view `view_un_approved_items`
--
CREATE TABLE IF NOT EXISTS `view_un_approved_items` (
`id` int(11) unsigned
,`image` varchar(250)
,`name` varchar(200)
,`description` text
,`particulars_id` int(11)
,`serial_num` varchar(150)
,`property_num` varchar(100)
,`unit_id` int(11)
,`unit_val` decimal(19,2)
,`status_id` int(11)
,`date_acquired` date
,`rem_gen` varchar(255)
,`rem_issued_to_id` int(11)
,`place_id` int(11)
,`account_id` int(11)
,`fund_id` int(11)
,`date_added` datetime
,`approved_mode` enum('0','1','','')
,`action_mode` enum('--','Add','Update','Delete')
);
-- --------------------------------------------------------

--
-- Structure for view `view_items_year`
--
DROP TABLE IF EXISTS `view_items_year`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_items_year` AS select distinct extract(year from `tbl_items`.`date_acquired`) AS `year` from `tbl_items` order by `tbl_items`.`date_acquired`;

-- --------------------------------------------------------

--
-- Structure for view `view_latest_item`
--
DROP TABLE IF EXISTS `view_latest_item`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_latest_item` AS select `tbl_items`.`id` AS `id`,`tbl_items`.`name` AS `name`,`tbl_items`.`description` AS `description` from `tbl_items` where (`tbl_items`.`approved_mode` = '1') order by `tbl_items`.`date_added` desc limit 1;

-- --------------------------------------------------------

--
-- Structure for view `view_total_items`
--
DROP TABLE IF EXISTS `view_total_items`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_total_items` AS select count(0) AS `total_items` from `tbl_items`;

-- --------------------------------------------------------

--
-- Structure for view `view_un_approved_items`
--
DROP TABLE IF EXISTS `view_un_approved_items`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_un_approved_items` AS select `tbl_items`.`id` AS `id`,`tbl_items`.`image` AS `image`,`tbl_items`.`name` AS `name`,`tbl_items`.`description` AS `description`,`tbl_items`.`particulars_id` AS `particulars_id`,`tbl_items`.`serial_num` AS `serial_num`,`tbl_items`.`property_num` AS `property_num`,`tbl_items`.`unit_id` AS `unit_id`,`tbl_items`.`unit_val` AS `unit_val`,`tbl_items`.`status_id` AS `status_id`,`tbl_items`.`date_acquired` AS `date_acquired`,`tbl_items`.`rem_gen` AS `rem_gen`,`tbl_items`.`rem_issued_to_id` AS `rem_issued_to_id`,`tbl_items`.`place_id` AS `place_id`,`tbl_items`.`account_id` AS `account_id`,`tbl_items`.`fund_id` AS `fund_id`,`tbl_items`.`date_added` AS `date_added`,`tbl_items`.`approved_mode` AS `approved_mode`,`tbl_items`.`action_mode` AS `action_mode` from `tbl_items` where (`tbl_items`.`approved_mode` = '0');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_employee`
--
ALTER TABLE `tbl_employee`
  ADD CONSTRAINT `tbl_employee_position` FOREIGN KEY (`position_id`) REFERENCES `tbl_employee_position` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tbl_items`
--
ALTER TABLE `tbl_items`
  ADD CONSTRAINT `tbl_items_account_id` FOREIGN KEY (`account_id`) REFERENCES `tbl_accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tbl_items_fund_id` FOREIGN KEY (`fund_id`) REFERENCES `tbl_items_funding` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tbl_items_particulars_id` FOREIGN KEY (`particulars_id`) REFERENCES `tbl_items_particulars` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tbl_items_place_id` FOREIGN KEY (`place_id`) REFERENCES `tbl_items_place` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tbl_items_rem_issued_to_id` FOREIGN KEY (`rem_issued_to_id`) REFERENCES `tbl_employee` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tbl_items_status_id` FOREIGN KEY (`status_id`) REFERENCES `tbl_items_status` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tbl_items_unit_id` FOREIGN KEY (`unit_id`) REFERENCES `tbl_items_unit` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_items_view`
--
ALTER TABLE `tbl_items_view`
  ADD CONSTRAINT `tbl_items_particulars_view` FOREIGN KEY (`particulars_id`) REFERENCES `tbl_items_particulars` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tbl_system_settings`
--
ALTER TABLE `tbl_system_settings`
  ADD CONSTRAINT `accounts_system_settings` FOREIGN KEY (`account_id`) REFERENCES `tbl_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
