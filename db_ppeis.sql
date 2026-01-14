-- phpMyAdmin SQL Dump
-- version 4.0.4
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Feb 29, 2016 at 03:15 AM
-- Server version: 5.1.30-community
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
(1, 'FAD.Supply', 'c3VwcGx5b2ZmaWNl', 'Ruperto Robles', '0', '0'),
(7, 'FAD.Accounting', 'YWNjb3VudGFudA==', 'Jenie Lyn M. Buduan', '1', '0');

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
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=1048 ;

--
-- Dumping data for table `tbl_employee`
--

INSERT INTO `tbl_employee` (`id`, `employee`, `position_id`) VALUES
(5, 'Maryanne E,R. Darauay', 1),
(6, 'Giovanni Maguddayao', 1007),
(7, 'Jenie Lyn M. Buduan', 3),
(8, 'Ronilo H. Bulseco', 5),
(9, 'Ruperto Robles', 4),
(10, 'VAVillanueva', 1007),
(999, 'None', 1001),
(1000, 'Anthony James C. Articulo', 1002),
(1001, 'JAAcorda', 8),
(1003, 'MZPadua', 1007),
(1004, 'EMDePeralta', 8),
(1005, 'RTAndres', 8),
(1007, 'JMPattaguan', 1001),
(1008, 'EMCabutaje', 8),
(1009, 'CSBunagan', 1001),
(1010, 'GVDayag', 1002),
(1011, 'AMMansibang', 1007),
(1012, 'JBRodrigo', 1003),
(1013, 'MZCabalza', 8),
(1014, 'JTUnciano', 1004),
(1015, 'MSdeLaza', 1003),
(1016, 'ASantos', 1001),
(1018, 'GLCatolos', 1002),
(1019, 'AGTuddao', 1009),
(1020, 'Lost', 1001),
(1021, 'FCTannagan', 8),
(1022, 'RMAgustin', 1008),
(1023, 'Jovita M. Garo', 1010),
(1024, 'Garage', 1001),
(1025, 'Lorna E. Duruin', 1010),
(1026, 'AMLagajet', 2),
(1027, 'FPTumaliuan', 7),
(1028, 'LCIsrael', 1002),
(1029, 'AYLasam', 8),
(1030, 'LdMarasigan', 8),
(1031, 'Guard', 1001),
(1032, 'VBUbaldo', 1001),
(1033, 'DCDumlao', 1003),
(1034, 'GMTapulao', 1001),
(1035, 'Supply', 1001),
(1036, 'RMMorales', 1008),
(1037, 'KMolina', 1001),
(1038, 'MLTobias', 1009),
(1039, 'AGOrtiz', 1001),
(1040, 'KLBayubay', 1005),
(1041, 'JRBaltazar', 1008),
(1042, 'EBArugay', 1001),
(1043, 'LDayag', 1001),
(1044, 'WTalamayan', 1001),
(1045, 'MMMaglaya', 1003),
(1046, 'MDLaza', 1001),
(1047, 'DILG', 1001);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_employee_position`
--

CREATE TABLE IF NOT EXISTS `tbl_employee_position` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `position` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=1011 ;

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
(8, 'Senior Economic Development Specialist'),
(9, 'Cashier'),
(1000, 'Chief PMED'),
(1001, 'Others'),
(1002, 'Chief Economic Development Specialist'),
(1003, 'Supervising Economic Development Specialist'),
(1004, ' 	Economic Development Specialist II'),
(1005, ' 	Economic Development Specialist I'),
(1006, ' 	Administrative Officer IV'),
(1007, 'Administrative Assistant III'),
(1008, ' 	Administrative Assistant II'),
(1009, ' 	Administrative Aide VI'),
(1010, 'Resident Auditor');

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
  `date_disposed` date NOT NULL,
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
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=1343 ;

--
-- Dumping data for table `tbl_items`
--

INSERT INTO `tbl_items` (`id`, `image`, `name`, `description`, `particulars_id`, `serial_num`, `property_num`, `unit_id`, `unit_val`, `on_hand_per_count`, `status_id`, `date_acquired`, `date_declared_unserviceable`, `date_of_depreciation`, `date_disposed`, `rem_gen`, `rem_issued_to_id`, `place_id`, `account_id`, `fund_id`, `date_added`, `approved_mode`, `action_mode`) VALUES
(414, 'def.png', 'Filing Cabinet (hermaco)', 'green', 221, 'NRO2-FC-016-00', 'NRO2-FC-016-00', 2, '350.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 10, 1, 3, '2016-01-27 14:41:33', '1', '--'),
(415, 'def.png', 'Steel Cabinet With Vault', 'Steel cabinet with Vault', 221, 'NEDA-01-01 03-77', 'NEDA-01-01 03-77', 2, '4000.00', 1, 3, '2015-03-31', '2016-02-04', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-01-27 14:47:28', '1', '--'),
(416, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'NRO2 01-03  MAY 2014', 'NRO2 01-03  MAY 2014', 1, '132324.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 14, 1, 3, '2016-01-27 15:01:53', '1', '--'),
(417, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'NRO2 01-03 05-2014', 'NRO2 01-03 05-2014', 2, '132324.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 14, 1, 3, '2016-01-27 15:04:23', '1', '--'),
(418, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'NRO2 03-03 05-2014', 'NRO2 03-03 05-2014', 2, '132324.00', 1, 1, '2015-05-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 14, 1, 3, '2016-01-27 15:16:19', '1', '--'),
(419, 'def.png', 'Samsung Smart Tv 55 Inches', 'Samsung Smart TV 55 inches', 221, 'NINP JUNE 2014', 'NINP JUNE 2014', 2, '133000.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 3, '2016-01-27 15:19:51', '1', '--'),
(420, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-01-90', 'Pioneer-01-90', 2, '2400.00', 1, 4, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 1, 7, 3, '2016-01-27 15:22:34', '1', '--'),
(421, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-02-90', 'Pioneer-02-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 7, 3, '2016-01-27 15:23:40', '1', '--'),
(422, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-03-90', 'Pioneer-03-90', 2, '2400.00', 1, 3, '2015-03-31', '2016-02-04', '0000-00-00', '0000-00-00', '', 7, 1000, 7, 3, '2016-01-27 15:28:50', '1', '--'),
(423, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-04-90', 'Pioneer-04-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 7, 3, '2016-01-27 15:30:13', '1', '--'),
(424, 'def.png', 'Inter Core 2 Duo E6300 Package 17 Inches Aoc Lcd Monitor', 'Inter Core 2 Duo E6300 Package 17 inches AOC LCD Monitor', 223, 'KR2-01-06 12-2007', 'KR2-01-06 12-2007', 3, '33800.00', 1, 3, '2007-12-06', '2016-02-04', '0000-00-00', '0000-00-00', '', 1001, 1001, 1, 3, '2016-01-27 15:47:38', '1', '--'),
(425, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-05-90', 'Pioneer-05-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 1000, 7, 3, '2016-01-27 16:01:48', '1', '--'),
(426, 'def.png', 'Edimax 24 Port Switch', 'EDIMAX 24 PORT SWITCH', 223, 'PDMF-NZAID 01-01 FEB. 2008', 'PDMF-NZAID 01-01 FEB. 2008', 2, '3750.00', 1, 1, '2008-02-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1003, 1, 3, '2016-01-27 16:02:23', '1', '--'),
(427, 'def.png', 'Ngas Server Ibm System 3400', 'NGAS SERVER IBM SYSTEM 3400', 223, 'SERVER - ENGAS 01-01 JULY 2008', 'SERVER - ENGAS 01-01 JULY 2008', 2, '140500.00', 1, 1, '2008-07-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-27 16:03:53', '1', '--'),
(428, 'def.png', '1 Gb Pc2-5300 Ddr2 Sdram', '1 GB PC2-5300 DDR2 SDRAM', 223, 'PART', 'PART', 2, '15238.00', 1, 1, '2015-05-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-27 16:06:36', '1', '--'),
(429, 'def.png', 'Engas Software', 'ENGAS SOFTWARE', 223, 'ENGAS-01-01 SEPT. 2008 SFTWR', 'ENGAS-01-01 SEPT. 2008 SFTWR', 3, '55523.00', 1, 1, '2008-09-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 999, 1, 3, '2016-01-27 16:08:41', '1', '--'),
(430, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-06-90', 'Pioneer-06-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 7, 3, '2016-01-27 16:10:04', '1', '--'),
(431, 'def.png', 'Desktop Computer, Core2 Duo Cpu Clone Monitor Samsung Lcd', 'DESKTOP COMPUTER, CORE2 DUO CPU CLONE MONITOR SAMSUNG LCD', 223, 'CORE2 D NINP-01-04 OCT. 2008', 'CORE2 D NINP-01-04 OCT. 2008', 2, '23300.00', 1, 1, '2008-10-04', '0000-00-00', '0000-00-00', '0000-00-00', '', 1005, 1002, 1, 3, '2016-01-27 16:16:31', '1', '--'),
(432, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-07-90', 'Pioneer-07-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 7, 3, '2016-01-27 16:16:47', '1', '--'),
(434, 'def.png', 'CPU CLONE Monitor - Samsung Lcd', 'MONITOR - SAMSUNG LCD', 223, 'CORE2 D NINP-03-04 OCT. 2008', 'CORE2 D NINP-03-04 OCT. 2008', 2, '23300.00', 1, 3, '2008-10-04', '2016-02-15', '0000-00-00', '0000-00-00', '', 1007, 7, 1, 3, '2016-01-27 16:28:20', '1', '--'),
(435, 'def.png', 'Cpu Clone Monitor Samsung Lcd Sn', 'CPU CLONE MONITOR SAMSUNG LCD SN', 223, 'CORE2 D NINP-04-04 OCT. 2008', 'CORE2 D NINP-04-04 OCT. 2008', 2, '23300.00', 1, 3, '2008-10-04', '2016-02-15', '0000-00-00', '0000-00-00', '', 1008, 1002, 1, 3, '2016-01-27 16:31:20', '1', '--'),
(436, 'def.png', 'Thinkpad X61 7676a27 Lenovo', 'THINKPAD X61 7676A27 LENOVO', 223, 'T-PAD 01-01 OCT. 2008', 'T-PAD 01-01 OCT. 2008', 2, '68000.00', 1, 3, '2008-10-01', '2016-02-15', '0000-00-00', '0000-00-00', '', 1004, 1002, 1, 3, '2016-01-27 16:33:16', '1', '--'),
(437, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-08-90', 'Pioneer-08-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 7, 3, '2016-01-27 16:34:44', '1', '--'),
(438, 'def.png', 'Adobe Acrobat 9 Std Software', 'ADOBE ACROBAT 9 STD SOFTWARE', 223, 'SOFTWR NINP 01-01 DEC. 2008', 'SOFTWR NINP 01-01 DEC. 2008', 2, '19360.00', 1, 1, '2008-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1002, 1, 3, '2016-01-27 16:35:11', '1', '--'),
(439, 'def.png', 'Scanner With Feeder', 'SCANNER WITH FEEDER', 223, 'SCAN NINP-01-01 DEC. 2008', 'SCAN NINP-01-01 DEC. 2008', 2, '30303.00', 1, 1, '2008-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1009, 1003, 1, 3, '2016-01-27 16:36:51', '1', '--'),
(440, 'def.png', 'Desktop Computer Hp Pavilion', 'DESKTOP COMPUTER HP PAVILION', 223, 'HP PAV NINP-03-07 DEC. 2008', 'HP PAV NINP-03-07 DEC. 2008', 2, '43400.00', 1, 1, '2008-12-07', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 7, 1, 3, '2016-01-27 16:39:36', '1', '--'),
(441, 'def.png', 'Desktop Computer, Hp Pavilion', 'DESKTOP COMPUTER, HP PAVILION', 223, 'HP PAV NINP-07-07 DEC. 2008', 'HP PAV NINP-07-07 DEC. 2008', 2, '43400.00', 1, 3, '2008-12-07', '2016-02-15', '0000-00-00', '0000-00-00', '', 1004, 1003, 1, 3, '2016-01-27 16:42:16', '1', '--'),
(443, 'def.png', 'Desktop Computer Hp Pavilion', 'DESKTOP COMPUTER HP PAVILION', 223, 'HP PAV NINP-06-07 DEC. 2008', 'HP PAV NINP-06-07 DEC. 2008', 2, '43400.00', 1, 1, '2008-12-07', '0000-00-00', '0000-00-00', '0000-00-00', '', 1011, 8, 1, 3, '2016-01-27 16:44:04', '1', '--'),
(444, 'def.png', 'Cpu Hp Pavilion Slimline', 'CPU HP Pavilion Slimline', 223, 'NINP-02-06 DEC. 2009', 'NINP-02-06 DEC. 2009', 2, '36500.00', 1, 1, '2009-12-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 1, 1, 3, '2016-01-27 16:46:05', '1', '--'),
(445, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-11-90', 'Pioneer-11-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1018, 5, 7, 3, '2016-01-27 16:48:37', '1', '--'),
(446, 'def.png', 'Cpu Hp Pavilion Slimline', 'CPU HP Pavilion Slimline', 223, 'NINP-03-06 DEC. 2009', 'NINP-03-06 DEC. 2009', 2, '36500.00', 1, 1, '2009-12-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1013, 6, 1, 3, '2016-01-27 16:49:53', '1', '--'),
(447, 'def.png', 'Cpu Hp Pavilion Slimline', 'CPU HP Pavilion Slimline', 223, 'NINP-04-06 DEC. 2009', 'NINP-04-06 DEC. 2009', 2, '36500.00', 1, 1, '2009-12-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1014, 5, 1, 3, '2016-01-27 16:51:40', '1', '--'),
(448, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-12-90', 'Pioneer-12-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1027, 6, 7, 3, '2016-01-27 16:52:25', '1', '--'),
(449, 'def.png', 'Cpu Hp Pavilion Slimline', 'CPU HP Pavilion Slimline', 223, 'NINP-05-06 DEC. 2009', 'NINP-05-06 DEC. 2009', 2, '36500.00', 1, 1, '2009-12-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1015, 5, 1, 3, '2016-01-27 16:53:19', '1', '--'),
(450, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-13-90', 'Pioneer-13-90', 2, '2400.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1015, 5, 7, 3, '2016-01-27 16:53:56', '1', '--'),
(451, 'def.png', 'Cpu Hp Pavilion Slimline', 'CPU HP Pavilion Slimline', 223, 'NINP-06-06 DEC. 2009', 'NINP-06-06 DEC. 2009', 2, '36500.00', 1, 1, '2009-12-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-01-27 16:54:41', '1', '--'),
(452, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-014-00', 'Pioneer-014-00', 2, '1800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 6, 1, 7, 3, '2016-01-27 16:56:12', '1', '--'),
(453, 'def.png', 'Netbook Asus Eee Pc 100fha', 'NETBOOK ASUS Eee PC 100FHA', 223, 'NINP-02-03 JAN. 2010', 'NINP-02-03 JAN. 2010', 2, '21995.00', 1, 3, '2016-02-02', '2016-02-04', '0000-00-00', '0000-00-00', '', 1021, 5, 1, 3, '2016-01-27 16:56:23', '1', '--'),
(454, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-015-00', 'Pioneer-015-00', 2, '1800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1019, 1, 7, 3, '2016-01-27 16:57:30', '1', '--'),
(455, 'def.png', 'Netbook Asus Eee Pc 100fha', 'NETBOOK ASUS Eee PC 100FHA', 223, 'NINP-03-03 JAN. 2010', 'NINP-03-03 JAN. 2010', 2, '21995.00', 1, 3, '2010-01-03', '2016-02-04', '0000-00-00', '0000-00-00', '', 1016, 6, 1, 3, '2016-01-27 16:58:00', '1', '--'),
(456, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-016-00', 'Pioneer-016-00', 2, '1800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1019, 1, 7, 3, '2016-01-27 16:58:58', '1', '--'),
(457, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-017-00', 'Pioneer-017-00', 2, '1800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1022, 1000, 1, 3, '2016-01-28 09:06:07', '1', '--'),
(458, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-018-00', 'Pioneer-018-00', 2, '1800.00', 1, 3, '2015-03-31', '2016-02-15', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-01-28 09:07:22', '1', '--'),
(459, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-019-00', 'Pioneer-019-00', 2, '1800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-01-28 09:08:23', '1', '--'),
(460, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-020-00', 'Pioneer-020-00', 2, '1800.00', 1, 3, '2015-03-31', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 6, 1, 3, '2016-01-28 09:09:12', '1', '--'),
(461, 'def.png', 'Pioneer Narra Typing Table', 'Pioneer Narra Typing Table', 222, 'Pioneer-021-00', 'Pioneer-021-00', 2, '800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 1, 1, 3, '2016-01-28 09:10:57', '1', '--'),
(462, 'def.png', 'Pioneer Narra Typing Table', 'Pioneer Narra Typing Table', 222, 'Pioneer-022-00', 'Pioneer-022-00', 2, '800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1019, 1, 1, 3, '2016-01-28 09:12:54', '1', '--'),
(463, 'def.png', 'Pioneer Narra Typing Table', 'Pioneer Narra Typing Table', 222, 'Pioneer-023-00', 'Pioneer-023-00', 2, '800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 7, 1000, 1, 3, '2016-01-28 09:13:53', '1', '--'),
(464, 'def.png', 'Pioneer Narra Typing Table', 'Pioneer Narra Typing Table', 222, 'Pioneer-025-01', 'Pioneer-025-01', 2, '800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 3, '2016-01-28 09:14:35', '1', '--'),
(465, 'def.png', 'Pioneer Narra Typing Table', 'Pioneer Narra Typing Table', 222, 'Pioneer-024-01', 'Pioneer-024-01', 2, '800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-01-28 09:15:42', '1', '--'),
(466, 'def.png', 'Pioneer Narra Typing Table', 'Pioneer Narra Typing Table', 222, 'Pioneer-026-01', 'Pioneer-026-01', 2, '800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 3, '2016-01-28 09:17:25', '1', '--'),
(467, 'def.png', 'Pioneer Narra Typing Table', 'Pioneer Narra Typing Table', 222, 'Pioneer-027-02', 'Pioneer-027-02', 2, '800.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-01-28 09:20:19', '1', '--'),
(468, 'def.png', 'Executive Narra Table With  7 Drawers Old', 'Executive Narra Table with  7 drawers old', 222, 'NR02-138-81', 'NR02-138-81', 2, '600.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 3, '2016-01-28 09:21:44', '1', '--'),
(469, 'def.png', 'Executive Narra Table With  7 Drawers Old', 'Executive Narra Table with  7 drawers old', 222, 'NR02-139-81', 'NR02-139-81', 2, '600.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 3, '2016-01-28 09:24:27', '1', '--'),
(470, 'def.png', 'Executive Narra Table With  7 Drawers Old', 'Executive Narra Table with  7 drawers old', 222, 'NR02-140-81', 'NR02-140-81', 2, '600.00', 1, 3, '2015-03-31', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 1006, 1, 3, '2016-01-28 09:26:58', '1', '--'),
(471, 'def.png', 'Executive Narra Table With  7 Drawers Old', 'Executive Narra Table with  7 drawers old', 222, 'NR02-141-81', 'NR02-141-81', 2, '600.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 12, 1, 3, '2016-01-28 09:27:53', '1', '--'),
(472, 'def.png', 'Executive Narra Table With  6 Drawers Old', 'Executive Narra Table with  6 drawers old', 222, 'NR02-143-81', 'NR02-143-81', 2, '500.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1031, 999, 1, 3, '2016-01-28 09:30:43', '1', '--'),
(473, 'def.png', 'Executive Narra Table With  7 Drawers Old', 'Executive Narra Table with  7 drawers old', 222, 'NR02-148-81', 'NR02-148-81', 2, '600.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 09:31:22', '1', '--'),
(474, 'def.png', 'Executive Narra Table With  7 Drawers Old', 'Executive Narra Table with  7 drawers old', 222, 'NR02-149-81', 'NR02-149-81', 2, '600.00', 1, 3, '2015-03-15', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 09:32:03', '1', '--'),
(475, 'def.png', 'Executive Narra Table With  6 Drawers Old', 'Executive Narra Table with  6 drawers old', 222, 'NR02-150-00', 'NR02-150-00', 2, '500.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 1023, 1007, 1, 3, '2016-01-28 09:34:31', '1', '--'),
(476, 'def.png', 'Executive Narra Table With 3 Drawers Old', 'Executive Narra Table wirth  3 drawers old', 222, 'NR02-153-00', 'NR02-153-00', 2, '400.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1001, 1, 3, '2016-01-28 09:38:33', '1', '--'),
(477, 'def.png', 'Executive Narra Table With  6 Drawers Old', 'Executive Narra Table with  6 drawers old', 222, 'NR02-154-00', 'NR02-154-00', 1, '600.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 1025, 1007, 1, 3, '2016-01-28 09:39:42', '1', '--'),
(478, 'def.png', 'Executive Narra Table With  3 Drawers Old', 'Executive Narra Table wirth  3 drawers old', 222, 'NR02-155-00', 'NR02-155-00', 2, '400.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-01-28 09:40:44', '1', '--'),
(479, 'def.png', 'Executive Narra Table With  4 Drawers Old', 'Executive Narra Table wirth  4 drawers old', 222, 'NR02-161-00', 'NR02-161-00', 2, '300.00', 1, 3, '2015-03-15', '2016-02-15', '0000-00-00', '0000-00-00', '', 1026, 1, 1, 3, '2016-01-28 09:55:54', '1', '--'),
(480, 'def.png', 'Dining Narra Table Old', 'Dining Narra table old', 222, 'NR02-165-00', 'NR02-165-00', 2, '1600.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 3, '2016-01-28 09:56:56', '1', '--'),
(481, 'def.png', 'Dining Narra Table Old', 'Dining Narra table old', 222, 'NR02-166-00', 'NR02-166-00', 2, '1600.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 3, '2016-01-28 09:57:49', '1', '--'),
(482, 'def.png', 'Long Narra Table Old', 'Long Narra Table old', 222, 'NR02-167-00', 'NR02-167-00', 2, '1600.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-01-28 09:58:54', '1', '--'),
(483, 'def.png', 'Table With  4 Drawers Plywood', 'Table with  4 drawers Plywood', 222, 'NR02-171-81', 'NR02-171-81', 2, '500.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 10:00:21', '1', '--'),
(484, 'def.png', 'Table With  3 Drawers Plywood ', 'Table with  3 drawers Plywood', 222, 'NR02-174-81', 'NR02-174-81', 2, '300.00', 1, 3, '2015-03-15', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 10:02:11', '1', '--'),
(485, 'def.png', 'Table With  2 Drawers Plywood', 'Table with 2 drawers Plywood', 222, 'NR02-178-81', 'NR02-178-81', 2, '250.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 3, '2016-01-28 10:03:56', '1', '--'),
(486, 'def.png', 'Table With  2 Drawers Plywood', 'Table with 2 drawers Plywood', 222, 'NR02-179-81', 'NR02-179-81', 2, '250.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1007, 1, 3, '2016-01-28 10:05:08', '1', '--'),
(487, 'def.png', 'Typing Table Drawers Plywood', 'Typing Table drawers Plywood', 222, 'NR02-180-81', 'NR02-180-81', 2, '200.00', 1, 3, '2015-03-15', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 1001, 1, 3, '2016-01-28 10:06:44', '1', '--'),
(488, 'def.png', 'Typing Table Drawers Plywood', 'Typing Table drawers Plywood', 222, 'NRO2-182-81', 'NRO2-182-81', 2, '200.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 10:07:54', '1', '--'),
(489, 'def.png', 'Typing Table Drawers Plywood', 'Typing Table drawers Plywood', 222, 'NR02-183-81', 'NR02-183-81', 1, '200.00', 1, 3, '2015-03-15', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 10:08:46', '1', '--'),
(490, 'def.png', 'Corner Table Plywood', 'Corner Table Plywood', 222, 'NR02-184-81', 'NR02-184-81', 2, '500.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 10:10:38', '1', '--'),
(491, 'def.png', 'Ordinary Table', 'Ordinary Table', 222, 'NR02-185-81', 'NR02-185-81', 2, '200.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 3, '2016-01-28 10:11:34', '1', '--'),
(492, 'def.png', 'Long Narra Cabinet', 'Long Narra Cabinet', 222, 'NR02-187-81', 'NR02-187-81', 2, '5500.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-01-28 10:14:26', '1', '--'),
(493, 'def.png', 'Long Narra Cabinet With High Panel', 'Long Narra Cabinet with high panel', 222, 'NR02-188-81', 'NR02-188-81', 2, '3000.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 3, '2016-01-28 10:15:23', '1', '--'),
(494, 'def.png', 'Narra Cabinet Aparador Type Brown', 'Narra Cabinet Aparador Type Brown', 222, 'NR02-192-81', 'NR02-192-81', 2, '750.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 10:16:15', '1', '--'),
(495, 'def.png', 'Cabinet With Open Upper Shelves', 'Cabinet with Open Upper Shelves', 222, 'NR02-202-00', 'NR02-202-00', 2, '260.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:18:48', '1', '--'),
(496, 'def.png', 'Cabinet With Open Upper Shelves', 'Cabinet with Open Upper Shelves', 222, 'NR02-205-00', 'NR02-205-00', 1, '260.00', 1, 1, '2015-03-15', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:19:51', '1', '--'),
(497, 'def.png', 'High Book Shelves With Glass For Encyclopedia', 'High Book Shelves with glass for encyclopedia', 222, 'NR02-214-00', 'NR02-214-00', 2, '600.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:22:17', '1', '--'),
(498, 'def.png', 'Book Shelves Aparador Type With Upper Glass Short', 'Book shelves aparador type with upper glass short', 222, 'NR02-215-00', 'NR02-215-00', 2, '500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:31:48', '1', '--'),
(499, 'def.png', 'Book Shelves Aparador Type With Upper Glass Short', 'Book shelves aparador type with upper glass short', 222, 'NR02-216-00', 'NR02-216-00', 2, '500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:33:23', '1', '--'),
(500, 'def.png', 'Book Shelves Aparador Type With Upper Glass Short', 'Book shelves aparador type with upper glass short', 222, 'NR02-217-00', 'NR02-217-00', 2, '500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:34:58', '1', '--'),
(501, 'def.png', 'Book Shelves Aparador Type With Upper Glass Short', 'Book shelves aparador type with upper glass short', 222, 'NR02-218-00', 'NR02-218-00', 2, '500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:35:50', '1', '--'),
(502, 'def.png', 'High Book Shelves Open Brown', 'High Book Shelves Open brown', 222, 'NR02-219-00', 'NR02-219-00', 2, '500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:36:58', '1', '--'),
(503, 'def.png', 'High Book Shelves Open Brown', 'High Book Shelves Open brown', 222, 'NR02-220-00', 'NR02-220-00', 2, '500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:37:58', '1', '--'),
(504, 'def.png', 'High Book Shelves Open Brown', 'High Book Shelves Open brown', 222, 'NR02-221-00', 'NR02-221-00', 2, '500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:39:22', '1', '--'),
(505, 'def.png', 'High Book Shelves Open Brown', 'High Book Shelves Open brown', 222, 'NR02-222-00', 'NR02-222-00', 2, '500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:40:34', '1', '--'),
(506, 'def.png', 'Dictionary Rostrum', 'Dictionary Rostrum', 222, 'NR02-228-00', 'NR02-228-00', 2, '100.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 3, '2016-01-28 10:42:02', '1', '--'),
(507, 'def.png', 'High Cabinet Open Back To Back', 'High Cabinet open back to back', 222, 'NR02-229-00', 'NR02-229-00', 2, '120.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:42:46', '1', '--'),
(508, 'def.png', 'Cabinet With Open Shelves Plywood', 'Cabinet with open shelves plywood', 222, 'NR02-002-12-99', 'NR02-002-12-99', 2, '7775.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-28 10:43:54', '1', '--'),
(509, 'def.png', 'Sanwa Table For Computer And Printer Table', 'Sanwa Table for Computer and Printer Table', 222, 'NRO2-259-90', 'NRO2-259-90', 2, '1200.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 3, '2016-01-28 10:46:40', '1', '--'),
(510, 'def.png', 'Rattan Sala Set With Green Cushion', 'Rattan Sala Set with Green Cushion', 222, 'NRO2-268-90', 'NRO2-268-90', 2, '1500.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-01-28 10:47:47', '1', '--'),
(511, 'def.png', 'Olympia Model Tipo 24 Inom 334-1', 'Olympia Model TIPO 24 INOM 334-1', 221, 'UNDP-001-76', 'UNDP-001-76', 2, '15000.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 7, 3, '2016-01-28 11:14:46', '1', '--'),
(512, 'def.png', 'Upholstered Sala Set With Glass Center Table', 'Upholstered Sala Set with Glass Center table', 222, 'NRO2-270-90', 'NRO2-270-90', 2, '2000.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-01-28 13:18:20', '1', '--'),
(513, 'def.png', 'Support Table', 'Support Table', 222, 'NRO2-302-90', 'NRO2-302-90', 2, '200.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-01-28 13:19:18', '1', '--'),
(514, 'def.png', 'Computer Table Sigma With Cpu Bracket', 'Computer Table Sigma with CPU bracket', 222, 'NRO2-001 06-99', 'NRO2-001 06-99', 2, '3600.00', 1, 1, '1999-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1032, 8, 1, 3, '2016-01-28 13:25:56', '1', '--'),
(515, 'def.png', 'Cubicles', 'Cubicles', 222, '2015', '2015', 2, '976872.00', 1, 1, '2015-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-01-28 13:26:58', '1', '--'),
(516, 'def.png', 'External Drive Portable 320 Gb  2.5inches', 'External Drive Portable 320 GB  2.5inches', 223, 'KR2 02-05 JUNE 2010', 'KR2 02-05 JUNE 2010', 2, '3710.00', 1, 1, '2010-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-01-28 13:30:57', '1', '--'),
(517, 'def.png', 'External Drive Portable 320 Gb  2.5inches', 'External Drive Portable 320 GB  2.5inches', 223, 'KR2 03-05 JUNE 2010', 'KR2 03-05 JUNE 2010', 2, '3710.00', 1, 3, '2010-06-05', '2016-02-06', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-01-28 13:33:04', '1', '--'),
(518, 'def.png', 'External Drive Portable 320 Gb  2.5inches', 'External Drive Portable 320 GB  2.5inches', 223, 'KR2 04-05 JUNE 2010', 'KR2 04-05 JUNE 2010', 2, '3710.00', 1, 1, '2010-06-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 1015, 5, 1, 3, '2016-01-28 13:34:44', '1', '--'),
(519, 'def.png', '3 In  1 Printer Hp', '3 in  1 Printer HP', 223, 'KR2 01-01 JUNE 2010', 'KR2 01-01 JUNE 2010', 2, '3710.00', 1, 3, '2010-06-01', '2016-02-15', '0000-00-00', '0000-00-00', '', 1019, 1, 1, 3, '2016-01-28 13:36:33', '1', '--'),
(520, 'def.png', 'Laserjet Printer Lbp 2900', 'LaserJet Printer LBP 2900', 223, 'KR2 02-01 JUNE 2010', 'KR2 02-01 JUNE 2010', 2, '6363.00', 1, 1, '2010-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 7, 1, 3, '2016-01-28 13:45:37', '1', '--'),
(521, 'def.png', 'Gpsmap', 'GPSMAP', 223, 'UNDP GPSMAP 01-01 JUNE 2010', 'UNDP GPSMAP 01-01 JUNE 2010', 2, '26500.00', 1, 1, '2010-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1028, 6, 1, 3, '2016-01-28 13:46:55', '1', '--'),
(522, 'def.png', 'Laptop - Dell Vostro 3700', 'LAPTOP - DELL VOSTRO 3700', 223, 'UNDP-LPT 01-01 NOV. 2010 UNDP 00057456-10-055 Transfer from UNDP', 'UNDP-LPT 01-01 NOV. 2010 UNDP 00057456-10-055 Transfer from UNDP', 2, '59700.00', 1, 1, '2010-11-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 13:49:03', '1', '--'),
(523, 'def.png', 'Arview 9.3.1 Software', 'Arview 9.3.1 Software', 223, 'UNDP-SFTWR 01-01 NOV. 2010', 'UNDP-SFTWR 01-01 NOV. 2010', 2, '145000.00', 1, 1, '2010-11-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1028, 6, 1, 3, '2016-01-28 13:50:54', '1', '--'),
(524, 'def.png', 'Mid-volume Printer ', 'MID-VOLUME PRINTER ', 223, 'NINP 01-01 DEC. 2010', 'NINP  01-01n DEC. 2010', 2, '26000.00', 1, 3, '2010-12-01', '2016-02-04', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 3, '2016-01-28 13:52:02', '1', '--'),
(525, 'def.png', 'Rack-type Server', 'Rack-Type Server', 223, 'NINP 01-02 2010-12', 'NINP 01-02 2010-12', 2, '177000.00', 1, 1, '2010-12-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 13:53:19', '1', '--'),
(526, 'def.png', 'Rack-server System Open Frame 36u', 'Rack-Server system Open Frame 36U', 223, 'NINP 01-03 2010-12', 'NINP 01-03 2010-12', 2, '36200.00', 1, 1, '2010-12-03', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 14:02:58', '1', '--'),
(527, 'def.png', 'Desktop No. 330. Lenovo', 'DESKTOP no. 330, LENOVO', 223, 'NINP-01-02 DEC. 2011', 'NINP-01-02 DEC. 2011', 2, '54500.00', 1, 1, '2011-12-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 6, 1, 1, 3, '2016-01-28 14:04:21', '1', '--'),
(528, 'def.png', 'Desktop No. 330, Lenovo', 'DESKTOP no. 330, LENOVO', 223, 'NINP-02-02 DEC. 2011', 'NINP-02-02 DEC. 2011', 2, '54500.00', 1, 1, '2011-12-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 1028, 6, 1, 3, '2016-01-28 14:07:27', '1', '--'),
(529, 'def.png', 'Sony Icd Recorder', 'Sony ICD Recorder', 223, 'NINP-01-01 DEC. 2011', 'NINP-01-01 DEC. 2011', 2, '6500.00', 1, 1, '2011-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 999, 1, 3, '2016-01-28 14:08:30', '1', '--'),
(530, 'def.png', 'Laptop, Lenovo G480 ', 'LAPTOP, Lenovo G480 ', 223, 'NINP-LAPTOP-01-05 NOV. 2012', 'NINP-LAPTOP-01-05 NOV. 2012', 2, '26400.00', 1, 1, '2012-11-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 1027, 6, 1, 3, '2016-01-28 14:10:52', '1', '--'),
(531, 'def.png', 'Laptop, Lenovo G480', 'LAPTOP, Lenovo G480', 223, 'NINP-LAPTOP-02-05 NOV. 2012', 'NINP-LAPTOP-02-05 NOV. 2012', 1, '26400.00', 1, 1, '2012-12-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 1033, 1004, 1, 3, '2016-01-28 14:15:31', '1', '--'),
(532, 'def.png', 'Laptop, Lenovo G480', 'LAPTOP, Lenovo G480', 223, 'NINP-LAPTOP-03-05 NOV. 2012', 'NINP-LAPTOP-03-05 NOV. 2012', 2, '26400.00', 1, 1, '2012-11-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 1, 1, 3, '2016-01-28 14:17:23', '1', '--'),
(533, 'def.png', 'Laptop, Lenovo G480', 'LAPTOP, Lenovo G480', 223, 'NINP-LAPTOP-04-05 NOV. 2012', 'NINP-LAPTOP-04-05 NOV. 2012', 2, '26400.00', 1, 1, '2012-11-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 1015, 5, 1, 3, '2016-01-28 14:18:46', '1', '--'),
(534, 'def.png', 'Laptop, Lenovo G480', 'LAPTOP, Lenovo G480', 223, 'NINP-LAPTOP-05-05 NOV. 2012', 'NINP-LAPTOP-05-05 NOV. 2012', 2, '26400.00', 1, 1, '2012-11-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 1034, 7, 1, 3, '2016-01-28 14:20:36', '1', '--'),
(535, 'def.png', 'D-link Qba01b2000477', 'D-LINK QBA01B2000477', 223, 'NINP-DLINK-01-01 DEC. 2012', 'NINP-DLINK-01-01 DEC. 2012', 2, '13000.00', 1, 1, '2012-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 14:21:30', '1', '--'),
(536, 'def.png', '3-g Router', '3-G ROUTER', 223, 'NINP-3G ROUTER-01-01 DEC. 2012', 'NINP-3G ROUTER-01-01 DEC. 2012', 2, '4200.00', 1, 1, '2012-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 14:22:16', '1', '--'),
(537, 'def.png', 'Apple Ipad2 ', 'APPLE IPad2 ', 223, 'NCO-Ipad2-01-06 NOV. 2012', 'NCO-Ipad2-01-06 NOV. 2012', 2, '31552.00', 1, 1, '2012-11-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 1002, 1, 3, '2016-01-28 14:23:10', '1', '--'),
(538, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-02-06 NOV. 2012', 'NCO-Ipad2-02-06 NOV. 2012', 2, '31552.00', 1, 1, '2012-11-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1015, 1002, 1, 3, '2016-01-28 14:24:26', '1', '--'),
(539, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-03-06 NOV. 2012', 'NCO-Ipad2-03-06 NOV. 2012', 2, '31552.00', 1, 1, '2012-11-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-01-28 14:25:37', '1', '--'),
(540, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-04-06 NOV. 2012', 'NCO-Ipad2-04-06 NOV. 2012', 2, '31552.00', 1, 1, '2012-11-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 3, '2016-01-28 14:26:53', '1', '--'),
(541, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-05-06 NOV. 2012', 'NCO-Ipad2-05-06 NOV. 2012', 1, '31552.00', 1, 1, '2012-11-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1027, 6, 1, 3, '2016-01-28 14:28:32', '1', '--'),
(542, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-06-06 NOV. 2012', 'NCO-Ipad2-06-06 NOV. 2012', 2, '31552.00', 1, 1, '2012-11-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 8, 1, 3, '2016-01-28 14:29:30', '1', '--'),
(543, 'def.png', 'Printer Hewit Packard Deskjet Ink', 'Printer Hewit Packard Deskjet Ink', 223, 'NINP-printer-01-07  July-2013', 'NINP-printer-01-07  July-2013', 2, '3393.00', 1, 1, '2013-07-07', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-01-28 14:32:23', '1', '--'),
(544, 'def.png', 'Printer Hewit Packard Deskjet Ink', 'Printer Hewit Packard Deskjet Ink', 223, 'NINP-printer-02-07 July-2013', 'NINP-printer-02-07 July-2013', 2, '3393.00', 1, 3, '2013-07-07', '2016-02-04', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-01-28 14:34:37', '1', '--'),
(545, 'def.png', 'Printer Hewlett Packard Deskjet Ink', 'Printer Hewlett Packard Deskjet Ink', 223, 'NINP-printer-03-07 July-2013', 'NINP-printer-03-07 July-2013', 2, '3393.00', 1, 3, '2013-07-07', '2016-02-15', '0000-00-00', '0000-00-00', '', 6, 1, 1, 3, '2016-01-28 14:36:22', '1', '--'),
(546, 'def.png', 'Printer Hewlett Packard Deskjet Ink', 'Printer Hewlett Packard Deskjet Ink', 223, 'NINP-printer-04-07 July-2013', 'NINP-printer-04-07 July-2013', 2, '3393.00', 1, 1, '2013-07-07', '0000-00-00', '0000-00-00', '0000-00-00', '', 1029, 1004, 1, 3, '2016-01-28 14:38:54', '1', '--'),
(547, 'def.png', 'Printer Hewlett Packard Deskjet Ink', 'Printer Hewlett Packard Deskjet Ink', 223, 'NINP-printer-05-07 July-2013', 'NINP-printer-05-07 July-2013', 2, '3393.00', 1, 1, '2013-07-07', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 1, 1, 3, '2016-01-28 14:41:51', '1', '--'),
(548, 'def.png', 'Printer Hewlett Packard Deskjet Ink', 'Printer Hewlett Packard Deskjet Ink', 223, 'NINP-printer-06-07 July-2013', 'NINP-printer-06-07 July-2013', 2, '3393.00', 1, 3, '2013-07-07', '2016-02-15', '0000-00-00', '0000-00-00', '', 1018, 5, 1, 3, '2016-01-28 14:44:32', '1', '--'),
(549, 'def.png', 'Printer Hewlett Packard Deskjet Ink', 'Printer Hewlett Packard Deskjet Ink', 223, 'NINP-printer-07-07 July-2013', 'NINP-printer-07-07 July-2013', 2, '3393.00', 1, 1, '2013-07-07', '0000-00-00', '0000-00-00', '0000-00-00', '', 1033, 1004, 1, 3, '2016-01-28 14:47:42', '1', '--'),
(550, 'def.png', 'Notebook Laptop', 'Notebook Laptop', 223, 'NINP-laptop-01-02 July-2013', 'NINP-laptop-01-02 July-2013', 2, '35000.00', 1, 1, '2013-07-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 1018, 5, 1, 3, '2016-01-28 14:50:01', '1', '--'),
(551, 'def.png', 'Notebook Laptop', 'Notebook Laptop', 223, 'NINP-laptop-02-02 July-2013', 'NINP-laptop-02-02 July-2013', 2, '35000.00', 1, 1, '2013-07-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 7, 1, 3, '2016-01-28 14:53:04', '1', '--'),
(552, 'def.png', 'Projector 2800 Lumens Sgva Reso', 'Projector 2800 Lumens SGVA Reso', 223, 'NINP-projector-01-02 July-2013', 'NINP-projector-01-02 July-2013', 2, '22861.00', 1, 1, '2013-07-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 14:54:13', '1', '--'),
(553, 'def.png', 'Projector 2800 Lumens Sgva Reso', 'Projector 2800 Lumens SGVA Reso', 223, 'NINP-projector-02-02 July-2013', 'NINP-projector-02-02 July-2013', 2, '22861.00', 1, 1, '2013-07-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 14:55:42', '1', '--'),
(554, 'def.png', 'Enterprise Wifi Router', 'Enterprise WiFI Router', 223, 'NINP-router-01-01 July-2013', 'NINP-router-01-01 July-2013', 2, '8297.00', 1, 1, '2013-07-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 14:56:57', '1', '--'),
(555, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-01-06 July-2013', 'NINP-Sphone-01-06 July-2013', 2, '24500.00', 1, 1, '2013-07-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 7, 1, 3, '2016-01-28 14:58:42', '1', '--'),
(556, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-02-06 July-2013', 'NINP-Sphone-02-06 July-2013', 2, '24500.00', 1, 1, '2013-07-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 8, 1, 3, '2016-01-28 15:00:25', '1', '--'),
(557, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-03-06 July-2013', 'NINP-Sphone-03-06 July-2013', 2, '24500.00', 1, 1, '2013-07-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1027, 6, 1, 3, '2016-01-28 15:02:35', '1', '--'),
(558, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-04-06 July-2013', 'NINP-Sphone-04-06 July-2013', 2, '24500.00', 1, 1, '2013-07-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1018, 5, 1, 3, '2016-01-28 15:05:07', '1', '--'),
(559, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-05-06 July-2013', 'NINP-Sphone-05-06 July-2013', 2, '24500.00', 1, 1, '2013-07-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 3, '2016-01-28 15:08:04', '1', '--'),
(560, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-06-06 July-2013', 'NINP-Sphone-06-06 July-2013', 2, '24500.00', 1, 1, '2013-07-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-01-28 15:10:50', '1', '--'),
(561, 'def.png', 'Printer Deskjet Ink Advantage All In One', 'Printer Deskjet Ink Advantage All in One', 223, 'NINP-printer-01-01 July-2013', 'NINP-printer-01-01 July-2013', 2, '3975.00', 1, 3, '2015-03-31', '2016-02-15', '0000-00-00', '0000-00-00', '', 9, 1, 1, 3, '2016-01-28 15:44:32', '1', '--'),
(562, 'def.png', 'Apple Macbook', 'Apple Macbook', 223, 'Jan-13', 'Jan-13', 2, '46280.00', 1, 1, '2015-01-13', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 8, 1, 3, '2016-01-28 15:45:53', '1', '--'),
(563, 'def.png', 'Rackmount Server With Windows Server Std 2008 R2 Software', 'Rackmount Server with Windows Server Std 2008 R2 Software', 223, 'Oct-11', 'Oct-11', 2, '395672.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-01-28 15:49:06', '1', '--'),
(564, 'def.png', 'Back Ups  Rs  500', 'BACK UPS  RS  500', 223, 'ninp jun 2014', 'ninp jun 2014', 2, '3708.00', 1, 3, '2014-06-01', '2016-02-04', '0000-00-00', '0000-00-00', '', 5, 8, 1, 3, '2016-01-28 15:49:58', '1', '--'),
(565, 'def.png', 'Back Ups  Rs  500', 'BACK UPS  RS  500', 223, 'ninp jun 2014 1', 'ninp jun 2014 1', 2, '3708.00', 1, 3, '2014-06-01', '2016-02-15', '0000-00-00', '0000-00-00', '', 1005, 6, 1, 3, '2016-01-28 15:52:07', '1', '--'),
(566, 'def.png', 'Back Ups  Rs  500', 'BACK UPS  RS  500', 223, 'ninp jun 2014 2', 'ninp jun 2014 2', 2, '3708.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1014, 5, 1, 3, '2016-01-28 15:53:58', '1', '--'),
(567, 'def.png', 'Back Ups  Rs  500', 'BACK UPS  RS  500', 223, 'ninp jun 2014 3', 'ninp jun 2014 3', 2, '3708.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1030, 1004, 1, 3, '2016-01-28 15:55:44', '1', '--'),
(568, 'def.png', 'Lenovo Laptop S410pt-91169', 'Lenovo Laptop S410PT-91169', 223, 'ninp jun 2014 4', 'ninp jun 2014 4', 2, '36995.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 8, 1, 3, '2016-01-28 15:56:58', '1', '--'),
(569, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014 5', 'ninp jun 2014 5', 2, '37990.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 3, '2016-01-28 15:58:05', '1', '--'),
(570, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014 6', 'ninp jun 2014 6', 2, '37990.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1001, 7, 1, 3, '2016-01-28 15:59:33', '1', '--'),
(571, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014 7', 'ninp jun 2014 7', 1, '37990.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1029, 1004, 1, 3, '2016-01-28 16:00:50', '1', '--'),
(572, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014 8', 'ninp jun 2014 8', 2, '37990.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1005, 6, 1, 3, '2016-01-28 16:01:44', '1', '--'),
(573, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014 9', 'ninp jun 2014 9', 2, '37990.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1018, 5, 1, 3, '2016-01-28 16:02:40', '1', '--'),
(574, 'def.png', 'Mikrotik  Rb1100ahx2 Router', 'Mikrotik  RB1100AHX2 Router', 223, 'ninp jun 2014 10', 'ninp jun 2014 10', 2, '35813.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:05:41', '1', '--'),
(575, 'def.png', 'Epson L210 Printer Cis 3-1', 'Epson L210 Printer CIS 3-1', 223, 'ninp august 2014', 'ninp august 2014', 2, '8380.00', 1, 3, '2014-08-01', '2016-02-15', '0000-00-00', '0000-00-00', '', 1007, 7, 1, 3, '2016-01-28 16:07:58', '1', '--'),
(576, 'def.png', 'Adobe Creative Cloud For Teams', 'Adobe Creative Cloud for Teams', 221, 'ninp august 2014 1', 'ninp august 2014 1', 2, '44146.00', 1, 3, '2014-08-01', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-01-28 16:14:43', '1', '--'),
(579, 'def.png', 'Nikon Dslr 5200', 'Nikon DSLR 5200', 221, 'ninp august 2014 4', 'ninp august 2014 4', 2, '39650.00', 1, 1, '2014-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:17:37', '1', '--'),
(580, 'def.png', 'Nikon Dslr 5200', 'Nikon DSLR 5200', 221, 'ninp august 2014 5', 'ninp august 2014 5', 2, '39650.00', 1, 1, '2014-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:18:32', '1', '--'),
(581, 'def.png', 'Logitech Wireless Presenter', 'Logitech Wireless Presenter', 221, 'ninp august 2014 6', 'ninp august 2014 6', 2, '2780.00', 1, 1, '2014-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:19:25', '1', '--'),
(582, 'def.png', 'Logitech Wireless Presenter', 'Logitech Wireless Presenter', 223, 'ninp august 2014 7', 'ninp august 2014 7', 2, '2780.00', 1, 1, '2014-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:21:26', '1', '--'),
(583, 'def.png', 'Hp Lj Pro Cd5225dn Color Printer', 'HP LJ PRO CD5225DN Color Printer', 223, 'ninp august 2014 8', 'ninp august 2014 8', 2, '116600.00', 1, 1, '2014-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:25:00', '1', '--'),
(584, 'def.png', 'Adobe Creative Cloud For Teams', 'Adobe Creative Cloud for Teams', 221, 'ninp august 2014 20', 'ninp august 2014 20', 2, '44146.00', 1, 3, '2014-08-01', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-01-28 16:27:37', '1', '--'),
(585, 'def.png', 'Sony Digital Voice Recorder', 'Sony Digital Voice RECORDER', 223, 'ninp august 2014 9', 'ninp august 2014 9', 2, '7990.00', 1, 1, '2014-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:27:56', '1', '--'),
(586, 'def.png', 'Adobe Creative Cloud For Teams', 'Adobe Creative Cloud for Teams', 221, 'ninp august 2014 21', 'ninp august 2014 21', 2, '44146.00', 1, 3, '2014-08-01', '2016-02-15', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-01-28 16:28:45', '1', '--'),
(587, 'def.png', 'Sony Digital Voice Recorder', 'Sony Digital Voice RECORDER', 223, 'ninp august 2014 12', 'ninp august 2014 12', 2, '7990.00', 1, 1, '2014-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:28:59', '1', '--'),
(588, 'def.png', 'Sony Digital Voice Recorder', 'Sony Digital Voice RECORDER', 223, 'ninp august 2014 13', 'ninp august 2014 13', 2, '7990.00', 1, 1, '2014-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-01-28 16:29:49', '1', '--'),
(595, 'def.png', 'Ceiling Fan, Standard 56 Inches', 'Ceiling fan, Standard 56 inches', 221, 'RDC-02-03 10-2001		', 'RDC-02-03 10-2001		', 2, '1200.00', 1, 1, '2001-10-03', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 7, 1, 4, '2016-01-29 08:32:22', '1', '--'),
(596, 'def.png', 'National Aircondition Cw-1203fph Snno.6d1104474', 'National Aircondition CW-1203FPH SNno.6D1104474', 221, 'DNT-001-1996		', 'DNT-001-1996		', 2, '21534.00', 1, 1, '1996-01-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1007, 1, 3, '2016-01-29 08:34:59', '1', '--'),
(597, 'def.png', 'Fabricated Narra, Cabinet Open 4 Shelves', 'Fabricated Narra, Cabinet open 4 shelves', 222, 'PDAC-001-09-99', 'PDAC-001-09-99', 2, '1400.00', 1, 1, '1999-09-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-01-29 08:36:09', '1', '--'),
(598, 'def.png', 'National Aircondition Cw-911fph Snno.082505014', 'National Aircondition CW-911FPH SNno.082505014', 221, 'DNT-003-1996', 'DNT-003-1996', 2, '21534.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 11, 1, 4, '2016-01-29 08:37:02', '1', '--'),
(599, 'def.png', 'Fabricated Narra, Cabinet Open 4 Shelves', 'Fabricated Narra, Cabinet open 4 shelves', 222, 'PDAC-003-09-99		', 'PDAC-003-09-99		', 2, '1400.00', 1, 1, '1999-09-03', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 4, '2016-01-29 08:37:41', '1', '--'),
(600, 'def.png', 'National Aircondition Cw-1803vph Snno. 731713472', 'National Aircondition CW-1803VPH SNno. 731713472', 221, 'DNT-005-1996		', 'DNT-005-1996		', 2, '21534.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-01-29 08:37:50', '1', '--'),
(601, 'def.png', 'National Aircondition Cw-1203fph Snno. 770816786', 'National Aircondition CW-1203FPH SNno. 770816786', 221, 'DNT-007-1996		', 'DNT-007-1996		', 2, '21534.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-01-29 08:38:41', '1', '--'),
(602, 'def.png', 'Fabricated Narra, Cabinet Open 4 Shelves', 'Fabricated Narra, Cabinet open 4 shelves', 222, 'PDAC-004-09-99		', 'PDAC-004-09-99		', 2, '1400.00', 1, 1, '1999-09-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 4, '2016-01-29 08:38:52', '1', '--'),
(603, 'def.png', 'National Aircondition Cw-1803vph Snno. 770816794', 'National Aircondition CW-1803VPH SNno. 770816794', 221, 'DNT-008-1996		', 'DNT-008-1996		', 2, '21534.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-01-29 08:39:46', '1', '--'),
(604, 'def.png', 'Fabricated Office Table Narra', 'Fabricated Office Table Narra', 222, 'PDAC-007-09-99		', 'PDAC-007-09-99		', 2, '1100.00', 1, 1, '1999-09-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-01-29 08:39:52', '1', '--'),
(605, 'def.png', 'Fabricated Office Table Narra', 'Fabricated Office Table Narra', 222, 'PDAC-008-09-99		', 'PDAC-008-09-99		', 2, '1100.00', 1, 1, '1999-09-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-01-29 08:40:58', '1', '--'),
(606, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq -sn No. -  6d0904888', 'KDK Ceiling Fans Model 56 VPQ -SN no. -  6D0904888', 221, 'RDC-001-010 -1997		', 'RDC-001-010 -1997	', 2, '2250.00', 1, 1, '1997-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 08:41:38', '1', '--'),
(607, 'def.png', 'Fabricated Office Table Narra', 'Fabricated Office Table Narra', 222, 'PDAC-009-09-99		', 'PDAC-009-09-99		', 2, '1100.00', 1, 1, '1999-09-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-01-29 08:41:52', '1', '--'),
(608, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq Sn No. - 6d0904548', 'KDK Ceiling Fans Model 56 VPQ SN no. - 6D0904548', 221, 'RDC-002-010 1997		', 'RDC-002-010 1997		', 2, '2250.00', 1, 1, '1997-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 08:42:41', '1', '--'),
(609, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq', 'KDK Ceiling Fans Model 56 VPQ', 221, 'SN no. - 5D1402374', 'RDC-003-010 1997		', 2, '2250.00', 1, 1, '1997-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 08:43:41', '1', '--'),
(610, 'def.png', 'Computer Chair With Gas Lift Without Arm', 'Computer chair with gas lift without arm', 222, 'CC FF-001-12-99		', 'CC FF-001-12-99		', 2, '1045.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-01-29 08:45:27', '1', '--'),
(611, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq ', 'KDK Ceiling Fans Model 56 VPQ', 221, 'Sn no. - 5D1402310', 'RDC-004-010 1997		', 2, '2250.00', 1, 1, '1997-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 08:45:37', '1', '--');
INSERT INTO `tbl_items` (`id`, `image`, `name`, `description`, `particulars_id`, `serial_num`, `property_num`, `unit_id`, `unit_val`, `on_hand_per_count`, `status_id`, `date_acquired`, `date_declared_unserviceable`, `date_of_depreciation`, `date_disposed`, `rem_gen`, `rem_issued_to_id`, `place_id`, `account_id`, `fund_id`, `date_added`, `approved_mode`, `action_mode`) VALUES
(612, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq', 'KDK Ceiling Fans Model 56 VPQ', 221, ' SN no. - 691804160	', 'RDC-005-010 1997		', 2, '2250.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 08:46:51', '1', '--'),
(613, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq', 'KDK Ceiling Fans Model 56 VPQ', 221, ' SN no. - 5D1402410	', 'RDC-006-010 1997		', 2, '2250.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 08:47:45', '1', '--'),
(614, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq', 'KDK Ceiling Fans Model 56 VPQ', 221, ' SN no. - D62210273', 'RDC-007-010 1997	', 2, '2250.00', 1, 1, '1997-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 08:49:00', '1', '--'),
(615, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq', 'KDK Ceiling Fans Model 56 VPQ', 221, ' SN no. - 6D0904550', 'RDC-008-010 1997		', 2, '2250.00', 1, 1, '1997-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 08:49:49', '1', '--'),
(616, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq', 'KDK Ceiling Fans Model 56 VPQ', 221, ' SN no. - 6D0904621', 'RDC-009-010 1997		', 2, '2250.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-01-29 08:50:40', '1', '--'),
(617, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq', 'KDK Ceiling Fans Model 56 VPQ ', 221, 'SN no. - 6D0904597', 'RDC-010-010 1997', 2, '2250.00', 1, 1, '1997-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 4, '2016-01-29 08:53:20', '1', '--'),
(618, 'def.png', 'Exec. Chair With Arm With Gas Lift', 'Exec. Chair with arm with gas lift', 222, 'ECFF 0011299', 'ECFF 0011299', 2, '4150.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-01-29 08:55:16', '1', '--'),
(619, 'def.png', 'Exec. Chair With Arm With Gas Lift', 'Exec. Chair with arm with gas lift', 222, 'ECFF0021299', 'ECFF0021299', 2, '4150.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-01-29 08:59:42', '1', '--'),
(620, 'def.png', 'Exec. Chair With Arm With Gas Lift', 'Exec. Chair with arm with gas lift', 222, 'ECFF0031299', 'ECFF0031299', 2, '4150.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-01-29 09:01:22', '1', '--'),
(621, 'def.png', 'Exec. Chair With Arm With Gas Lift', 'Exec. Chair with arm with gas lift', 222, 'ECFF0041299', 'ECFF0041299', 2, '4150.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 9, 1, 4, '2016-01-29 09:03:14', '1', '--'),
(623, 'def.png', 'Ohp Screen 60 X 60 Draper With Tripod', 'OHP Screen 60 x 60 Draper with Tripod', 223, 'RDC-001-09-01', 'RDC-001-09-01', 2, '8895.00', 1, 1, '2001-09-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1035, 999, 7, 4, '2016-01-29 09:06:58', '1', '--'),
(624, 'def.png', 'Exec. Chair With Arm With Gas Lift', 'Exec. Chair with arm with gas lift', 222, 'ECFF-0061299', 'ECFF-0061299', 2, '4150.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1004, 1, 4, '2016-01-29 09:08:32', '1', '--'),
(625, 'def.png', 'Exec. Chair With Arm With Gas Lift', 'Exec. Chair with arm with gas lift', 221, 'ECFF0071299', 'ECFF0071299', 2, '4150.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-01-29 09:15:03', '1', '--'),
(626, 'def.png', 'Exec. Chair With Arm With Gas Lift', 'Exec. Chair with arm with gas lift', 221, 'ECFF0081299', 'ECFF0081299', 2, '4150.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-01-29 09:16:14', '1', '--'),
(627, 'def.png', 'Floor Polisher Heavy Duty Brand Wilson', ' Model 40616', 221, 'Serial No113099669', 'FPHDJE-12-9902-02-12-99', 2, '19800.00', 1, 1, '1999-12-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 09:17:04', '1', '--'),
(628, 'def.png', 'Vacumm Cleaner Brand National ', ' Color Blueblack Model Mc9027 1100w 15l Japan', 221, 'VC JE -12-9901-01-12-99', 'VC JE -12-9901-01-12-99', 2, '5200.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1001, 1, 4, '2016-01-29 09:19:29', '1', '--'),
(629, 'def.png', 'Computer Table Without Cpu Bracket', 'Computer Table without CPU bracket', 221, 'CTFF0021299', 'CTFF0021299', 2, '2950.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 7, 1000, 1, 4, '2016-01-29 09:20:51', '1', '--'),
(630, 'def.png', 'Floor Polisher Heavy Duty', '  Brand Wilson Model 40616', 221, ' Serial No 113099704', 'FPHD JE-12-9901-02-12-99', 2, '19800.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 09:22:25', '1', '--'),
(631, 'def.png', 'Computer Table Without Cpu Bracket', 'Computer Table without CPU bracket', 221, 'CTFF0031299', 'CTFF0031299', 2, '2950.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 1000, 1, 4, '2016-01-29 09:24:20', '1', '--'),
(632, 'def.png', 'Heavy Duty Cutter Model Zac 370', 'Heavy Duty Cutter Model ZAC 370', 221, 'HDC OE-001-12-99		', 'HDC OE-001-12-99', 2, '3500.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 09:24:40', '1', '--'),
(633, 'def.png', 'Sala Set', 'SALA SET', 221, ' RDC-01-0403-2015 		', ' RDC-01-0403-2015 	', 2, '15396.00', 1, 1, '2015-03-04', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 7, 1, 4, '2016-01-29 09:25:35', '1', '--'),
(634, 'def.png', 'Heavy Duty Stapler Serial No. 960181', ' Brand Power Stone Ps-615  Beige', 221, 'Serial No. 960181', 'OE- 001-03 12-99		', 2, '1999.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1015, 8, 1, 4, '2016-01-29 09:26:20', '1', '--'),
(635, 'def.png', 'Sala Set', 'SALA SET', 221, 'RDC-01-0403-2015', 'RDC-01-0403-2015', 2, '15396.00', 1, 1, '2015-04-03', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-01-29 09:26:47', '1', '--'),
(636, 'def.png', 'Heavy Duty Stapler Beige', 'Heavy Duty Stapler Brand Power Stone PS-615 Serial No. 960131 Beige', 221, 'Serial No. 960131', 'OE-  002-03 12-99', 2, '1390.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1011, 8, 1, 4, '2016-01-29 09:27:41', '1', '--'),
(637, 'def.png', 'Sala Set', 'SALA SET', 221, 'RDC-01-0403-2015 1', 'RDC-01-0403-2015 1', 2, '15396.00', 1, 1, '2015-04-03', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 4, '2016-01-29 09:29:24', '1', '--'),
(638, 'def.png', 'Heavy Duty Stapler', 'Brand Power Stone PS-615 black', 221, ' Serial No 960201', 'OE-  003-03 12-99	', 2, '1390.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1002, 1, 4, '2016-01-29 09:30:37', '1', '--'),
(639, 'def.png', 'Sala Set', 'SALA SET', 221, 'RDC-01-0403-2015 2', 'RDC-01-0403-2015 2', 2, '15396.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-01-29 09:30:44', '1', '--'),
(640, 'def.png', 'Hp Psc 1315 3 In 1 Printer', 'HP PSC 1315 3 in 1 Printer', 223, 'RDC2M-01-01-10-06		', 'RDC2M-01-01-10-06		', 2, '6600.00', 1, 1, '2006-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1037, 8, 7, 4, '2016-01-29 09:32:43', '1', '--'),
(641, 'def.png', 'Dining Set', 'DINING SET', 221, ' RDC-01-0303-2015 		', ' RDC-01-0303-2015 	', 2, '30000.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 09:33:23', '1', '--'),
(642, 'def.png', 'Toa Power Amplifier', 'Model P-150D 150WCH 8 omhs 220 WCH 4 omhs Made in Japan', 221, 'Serial No. 70022679', 'AOE-001-12-99		', 2, '43000.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 09:33:33', '1', '--'),
(643, 'def.png', 'Sala Set', 'SALA SET', 221, 'RDC-01-0303-2015', 'RDC-01-0303-2015', 2, '30000.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 09:35:25', '1', '--'),
(644, 'def.png', 'Studio Mixer Trilogy', 'Studio Mixer TRILOGY', 221, ' Serial No. 16460198', 'AOE-001b-12-99	', 2, '43000.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 09:35:32', '1', '--'),
(645, 'def.png', 'External Power Supply ', 'External Power Supply', 221, 'Serial No. 16760467', 'AOE-001c-12-99	', 2, '43000.00', 1, 1, '1999-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 09:40:24', '1', '--'),
(646, 'def.png', 'Tv Stand', 'TV Stand', 221, 'RDC-01-0107-2006		', 'RDC-01-0107-2006	', 2, '4500.00', 1, 1, '2006-01-07', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 09:41:24', '1', '--'),
(647, 'def.png', 'Rostrum Narra', 'Rostrum Narra', 221, 'RDC-01-0108-2007		', 'RDC-01-0108-2007', 2, '4000.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 09:43:07', '1', '--'),
(648, 'def.png', 'Ceiling Fans', 'Ceiling fans', 221, 'RDC2M-09-2005		', 'RDC2M-09-2005		', 2, '1180.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-01-29 09:45:32', '1', '--'),
(649, 'def.png', '3 Way Professional Speaker, 500w, 8 18', '3 Way Professional Speaker, 500W, 8 18', 221, 'RDC-01-0107-2008		', 'RDC-01-0107-2008', 2, '4735.00', 1, 1, '2015-03-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1001, 1, 4, '2016-01-29 09:46:51', '1', '--'),
(651, 'def.png', 'Monobloc Chairs Without Arm, P 75 7815', 'Monobloc Chairs without arm, P 75 7815', 221, 'RDC-001 TO 01105-97		', 'RDC-001 TO 01105-97		', 2, '833.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-01-29 09:48:20', '1', '--'),
(653, 'def.png', 'Creative Muvo Txpm', 'Creative Muvo TXPM', 221, 'RDC2M-09-2005', 'RDC2M-09-2005', 1, '5400.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 7, 1, 4, '2016-01-29 09:51:11', '1', '--'),
(654, 'def.png', 'Monobloc Chairs With Hand Allied P 125', 'Monobloc Chairs with hand Allied P 125', 221, 'RDC-001 to 01205-97		', 'RDC-001 to 01205-97		', 2, '1500.00', 1, 1, '1997-12-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 09:51:58', '1', '--'),
(655, 'def.png', 'Keyang Mitsubishi Grass Cutter', 'Keyang Mitsubishi Grass Cutter', 221, 'RDC2M-01-01 12-2005		', 'RDC2M-01-01 12-2005		', 2, '9000.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 09:53:36', '1', '--'),
(656, 'def.png', 'Air Condition Carrier, 2hp With Remote ', 'Air Condition Carrier, 2HP with remote', 221, 'SN 111802794', 'RDC2M-01-03 12-2006	', 2, '23500.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 7, 1000, 1, 4, '2016-01-29 09:56:22', '1', '--'),
(657, 'def.png', 'Monobloc Chairs Plastic With Hand Support', 'Monobloc Chairs Plastic with hand Support', 221, 'RDC-001-01808-98		', 'RDC-001-01808-98		', 2, '2513.00', 1, 1, '1998-08-18', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 09:56:47', '1', '--'),
(658, 'def.png', 'Conference Tables', 'Conference Tables ', 221, 'RDC-001 TO 0201998		', 'RDC-001 TO 0201998	', 2, '34500.00', 1, 1, '1998-02-20', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 09:57:55', '1', '--'),
(659, 'def.png', 'Air Condition Carrier, 2hp With  Remote', 'Air Condition Carrier, 2HP with  remote', 221, '111802100		', 'RDC2M-02-03 12-2006		', 2, '23500.00', 1, 1, '2006-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 4, '2016-01-29 09:58:09', '1', '--'),
(660, 'def.png', 'Open Bookshelves 4 Shelves Gemelina', 'Open Bookshelves 4 shelvesm Gemelina', 221, 'RDC-001-12-98		', 'RDC-001-12-98		', 2, '2777.00', 1, 1, '1998-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 4, '2016-01-29 10:01:29', '1', '--'),
(661, 'def.png', 'Open Bookshelves 4 Shelves Gemelina', 'Open Bookshelves 4 shelvesm Gemelina', 221, 'RDC-002-12-98		', 'RDC-002-12-98		', 2, '2777.00', 1, 1, '1998-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-01-29 10:03:08', '1', '--'),
(662, 'def.png', 'Car Wash With Accessories', 'Car Wash with Accessories', 221, 'RDC-01-001 06-2008		', 'RDC-01-001 06-2008		', 2, '5200.00', 1, 1, '2006-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1038, 999, 1, 4, '2016-01-29 10:19:24', '1', '--'),
(663, 'def.png', 'Paper Shredder', 'Paper Shredder', 221, 'RDC 01-01 DEC. 2009		', 'RDC 01-01 DEC. 2009		', 2, '6310.00', 1, 1, '2009-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-01-29 10:20:49', '1', '--'),
(664, 'def.png', 'Punching Binding Machine', 'Punching Binding Machine', 221, 'RDC 01-01 APRIL 2010		', 'RDC 01-01 APRIL 2010		', 2, '10399.00', 1, 1, '2010-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-01-29 10:22:57', '1', '--'),
(665, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 01-07 APRIL 2010		', 'RDC 01-07 APRIL 2010		', 2, '13894.00', 1, 1, '2010-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-01-29 10:26:00', '1', '--'),
(666, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 02-07 APRIL 2010		', 'RDC 02-07 APRIL 2010		', 2, '13894.00', 1, 1, '2010-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-01-29 10:28:28', '1', '--'),
(667, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 03-07 APRIL 2010		', 'RDC 03-07 APRIL 2010		', 2, '13894.00', 1, 1, '2010-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-01-29 10:29:29', '1', '--'),
(668, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 04-07 APRIL 2010		', 'RDC 04-07 APRIL 2010	', 2, '13894.00', 1, 1, '2010-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-01-29 10:30:18', '1', '--'),
(669, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 05-07 APRIL 2010		', 'RDC 05-07 APRIL 2010		', 2, '13124.00', 1, 1, '2010-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-01-29 10:30:59', '1', '--'),
(670, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 06-07 APRIL 2010		', 'RDC 06-07 APRIL 2010		', 2, '13124.00', 1, 1, '2010-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 4, '2016-01-29 10:34:10', '1', '--'),
(671, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 07-07 APRIL 2010		', 'RDC 07-07 APRIL 2010		', 2, '13124.00', 1, 1, '2010-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1002, 1, 4, '2016-01-29 10:35:45', '1', '--'),
(672, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 01-04 DEC.  2010		', 'RDC 01-04 DEC.  2010		', 2, '12148.00', 1, 1, '2010-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-01-29 10:37:07', '1', '--'),
(673, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 02-04 DEC.  2010		', 'RDC 02-04 DEC.  2010	', 2, '12148.00', 1, 1, '2010-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 4, '2016-01-29 10:38:05', '1', '--'),
(674, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 03-04 DEC 2010		', 'RDC 03-04 DEC 2010		', 2, '12148.00', 1, 1, '2010-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-01-29 10:38:47', '1', '--'),
(675, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawer Color Gray', 'Filing cabinet, lateral four 4 drawer Color Gray', 221, 'RDC 04-04 DEC 2010		', 'RDC 04-04 DEC 2010		', 2, '12148.00', 1, 1, '2010-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-01-29 10:39:26', '1', '--'),
(676, 'def.png', 'Linear Audio Lam-m320, Main Power Unit', 'Linear Audio Lam-M320, Main Power Unit', 221, 'RDC WP 001-044 AUG. 2010		', 'RDC WP 001-044 AUG. 2010		', 2, '10152.00', 1, 1, '2010-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:40:37', '1', '--'),
(677, 'def.png', 'Linear Audio La-320c Chairman Unit', 'Linear Audio LA-320C Chairman Unit', 221, 'RDC WP 002-044 AUG. 2010		', 'RDC WP 002-044 AUG. 2010		', 2, '6392.00', 1, 1, '2010-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:41:56', '1', '--'),
(678, 'def.png', 'Linear Audio La-320c, Delegate Units', 'Linear Audio LA-320C, Delegate Units', 221, 'RDC WP 003-044 AUG. 2010		', 'RDC WP 003-044 AUG. 2010	', 2, '212628.00', 1, 1, '2010-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:43:15', '1', '--'),
(679, 'def.png', 'Resolved Acoustic E8 Wall Mounted Speakers', 'Resolved Acoustic e8 wall mounted speakers', 221, 'RDC WP042-044 AUG. 2010		', 'RDC WP042-044 AUG. 2010	', 2, '20304.00', 1, 1, '2010-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:44:45', '1', '--'),
(680, 'def.png', 'Resolved Acoustic E8 Wall Mounted Speakers', 'Resolved Acoustic e8 wall mounted speakers', 221, 'RDC WP043-044 AUG. 2010		', 'RDC WP043-044 AUG. 2010', 2, '20304.00', 1, 1, '2010-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:45:48', '1', '--'),
(682, 'def.png', 'Promac Dvd', 'PROMAC DVD', 221, '3673A', 'RDC 01-01 AUG. 2010 1	', 2, '2160.00', 1, 1, '2010-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:50:19', '1', '--'),
(683, 'def.png', 'Binding Machine', 'Binding Machine', 221, 'RDC01-01 AUG 2012		', 'RDC01-01 AUG 2012	', 2, '11429.00', 1, 1, '2012-08-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-01-29 10:51:11', '1', '--'),
(684, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'RDC01-03 MAY 2014		', 'RDC01-03 MAY 2014	', 3, '127991.00', 1, 1, '2014-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:52:11', '1', '--'),
(685, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'RDC02-03 MAY2014', 'RDC02-03 MAY2014', 2, '127991.00', 1, 1, '2014-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:53:06', '1', '--'),
(686, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'RDC03-03 MAY 2014', 'RDC03-03 MAY 2014', 2, '127991.00', 1, 1, '2014-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 10:53:53', '1', '--'),
(687, 'def.png', 'Microwave Electrolux', 'Microwave Electrolux', 221, ' RDC 01-01  Dec 2014 		', ' RDC 01-01  Dec 2014 	', 2, '2790.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 10:56:11', '1', '--'),
(688, 'def.png', 'Blender Electrolux', 'Blender Electrolux', 221, 'RDC 01-01 Dec 2014 1', 'RDC 01-01 Dec 2014 1', 2, '2984.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 10:57:21', '1', '--'),
(689, 'def.png', 'Wall Mounted Split Type Airconditioner - Panasonic', 'Wall mounted Split Type Airconditioner - Panasonic', 221, ' RDC 01-04 Dec 2014 		', ' RDC 01-04 Dec 2014 		', 2, '45000.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 10:58:34', '1', '--'),
(690, 'def.png', 'Wall Mounted Split Type Airconditioner - Panasonic', 'Wall mounted Split Type Airconditioner - Panasonic', 221, 'RDC 02-04 Dec 2014		', 'RDC 02-04 Dec 2014	', 2, '45000.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:00:15', '1', '--'),
(691, 'def.png', 'Wall Mounted Split Type Airconditioner - Panasonic', 'Wall mounted Split Type Airconditioner - Panasonic', 221, 'RDC 03-04 Dec 2014		', 'RDC 03-04 Dec 2014	', 2, '45000.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:01:24', '1', '--'),
(692, 'def.png', 'Wall Mounted Split Type Airconditioner - Panasonic', 'Wall mounted Split Type Airconditioner - Panasonic', 221, 'RDC 04-04 Dec 2014		', 'RDC 04-04 Dec 2014	', 2, '45000.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:02:15', '1', '--'),
(693, 'def.png', 'Led Tv 32inch Led Screen Samsung', 'LED TV 32INCH LED Screen Samsung', 221, 'RDC 01-03 Dec 2014		', 'RDC 01-03 Dec 2014		', 2, '15900.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:03:20', '1', '--'),
(694, 'def.png', 'Led Tv 32inch Led Screen Samsung', 'LED TV 32INCH LED Screen Samsung', 221, 'RDC 02-03 Dec 2014		', 'RDC 02-03 Dec 2014	', 2, '15900.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:04:34', '1', '--'),
(695, 'def.png', 'Led Tv 32inch Led Screen Samsung', 'LED TV 32INCH LED Screen Samsung', 221, 'RDC 03-03 Dec 2014		', 'RDC 03-03 Dec 2014		', 2, '15900.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:05:25', '1', '--'),
(696, 'def.png', 'Led Tv 48inch Led Screen Samsung', 'LED TV 48INCH LED Screen Samsung', 221, 'RDC 01-01 Dec 2014 2	', 'RDC 01-01 Dec 2014 2', 2, '46900.00', 1, 1, '2014-12-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:06:50', '1', '--'),
(697, 'def.png', 'Floor Mounted Airconditioner Daikin', 'Floor Mounted Airconditioner Daikin', 221, 'RDC 01-01Dec 2014 3	', 'RDC 01-01Dec 2014 3	', 2, '130000.00', 1, 1, '2014-12-03', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:08:08', '1', '--'),
(698, 'def.png', 'Gas Electric Range American Chef', 'Gas Electric Range American Chef', 221, 'RDC 01-01 Dec 2014 4	', 'RDC 01-01 Dec 2014 4	', 2, '36995.00', 1, 1, '2014-12-04', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:09:20', '1', '--'),
(699, 'def.png', 'Refrigerator Samsung', 'Refrigerator Samsung', 221, 'RDC 01-01 Dec 2014 5	', 'RDC 01-01 Dec 2014 5', 2, '28995.00', 1, 1, '2014-12-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:11:32', '1', '--'),
(700, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 01-10 Dec 2014		', 'RDC 01-10 Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:13:03', '1', '--'),
(701, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 02-10 Dec 2014		', 'RDC 02-10 Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:15:10', '1', '--'),
(702, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 03-10 Dec 2014		', 'RDC 03-10 Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:15:56', '1', '--'),
(703, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 04-10 Dec 2014			', 'RDC 04-10 Dec 2014			', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:16:56', '1', '--'),
(704, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 05-10 Dec 2014		', 'RDC 05-10 Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:17:36', '1', '--'),
(705, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 06-10  Dec 2014		', 'RDC 06-10  Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:18:20', '1', '--'),
(706, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 07-10  Dec 2014		', 'RDC 07-10  Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:19:06', '1', '--'),
(707, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 08-10 Dec 2014		', 'RDC 08-10 Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1011, 1, 4, '2016-01-29 11:19:46', '1', '--'),
(708, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 09-10 Dec 2014		', 'RDC 09-10 Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1011, 1, 4, '2016-01-29 11:20:23', '1', '--'),
(709, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 10-01 Dec 2014		', 'RDC 10-01 Dec 2014		', 2, '2226.00', 1, 1, '2014-12-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:21:15', '1', '--'),
(710, 'def.png', 'Led Tv 52inch Led Screen Samsung', 'LED TV 52inch LED Screen Samsung', 221, 'RDC 01-01 Dec 2014 6		', 'RDC 01-01 Dec 2014 6		', 2, '180189.00', 1, 1, '2014-12-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:22:42', '1', '--'),
(711, 'def.png', 'Washing Machine', 'Washing Machine', 221, 'RDC 01-01 Dec 2014 7', 'RDC 01-01 Dec 2014 7', 2, '38154.00', 1, 1, '2014-12-07', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:23:42', '1', '--'),
(712, 'def.png', '3-toner Floor Mounted, Aircon- Carrier', '3-Toner Floor Mounted, Aircon- Carrier', 221, 'RDC 01-01 Dec 2014 8		', 'RDC 01-01 Dec 2014 8		', 2, '157410.00', 1, 1, '2014-12-08', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:24:57', '1', '--'),
(713, 'def.png', 'Refrigerator', 'Refrigerator', 221, 'RDC 01-01  Dec 2014 9', 'RDC 01-01  Dec 2014 9', 2, '19604.00', 1, 1, '2014-12-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-01-29 11:25:53', '1', '--'),
(714, 'def.png', 'Exhaust Fan 16inch', 'Exhaust Fan 16inch', 221, 'RDC 01-04 May 2014		', 'RDC 01-04 May 2014		', 2, '4350.00', 1, 1, '2014-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:26:49', '1', '--'),
(715, 'def.png', 'Exhaust Fan 16inch', 'Exhaust Fan 16inch', 221, 'RDC 02-04 May 2014		', 'RDC 02-04 May 2014		', 2, '4350.00', 1, 1, '2014-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:27:47', '1', '--'),
(716, 'def.png', 'Exhaust Fan 16inch', 'Exhaust Fan 16inch', 221, 'RDC 03-04 May 2014		', 'RDC 03-04 May 2014		', 2, '4350.00', 1, 1, '2014-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:28:37', '1', '--'),
(717, 'def.png', 'Exhaust Fan 16inch', 'Exhaust Fan 16inch', 221, 'RDC 04-04 May 2014		', 'RDC 04-04 May 2014		', 2, '4350.00', 1, 1, '2014-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:29:24', '1', '--'),
(718, 'def.png', '4hp Floor Mounted Aircon, Daikin', '4HP Floor Mounted Aircon, Daikin', 221, ' RDC-WP 01-01 07-2014 		', ' RDC-WP 01-01 07-2014 		', 3, '127991.00', 1, 1, '2014-07-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-01-29 11:30:39', '1', '--'),
(719, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, ' RDC-WP 01-01 06-2014 		', ' RDC-WP 01-01 06-2014 		', 3, '127991.00', 1, 1, '2014-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 4, '2016-01-29 11:31:40', '1', '--'),
(720, 'def.png', '2hp Wall Mounted Aircon, Daikin', '2HP Wall Mounted Aircon, Daikin', 221, ' RDC-WP 01-02  03-2014 		', ' RDC-WP 01-02  03-2014 		', 3, '47270.00', 1, 1, '2014-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-01-29 11:32:28', '1', '--'),
(721, 'def.png', '2hp Wall Mounted Aircon, Daikin', '2HP Wall Mounted Aircon, Daikin', 221, ' RDC-WP 02-02 03-2014 		', ' RDC-WP 02-02 03-2014 		', 3, '47270.00', 1, 1, '2014-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-01-29 11:35:19', '1', '--'),
(722, 'def.png', '1.5hp Wall Mounted Aircon, Carrier', '1.5HP Wall Mounted Aircon, Carrier', 221, ' RDC-WP 01-02 03-2014 		', ' RDC-WP 01-02 03-2014 		', 3, '38100.00', 1, 1, '2014-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:36:23', '1', '--'),
(726, 'def.png', '1.5hp Wall Mounted Aircon, Carrier', '1.5HP Wall Mounted Aircon, Carrier', 221, ' RDC-WP 02-02  03-2014 	', ' RDC-WP 02-02  03-2014 ', 3, '38100.00', 1, 1, '2014-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:42:15', '1', '--'),
(727, 'def.png', 'Utp Cable Cat 5e Generic-305mtrs', 'UTP Cable CAT 5E generic-305mtrs', 223, '2006		', '2006		', 4, '2500.00', 1, 1, '2006-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:48:33', '1', '--'),
(728, 'def.png', 'Utp Cable Cat 5e Generic-305mtrs', 'UTP Cable CAT 5E generic-305mtrs', 223, '2006-1', '2006-1', 4, '2500.00', 1, 1, '2006-01-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:49:56', '1', '--'),
(729, 'def.png', 'Utp Cable Cat 5e Generic-305mtrs', 'UTP Cable CAT 5E generic-305mtrs', 223, '2006-2', '2006-2', 4, '2500.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:50:56', '1', '--'),
(730, 'def.png', 'Rj45 Connector', 'RJ45 connector', 223, '2006 - 3', '2006 - 3', 1, '500.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:52:20', '1', '--'),
(731, 'def.png', 'Utp Cable Cat 5e Generic-305mtrs', 'UTP Cable CAT 5E generic-305mtrs', 223, '2006-4', '2006-4', 5, '2500.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:55:14', '1', '--'),
(732, 'def.png', 'Utp Cable Cat 5e Generic-305mtrs', 'UTP Cable CAT 5E generic-305mtrs', 223, '2006-5', '2006-5', 5, '2500.00', 1, 1, '2006-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 11:56:22', '1', '--'),
(733, 'def.png', 'Floppy Diskdrive', 'Floppy diskdrive', 223, '2006 - 6', '2006 - 6', 1, '450.00', 1, 1, '2006-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1039, 1, 1, 4, '2016-01-29 13:07:03', '1', '--'),
(734, 'def.png', 'Microsoft Windows 2000 Sp4 Professional', 'Microsoft Windows 2000 SP4 Professional', 223, '2006 - 7', '2006 - 7', 1, '8000.00', 1, 1, '2006-05-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 999, 1, 4, '2016-01-29 13:07:58', '1', '--'),
(735, 'def.png', 'Microsoft Windows Xp Sp2 Professional', 'Microsoft Windows XP SP2 Professional', 223, '2007', '2007', 1, '10965.00', 1, 1, '2007-01-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1002, 1, 4, '2016-01-29 13:08:56', '1', '--'),
(736, 'def.png', 'Microsoft Windows Server 2003', 'Microsoft Windows Server 2003', 223, '2007 - 1', '2007 - 1', 1, '36150.00', 1, 1, '2007-01-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:09:52', '1', '--'),
(737, 'def.png', 'Microsoft 2003 Professional', 'Microsoft 2003 Professional', 223, '2007 - 2', '2007 - 2', 1, '21203.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:11:17', '1', '--'),
(738, 'def.png', 'Microsoft Isa Server 2004 Standard', 'Microsoft ISA Server 2004 Standard', 223, '2007 - 3', '2007 - 3', 1, '66169.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:12:28', '1', '--'),
(739, 'def.png', 'Intel Pentium 534 - 3.06g 1mb Processor', 'Intel Pentium 534 - 3.06G 1MB Processor', 223, 'RDC-01-01 03-2007		', 'RDC-01-01 03-2007		', 1, '5400.00', 1, 1, '2007-03-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1040, 6, 1, 4, '2016-01-29 13:16:17', '1', '--'),
(740, 'def.png', 'P4 Casing With Fron Panel Usb And Audio', 'P4 Casing with fron panel USB and Audio', 223, '07-03-038', '07-03-038', 1, '1980.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:17:28', '1', '--'),
(741, 'def.png', 'P5evm Motherboard', 'P5EVM Motherboard', 223, '07-03-038 - 1', '07-03-038 - 1', 1, '1980.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:20:13', '1', '--'),
(742, 'def.png', '512mb Ddr 400 Memory', '512MB DDR 400 memory', 223, '07-03-038 - 2', '07-03-038 - 2', 1, '2850.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:21:22', '1', '--'),
(743, 'def.png', 'Cpu Intel Celeron D331', 'CPU Intel Celeron D331', 223, 'RDC-WP-01-0110-2007		', 'RDC-WP-01-0110-2007		', 2, '14970.00', 1, 1, '2007-10-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 4, '2016-01-29 13:22:47', '1', '--'),
(744, 'def.png', '256 Mb Pc 4n Memory	', '256 MB PC 4N Memory	', 223, 'RDC-01-01 12-06		', 'RDC-01-01 12-06		', 1, '1610.00', 1, 1, '2012-06-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1007, 7, 1, 4, '2016-01-29 13:24:47', '1', '--'),
(745, 'def.png', 'Kingston 512 Mb Ddr 400 Memory	', 'Kingston 512 MB DDR 400 memory	', 223, '06-12-051', '06-12-051', 1, '3200.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:26:12', '1', '--'),
(746, 'def.png', 'P4 Casing With Fron Panel Usb And Audio Black	', 'P4 Casing with fron panel USB and Audio Black	', 223, '06-12-051 - 1', '06-12-051 - 1', 1, '1980.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:28:16', '1', '--'),
(755, 'def.png', 'Transparent Casing With Optical Mouse And Kb Black	', 'Transparent Casing with optical mouse and KB black	', 221, '07-06-047	', '07-06-047	', 1, '1950.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:46:24', '1', '--'),
(756, 'def.png', 'Memory Card, 216 Mb Pc400 Ddr	', 'Memory Card, 216 MB PC400 DDR	', 223, '07-06-047 - 1', '07-06-047 - 1', 1, '1555.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:48:32', '1', '--'),
(757, 'def.png', 'Motherboard, Asus P5pe Vm	', 'Motherboard, ASUS P5PE VM	', 223, '07-06-047 - 2', '07-06-047 - 2', 1, '3250.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:49:25', '1', '--'),
(758, 'def.png', 'A4 Tech Mouse	', 'A4 Tech Mouse	', 223, 'RDC-10-1- 04-2007		', 'RDC-10-1- 04-2007		', 1, '100.00', 1, 1, '2007-04-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1022, 1000, 1, 4, '2016-01-29 13:50:32', '1', '--'),
(759, 'def.png', 'A4 Tech Kb	', 'A4 Tech KB	', 223, '07-04-016', '07-04-016', 1, '400.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:51:35', '1', '--'),
(760, 'def.png', 'P4 Casing Transparent With Fron Panel Usb	', 'P4 Casing transparent with fron panel USB	', 223, '07-04-016 - 1', '07-04-016 - 1', 1, '2180.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:52:50', '1', '--'),
(761, 'def.png', 'Intel Celeron D331 2.66 Processor	', 'Intel Celeron D331 2.66 Processor	', 223, '07-06-047 - 3', '07-06-047 - 3', 1, '3450.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:53:49', '1', '--'),
(762, 'def.png', '256 Mb Pc 400 Ddr	', '256 MB PC 400 DDR	', 223, '07-06-16 - 4', '07-06-16 - 4', 1, '1660.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 13:58:44', '1', '--'),
(763, 'def.png', 'Asus P5pe Vm Memory	', 'ASUS P5PE VM Memory	', 223, '07-04-16 - 1', '07-04-16 - 1', 1, '3585.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 14:03:17', '1', '--'),
(764, 'def.png', 'Intel Celeron D331 2.66 Processor	', 'Intel Celeron D331 2.66 Processor	', 223, 'RDC-01-01 02-2007		', 'RDC-01-01 02-2007		', 1, '3450.00', 1, 1, '2007-02-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1041, 5, 1, 4, '2016-01-29 14:08:26', '1', '--'),
(765, 'def.png', '256 Mb Pc 400 Ddr	', '256 MB PC 400 DDR	', 223, '07-02-003 ', '07-02-003 ', 1, '1160.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 14:09:29', '1', '--'),
(766, 'def.png', '80 Gb Hd Seagate Barracuda 7200 Rpm	', '80 GB HD Seagate Barracuda 7200 rpm	', 223, '07-02-003 - 1', '07-02-003 - 1', 1, '2890.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 14:10:37', '1', '--'),
(767, 'def.png', 'Intel 865 Gsal I855 Vs 1 Sata Processor	', 'Intel 865 GSAL i855 vs 1 SATA Processor	', 223, '07-02-003 - 2', '07-02-003 - 2', 1, '5200.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 14:12:11', '1', '--'),
(768, 'def.png', 'P4 Casing Transparent With Fron Panel Usb	', 'P4 Casing transparent with fron panel USB	', 223, '07-02-003 - 3', '07-02-003 - 3', 1, '2100.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-01-29 14:13:43', '1', '--'),
(769, 'def.png', 'Lcd Monitor, Aoc 15inch', 'LCD Monitor, AOC 15inch', 223, 'MON-AOC 01-01 01-08		', 'MON-AOC 01-01 01-08		', 2, '8025.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1011, 8, 1, 4, '2016-01-29 14:15:42', '1', '--'),
(770, 'def.png', 'Ups Es-500,apc', 'UPS ES-500,APC', 223, 'UPS-APC 01-01-02-08		', 'UPS-APC 01-01-02-08		', 2, '2450.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 8, 1, 4, '2016-01-29 14:16:49', '1', '--'),
(771, 'def.png', 'Lcd Monitor, Aoc 15inch', 'LCD Monitor, AOC 15inch', 223, 'MON-AOC-01-03 03-08		', 'MON-AOC-01-03 03-08		', 2, '8025.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 1003, 1, 4, '2016-01-29 14:18:19', '1', '--'),
(772, 'def.png', 'Books', 'Books', 224, 'RDC-001-05-00', 'RDC-001-05-00', 1, '130865.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 7, 4, '2016-01-29 14:25:26', '1', '--'),
(773, 'def.png', 'Books', 'Books', 224, 'RDC-002-05-00', 'RDC-002-05-00', 1, '1629.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 7, 4, '2016-01-29 14:27:44', '1', '--'),
(774, 'def.png', 'Lcd Monitor, Aoc 15inch', 'LCD Monitor, AOC 15inch', 223, 'MON-AOC-02-03 03-08		', 'MON-AOC-02-03 03-08		', 2, '8025.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1042, 5, 1, 4, '2016-01-29 14:28:20', '1', '--'),
(775, 'def.png', 'Two Starter Watthour Demand Type Vm 63a Meter', 'Two starter WATThour demand type VM 63A meter', 221, 'RDC-011-97', 'RDC-011-97', 2, '5000.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1013, 7, 4, '2016-01-29 14:30:09', '1', '--'),
(776, 'def.png', 'Lcd Monitor, Aoc 15inch', 'LCD Monitor, AOC 15inch', 223, 'MON-AOC-03-03 03-08		', 'MON-AOC-03-03 03-08		', 2, '8025.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 1000, 1, 4, '2016-01-29 14:31:19', '1', '--'),
(777, 'def.png', 'Distribution Transformer 50 Kva', 'Distribution transformer 50 KVA', 221, '9NT0899010', 'RDC-012-97', 1, '30218.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1013, 7, 4, '2016-01-29 14:31:58', '1', '--'),
(778, 'def.png', 'Lcd Monitor, Aoc 15inch', 'LCD Monitor, AOC 15inch', 223, 'MON-AOC 01-04 04-08		', 'MON-AOC 01-04 04-08		', 2, '7580.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1021, 5, 1, 4, '2016-01-29 14:32:37', '1', '--'),
(779, 'def.png', 'Distribution Transformer 50 Kva', 'Distribution transformer 50 KVA', 221, '74TN0899010', 'RDC-014-97', 1, '30218.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1013, 7, 4, '2016-01-29 14:34:29', '1', '--'),
(780, 'def.png', 'Lcd Monitor, Aoc 15inch', 'LCD Monitor, AOC 15inch', 223, 'MON-AOC 02-04 04-08		', 'MON-AOC 02-04 04-08		', 2, '7580.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1043, 1000, 1, 4, '2016-01-29 14:36:21', '1', '--'),
(781, 'def.png', 'Lcd Monitor, Aoc 15inch', 'LCD Monitor, AOC 15inch', 223, 'MON-AOC 03-04 04-08		', 'MON-AOC 03-04 04-08		', 2, '7580.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1039, 1, 1, 4, '2016-01-29 14:37:14', '1', '--'),
(782, 'def.png', 'Lcd Monitor, Aoc 15inch', 'LCD Monitor, AOC 15inch', 223, 'MON-AOC 04-04 04-08		', 'MON-AOC 04-04 04-08		', 2, '7580.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1044, 1007, 1, 4, '2016-01-29 14:39:26', '1', '--'),
(783, 'def.png', 'Cpu Neda Proxy Server	', 'CPU NEDA PROXY SERVER	', 223, 'PROXY SRVR 01-01 04-08		', 'PROXY SRVR 01-01 04-08		', 2, '30500.00', 1, 1, '2015-12-31', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1003, 1, 4, '2016-01-29 14:40:35', '1', '--'),
(784, 'def.png', 'Cpu Dual Core', 'CPU DUAL CORE', 223, 'CPU CLONE 01-01 06-2008		', 'CPU CLONE 01-01 06-2008		', 2, '12200.00', 1, 1, '2008-06-02', '0000-00-00', '0000-00-00', '0000-00-00', '', 1043, 1000, 1, 4, '2016-01-29 14:41:45', '1', '--'),
(785, 'def.png', 'Printer, Epson Fx 2190	', 'PRINTER, EPSON FX 2190	', 223, 'PRNTR EPSON O1-01 07-08		', 'PRNTR EPSON O1-01 07-08		', 2, '31755.00', 1, 1, '2008-07-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1022, 1000, 1, 4, '2016-01-29 14:43:03', '1', '--'),
(786, 'def.png', 'Lcd Monitor	', 'LCD MONITOR	', 223, 'MON SAMSUNG-01-01 07-08		', 'MON SAMSUNG-01-01 07-08		', 2, '7950.00', 1, 1, '2008-07-01', '0000-00-00', '0000-00-00', '0000-00-00', '', 1022, 1000, 1, 4, '2016-01-29 14:44:26', '1', '--'),
(841, 'def.png', 'Fax Machine, Panasonic					', 'FAX Machine, Panasonic	', 221, 'RDC-01-02,2010,04	', 'RDC-01-02,2010,04	', 2, '6200.00', 1, 1, '2016-02-03', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1002, 1, 4, '2016-02-04 06:08:14', '1', '--'),
(842, 'def.png', 'Fax Machine, Panasonic		', 'FAX Machine, Panasonic	', 221, 'RDC-02-02,2010,04				', 'RDC-02-02,2010,04		', 2, '6200.00', 1, 1, '2016-02-03', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1007, 1, 4, '2016-02-04 06:09:59', '1', '--'),
(843, 'def.png', 'X,test', 'TEST DUMMY', 221, '2909301293', '12390120', 1, '2910.00', 1, 1, '2016-02-05', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 1, 1, 3, '2016-02-06 09:27:21', '1', '--'),
(844, 'def.png', 'Computer Desktop Intel P4.3.0ghz Ht', 'Computer desktop Intel P4.3.0GHZ HT', 223, 'RDC 2M-01-02, 12-2005		', 'RDC 2M-01-02, 12-2005		', 3, '38000.00', 1, 1, '2016-02-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1036, 8, 1, 4, '2016-02-07 14:54:59', '1', '--'),
(845, 'def.png', 'Hp Psc 1315 -3 In 1 Printer', 'HP PSC 1315 -3 in 1 Printer', 223, 'HP PSC 1315 -3 in 1 Printer		', 'HP PSC 1315 -3 in 1 Printer		', 2, '6600.00', 1, 1, '2016-02-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1037, 8, 1, 4, '2016-02-07 15:08:35', '1', '--'),
(846, 'def.png', 'Xloptop', 'xloptop', 221, '12345', '00000', 1, '18000.00', 1, 1, '2016-02-06', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 8, 1, 3, '2016-02-07 15:24:54', '1', '--'),
(848, 'def.png', 'Intel Pentium 534 -3.06g 1mb Processor', 'Intel Pentium 534 -3.06G 1MB Processor', 223, 'RDC-01-01,03-2007		', 'RDC-01-01,03-2007			', 1, '5400.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-02-10 01:37:21', '1', '--'),
(849, 'def.png', 'Cpu Intel Celeron D331, Motherbooard, Asus P5pe Vm, -memory Card, 250 Mb Drr,-hd 80 Gb, Seagate Barracuda, -processor, Intel Celeron D331,-transparent Side Casingwith Optical Mouse  Kb,-cd Drive, 52x', 'CPU Intel Celeron D331, motherbooard,', 223, 'RDC-WP-01-01,10-2007, -07-10-009		', 'RDC-WP-01-01,10-2007, -07-10-009		', 2, '14970.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 4, '2016-02-10 01:58:11', '1', '--'),
(850, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 01-59 Dec 2014		', 'RDC 01-59 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:02:19', '1', '--'),
(851, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 02-59 Dec 2014		', 'RDC 02-59 Dec 2014', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:03:59', '1', '--'),
(852, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 03-059Dec 2014		', 'RDC 03-059Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:05:53', '1', '--'),
(853, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 04-059 Dec 2014		', 'RDC 04-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 1005, 1, 4, '2016-02-10 02:07:35', '1', '--'),
(854, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 05-059 Dec 2014		', 'RDC 05-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:09:32', '1', '--'),
(855, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 06-059 Dec 2014		', 'RDC 06-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-02-10 02:11:23', '1', '--'),
(856, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 07-059Dec 2014		', 'RDC 07-059Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 1005, 1, 4, '2016-02-10 02:12:52', '1', '--'),
(857, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 08-059 Dec 2014		', 'RDC 08-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:14:40', '1', '--'),
(858, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 09-059 Dec 2014		', 'RDC 09-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:16:08', '1', '--'),
(859, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 10-059 Dec 2014		', 'RDC 10-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 1005, 1, 4, '2016-02-10 02:17:51', '1', '--'),
(860, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 11-059 Dec 2014		', 'RDC 11-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:25:44', '1', '--'),
(861, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 12-059 Dec 2014		', 'RDC 12-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:28:18', '1', '--'),
(862, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 13-059 Dec 2014		', 'RDC 13-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:29:52', '1', '--'),
(863, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 14-059 Dec 2014		', 'RDC 14-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:31:29', '1', '--'),
(864, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 15-059 Dec 2014		', 'RDC 15-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:33:15', '1', '--'),
(865, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'Black Executive Chairs wout roller		', 'Black Executive Chairs wout roller		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:35:09', '1', '--'),
(866, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 18-059 Dec 2014		', 'RDC 18-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:39:08', '1', '--'),
(867, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 19-059 Dec 2014		', 'RDC 19-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:41:07', '1', '--'),
(868, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 20-059 Dec 2014		', 'RDC 20-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:43:05', '1', '--'),
(869, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 21-059 Dec 2014		', 'RDC 21-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:45:08', '1', '--');
INSERT INTO `tbl_items` (`id`, `image`, `name`, `description`, `particulars_id`, `serial_num`, `property_num`, `unit_id`, `unit_val`, `on_hand_per_count`, `status_id`, `date_acquired`, `date_declared_unserviceable`, `date_of_depreciation`, `date_disposed`, `rem_gen`, `rem_issued_to_id`, `place_id`, `account_id`, `fund_id`, `date_added`, `approved_mode`, `action_mode`) VALUES
(870, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 22-059 Dec 2014		', 'RDC 22-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:46:44', '1', '--'),
(871, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 23-059 Dec 2014		', 'RDC 23-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:50:03', '1', '--'),
(872, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 24-059 Dec 2014		', 'RDC 24-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:54:05', '1', '--'),
(873, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 25-059 Dec 2014		', 'RDC 25-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:56:26', '1', '--'),
(874, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 26-059 Dec 2014		', 'RDC 26-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 02:58:50', '1', '--'),
(875, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 27-059 Dec 2014		', 'RDC 27-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 03:02:30', '1', '--'),
(876, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 28-059 Dec 2014		', 'RDC 28-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 03:04:51', '1', '--'),
(877, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 29-059 Dec 2014		', 'RDC 29-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 03:06:57', '1', '--'),
(878, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 30-059 Dec 2014		', 'RDC 30-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 03:08:47', '1', '--'),
(879, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 31-059 Dec 2014		', 'RDC 31-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 03:10:39', '1', '--'),
(882, 'def.png', 'Computer Chair W Gas Lift Without Arm', 'Computer chair w gas lift without arm', 222, 'CCFF-001-12-99		', 'CCFF-001-12-99		', 4, '1045.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-10 03:30:35', '1', '--'),
(883, 'def.png', 'Exec. Chair W Arm W Gas Lift', 'Exec. Chair w arm w gas lift', 222, 'ECFF-001-12-99', 'ECFF-001-12-99', 2, '4150.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-10 03:33:31', '1', '--'),
(884, 'def.png', 'Exec. Chair W Arm W Gas Lift', 'Exec. Chair w arm w gas lift', 222, 'ECFF-002-12-99', 'ECFF-002-12-99', 2, '4150.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-10 03:36:23', '1', '--'),
(885, 'def.png', 'Exec. Chair W Arm W Gas Lift', 'Exec. Chair w arm w gas lift', 222, 'ECFF-003-12-99', 'ECFF-003-12-99', 2, '4150.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-02-10 03:38:44', '1', '--'),
(886, 'def.png', 'Exec. Chair W Arm W Gas Lift', 'Exec. Chair w arm w gas lift', 222, 'ECFF-004-12-99', 'ECFF-004-12-99', 2, '4150.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 9, 1, 4, '2016-02-10 03:41:05', '1', '--'),
(887, 'def.png', 'Exec. Chair W Arm W Gas Lift', 'Exec. Chair w arm w gas lift', 222, 'ECFF-005-12-99', 'ECFF-005-12-99', 4, '4150.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 7, 1, 4, '2016-02-10 03:44:59', '1', '--'),
(888, 'def.png', 'Exec. Chair W Arm W Gas Lift', 'Exec. Chair w arm w gas lift', 222, 'ECFF-006-12-99', 'ECFF-006-12-99', 2, '4150.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-02-10 03:47:55', '1', '--'),
(889, 'def.png', 'Exec. Chair W Arm W Gas Lift', 'Exec. Chair w arm w gas lift', 222, 'ECFF-007 -12-99', 'ECFF-007 -12-99', 2, '4150.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-02-10 03:50:50', '1', '--'),
(890, 'def.png', 'Exec. Chair W Arm W Gas Lift', 'Exec. Chair w arm w gas lift', 222, 'ECFF-008-12-99', 'ECFF-008-12-99', 2, '4150.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-02-10 03:53:41', '1', '--'),
(891, 'def.png', 'Computer Table Wo Cpu Bracket', 'Computer Table wo CPU bracket', 222, 'CTFF-002-12-99', 'CTFF-002-12-99', 2, '2950.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 7, 1000, 1, 4, '2016-02-10 03:58:34', '1', '--'),
(892, 'def.png', 'Computer Table Wo Cpu Bracket', 'Computer Table wo CPU bracket', 222, 'CTFF-003-12-99', 'CTFF-003-12-99', 2, '2950.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 1000, 1, 4, '2016-02-10 04:01:38', '1', '--'),
(893, 'def.png', 'Sala Set', 'SALA SET', 222, ' RDC-01-0403-15 		', ' RDC-01-0403-15 		', 3, '15396.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 7, 1, 4, '2016-02-10 05:05:14', '1', '--'),
(895, 'def.png', 'Dining Set', 'DINING SET', 222, ' RDC-01-0303-15', ' RDC-01-0303-15', 3, '30000.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 05:14:58', '1', '--'),
(896, 'def.png', 'Tv Stand', 'TV Stand', 222, 'RDC-01-0107-2006', 'RDC-01-0107-2006', 2, '4500.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 05:21:46', '1', '--'),
(897, 'def.png', 'Rostrum Narra', 'Rostrum Narra', 222, 'RDC-01-0108-07', 'RDC-01-0108-07', 2, '4000.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 05:26:20', '1', '--'),
(898, 'def.png', ' Way Professional Speaker- 500w 8 18', ' Way Professional Speaker- 500W 8 18', 222, 'RDC-01-0107-08', 'RDC-01-0107-08', 1, '4735.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1001, 1, 4, '2016-02-10 05:32:36', '1', '--'),
(900, 'def.png', 'Monobloc Chairs W Hand Allied P 125.00', 'Monobloc Chairs w hand Allied P 125.00', 222, '001-01205-97		', '001-01205-97		', 1, '1500.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-10 05:48:33', '1', '--'),
(904, 'def.png', 'Executive Chair Ey-2053', 'Executive Chair EY-2053', 222, 'RDC AP 01-05JUNE 2010		', 'RDC AP 01-05JUNE 2010		', 1, '3650.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-02-10 06:03:29', '1', '--'),
(905, 'def.png', 'Executive Chair Ey-2053', 'Executive Chair EY-2053', 222, 'RDC AP 04-05JUNE 10		', 'RDC AP 04-05JUNE 10		', 1, '3650.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 4, '2016-02-10 06:05:26', '1', '--'),
(906, 'def.png', 'Executive Chair Mcs404 ', 'Executive Chair MCS404 ', 222, 'RDC AP 01-03JUNE 2010		', 'RDC AP 01-03JUNE 2010		', 1, '3250.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 4, '2016-02-10 06:07:40', '1', '--'),
(907, 'def.png', 'Executive Chair Mcs404 ', 'Executive Chair MCS404 ', 222, 'RDC AP 02-03JUNE 2010		', 'RDC AP 02-03JUNE 2010		', 1, '3250.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 4, '2016-02-10 06:09:33', '1', '--'),
(908, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-01-043Dec. 2011		', 'RDC-01-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 4, '2016-02-10 06:11:33', '1', '--'),
(909, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-02-043Dec. 2011		', 'RDC-02-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1039, 1, 1, 4, '2016-02-10 06:15:52', '1', '--'),
(910, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-03-043Dec. 2011		', 'RDC-03-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 4, '2016-02-10 06:17:34', '1', '--'),
(911, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-04-043Dec. 2011		', 'RDC-04-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 9, 1, 1, 4, '2016-02-10 06:19:20', '1', '--'),
(912, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-05-043Dec. 2011		', 'RDC-05-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 1, 1, 4, '2016-02-10 06:20:57', '1', '--'),
(913, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-06-043Dec. 2011		', 'RDC-06-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 1, 1, 4, '2016-02-10 06:23:57', '1', '--'),
(914, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-07-043Dec. 2011		', 'RDC-07-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-10 06:27:52', '1', '--'),
(915, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-08-043Dec. 2011		', 'RDC-08-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-10 06:30:32', '1', '--'),
(916, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-09-043Dec. 2011		', 'RDC-09-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-10 06:34:04', '1', '--'),
(917, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-10-043Dec. 2011		', 'RDC-10-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-10 06:36:03', '1', '--'),
(918, 'def.png', 'Pc.	Computer Chair W Arm And Gas Lift Steel Base Leatherette', 'Computer Chair w arm and gas lift  Steel base leatherette', 222, 'RDC-11-043Dec. 2011		', 'RDC-11-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 3, '2016-02-10 06:42:51', '1', '--'),
(919, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-12-043Dec. 2011		', 'RDC-12-043Dec. 2011', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 1000, 1, 4, '2016-02-10 06:45:37', '1', '--'),
(920, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-13-043Dec. 2011		', 'RDC-13-043Dec. 2011		 ', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 7, 1000, 1, 4, '2016-02-10 06:47:34', '1', '--'),
(921, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-14-043Dec. 2011		', 'RDC-14-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 4, '2016-02-10 06:49:48', '1', '--'),
(922, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-15-043Dec. 2011		', 'RDC-15-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 4, '2016-02-10 06:51:44', '1', '--'),
(923, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-16-043Dec. 2011		', 'RDC-16-043Dec. 2011		 ', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1023, 999, 1, 4, '2016-02-10 06:53:58', '1', '--'),
(924, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-17-043Dec. 2011		', 'RDC-17-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1025, 999, 1, 4, '2016-02-10 06:56:22', '1', '--'),
(925, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-18-043Dec. 2011		', 'RDC-18-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-02-10 06:58:38', '1', '--'),
(926, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-20-043Dec. 2011		', 'RDC-20-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 7, 1, 4, '2016-02-10 07:04:50', '1', '--'),
(927, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-21-043Dec. 2011		', 'RDC-21-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 7, 1, 4, '2016-02-10 07:14:21', '1', '--'),
(928, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-22-043Dec. 2011		', 'RDC-22-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1007, 7, 1, 4, '2016-02-10 07:16:46', '1', '--'),
(929, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-23-043Dec. 2011		', 'RDC-23-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1001, 7, 1, 4, '2016-02-10 07:19:29', '1', '--'),
(930, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-24-043Dec. 2011		', 'RDC-24-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 7, 1, 4, '2016-02-10 07:21:09', '1', '--'),
(931, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-25-043Dec. 2011		', 'RDC-25-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 7, 1, 4, '2016-02-10 07:22:56', '1', '--'),
(932, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-26-043Dec. 2011		', 'RDC-26-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-02-10 07:25:00', '1', '--'),
(933, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-27-043Dec. 2011		', 'RDC-27-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1030, 1004, 1, 4, '2016-02-10 07:27:03', '1', '--'),
(934, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-28-043Dec. 2011		', 'RDC-28-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1033, 1004, 1, 4, '2016-02-10 07:28:50', '1', '--'),
(935, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-29-043Dec. 2011		', 'RDC-29-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1041, 5, 1, 4, '2016-02-10 07:31:20', '1', '--'),
(936, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 223, 'RDC-30-043Dec. 2011		', 'RDC-30-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1014, 5, 1, 4, '2016-02-10 07:46:14', '1', '--'),
(937, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-31-043Dec. 2011		', 'RDC-31-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1021, 5, 1, 4, '2016-02-10 07:47:54', '1', '--'),
(938, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-32-043Dec. 2011		', 'RDC-32-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1046, 5, 1, 3, '2016-02-10 07:49:54', '1', '--'),
(939, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-33-043Dec. 2011		', 'RDC-33-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 4, '2016-02-10 07:51:29', '1', '--'),
(940, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-34-043Dec. 2011		', 'RDC-34-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-02-10 07:53:33', '1', '--'),
(941, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-35-043Dec. 2011		', 'RDC-35-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1028, 6, 1, 4, '2016-02-10 07:56:13', '1', '--'),
(942, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-36-043Dec. 2011		', 'RDC-36-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-02-10 07:58:11', '1', '--'),
(943, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-37-043Dec. 2011		', 'RDC-37-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 1013, 6, 1, 4, '2016-02-10 08:00:38', '1', '--'),
(944, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-38-043Dec. 2011		', 'RDC-38-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-02-10 08:02:41', '1', '--'),
(945, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-39-043Dec. 2011		', 'RDC-39-043Dec. 2011		 ', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-10 08:04:44', '1', '--'),
(946, 'def.png', 'Computer Chair W Arm And Gas Lift, Steel Base, Leatherette', 'Computer Chair w arm and gas lift, Steel base, leatherette', 222, 'RDC-40-043Dec. 2011		', 'RDC-40-043Dec. 2011		', 1, '2785.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-02-10 08:06:34', '1', '--'),
(947, 'def.png', 'Executive Computer Chair W Arm  Gas Lift, Gray', 'Executive Computer Chair w arm  gas lift, gray', 222, 'RDC-01-043June 2010		', 'RDC-01-043June 2010		', 1, '1600.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 4, '2016-02-10 08:10:10', '1', '--'),
(948, 'def.png', 'Executive Computer Chair W Arm  Gas Lift, Gray', 'Executive Computer Chair w arm  gas lift, gray', 222, 'RDC-08-043June 2010		', 'RDC-08-043June 2010		', 1, '1600.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-02-10 08:24:20', '1', '--'),
(949, 'def.png', 'Executive Computer Chair W Arm  Gas Lift, Gray', 'Executive Computer Chair w arm  gas lift, gray', 222, 'RDC-18-043June 2011		', 'RDC-18-043June 2011		', 1, '1600.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 3, '2016-02-10 08:29:04', '1', '--'),
(950, 'def.png', 'Executive Computer Chair W Arm  Gas Lift, Gray', 'Executive Computer Chair w arm  gas lift, gray', 222, 'RDC-27-043June 2011		', 'RDC-27-043June 2011		', 1, '1600.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-10 08:32:09', '1', '--'),
(951, 'def.png', 'Executive Computer Chair W Arm & Gas Lift, Gray', 'Executive Computer Chair w arm  gas lift, gray', 222, 'RDC-33-043June 2010		', 'RDC-33-043June 2010		', 1, '1600.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 9, 1, 4, '2016-02-10 08:35:53', '1', '--'),
(952, 'def.png', 'Single Bed Frame With Foam', 'Single Bed Frame with Foam', 222, 'RDC 01-02Dec 2014		', 'RDC 01-02Dec 2014		', 1, '9468.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 08:37:43', '1', '--'),
(953, 'def.png', 'Single Bed Frame With Foam', 'Single Bed Frame with Foam', 222, 'RDC 02-02Dec 2014		', 'RDC 02-02Dec 2014		', 1, '9468.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 08:39:13', '1', '--'),
(954, 'def.png', 'Sala Set Cloth', 'Sala Set cloth', 222, 'RDC 01-01 Dec 2014		', 'RDC 01-01 Dec 2014		', 1, '15300.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 08:41:10', '1', '--'),
(957, 'def.png', 'Coffee Table With 2 Chairs', 'Coffee Table with 2 chairs', 222, 'RDC01-04Dec 2014		', 'RDC01-04Dec 2014		', 1, '5000.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 08:50:55', '1', '--'),
(958, 'def.png', 'Coffee Table With 2 Chairs', 'Coffee Table with 2 chairs', 222, 'RDC 02-04Dec 2014		', 'RDC 02-04Dec 2014		', 3, '5000.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 08:53:57', '1', '--'),
(959, 'def.png', 'Coffee Table With 2 Chairs', 'Coffee Table with 2 chairs', 222, 'RDC 03-04Dec 2014		', 'RDC 03-04Dec 2014		', 1, '5000.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 08:55:55', '1', '--'),
(960, 'def.png', 'Coffee Table With 2 Chairs', 'Coffee Table with 2 chairs', 222, 'RDC 04-04Dec 2014		', 'RDC 04-04Dec 2014		', 1, '5000.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 08:57:46', '1', '--'),
(961, 'def.png', 'Double Deck Bed With Foam', 'Double Deck Bed with Foam', 222, 'RDC 01-06Dec 2014		', 'RDC 01-06Dec 2014		', 2, '17500.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 3, '2016-02-10 08:59:36', '1', '--'),
(962, 'def.png', 'Double Deck Bed With Foam', 'Double Deck Bed with Foam', 222, 'RDC 02-06Dec 2014		', 'RDC 02-06Dec 2014		', 2, '17500.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 09:01:05', '1', '--'),
(963, 'def.png', 'Double Deck Bed With Foam', 'Double Deck Bed with Foam', 222, 'RDC 03-06Dec 2014		', 'RDC 03-06Dec 2014		', 2, '17500.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 3, '2016-02-10 09:03:08', '1', '--'),
(964, 'def.png', 'Double Deck Bed With Foam', 'Double Deck Bed with Foam', 222, 'RDC 04-06Dec 2014		', 'RDC 04-06Dec 2014		', 2, '17500.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 09:04:42', '1', '--'),
(965, 'def.png', 'Double Deck Bed With Foam', 'Double Deck Bed with Foam', 222, 'RDC 05-06Dec 2014		', 'RDC 05-06Dec 2014		', 2, '17500.00', 1, 1, '2016-02-09', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-10 09:06:33', '1', '--'),
(966, 'def.png', 'Double Deck Bed With Foam', 'Double Deck Bed with Foam', 222, 'RDC 06-06Dec 2014		', 'RDC 06-06Dec 2014		', 2, '17500.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 00:50:24', '1', '--'),
(968, 'def.png', 'Tv Stand With Led Bracket', 'TV Stand with LED Bracket', 222, 'RDC 01-01 Dec 14		', 'RDC 01-01 Dec 14', 2, '11050.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 00:57:27', '1', '--'),
(969, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 32-059 Dec 2014		', 'RDC 32-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:02:18', '1', '--'),
(970, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 33-059 Dec 2014		', 'RDC 33-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:04:02', '1', '--'),
(971, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 34-059 Dec 2014		', 'RDC 34-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:07:22', '1', '--'),
(972, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 35-059 Dec 2014		', 'RDC 35-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:09:18', '1', '--'),
(973, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 36-059 Dec 2014		', 'RDC 36-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:10:40', '1', '--'),
(974, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 37-059 Dec 2014		', 'RDC 37-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:13:32', '1', '--'),
(975, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 38-059 Dec 2014		', 'RDC 38-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:15:08', '1', '--'),
(976, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 39-059 Dec 2014		', 'RDC 39-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:16:28', '1', '--'),
(977, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 40-059 Dec 2014		', 'RDC 40-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:17:49', '1', '--'),
(978, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 41-059 Dec 2014		', 'RDC 41-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:19:17', '1', '--'),
(979, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 42-059 Dec 2014		', 'RDC 42-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:21:02', '1', '--'),
(980, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 43-059 Dec 2014		', 'RDC 43-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:25:18', '1', '--'),
(981, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 44-059 Dec 2014		', 'RDC 44-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:27:00', '1', '--'),
(982, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 45-059 Dec 2014		', 'RDC 45-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:29:12', '1', '--'),
(983, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 46-059 Dec 2014		', 'RDC 46-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:30:31', '1', '--'),
(984, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 47-059 Dec 2014		', 'RDC 47-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:31:56', '1', '--'),
(985, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 48-059 Dec 2014		', 'RDC 48-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:33:18', '1', '--'),
(986, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 49-059 Dec 2014		', 'RDC 49-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 1005, 1, 4, '2016-02-11 01:35:33', '1', '--'),
(988, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 49-059 Dec 14		', 'RDC 49-059 Dec 14		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:43:26', '1', '--'),
(989, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 50-059 Dec 2014		', 'RDC 50-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:45:10', '1', '--'),
(990, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 51-059 Dec 2014		', 'RDC 51-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:46:36', '1', '--'),
(991, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 52-059 Dec 2014		', 'RDC 52-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 01:48:08', '1', '--'),
(992, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 53-059 Dec 2014		', 'RDC 53-059 Dec 2014		', 1, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 02:00:45', '1', '--'),
(993, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 54-059 Dec 2014		', 'RDC 54-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 02:03:15', '1', '--'),
(994, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 55-059 Dec 2014		', 'RDC 55-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 02:04:54', '1', '--'),
(995, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 56-059 Dec 2014		', 'RDC 56-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 02:06:16', '1', '--'),
(996, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 57-059 Dec 2014		', 'RDC 57-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 02:07:46', '1', '--'),
(997, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 58-059 Dec 2014		', 'RDC 58-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 02:09:00', '1', '--'),
(998, 'def.png', 'Black Executive Chairs Wout Roller', 'Black Executive Chairs wout roller', 222, 'RDC 59-059 Dec 2014		', 'RDC 59-059 Dec 2014		', 2, '3220.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 02:10:15', '1', '--'),
(999, 'def.png', 'Lcd Monitor Aoc 15 Units	', 'LCD Monitor AOC 15 units	', 222, 'MON AOC 01-01 01-08		', 'MON AOC 01-01 01-08		', 2, '8025.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1011, 8, 1, 4, '2016-02-11 02:15:15', '1', '--'),
(1002, 'def.png', 'Lcd Monitor, Aoc 15 Units	', 'LCD Monitor, AOC 15 units	', 222, 'MON-AOC-02-03,03-08		', 'MON-AOC-02-03,03-08		', 2, '8025.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1042, 5, 1, 4, '2016-02-11 02:34:20', '1', '--'),
(1003, 'def.png', 'Lcd Monitor, Aoc 15  Units	', 'LCD Monitor, AOC 15  units	', 222, 'MON-AOC-01-03, 03-08		', 'MON-AOC-01-03, 03-08		', 2, '8025.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 1003, 1, 4, '2016-02-11 02:36:59', '1', '--'),
(1004, 'def.png', 'Lcd Monitor, Aoc 15 Units	', 'LCD Monitor, AOC 15 units	', 222, 'MON-AOC-03-03,03-08		', 'MON-AOC-03-03,03-08		', 2, '8025.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 1000, 1, 4, '2016-02-11 02:39:52', '1', '--'),
(1005, 'def.png', 'Lcd Monitor, Aoc 15 Units	', 'LCD MONITOR, AOC 15 units	', 222, 'MON-AOC 01-04,04-08		', 'MON-AOC 01-04,04-08		', 2, '7580.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1021, 5, 1, 4, '2016-02-11 02:41:20', '1', '--'),
(1006, 'def.png', 'Lcd Monitor, Aoc 15 Units	', 'LCD MONITOR, AOC 15 units	', 222, 'MON-AOC 02-04,04-08		', 'MON-AOC 02-04,04-08		', 2, '7580.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1043, 1000, 1, 4, '2016-02-11 02:43:15', '1', '--'),
(1007, 'def.png', 'Lcd Monitor, Aoc 15 Units	', 'LCD MONITOR, AOC 15 units	', 222, 'MON-AOC 03-04,04-08		', 'MON-AOC 03-04,04-08		', 2, '7580.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1039, 1, 1, 4, '2016-02-11 02:46:26', '1', '--'),
(1008, 'def.png', 'Lcd Monitor, Aoc 15 Units	', 'LCD MONITOR, AOC 15 units	', 222, 'MON-AOC 04-04,04-08		', 'MON-AOC 04-04,04-08		', 2, '7580.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1044, 999, 1, 4, '2016-02-11 02:49:11', '1', '--'),
(1009, 'def.png', 'Cpu Neda Proxy Server	', 'CPU NEDA PROXY SERVER	', 222, 'PROXY SRVR 01-01,04-08		', 'PROXY SRVR 01-01,04-08		', 2, '30500.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1003, 1, 4, '2016-02-11 02:51:08', '1', '--'),
(1010, 'def.png', 'Cpu Dual Core', 'CPU DUAL CORE', 222, 'CPU-01-01,12-08		', 'CPU-01-01,12-08		', 2, '12200.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1043, 1000, 1, 4, '2016-02-11 02:57:04', '1', '--'),
(1011, 'def.png', 'Printer, Epson Fx 2190	', 'PRINTER, EPSON FX 2190	', 222, 'PRNTR EPSON O1-01,07-08		', 'PRNTR EPSON O1-01,07-08		', 2, '31755.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1022, 1000, 1, 4, '2016-02-11 03:00:20', '1', '--'),
(1012, 'def.png', 'Lcd Monitor	', 'LCD MONITOR	', 222, 'MON SAMSUNG-01-01,07-08		', 'MON SAMSUNG-01-01,07-08		', 2, '7950.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1022, 1000, 1, 3, '2016-02-11 03:01:53', '1', '--'),
(1013, 'def.png', 'Desktop Computer Cpu Clone Black	', 'DESKTOP COMPUTER CPU CLONE BLACK	', 223, 'CPU-01-01,12-08', 'CPU-01-01,12-08', 2, '23300.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1045, 1002, 1, 4, '2016-02-11 03:05:18', '1', '--'),
(1014, 'def.png', 'Lcd Monitor 15.6units  Samsung	', 'LCD MONITOR 15.6units  SAMSUNG	', 223, 'MON SAMSUNG-01-01,12-08		', 'MON SAMSUNG-01-01,12-08		', 2, '23300.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1045, 1002, 1, 4, '2016-02-11 03:07:58', '1', '--'),
(1015, 'def.png', 'Lcd Monitor 15.6units Samsung	', 'LCD MONITOR 15.6units SAMSUNG	', 223, 'MON SAMSUNG-01-01, 12-08		', 'MON SAMSUNG-01-01, 12-08		', 2, '23300.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 9, 1002, 1, 4, '2016-02-11 03:11:57', '1', '--'),
(1016, 'def.png', 'Portable Blower - Mod 6933 , Jc Kawasaki	', 'Portable blower - MOD 6933 , JC KAWASAKI	', 223, 'RDC-01-01,03-2009, blower		', 'RDC-01-01,03-2009, blower		', 2, '3100.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1039, 1003, 1, 4, '2016-02-11 03:13:40', '1', '--'),
(1017, 'def.png', 'Printer Canon Lbp 3050	', 'Printer Canon LBP 3050	', 223, 'RDC-01-01,03-2009, Printer		', 'RDC-01-01,03-2009, Printer		', 2, '7750.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1019, 1, 1, 4, '2016-02-11 03:17:42', '1', '--'),
(1018, 'def.png', 'Lcd Monitor 15 Units Samsung	', 'LCD Monitor 15 units Samsung	', 223, 'RDC-01-01,03-2009, Monitor		', 'RDC-01-01,03-2009, Monitor		', 2, '6350.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1033, 1002, 1, 4, '2016-02-11 03:19:11', '1', '--'),
(1019, 'def.png', 'Acer Asphire Laptop	', 'Acer Asphire Laptop	', 223, '1-Jun-12		', '1-Jun-12		', 2, '26500.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-11 03:21:14', '1', '--'),
(1020, 'def.png', 'Hp Deskjet Ink Advantage 2515	', 'HP Deskjet Ink Advantage 2515	', 223, 'Apr-13		', 'Apr-13		', 2, '4244.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1028, 6, 1, 4, '2016-02-11 03:23:49', '1', '--'),
(1021, 'def.png', 'Ups, Apc 650 Va	', 'UPS, APC 650 VA	', 223, 'RDC-01-012010-12		', 'RDC-01-012010-12		', 1, '5620.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-02-11 03:25:34', '1', '--'),
(1022, 'def.png', 'Ups, Apc Es 500	', 'UPS, APC ES 500	', 223, 'RDC-01-01,2010-12		', 'RDC-01-01,2010-12		', 1, '2440.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-02-11 03:26:58', '1', '--'),
(1023, 'def.png', 'Ups, Apc Es 500	', 'UPS, APC ES 500	', 223, 'RDC-02-03, 2010-04		', 'RDC-02-03, 2010-04		', 1, '2440.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 1000, 1, 4, '2016-02-11 03:30:44', '1', '--'),
(1024, 'def.png', 'Ups, Apc Es 500	', 'UPS, APC ES 500	', 223, 'RDC-03-03, 2010-04		', 'RDC-03-03, 2010-04		', 1, '2440.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 4, '2016-02-11 03:32:07', '1', '--'),
(1025, 'def.png', 'Ups, Apc Es 500	', 'UPS, APC ES 500	', 223, 'RDC-01-07,2010-04		', 'RDC-01-07,2010-04		', 1, '2495.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 4, '2016-02-11 03:33:47', '1', '--'),
(1026, 'def.png', 'Ups, Apc Es 500	', 'UPS, APC ES 500	', 223, 'RDC-02-07,2010-04		', 'RDC-02-07,2010-04		', 1, '2495.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1018, 5, 1, 3, '2016-02-11 03:35:36', '1', '--'),
(1027, 'def.png', 'Ups, Apc Es 501	', 'UPS, APC ES 501	', 223, 'UPS, APC ES 501		', 'UPS, APC ES 501		', 1, '2495.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1029, 1004, 1, 4, '2016-02-11 03:38:01', '1', '--'),
(1028, 'def.png', 'Ups, Apc Es 502	', 'UPS, APC ES 502	', 223, 'RDC-06-07,2010-04		', 'RDC-06-07,2010-04		', 1, '2495.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 6, 1, 1, 4, '2016-02-11 03:41:03', '1', '--'),
(1029, 'def.png', 'Ups, Apc Es 503	', 'UPS, APC ES 503	', 223, 'RDC-07-07,2010-05		', 'RDC-07-07,2010-05		', 5, '2495.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1033, 1004, 1, 3, '2016-02-11 03:43:18', '1', '--'),
(1030, 'def.png', '24 Port Switch', '24 Port Switch', 223, 'RDC - 01-01,2010-06		', 'RDC - 01-01,2010-06		', 1, '3604.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-11 03:44:58', '1', '--'),
(1031, 'def.png', 'Printer, Canon Lbp2900	', 'Printer, Canon LBP2900	', 223, 'RDC-01-01,2010,02		', 'RDC-01-01,2010,02		', 2, '7050.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1011, 8, 1, 4, '2016-02-11 03:46:14', '1', '--'),
(1032, 'def.png', 'Printer, Hp Laser Jet P 1002', 'Printer, HP Laser Jet P 1002', 222, 'RDC-01-01,2010-06		', 'RDC-01-01,2010-06		', 2, '6678.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1007, 1, 4, '2016-02-11 03:47:16', '1', '--'),
(1033, 'def.png', 'Fax Machine, Panasonic	', 'FAX Machine, Panasonic	', 222, 'RDC-01-02,2010,04		', 'RDC-01-02,2010,04		', 2, '6200.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1002, 1, 4, '2016-02-11 03:48:46', '1', '--'),
(1036, 'def.png', 'Desktop Pc. Acer Aspire M3800	', 'Desktop PC. ACER Aspire M3800	', 223, 'RDC-01-01,2010,09		', 'RDC-01-01,2010,09		', 3, '40700.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1002, 1, 4, '2016-02-11 04:02:59', '1', '--'),
(1037, 'def.png', 'Avr Hd, 5000w With Surge Protector	', 'AVR HD, 5000W with Surge Protector	', 223, 'RDC-01-02,2010,12		', 'RDC-01-02,2010,12		', 1, '9650.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1003, 1, 4, '2016-02-11 04:04:33', '1', '--'),
(1038, 'def.png', 'Avr Hd, 5000w With  Surge Protector	', 'AVR HD, 5000W with  Surge Protector	', 223, 'RDC-02-02,2010,12		', 'RDC-02-02,2010,12		', 1, '9650.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1029, 1004, 1, 4, '2016-02-11 04:06:02', '1', '--'),
(1039, 'def.png', 'Dg Camera, Canon With Power Short	', 'DG Camera, Canon with Power Short	', 223, 'RDC-01-01,2010,06		', 'RDC-01-01,2010,06		', 2, '32442.00', 1, 3, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-11 04:07:35', '1', '--'),
(1040, 'def.png', 'Netbook, Asus Ecc Pc 1005ha	', 'NETBOOK, ASUS ECC PC 1005HA	', 223, 'RDC NOTBK,01-01,2010-01		', 'RDC NOTBK,01-01,2010-01		', 2, '21995.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1045, 6, 1, 4, '2016-02-11 04:09:47', '1', '--'),
(1041, 'def.png', 'Svc-1500 Watts Gold Source Avr	', 'SVC-1500 watts Gold Source AVR	', 223, 'RDC 01-01,2010-09		', 'RDC 01-01,2010-09		', 2, '2350.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 04:11:23', '1', '--'),
(1042, 'def.png', 'Ceiling Fan, Standard 56inches', 'Ceiling fan, Standard 56inches', 221, 'RDC-02-03,10-2001		', 'RDC-02-03,10-2001		', 2, '1200.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 7, 1, 4, '2016-02-11 04:14:44', '1', '--'),
(1044, 'def.png', 'National Aircondition Cw-1203fph ', 'National Aircondition CW-1203FPH SN-6D1104474', 221, 'DNT-001-96		', 'DNT-001-96		', 2, '21534.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-11 04:45:01', '1', '--'),
(1045, 'def.png', 'National Aircondition Cw-911fph Sn- 082505014', 'National Aircondition CW-911FPH SN- 082505014', 221, 'DNT-003-96', 'DNT-003-96		', 2, '21534.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 11, 1, 4, '2016-02-11 04:50:50', '1', '--'),
(1047, 'def.png', 'National Aircondition Cw-1803vph Sn- 731713472', 'National Aircondition CW-1803VPH SN- 731713472', 221, 'DNT-005-1996			', 'DNT-005-1996', 2, '21534.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-11 04:56:33', '1', '--'),
(1049, 'def.png', 'National Aircondition Cw-1203fph Sn- 770816786', 'National Aircondition CW-1203FPH SN- 770816786', 221, 'DNT-007-96		', 'DNT-007-96', 2, '21534.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-11 05:00:36', '1', '--'),
(1050, 'def.png', 'National Aircondition Cw-1803vph Sn- 770816794', 'National Aircondition CW-1803VPH SN- 770816794', 221, 'DNT-008-96				', 'DNT-008-96		', 2, '21534.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-02-11 05:05:29', '1', '--'),
(1051, 'def.png', 'Kdk Ceiling Fans Model 56 Vpq -sn- -  6d0904888', 'KDK Ceiling Fans Model 56 VPQ -SN- -  6D0904888', 221, 'RDC-001-010-97	', 'RDC-001-010-97		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 05:07:24', '1', '--'),
(1052, 'def.png', 'Sn- - 6d0904548', 'SN- - 6D0904548', 221, 'RDC-002-010-1997		', 'RDC-002-010-1997		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 05:08:52', '1', '--'),
(1053, 'def.png', 'Sn- - 5d1402374', 'SN- - 5D1402374', 221, 'RDC-003-010-1997		', 'RDC-003-010-1997		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 05:10:24', '1', '--'),
(1054, 'def.png', 'Sn- - 5d1402310', 'SN- - 5D1402310', 221, 'RDC-004-010-1997		', 'RDC-004-010-1997		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 05:12:00', '1', '--'),
(1055, 'def.png', 'Sn- - 691804160', 'SN- - 691804160', 221, 'RDC-005-010-1997		', 'RDC-005-010-1997		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 3, '2016-02-11 05:13:38', '1', '--'),
(1056, 'def.png', 'Sn- - 5d1402410', 'SN- - 5D1402410', 221, 'RDC-006-010-1997		', 'RDC-006-010-1997		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 05:15:23', '1', '--'),
(1057, 'def.png', 'Sn- - D62210273', 'SN- - D62210273', 221, 'RDC-007-010-1997		', 'RDC-007-010-1997		', 1, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 05:17:20', '1', '--'),
(1058, 'def.png', 'Sn- - 6d0904550', 'SN- - 6D0904550', 221, 'RDC-008-010,1997		', 'RDC-008-010,1997		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 05:19:22', '1', '--'),
(1059, 'def.png', 'Sn- - 6d0904621', 'SN- - 6D0904621', 221, 'RDC-009-010-1997		', 'RDC-009-010-1997		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-11 05:20:50', '1', '--'),
(1060, 'def.png', 'Sn- - 6d0904597', 'SN- - 6D0904597', 221, 'RDC-010-010-1997		', 'RDC-010-010-1997		', 2, '2250.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 4, '2016-02-11 05:22:09', '1', '--'),
(1061, 'def.png', 'Heavy Duty Cutter, Model Zac 370', 'Heavy Duty Cutter, Model ZAC 370', 221, 'HDC,OE-001-12-99		', 'HDC,OE-001-12-99		', 2, '35000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-11 05:36:11', '1', '--'),
(1062, 'def.png', 'Heavy Duty Stapler, Brand Power Stone, Ps-615,  Serial No. 960181, Beige ', 'Heavy Duty Stapler, Brand Power Stone, PS-615,  Serial No. 960181, Beige ', 221, 'OE- 001-03-12-99		', 'OE- 001-03-12-99		', 2, '1390.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1046, 8, 1, 4, '2016-02-11 05:39:27', '1', '--'),
(1063, 'def.png', 'Heavy Duty Stapler, Brand Power Stone, Ps-615, Serial No. 960131, Beige ', 'Heavy Duty Stapler, Brand Power Stone, PS-615, Serial No. 960131, Beige ', 221, 'OE- 002-03,12-99		', 'OE- 002-03,12-99		', 2, '1390.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1011, 8, 1, 4, '2016-02-11 05:43:38', '1', '--'),
(1064, 'def.png', 'Heavy Duty Stapler,brand Power Stone, Ps-615, Serial No. 960201, Black ', 'Heavy Duty Stapler,Brand Power Stone, PS-615, Serial No. 960201, black ', 221, 'OE- 003-03,12-99		', 'OE- 003-03,12-99		', 2, '1390.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1002, 1, 4, '2016-02-11 05:48:08', '1', '--'),
(1065, 'def.png', 'Creative Muvo Txpm', 'Creative Muvo TXPM', 221, 'RDC2M-09-05		', 'RDC2M-09-05		', 1, '5400.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 7, 1, 4, '2016-02-11 06:02:29', '1', '--');
INSERT INTO `tbl_items` (`id`, `image`, `name`, `description`, `particulars_id`, `serial_num`, `property_num`, `unit_id`, `unit_val`, `on_hand_per_count`, `status_id`, `date_acquired`, `date_declared_unserviceable`, `date_of_depreciation`, `date_disposed`, `rem_gen`, `rem_issued_to_id`, `place_id`, `account_id`, `fund_id`, `date_added`, `approved_mode`, `action_mode`) VALUES
(1066, 'def.png', 'Keyang Mitsubishi Grass Cutter', 'Keyang Mitsubishi Grass Cutter', 221, 'RDC2M-01-01,12-2005		', 'RDC2M-01-01,12-2005		', 2, '9000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-11 06:03:54', '1', '--'),
(1067, 'def.png', 'Car Wash With Accessories', 'Car Wash with Accessories', 221, 'RDC-01-001,06-2008		', 'RDC-01-001,06-2008		', 2, '5200.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 1038, 999, 1, 4, '2016-02-11 06:08:06', '1', '--'),
(1068, 'def.png', 'Paper Shredder', 'Paper Shredder', 221, 'RDC 01-01,DEC. 2009		', 'RDC 01-01,DEC. 2009		', 2, '6310.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-02-11 06:11:02', '1', '--'),
(1069, 'def.png', 'Punching Binding Machine', 'Punching Binding Machine', 221, 'RDC 01-01,APRIL 2010		', 'RDC 01-01,APRIL 2010		', 2, '10399.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-02-11 06:12:33', '1', '--'),
(1070, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers, Color- Gray', 'Filing cabinet, lateral four 4 drawers, Color-Gray', 221, 'RDC 01-07,APRIL 2010		', 'RDC 01-07,APRIL 2010		', 2, '13894.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-02-11 06:15:30', '1', '--'),
(1071, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color- Gray', 'Filing cabinet, lateral four 4 drawers, Color-Gray', 221, 'RDC 02-07,APRIL 2010		', 'RDC 02-07,APRIL 2010		', 2, '13894.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-11 06:17:50', '1', '--'),
(1072, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 03-07,APRIL 2010		', 'RDC 03-07,APRIL 2010		', 2, '13894.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-02-11 06:20:33', '1', '--'),
(1073, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 04-07,APRIL 2010		', 'RDC 04-07,APRIL 2010		', 2, '13894.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-02-11 06:22:42', '1', '--'),
(1074, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 05-07,APRIL 2010		', 'RDC 05-07,APRIL 2010		', 2, '13125.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-11 06:26:10', '1', '--'),
(1075, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 06-07,APRIL 2010		', 'RDC 06-07,APRIL 2010		', 2, '13124.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 4, '2016-02-11 06:28:11', '1', '--'),
(1076, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 01-04,DEC.  2010		', 'RDC 01-04,DEC.  2010		', 2, '12148.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 4, '2016-02-11 06:36:33', '1', '--'),
(1077, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 02-04,DEC.  2010		', 'RDC 02-04,DEC.  2010		', 2, '12148.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 4, '2016-02-11 06:44:42', '1', '--'),
(1078, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 03-04,DEC 2010		', 'RDC 03-04,DEC 2010		', 2, '12148.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-11 06:47:32', '1', '--'),
(1079, 'def.png', 'Filing Cabinet, Lateral Four 4 Drawers Color Gray', 'Filing cabinet, lateral four 4 drawers Color Gray', 221, 'RDC 04-04,DEC 2010		', 'RDC 04-04,DEC 2010		', 2, '12148.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-02-11 06:49:51', '1', '--'),
(1080, 'def.png', 'Linear Audio Lam-m320, Main Power Unit', 'Linear Audio Lam-M320, Main Power Unit', 221, 'RDC WP,001-044,AUG. 2010		', 'RDC WP,001-044,AUG. 2010		', 2, '10152.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 06:51:47', '1', '--'),
(1081, 'def.png', 'Linear Audio La-320c Chairman Unit', 'Linear Audio LA-320C Chairman Unit', 221, 'RDC WP,002-044,AUG. 2010		', 'RDC WP,002-044,AUG. 2010		', 5, '6392.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 06:53:48', '1', '--'),
(1082, 'def.png', 'Linear Audio La-320c, Delegate Units', 'Linear Audio LA-320C, Delegate Units', 221, 'RDC WP,003-044,AUG. 2010		', 'RDC WP,003-044,AUG. 2010		', 2, '212628.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 06:56:16', '1', '--'),
(1083, 'def.png', 'Resolved Acoustic E8 Wall Mounted Speakers', 'Resolved Acoustic e8 wall mounted speakers', 221, 'RDC WP,042-044,AUG. 2010		', 'RDC WP,042-044,AUG. 2010		', 2, '20304.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 06:58:15', '1', '--'),
(1084, 'def.png', 'Deavey Equalizer Qf 131 Mono', 'Deavey Equalizer QF 131 Mono', 221, 'RDC WP,044-044,AUG. 2010		', 'RDC WP,044-044,AUG. 2010		', 2, '26000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 07:01:42', '1', '--'),
(1085, 'def.png', 'Epson Projector Eb-s7, Usb Inchesplug And Projectinches', 'EPSON PROJECTOR EB-S7, USB inchesPlug and Projectinches', 221, 'RDC 01-01,AUG. 2010		', 'RDC 01-01,AUG. 2010		', 2, '26000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 07:03:35', '1', '--'),
(1087, 'def.png', 'Promac Dvd 3673a', 'PROMAC DVD 3673A', 221, 'RDC 01-01,AUG-10		', 'RDC 01-01,AUG- 10		', 2, '2160.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 07:07:14', '1', '--'),
(1088, 'def.png', 'Binding Machine', 'Binding Machine', 221, 'RDC01-01,AUG -12		', 'RDC01-01,AUG -12		', 2, '11429.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 4, '2016-02-11 07:09:27', '1', '--'),
(1089, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'RDC01-03,MAY 2014		', 'RDC01-03,MAY 2014		', 2, '3839733.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 07:22:02', '1', '--'),
(1090, 'def.png', '4 Hp Floor Mounted With Inverter Daiki', '4 HP Floor Mounted with Inverter Daikin', 221, 'RDC02-03MAY2014		', 'RDC02-03MAY2014		', 2, '3839733.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 07:27:16', '1', '--'),
(1091, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'RDC03-03MAY 2014		', 'RDC03-03MAY 2014		', 2, '3839733.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 07:31:56', '1', '--'),
(1092, 'def.png', 'Microwave Electrolux', 'MicrowaveElectrolux', 221, ' RDC 01-01 Dec 2014 		', ' RDC 01-01 Dec 2014 		', 1, '2790.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 3, '2016-02-11 07:34:46', '1', '--'),
(1094, 'def.png', 'Blender Electrolux', 'Blender Electrolux', 221, 'RDC 01-01 Dec-14		', 'RDC 01-01 Dec-14		', 2, '2984.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 07:40:18', '1', '--'),
(1096, 'def.png', 'Wall Mounted Split Type Airconditioner Panasonic', 'Wall mounted Split Type Airconditioner Panasonic', 221, ' RDC 01-04 Dec-14 		', ' RDC 01-04 Dec-14 		', 2, '45000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 07:45:51', '1', '--'),
(1098, 'def.png', 'Wall Mounted Split Type Airconditioner Panasonic', 'Wall mounted Split Type Airconditioner Panasonic', 221, 'RDC 02-04Dec-14		', 'RDC 02-04Dec-14		', 2, '45000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 07:49:34', '1', '--'),
(1099, 'def.png', 'Wall Mounted Split Type Airconditioner, Panasonic', 'Wall mounted Split Type Airconditioner, Panasonic', 221, 'RDC 03-04Dec -14		', 'RDC 03-04Dec -14		', 2, '45000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 07:51:37', '1', '--'),
(1100, 'def.png', 'Wall Mounted Split Type Airconditioner Panasonic', 'Wall mounted Split Type Airconditioner Panasonic', 221, 'RDC 04-04Dec 14		', 'RDC 04-04Dec 14		', 2, '45000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 07:53:35', '1', '--'),
(1101, 'def.png', 'Led Tv 32inches Led Screen Samsung', 'LED TV 32inches LED Screen Samsung', 221, 'RDC 01-03Dec 2014		', 'RDC 01-03Dec 2014		', 2, '15900.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 07:55:28', '1', '--'),
(1103, 'def.png', 'Led Tv 32inches Led Screen Samsung', 'LED TV 32inches LED Screen Samsung', 221, 'RDC 02-03 Dec-14		', 'RDC 02-03 Dec-14		', 2, '15900.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 07:59:58', '1', '--'),
(1104, 'def.png', 'Led Tv 32inches Led Screen Samsung', 'LED TV 32inches LED Screen Samsung', 221, 'RDC 03-03Dec-14		', 'RDC 03-03Dec-14		', 2, '15900.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:01:40', '1', '--'),
(1106, 'def.png', 'Led Tv 48inches Led Screen Samsung', 'LED TV 48inches LED Screen Samsung', 221, 'RDC 01-01 Dec-14', 'RDC 01-01 Dec-14', 2, '46900.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:04:56', '1', '--'),
(1107, 'def.png', 'Floor Mounted Airconditioner Daikin', 'Floor Mounted Airconditioner Daikin', 221, 'RDC 01-01 Dec -14		', 'RDC 01-01 Dec -14		', 1, '130000.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 3, '2016-02-11 08:06:31', '1', '--'),
(1112, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 01-10 Dec -14		', 'RDC 01-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:15:27', '1', '--'),
(1113, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 02-10 Dec -14		', 'RDC 02-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:18:11', '1', '--'),
(1114, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 03-10 Dec -14		', 'RDC 03-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:20:05', '1', '--'),
(1115, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 04-10 Dec -14		', 'RDC 04-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:21:28', '1', '--'),
(1116, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 05-10 Dec -14		', 'RDC 05-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:22:51', '1', '--'),
(1117, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 06-10 Dec -14		', 'RDC 06-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:24:37', '1', '--'),
(1118, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 07-10 Dec -14		', 'RDC 07-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:25:53', '1', '--'),
(1119, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 08-10 Dec -14		', 'RDC 08-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:27:15', '1', '--'),
(1120, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 09-10 Dec -14		', 'RDC 09-10 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:28:46', '1', '--'),
(1121, 'def.png', 'Stand Fan, Asahi', 'Stand Fan, Asahi', 221, 'RDC 10-01 Dec -14		', 'RDC 10-01 Dec -14		', 2, '2226.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:29:59', '1', '--'),
(1122, 'def.png', 'Led Tv 52inches Led Screen (samsung', 'LED TV 52inches LED Screen Samsung', 221, 'RDC 01-01 12 2014		', 'RDC 01-01 12 2014		', 2, '180189.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:35:02', '1', '--'),
(1124, 'def.png', 'Washing Machine', 'Washing Machine', 221, 'RDC 01-01 12-14		', 'RDC 01-01 12-14		', 2, '381545.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:38:24', '1', '--'),
(1126, 'def.png', '3-toner Floor Mounted, Aircon Carrier', '3-Toner Floor Mounted, Aircon Carrier', 221, 'RDC 01-01 December 2014		', 'RDC 01-01 December 2014		', 5, '157410.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:43:08', '1', '--'),
(1127, 'def.png', 'Refrigerator', 'Refrigerator', 221, 'RDC 01-01 December 14		', 'RDC 01-01 December 2014', 2, '19605.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1012, 1, 4, '2016-02-11 08:44:56', '1', '--'),
(1129, 'def.png', 'Exhaust Fan 16inches', 'Exhaust Fan 16inches', 221, 'RDC 01-04 05 2014		', 'RDC 01-04 05 2014		', 2, '4350.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-11 08:47:48', '1', '--'),
(1130, 'def.png', 'Exhaust Fan 16inches', 'Exhaust Fan 16inches', 221, 'RDC 02-04 05 14		', 'RDC 02-04 05 14		', 2, '4350.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-11 08:49:45', '1', '--'),
(1131, 'def.png', 'Exhaust Fan 16inches', 'Exhaust Fan 16inches', 221, 'RDC 03-04 may -14		', 'RDC 03-04 may -14		', 2, '4350.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-11 08:51:37', '1', '--'),
(1132, 'def.png', 'Exhaust Fan 16inches', 'Exhaust Fan 16inches', 221, 'RDC 04-04 Mayo 2014		', 'RDC 04-04 Mayo 2014		', 2, '4350.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-11 08:52:59', '1', '--'),
(1134, 'def.png', '4hp Floor Mounted Aircon, Daikin', '4HP Floor Mounted Aircon, Daikin', 221, ' RDC-WP 01-01 07-14 		', ' RDC-WP 01-01 07-14 		', 3, '127991.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 4, '2016-02-11 09:00:24', '1', '--'),
(1135, 'def.png', '4hp Floor Mounted Aircon, Daikin', '4HP Floor Mounted Aircon, Daikin', 221, ' RDC-WP 01-01 06-14 		', ' RDC-WP 01-01 06-14 		', 3, '127991.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 4, '2016-02-11 09:02:11', '1', '--'),
(1136, 'def.png', '2hp Wall Mounted Aircon, Daikin', '2HP Wall Mounted Aircon, Daikin', 221, ' RDC-WP 01-02 03-14 		', ' RDC-WP 01-02 03-14 		', 1, '47270.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-02-11 09:04:51', '1', '--'),
(1137, 'def.png', '2hp Wall Mounted Aircon, Daikin', '2HP Wall Mounted Aircon, Daikin', 221, ' RDC-WP 02-02 03-14 		', ' RDC-WP 02-02 03-14 		', 4, '47270.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 4, '2016-02-11 09:06:57', '1', '--'),
(1138, 'def.png', '1.5hp Wall Mounted Aircon, Carrier', '1.5HP Wall Mounted Aircon, Carrier', 221, ' RDC-WP 01-02 3-14 		', ' RDC-WP 01-02 3-14 		', 3, '38100.00', 1, 1, '2016-02-10', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-11 09:08:41', '1', '--'),
(1140, 'def.png', 'Books', 'Books', 224, 'RDC-001-05	', 'RDC-001-05	', 5, '130865.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 01:27:03', '1', '--'),
(1141, 'def.png', 'Books', 'Books', 224, 'RDC-002-00-05	', 'RDC-002-00-05	', 1, '1629.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 4, '2016-02-12 01:29:01', '1', '--'),
(1142, 'def.png', 'Distribution Transformer 50 Kva - Sn-9nt0899010', 'Distribution transformer 50 KVA - SN-9NT0899010', 221, 'RDC-012-97-00	', 'RDC-012-97-00	', 2, '30218.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 01:37:34', '1', '--'),
(1143, 'def.png', 'Distribution Transformer 50 Kva - Sn-77tj0889010', 'Distribution transformer 50 KVA - SN-77TJ0889010', 221, 'RDC-013-97	', 'RDC-013-97		', 2, '30218.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 01:40:33', '1', '--'),
(1144, 'def.png', 'Distribution Transformer 50 Kva - Sn-74tn0899010', 'Distribution transformer 50 KVA - SN-74TN0899010', 221, 'RDC-014-97-01	', 'RDC-014-97-01', 2, '30218.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 01:44:07', '1', '--'),
(1145, 'def.png', 'Brand New Innova J Dsl Mt', 'BRAND NEW INNOVA J DSL MT ', 241, 'RDC-01-01,01-2010		', 'RDC-01-01,01-2010		', 2, '881920.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 01:56:28', '1', '--'),
(1146, 'def.png', 'Brand New 2010 Isuzu Cr0sswind', 'BRAND NEW 2010 ISUZU CR0SSWIND', 241, 'RDC 01-01-12-20-10		', 'RDC 01-01-12-20-10		', 2, '1086910.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 999, 1, 4, '2016-02-12 02:01:49', '1', '--'),
(1147, 'def.png', 'Intel P4-2 4a Box 1 Mb 533mhz-processor', 'Intel P4-2 4A Box 1 MB 533mhz-processor', 223, 'C.Y 2006', 'C.Y 2006', 2, '8200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1039, 8, 1, 4, '2016-02-12 02:07:32', '1', '--'),
(1148, 'def.png', 'Utp Cable Cat 5e -generic-305mtrs', 'UTP Cable CAT 5E -generic-305mtrs', 223, 'C.Y 20-06		', 'C.Y 20-06		', 4, '2500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 02:10:35', '1', '--'),
(1149, 'def.png', 'Utp Cable Cat 5e -generic-305mtrs', 'UTP Cable CAT 5E -generic-305mtrs', 223, 'C.Y-2006', 'C.Y-2006', 4, '2500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 02:13:18', '1', '--'),
(1150, 'def.png', 'Utp Cable Cat 5e -generic-305mtrs', 'UTP Cable CAT 5E -generic-305mtrs', 223, 'C.Y2006		', 'C.Y2006		', 4, '2500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 02:14:48', '1', '--'),
(1151, 'def.png', 'Rj45 Connector', 'RJ45 connector', 223, 'C.Y2006', 'C.Y2006', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 02:17:17', '1', '--'),
(1152, 'def.png', 'Utp Cable Cat 5e -generic -305mtrs', 'UTP Cable CAT 5E -generic -305mtrs', 223, '00-00-00', '00-00-00', 5, '2500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 02:29:11', '1', '--'),
(1153, 'def.png', 'Utp Cable Cat 5e -generic -305mtrs', 'UTP Cable CAT 5E -generic -305mtrs', 223, 'none', 'none', 1, '2500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 02:31:33', '1', '--'),
(1154, 'def.png', 'Floppy Diskdrive', 'Floppy diskdrive', 223, 'none-0', 'nono-0', 1, '450.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 4, '2016-02-12 02:33:57', '1', '--'),
(1155, 'def.png', 'Microsoft Windows 2000 Sp4 Professional', 'Microsoft Windows 2000 SP4 Professional', 223, '-2006		', '-2006		', 1, '8000.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 999, 1, 4, '2016-02-12 02:35:48', '1', '--'),
(1156, 'def.png', 'Microsoft Windows Xp Sp2 Professional', 'Microsoft Windows XP SP2 Professional', 223, 'nothing', 'nothing', 1, '10965.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1002, 1, 4, '2016-02-12 02:39:58', '1', '--'),
(1157, 'def.png', 'Microsoft Windows Server 2003 Standard', 'Microsoft Windows Server 2003 standard', 223, 'none serial', 'none serial', 1, '36150.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 02:41:32', '1', '--'),
(1158, 'def.png', 'Microsoft 2003 Professional', 'Microsoft 2003 Professional', 223, 'none sn', 'none sn', 1, '21203.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 02:43:46', '1', '--'),
(1159, 'def.png', 'Microsoft Isa Server 2004 Standard Edition', 'Microsoft ISA Server 2004 Standard Edition', 223, '0 sn', '0sn', 5, '65169.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-12 02:45:38', '1', '--'),
(1161, 'def.png', 'Intel Pentium 534 -3.06g 1mb Processor', 'Intel Pentium 534 -3.06G 1MB Processor', 223, 'RDC-01-01,03-20-07		', 'RDC-01-01,03-20-07		', 1, '5400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 4, '2016-02-12 02:55:50', '1', '--'),
(1162, 'def.png', 'P4 Casing With Fron Panel Usb  Audio', 'P4 Casing with fron panel USB  Audio', 223, '-07-03-038		', '-07-03-038		', 1, '1980.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1040, 999, 1, 4, '2016-02-12 02:57:10', '1', '--'),
(1163, 'def.png', '512mb Ddr 400 Memory', '512MB DDR 400 memory', 223, 'none 0', 'none 0', 1, '2850.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 4, '2016-02-12 03:03:54', '1', '--'),
(1164, 'def.png', 'High Book Shelves With Glass For Encyclopedia', 'High Book Shelves with glass for encyclopedia', 222, 'NR02-214', 'NR02-214', 2, '600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:10:05', '1', '--'),
(1165, 'def.png', 'Book Shelves Aparador Type With Upper Glass ,short,', 'Book shelves aparador type with upper glass ,short,', 222, 'NR02-215-000', 'NR02-215-000', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:13:00', '1', '--'),
(1166, 'def.png', 'Book Shelves Aparador Type With Upper Glass ,short,', 'Book shelves aparador type with upper glass ,short,', 222, 'NR02-216-001', 'NR02-216-001', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:15:00', '1', '--'),
(1167, 'def.png', 'Book Shelves Aparador Type With Upper Glass ,short,', 'Book shelves aparador type with upper glass ,short,', 222, 'NR02-217-002', 'NR02-217-002', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:16:53', '1', '--'),
(1168, 'def.png', 'Book Shelves Aparador Type With Upper Glass ,short,', 'Book shelves aparador type with upper glass ,short,', 222, 'NR02-218-003', 'NR02-218-003', 5, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:18:03', '1', '--'),
(1169, 'def.png', 'High Book Shelves,open, Brown', 'High Book Shelves,Open, brown', 222, 'NR02-219-005', 'NR02-219-005', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:19:22', '1', '--'),
(1170, 'def.png', 'High Book Shelves,open, Brown', 'High Book Shelves,Open, brown', 222, 'NR02-220-006', 'NR02-220-006', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:20:35', '1', '--'),
(1171, 'def.png', 'High Book Shelves,open, Brown', 'High Book Shelves,Open, brown', 222, 'NR02-221-006', 'NR02-221-006', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:21:32', '1', '--'),
(1172, 'def.png', 'High Book Shelves,open, Brown', 'High Book Shelves,Open, brown', 222, 'NR02-222-007', 'NR02-222-007', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:23:03', '1', '--'),
(1173, 'def.png', 'Dictionary Rostrum', 'Dictionary Rostrum', 222, 'NR02-228-008', 'NR02-228-008', 2, '100.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 3, '2016-02-12 03:25:28', '1', '--'),
(1174, 'def.png', 'High Cabinet Open Back To Back', 'High Cabinet open back to back', 222, 'NR02-229-009', 'NR02-229-009', 2, '120.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:27:12', '1', '--'),
(1175, 'def.png', 'Cabinet With Open Shelves,plywood,', 'Cabinet with open shelves,plywood,', 222, 'NR02-002-12-099', 'NR02-002-12-099', 2, '7775.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:30:46', '1', '--'),
(1176, 'def.png', 'Sanwa Table For Computerand Printer Table', 'Sanwa Table for Computerand Printer Table', 222, 'NRO2-259-90-0', 'NRO2-259-90-0', 2, '1200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 03:33:07', '1', '--'),
(1177, 'def.png', 'Rattan Sala Set With Green Cushion', 'Rattan Sala Set with Green Cushion', 222, 'NRO2-268-00-90', 'NRO2-268-00-90', 2, '1500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-12 03:34:46', '1', '--'),
(1178, 'def.png', 'Upholstered Sala Set With Glass Center Table', 'Upholstered Sala Set with Glass Center table', 222, 'NRO2-270-90-NON', 'NRO2-270-90-NONE', 3, '2000.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-12 03:36:05', '1', '--'),
(1179, 'def.png', 'Support Table', 'Support Table', 222, 'NRO2-302-90-NO', 'NRO2-302-90-NO', 2, '200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-12 03:38:12', '1', '--'),
(1180, 'def.png', 'Computer Table ,sigma, With Cpu Bracket, ,cubicles,', 'Computer Table ,Sigma, with CPU bracket, ,Cubicles,', 222, 'NRO2-001-06-99-15', 'NRO2-001-06-99-15', 2, '3600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1032, 999, 1, 3, '2016-02-12 03:40:06', '1', '--'),
(1181, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-01-90-00', 'Pioneer-01-90-00', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 03:46:26', '1', '--'),
(1182, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-02-90-N', 'Pioneer-02-90-N', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 03:48:51', '1', '--'),
(1183, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-03-90 ADD', 'Pioneer-03-90 ADD', 1, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 7, 1000, 1, 3, '2016-02-12 03:50:51', '1', '--'),
(1184, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-04-90-MMM', 'Pioneer-04-90-MMM', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-02-12 03:53:02', '1', '--'),
(1185, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-05-90-DNT', 'Pioneer-05-90-DNT', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 1000, 1, 3, '2016-02-12 03:55:57', '1', '--'),
(1186, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-06-90,N', 'Pioneer-06-90,N', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 3, '2016-02-12 03:57:28', '1', '--'),
(1187, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-07-90,M', 'Pioneer-07-90,M', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-02-12 03:58:39', '1', '--'),
(1188, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-08-90,B', 'Pioneer-08-90,B', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-02-12 04:01:10', '1', '--'),
(1189, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-09-90-k', 'Pioneer-09-90-k', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 7, 1, 3, '2016-02-12 04:04:40', '1', '--'),
(1190, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-10-90-cc', 'Pioneer-10-90-cc', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 3, '2016-02-12 04:07:04', '1', '--'),
(1191, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-10-90-ee', 'Pioneer-10-90-ee', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-02-12 05:00:39', '1', '--'),
(1192, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-11-90-0', 'Pioneer-11-90-0', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1018, 5, 1, 3, '2016-02-12 05:03:20', '1', '--'),
(1193, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-12-090', 'Pioneer-12-090', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1027, 6, 1, 3, '2016-02-12 05:05:21', '1', '--'),
(1194, 'def.png', 'Pioneer Exec. Narra Table With 8 Drawers', 'Pioneer Exec. Narra Table with 8 drawers', 222, 'Pioneer-13-90-dn', 'Pioneer-13-90-dn', 2, '2400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1046, 5, 1, 3, '2016-02-12 05:07:12', '1', '--'),
(1195, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-015-00-9', 'Pioneer-015-00-9', 2, '1800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 9, 1, 1, 3, '2016-02-12 05:13:09', '1', '--'),
(1196, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-016-00-8', 'Pioneer-016-00-8', 2, '1800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1019, 1, 1, 3, '2016-02-12 05:15:08', '1', '--'),
(1197, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-017-A', 'Pioneer-017-00-A', 2, '1800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 3, '2016-02-12 05:17:01', '1', '--'),
(1198, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-018-00-B', 'Pioneer-018-00-B', 2, '1800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-02-12 05:18:37', '1', '--'),
(1199, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-019-00-D', 'Pioneer-019-00-D', 2, '1800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-02-12 05:20:21', '1', '--'),
(1200, 'def.png', 'Pioneer Clerical Narra Table With 4 Drawers', 'Pioneer Clerical Narra Table with 4 drawers', 222, 'Pioneer-020-00-S', 'Pioneer-020-00-S', 2, '1800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 3, '2016-02-12 05:22:07', '1', '--'),
(1201, 'def.png', 'Pioneer Narra Typing Table ', 'Pioneer Narra Typing Table ', 222, 'Pioneer-021-00-F', 'Pioneer-021-00-F', 2, '800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 1, 1, 3, '2016-02-12 05:23:52', '1', '--'),
(1202, 'def.png', 'Pioneer Narra Typing Table ', 'Pioneer Narra Typing Table ', 222, 'Pioneer-022-00-F', 'Pioneer-022-00-F', 2, '800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1019, 1, 1, 3, '2016-02-12 05:25:08', '1', '--'),
(1203, 'def.png', 'Pioneer Narra Typing Table ', 'Pioneer Narra Typing Table ', 222, 'Pioneer-023-00-T', 'Pioneer-023-00-T', 2, '800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 7, 1000, 1, 3, '2016-02-12 05:26:31', '1', '--'),
(1204, 'def.png', 'Pioneer Narra Typing Table ', 'Pioneer Narra Typing Table ', 222, 'Pioneer-025-01-R', 'Pioneer-025-01-R', 2, '800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 3, '2016-02-12 05:32:58', '1', '--'),
(1205, 'def.png', 'Pioneer Narra Typing Table ', 'Pioneer Narra Typing Table ', 222, 'Pioneer-024-01-D', 'Pioneer-024-01-D', 2, '800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-02-12 05:34:57', '1', '--'),
(1206, 'def.png', 'Pioneer Narra Typing Table ', 'Pioneer Narra Typing Table ', 222, 'Pioneer-026-01-AA', 'Pioneer-026-01-AA', 2, '800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 5, 1, 3, '2016-02-12 05:36:09', '1', '--'),
(1207, 'def.png', 'Pioneer Narra Typing Table ', 'Pioneer Narra Typing Table ', 222, 'Pioneer-027-02B', 'Pioneer-027-02B', 2, '800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-02-12 05:37:42', '1', '--'),
(1208, 'def.png', 'Pioneer Narra Typing Table ', 'Pioneer Narra Typing Table ', 222, 'Pioneer-027-02C', 'Pioneer-027-02C', 2, '800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-02-12 05:42:40', '1', '--'),
(1209, 'def.png', 'Executive Narra Table With 7 Drawers-old,', 'Executive Narra Table with 7 drawers-old,', 222, 'NR02-138-81-0', 'NR02-138-81-0', 2, '600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 3, '2016-02-12 05:44:04', '1', '--'),
(1210, 'def.png', 'Executive Narra Table With 7 Drawers-old,', 'Executive Narra Table with 7 drawers-old,', 222, 'NR02-139-81-V', 'NR02-139-81-V', 2, '600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 3, '2016-02-12 05:45:43', '1', '--'),
(1211, 'def.png', 'Executive Narra Table With 7 Drawers-old,', 'Executive Narra Table with 7 drawers-old,', 222, 'NR02-140-81-Z', 'NR02-140-81-Z', 2, '600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1024, 999, 1, 3, '2016-02-12 05:46:57', '1', '--'),
(1212, 'def.png', 'Executive Narra Table With 7 Drawers-old,', 'Executive Narra Table with 7 drawers-old,', 222, 'NR02-141-81-B', 'NR02-141-81-B', 2, '600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 12, 1, 3, '2016-02-12 05:48:12', '1', '--'),
(1213, 'def.png', 'Executive Narra Table With 6 Drawers-old,', 'Executive Narra Table with 6 drawers-old,', 222, 'NR02-143-81-D', 'NR02-143-81-D', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-12 05:49:42', '1', '--'),
(1214, 'def.png', 'Executive Narra Table With 7 Drawers-old,', 'Executive Narra Table with 7 drawers-old,', 222, 'NR02-148-81-Q', 'NR02-148-81-Q', 2, '600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 05:51:34', '1', '--'),
(1215, 'def.png', 'Executive Narra Table With 7 Drawers-old,', 'Executive Narra Table with 7 drawers-old,', 222, 'NR02-149-81-N', 'NR02-149-81-N', 2, '600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 05:52:36', '1', '--'),
(1216, 'def.png', 'Executive Narra Table With 6 Drawers-old,', 'Executive Narra Table with 6 drawers-old,', 222, 'NR02-150-00-T', 'NR02-150-00-T', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1023, 1, 1, 3, '2016-02-12 05:54:33', '1', '--'),
(1217, 'def.png', 'Executive Narra Table With 3 Drawers Old,', 'Executive Narra Table with 3 drawers old,', 222, 'NR02-153-00 SN', 'NR02-153-00 SN', 2, '400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1001, 1, 3, '2016-02-12 06:02:41', '1', '--'),
(1218, 'def.png', 'Executive Narra Table With 6 Drawers Old,', 'Executive Narra Table with 6 drawers old,', 222, 'NR02-154-00-X', 'NR02-154-00-X', 2, '600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1007, 1, 3, '2016-02-12 06:05:04', '1', '--'),
(1219, 'def.png', 'Executive Narra Table With 3 Drawers Old,', 'Executive Narra Table with 3 drawers old,', 222, 'NR02-155-00-XX', 'NR02-155-00-XX', 2, '400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-12 06:08:40', '1', '--'),
(1220, 'def.png', 'Executive Narra Table With 4 Drawers Old,', 'Executive Narra Table with 4 drawers old,', 222, 'NR02-161-00-X', 'NR02-161-00-X', 2, '300.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1026, 1, 1, 3, '2016-02-12 06:10:20', '1', '--'),
(1221, 'def.png', 'Dining Narra Table Old,', 'Dining Narra table old,', 222, 'NR02-165-00-AA', 'NR02-165-00-AA', 2, '1600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 3, '2016-02-12 06:11:39', '1', '--'),
(1222, 'def.png', 'Dining Narra Table Old,', 'Dining Narra table old,', 222, 'NR02-166-00-N', 'NR02-166-00-N', 2, '1600.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 3, '2016-02-12 06:16:11', '1', '--'),
(1223, 'def.png', 'Long Narra Table Old,', 'Long Narra Table old,', 222, 'NR02-167-00-M', 'NR02-167-00-M', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-12 06:17:25', '1', '--'),
(1224, 'def.png', 'Table With 4 Drawers Plywood,', 'Table with 4 drawers Plywood,', 222, 'NR02-171-81-K', 'NR02-171-81-K', 2, '500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 06:18:28', '1', '--'),
(1225, 'def.png', 'Table With 3 Drawers Plywood,', 'Table with 3 drawers Plywood,', 222, 'NR02-174-81-A', 'NR02-174-81-A', 2, '300.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-12 06:19:37', '1', '--'),
(1226, 'def.png', 'Table With 2 Drawersplywood,', 'Table with 2 drawersPlywood,', 222, 'NR02-178-81-R', 'NR02-178-81-R', 2, '250.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1005, 1, 3, '2016-02-12 06:20:39', '1', '--'),
(1227, 'def.png', 'Table With 2 Drawers  Plywood,', 'Table with 2 drawers  Plywood,', 222, 'NR02-179-81-L', 'NR02-179-81-L', 2, '250.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1007, 1, 3, '2016-02-12 06:21:51', '1', '--'),
(1228, 'def.png', 'Typing Table Drawers Plywood', 'Typing Table drawers Plywood', 222, 'NR02-180-81-Y', 'NR02-180-81-Y', 2, '200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1001, 1, 3, '2016-02-12 06:22:53', '1', '--'),
(1229, 'def.png', 'Typing Table Drawers Plywood,', 'Typing Table drawers Plywood,', 222, 'NRO2-182-81-N', 'NRO2-182-81-N', 2, '200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 06:24:17', '1', '--'),
(1230, 'def.png', 'Typing Table Drawers Plywood,', 'Typing Table drawers Plywood,', 222, 'NR02-183-81-G', 'NR02-183-81-G', 2, '200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 06:25:10', '1', '--'),
(1231, 'def.png', 'Corner Table Plywood,', 'Corner Table Plywood,', 222, 'NR02-184-81-R', 'NR02-184-81-R', 2, '200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 06:26:12', '1', '--'),
(1232, 'def.png', 'Ordinary Table', 'Ordinary Table', 222, 'NR02-185-81-A', 'NR02-185-81-A', 2, '200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1000, 1, 3, '2016-02-12 06:27:11', '1', '--'),
(1233, 'def.png', 'White Cabinet With Upper Glass Bookshelf,', 'White Cabinet with upper glass bookshelf,', 222, 'NR02-185A-81-C', 'NR02-185A-81-C', 2, '0.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-02-12 06:28:18', '1', '--'),
(1234, 'def.png', 'Long Narra Cabinet', 'Long Narra Cabinet', 222, 'NR02-187-81-E', 'NR02-187-81-E', 2, '5500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 8, 1, 3, '2016-02-12 06:29:36', '1', '--'),
(1235, 'def.png', 'Narra Cabinet Aparador Type Brown', 'Narra Cabinet Aparador Type Brown', 221, 'NR02-192-81-R', 'NR02-192-81-R', 2, '750.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 06:32:24', '1', '--'),
(1236, 'def.png', 'Cabinet With Open Upper Shelves', 'Cabinet with Open Upper Shelves', 222, 'NR02-202-00-Y', 'NR02-202-00-Y', 2, '260.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 06:33:39', '1', '--'),
(1237, 'def.png', 'Cabinet With Open Upper Shelves', 'Cabinet with Open Upper Shelves', 222, 'NR02-205-00-M', 'NR02-205-00-M', 2, '260.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1008, 1, 3, '2016-02-12 06:34:51', '1', '--'),
(1238, 'def.png', 'Long Narra Cabinet With High Panel', 'Long Narra Cabinet with high panel', 222, 'NR02-188-81-A', 'NR02-188-81-A', 2, '3000.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 3, '2016-02-12 06:36:04', '1', '--'),
(1239, 'def.png', 'Inter Core 2 Duo, E6300 ,package, 17 Aoc Lcd Monitor - ', 'Inter Core 2 Duo, E6300 ,Package, 17 AOC LCD Monitor - ', 223, 'KR2-01-06,12-2007', 'KR2-01-06,12-2007', 3, '33800.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1001, 1001, 1, 3, '2016-02-12 06:39:18', '1', '--'),
(1240, 'def.png', 'Lcd Monitor, Aoc 17', 'LCD MONITOR, AOC 17', 223, 'NZAID,01-01,FEB, 2008', 'NZAID,01-01,FEB, 2008', 2, '9550.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1002, 1, 3, '2016-02-12 06:40:50', '1', '--'),
(1241, 'def.png', 'Edimax 24 Port Switch', 'EDIMAX 24 PORT SWITCH', 223, 'PDMF-NZAID,01-01,FEB, 2008', 'PDMF-NZAID,01-01,FEB, 2008', 2, '3750.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1003, 1, 3, '2016-02-12 06:42:19', '1', '--'),
(1242, 'def.png', 'Ngas Server, Ibm System 3400', 'NGAS SERVER, IBM SYSTEM 3400', 223, 'SERVER - ENGAS 01-01, ''JULY 2008', 'SERVER - ENGAS 01-01, ''JULY 2008', 2, '140500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 06:43:29', '1', '--'),
(1243, 'def.png', '1 Gb Pc2-5300 Ddr2 Sdram', '1 GB PC2-5300 DDR2 SDRAM', 223, ',PART,', ',PART,', 2, '15238.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 06:45:08', '1', '--'),
(1244, 'def.png', 'Engas Software', 'ENGAS SOFTWARE', 223, 'ENGAS-01-01,SEPT, 2008 SFTWR', 'ENGAS-01-01,SEPT, 2008 SFTWR', 3, '5552368.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 999, 1, 3, '2016-02-12 06:46:52', '1', '--'),
(1245, 'def.png', 'Desktop Computer, Core2 Duo ,cpu ,clone, Monitor - Samsung Lcd', 'DESKTOP COMPUTER, CORE2 DUO ,CPU ,CLONE, MONITOR - SAMSUNG LCD', 223, 'CORE2 D NINP-01-04,OCT, 2008', 'CORE2 D NINP-01-04,OCT, 2008', 2, '23300.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1005, 1002, 1, 3, '2016-02-12 06:50:22', '1', '--'),
(1246, 'def.png', ' Thinkpad X61 ,7676a27, ,lenovo,', ' THINKPAD X61 ,7676A27, ,LENOVO,', 223, 'T-PAD 01-01,OCT, 2008', 'T-PAD 01-01,OCT, 2008', 2, '68000.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1002, 1, 3, '2016-02-12 06:51:45', '1', '--'),
(1247, 'def.png', 'Adobe Acrobat 9 Std Software', 'ADOBE ACROBAT 9 STD SOFTWARE', 223, 'SOFTWR NINP 01-01,  DEC, 2008', 'SOFTWR NINP 01-01,  DEC, 2008', 2, '19360.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1002, 1, 3, '2016-02-12 06:53:14', '1', '--'),
(1248, 'def.png', 'Scanner With Feeder', 'SCANNER WITH FEEDER', 223, 'SCAN NINP-01-01,DEC, 2008', 'SCAN NINP-01-01,DEC, 2008', 2, '30303.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1009, 1003, 1, 3, '2016-02-12 06:54:43', '1', '--'),
(1249, 'def.png', 'Desktop Computer, Hp Pavilion', 'DESKTOP COMPUTER, HP PAVILION', 223, 'HP PAV NINP-03-07,DEC, 2008', 'HP PAV NINP-03-07,DEC, 2008', 2, '43400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 3, '2016-02-12 06:56:24', '1', '--'),
(1250, 'def.png', 'Desktop Computer, Hp Pavilion', 'DESKTOP COMPUTER, HP PAVILION', 223, 'HP PAV NINP-05-07,DEC, 2008', 'HP PAV NINP-05-07,DEC, 2008', 2, '43400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1004, 1003, 1, 3, '2016-02-12 06:57:37', '1', '--'),
(1251, 'def.png', 'Desktop Computer, Hp Pavilion', 'DESKTOP COMPUTER, HP PAVILION', 223, 'HP PAV NINP-06-07,DEC, 2008', 'HP PAV NINP-06-07,DEC, 2008', 2, '43400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1011, 8, 1, 3, '2016-02-12 06:59:01', '1', '--'),
(1252, 'def.png', 'Cpu, Hp Pavilion Slimline', 'CPU, HP Pavilion Slimline', 223, 'NINP-02-06,DEC, 2009', 'NINP-02-06,DEC, 2009', 2, '36500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 07:00:56', '1', '--'),
(1253, 'def.png', 'Cpu, Hp Pavilion Slimline ', 'CPU, HP Pavilion Slimline', 223, 'NINP-03-06,DEC, 2009', 'NINP-03-06,DEC, 2009', 1, '36500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1013, 6, 1, 3, '2016-02-12 07:02:33', '1', '--'),
(1254, 'def.png', 'Cpu, Hp Pavilion Slimline', 'CPU, HP Pavilion Slimline', 223, 'NINP-04-06,DEC, 2009', 'NINP-04-06,DEC, 2009', 2, '36500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1014, 5, 1, 3, '2016-02-12 07:03:45', '1', '--'),
(1255, 'def.png', 'Cpu, Hp Pavilion Slimline', 'CPU, HP Pavilion Slimline', 223, 'NINP-05-06,DEC, 2009', 'NINP-05-06,DEC, 2009', 2, '36500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1046, 5, 1, 3, '2016-02-12 07:04:52', '1', '--'),
(1256, 'def.png', 'Cpu, Hp Pavilion Slimline', 'CPU, HP Pavilion Slimline', 223, 'NINP-06-06,DEC, 2009', 'NINP-06-06,DEC, 2009', 2, '36500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-02-12 07:06:16', '1', '--'),
(1257, 'def.png', 'Netbook, Asus Eee Pc 100fha', 'NETBOOK, ASUS Eee PC 100FHA', 223, 'NINP-02-03,JAN, 2010', 'NINP-02-03,JAN, 2010', 2, '21995.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1021, 5, 1, 3, '2016-02-12 07:09:40', '1', '--'),
(1258, 'def.png', 'Netbook, Asus Eee Pc 100fha', 'NETBOOK, ASUS Eee PC 100FHA', 223, 'NINP-03-03,JAN, 2010', 'NINP-03-03,JAN, 2010', 2, '21995.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 6, 1, 3, '2016-02-12 07:10:58', '1', '--'),
(1259, 'def.png', 'External Drive Portable 320 Gb, 2.5inches', 'External Drive Portable 320 GB, 2.5inches', 223, 'KR2,02-05,JUNE 2010', 'KR2,02-05,JUNE 2010', 2, '3710.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-02-12 07:16:54', '1', '--'),
(1260, 'def.png', 'External Drive Portable 320 Gb, 2.5inches', 'External Drive Portable 320 GB, 2.5inches', 223, 'KR2,03-05,JUNE 2010', 'KR2,03-05,JUNE 2010', 2, '3710.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-02-12 07:19:35', '1', '--'),
(1261, 'def.png', 'External Drive Portable 320 Gb, 2.5inches', 'External Drive Portable 320 GB, 2.5inches', 223, 'KR2,04-05,JUNE 2010', 'KR2,04-05,JUNE 2010', 2, '3710.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1046, 5, 1, 3, '2016-02-12 07:21:10', '1', '--'),
(1262, 'def.png', '3 In  1 Printer Hp', '3 in  1 Printer HP', 223, 'KR2,01-01,JUNE 2010', 'KR2,01-01,JUNE 2010', 2, '3710.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1019, 1, 1, 3, '2016-02-12 07:22:55', '1', '--'),
(1263, 'def.png', 'Laserjet Printer, Lbp 2900', 'LaserJet Printer, LBP 2900', 223, 'KR2,01-01,JUNE -10', 'KR2,01-01,JUNE -10', 2, '6363.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 7, 1, 3, '2016-02-12 07:26:36', '1', '--'),
(1264, 'def.png', 'Gpsmap, Model Garmin Gpsmap 76csx', 'GPSMAP, Model Garmin GPSMAP 76CSx', 223, 'UNDP,GPSMAP 01-01,JUNE 2010 -Transfered from UNDP', 'UNDP,GPSMAP 01-01,JUNE 2010 -Transfered from UNDP', 2, '26500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1028, 6, 1, 3, '2016-02-12 07:28:38', '1', '--'),
(1265, 'def.png', 'Laptop - Dell Vostro 3700', 'LAPTOP - DELL VOSTRO 3700', 223, 'UNDP-LPT,01-01,NOV. 2010 ,-UNDP 00057456-10-055, - Transfered from UNDP', 'UNDP-LPT,01-01,NOV. 2010 ,-UNDP 00057456-10-055, - Transfered from UNDP', 2, '59700.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 07:30:03', '1', '--');
INSERT INTO `tbl_items` (`id`, `image`, `name`, `description`, `particulars_id`, `serial_num`, `property_num`, `unit_id`, `unit_val`, `on_hand_per_count`, `status_id`, `date_acquired`, `date_declared_unserviceable`, `date_of_depreciation`, `date_disposed`, `rem_gen`, `rem_issued_to_id`, `place_id`, `account_id`, `fund_id`, `date_added`, `approved_mode`, `action_mode`) VALUES
(1266, 'def.png', 'Arview 9.3.1 Software', 'Arview 9.3.1 Software', 223, 'UNDP-SFTWR,01-01,NOV. 2010 - Transfered from UNDP', 'UNDP-SFTWR,01-01,NOV. 2010 - Transfered from UNDP', 2, '145000.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 6, 1, 3, '2016-02-12 07:36:08', '1', '--'),
(1267, 'def.png', 'Mid-volume Printer , Epson Aculaser - M2010', 'MID-VOLUME PRINTER , EPSON ACULASER - M2010', 223, 'NINP,01-01,DEC. 2010', 'NINP,01-01,DEC. 2010', 2, '26000.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1004, 1, 3, '2016-02-12 07:38:00', '1', '--'),
(1268, 'def.png', 'Rack-type Server, -aluminum Inside The Open Frame 36u,', 'Rack-Type Server, -Aluminum inside the Open Frame 36u,', 223, 'NINP,01-02,2010-12', 'NINP,01-02,2010-12', 2, '177000.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 07:39:37', '1', '--'),
(1269, 'def.png', 'Rack-server System -open Frame 36u, -black Frame,', 'Rack-Server system -Open Frame 36U, -black frame,', 223, 'NINP,01-02,2010-12-0', 'NINP,01-02,2010-12-0', 2, '36200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 07:42:07', '1', '--'),
(1270, 'def.png', 'Desktop Num330, Lenovo', 'DESKTOP Num330, LENOVO', 223, 'NINP-01-02,DEC. 2011', 'NINP-01-02,DEC. 2011', 2, '54500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 6, 1, 1, 3, '2016-02-12 07:44:27', '1', '--'),
(1271, 'def.png', 'Desktop Num330, Lenovo', 'DESKTOP Num330, LENOVO', 223, 'NINP-02-02,DEC. 2011', 'NINP-02-02,DEC. 2011', 2, '54500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1028, 999, 1, 3, '2016-02-12 07:48:27', '1', '--'),
(1272, 'def.png', 'Sony Icd Recorder', 'Sony ICD Recorder', 223, 'NINP-01-01,DEC. 2011', 'NINP-01-01,DEC. 2011', 2, '6500.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 999, 1, 3, '2016-02-12 07:50:18', '1', '--'),
(1273, 'def.png', 'Laptop, Lenovo G480 ', 'LAPTOP, Lenovo G480 ', 223, 'NINP-LAPTOP-01-05,NOV. 2012', 'NINP-LAPTOP-01-05,NOV. 2012', 2, '26400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1027, 6, 1, 3, '2016-02-12 07:57:10', '1', '--'),
(1274, 'def.png', 'Laptop, Lenovo G480', 'LAPTOP, Lenovo G480', 223, 'NINP-LAPTOP-02-05,NOV. 2012', 'NINP-LAPTOP-02-05,NOV. 2012', 2, '26400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1033, 1004, 1, 3, '2016-02-12 07:59:08', '1', '--'),
(1275, 'def.png', 'Laptop, Lenovo G480', 'LAPTOP, Lenovo G480', 223, 'NINP-LAPTOP-03-05,NOV. 2012', 'NINP-LAPTOP-03-05,NOV. 2012', 2, '26400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-12 08:00:53', '1', '--'),
(1276, 'def.png', 'Laptop, Lenovo G480', 'LAPTOP, Lenovo G480', 223, 'NINP-LAPTOP-04-05,NOV. 2012', 'NINP-LAPTOP-04-05,NOV. 2012', 2, '26400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1015, 5, 1, 3, '2016-02-12 08:05:01', '1', '--'),
(1277, 'def.png', 'Laptop, Lenovo G480', 'LAPTOP, Lenovo G480', 223, 'NINP-LAPTOP-05-05,NOV. 2012', 'NINP-LAPTOP-05-05,NOV. 2012', 2, '26400.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1034, 7, 1, 3, '2016-02-12 08:07:26', '1', '--'),
(1278, 'def.png', 'D-link Qba01b2000477', 'D-LINK QBA01B2000477', 223, 'NINP-DLINK-01-01,DEC. 2012', 'NINP-DLINK-01-01,DEC. 2012', 2, '13000.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 08:10:02', '1', '--'),
(1279, 'def.png', '3-g Router', '3-G ROUTER', 223, 'NINP-3G ROUTER-01-01,DEC. 2012', 'NINP-3G ROUTER-01-01,DEC. 2012', 2, '4200.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-12 08:12:00', '1', '--'),
(1280, 'def.png', 'Apple Ipad2 ', 'APPLE IPad2 ', 223, 'NCO-Ipad2-01-06,NOV. 2012', 'NCO-Ipad2-01-06,NOV. 2012', 2, '31552.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 1002, 1, 3, '2016-02-12 08:13:31', '1', '--'),
(1281, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-02-06,NOV. 2012', 'NCO-Ipad2-02-06,NOV. 2012', 2, '31552.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1046, 1002, 1, 3, '2016-02-12 08:14:55', '1', '--'),
(1282, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-03-06,NOV. 2012', 'NCO-Ipad2-03-06,NOV. 2012', 2, '31552.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-02-12 08:16:03', '1', '--'),
(1283, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-04-06,NOV. 2012', 'NCO-Ipad2-04-06,NOV. 2012', 2, '31552.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 3, '2016-02-12 08:19:21', '1', '--'),
(1284, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-05-06,NOV. 2012', 'NCO-Ipad2-05-06,NOV. 2012', 2, '31552.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1027, 6, 1, 3, '2016-02-12 08:20:33', '1', '--'),
(1285, 'def.png', 'Apple Ipad2', 'APPLE IPad2', 223, 'NCO-Ipad2-06-06,NOV. 2012', 'NCO-Ipad2-06-06,NOV. 2012', 2, '31552.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1003, 8, 1, 3, '2016-02-12 08:22:05', '1', '--'),
(1286, 'def.png', 'Printerhewit Packard Deskjet Ink', 'PrinterHewit Packard Deskjet InK ', 223, 'NINP-printer-03-07, July-2013', 'NINP-printer-03-07, July-2013', 2, '3393.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 6, 1, 1, 3, '2016-02-12 08:27:05', '1', '--'),
(1287, 'def.png', 'Printer: Hewit Packard Deskjet Ink', 'Printer Hewit Packard Deskjet Ink', 223, 'NINP-printer-04-07, July-2013', 'NINP-printer-04-07, July-2013', 2, '3393.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1029, 1004, 1, 3, '2016-02-12 08:28:53', '1', '--'),
(1288, 'def.png', 'Printer Hewit Packard Deskjet Ink', 'Printer Hewit Packard Deskjet Ink ', 223, 'NINP-printer-05-07, July-2013', 'NINP-printer-05-07, July-2013', 2, '3393.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 1, 1, 3, '2016-02-12 08:42:07', '1', '--'),
(1289, 'def.png', 'Printer Hewit Packard Deskjet Ink ', 'Printer Hewit Packard Deskjet Ink ', 223, 'NINP-printer-07-07, July-2013', 'NINP-printer-07-07, July-2013', 2, '3393.00', 1, 1, '2016-02-11', '0000-00-00', '0000-00-00', '0000-00-00', '', 1033, 1004, 1, 3, '2016-02-12 08:48:11', '1', '--'),
(1290, 'def.png', 'Notebook Laptop', 'Notebook Laptop', 223, 'NINP-laptop-02-02, July-2013', 'NINP-laptop-02-02, July-2013', 2, '35000.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 7, 1, 3, '2016-02-13 01:00:21', '1', '--'),
(1291, 'def.png', 'Projector 2800 Lumens Sgva Reso,epson12', 'Projector 2800 Lumens SGVA Reso,EPSON12', 223, 'NINP-projector-01-02, July-2013', 'NINP-projector-01-02, July-2013', 2, '22861.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 01:02:49', '1', '--'),
(1292, 'def.png', 'Projector Lumens Sgva Reso,epson Eb S12', 'Projector Lumens SGVA Reso,EPSON EB S12', 223, 'NINP-projector-02-02, July-2013', 'NINP-projector-02-02, July-2013', 3, '22861.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 01:06:30', '1', '--'),
(1293, 'def.png', 'Enterprise Wifi Router,wireless Dual Band ', 'Enterprise WiFI Router,Wireless Dual Band', 223, 'NINP-router-01-01, July-2013', 'NINP-router-01-01, July-2013', 2, '8297.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-13 01:12:05', '1', '--'),
(1294, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-01-06, July-2013', 'NINP-Sphone-01-06, July-2013', 2, '24500.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1010, 7, 1, 3, '2016-02-13 01:16:19', '1', '--'),
(1295, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-02-06, July-2013', 'NINP-Sphone-02-06, July-2013', 2, '24500.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 999, 1, 3, '2016-02-13 01:18:11', '1', '--'),
(1296, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-03-06, July-2013', 'NINP-Sphone-03-06, July-2013', 2, '24500.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1027, 6, 1, 3, '2016-02-13 01:20:02', '1', '--'),
(1297, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-04-06, July-2013', 'NINP-Sphone-04-06, July-2013', 2, '24500.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1018, 5, 1, 3, '2016-02-13 01:21:37', '1', '--'),
(1298, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-05-06, July-2013', 'NINP-Sphone-05-06, July-2013', 2, '24500.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 3, '2016-02-13 01:23:18', '1', '--'),
(1299, 'def.png', 'Smartphone Samsung Note 2 N7100', 'Smartphone Samsung Note 2 n7100', 223, 'NINP-Sphone-06-06, July-2013', 'NINP-Sphone-06-06, July-2013', 2, '24500.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1016, 1004, 1, 3, '2016-02-13 01:26:12', '1', '--'),
(1300, 'def.png', 'Printer Deskjet Ink Advantage All In One', 'Printer Deskjet Ink Advantage All in One', 223, 'NINP-printer-01-01, July-2013', 'NINP-printer-01-01, July-2013', 2, '3975.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 9, 1, 1, 3, '2016-02-13 01:29:12', '1', '--'),
(1301, 'def.png', 'Apple Macbook', 'Apple Macbook', 223, '1,28,2013', '1,28,2013', 2, '46280.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 999, 1, 3, '2016-02-13 01:32:19', '1', '--'),
(1302, 'def.png', 'Rackmount Server W, Windows Server Std 08 R2 Sware', 'Rackmount Server w, Windows Server Std 08 R2 Sware', 223, '10,20,2011', '10,20,2011', 2, '395672.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1003, 1, 3, '2016-02-13 01:34:39', '1', '--'),
(1303, 'def.png', 'Back Ups  Rs  500', 'BACK UPS  RS  500', 223, 'ninp jun 2014-0', 'ninp jun 2014-0', 2, '3708.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 999, 1, 3, '2016-02-13 01:39:30', '1', '--'),
(1304, 'def.png', 'Back Ups  Rs  500', 'BACK UPS  RS  500', 223, 'ninp jun 2014-A', 'ninp jun 2014-A', 2, '3708.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1005, 6, 1, 3, '2016-02-13 01:42:12', '1', '--'),
(1305, 'def.png', 'Back Ups  Rs  500', 'BACK UPS  RS  500', 223, 'ninp jun 2014-R', 'ninp jun 2014-R', 2, '3708.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1014, 5, 1, 3, '2016-02-13 01:45:28', '1', '--'),
(1306, 'def.png', 'Back Ups  Rs  500', 'BACK UPS  RS  500', 223, 'ninp jun 2014-L', 'ninp jun 2014-L', 2, '3708.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1030, 1004, 1, 3, '2016-02-13 01:47:09', '1', '--'),
(1307, 'def.png', 'Lenovo Laptop S410pt-91169', 'Lenovo Laptop S410PT-91169', 223, 'ninp jun 2014-I', 'ninp jun 2014-I', 2, '36995.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 5, 999, 1, 3, '2016-02-13 01:48:32', '1', '--'),
(1308, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014-N', 'ninp jun 2014-N', 2, '37990.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 8, 1, 1, 3, '2016-02-13 01:49:46', '1', '--'),
(1309, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014-E', 'ninp jun 2014-E', 2, '37990.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1001, 7, 1, 3, '2016-02-13 01:51:23', '1', '--'),
(1310, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014-G', 'ninp jun 2014-G', 2, '37990.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1029, 1004, 1, 3, '2016-02-13 01:52:46', '1', '--'),
(1311, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014-xx', 'ninp jun 2014-xx', 2, '37990.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1005, 6, 1, 3, '2016-02-13 01:57:44', '1', '--'),
(1312, 'def.png', 'Desktop Hp Pavillion Dt 500-214d', 'Desktop HP Pavillion DT 500-214D', 223, 'ninp jun 2014-B', 'ninp jun 2014-B', 2, '37990.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1018, 5, 1, 3, '2016-02-13 02:00:28', '1', '--'),
(1313, 'def.png', 'Mikrotik  Rb1100ahx2 Router', 'Mikrotik  RB1100AHX2 Router', 223, 'ninp august 2014-C', 'ninp august 2014-C', 2, '35813.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:01:30', '1', '--'),
(1314, 'def.png', 'Epson L210 Printer Cis 3-1', 'Epson L210 Printer CIS 3-1', 223, 'ninp august 2014-Q', 'ninp august 2014-Q', 2, '8380.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1007, 7, 1, 3, '2016-02-13 02:08:17', '1', '--'),
(1315, 'def.png', 'Epson L210 Printer Cis 3-1', 'Epson L210 Printer CIS 3-1', 223, 'ninp august 2014-7', 'ninp august 2014-7', 2, '8380.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1030, 1004, 1, 3, '2016-02-13 02:10:37', '1', '--'),
(1316, 'def.png', 'Epson L210 Printer Cis 3-1', 'Epson L210 Printer CIS 3-1', 223, 'ninp august 2014-W', 'ninp august 2014-W', 2, '8380.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1046, 5, 1, 3, '2016-02-13 02:12:02', '1', '--'),
(1317, 'def.png', 'Nikon Dslr 5200', 'Nikon DSLR 5200', 223, 'ninp august 2014-B', 'ninp august 2014-B', 2, '39650.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:13:22', '1', '--'),
(1318, 'def.png', 'Nikon Dslr 5200', 'Nikon DSLR 5200', 223, 'ninp august 2014-8', 'ninp august 2014-8', 2, '39650.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:14:21', '1', '--'),
(1319, 'def.png', 'Logitech Wireless Presenter', 'Logitech Wireless Presenter', 223, 'ninp august 2014-J', 'ninp august 2014-J', 2, '2780.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:15:18', '1', '--'),
(1320, 'def.png', 'Logitech Wireless Presenter', 'Logitech Wireless Presenter', 223, 'ninp august 2014-F', 'ninp august 2014-F', 2, '2780.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:16:12', '1', '--'),
(1321, 'def.png', 'Hp Lj Pro Cd5225dn Color Printer', 'HP LJ PRO CD5225DN Color Printer', 223, 'ninp august 2014-P', 'ninp august 2014-P', 2, '116600.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:17:25', '1', '--'),
(1322, 'def.png', 'Sony Digital Voice Recorder', 'Sony Digital Voice RECORDER', 223, 'ninp august 2014-Z', 'ninp august 2014-Z', 2, '7990.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:18:44', '1', '--'),
(1323, 'def.png', 'Sony Digital Voice Recorder', 'Sony Digital Voice RECORDER', 223, 'ninp august 2014-V', 'ninp august 2014-V', 2, '7990.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:21:25', '1', '--'),
(1324, 'def.png', 'Sony Digital Voice Recorder', 'Sony Digital Voice RECORDER', 223, 'ninp august 2014-U', 'ninp august 2014-U', 2, '7990.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:30:00', '1', '--'),
(1325, 'def.png', 'Adobe Creative Cloud For Teams', 'Adobe Creative Cloud for Teams', 223, 'ninp august 2014-T', 'ninp august 2014-T', 2, '44146.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-13 02:31:03', '1', '--'),
(1326, 'def.png', 'Adobe Creative Cloud For Teams', 'Adobe Creative Cloud for Teams', 223, 'ninp august 2014-98', 'ninp august 2014-98', 2, '44146.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-13 02:32:21', '1', '--'),
(1327, 'def.png', 'Adobe Creative Cloud For Teams', 'Adobe Creative Cloud for Teams', 223, 'ninp august 2014-00', 'ninp august 2014-00', 2, '44146.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-13 02:38:04', '1', '--'),
(1328, 'def.png', 'Network Switch 24 Port', 'Network Switch 24 port', 223, 'ninp august 2014-XOX', 'ninp august 2014-XOX', 2, '14734.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 1, 1, 3, '2016-02-13 02:39:49', '1', '--'),
(1329, 'def.png', 'Network Switch 24 Port', 'Network Switch 24 port', 223, 'ninp august 2014-NO', 'ninp august 2014-NO', 2, '14734.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-13 02:42:52', '1', '--'),
(1330, 'def.png', 'Sd Card 4gb', 'SD Card 4GB', 223, 'NINP-SD CARD-O1-02,DEC. 2011', 'NINP-SD CARD-O1-02,DEC. 2011', 2, '350.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1000, 999, 1, 3, '2016-02-13 02:46:05', '1', '--'),
(1331, 'def.png', 'Sd Card 4gb', 'SD Card 4GB', 223, 'NINP-SD CARD-O2-02,DEC. 2011', 'NINP-SD CARD-O2-02,DEC. 2011', 2, '350.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1012, 7, 1, 3, '2016-02-13 02:47:32', '1', '--'),
(1332, 'def.png', 'Usb, 8gb', 'USB, 8GB', 223, 'NINP-USB-O1-02,DEC. 2011', 'NINP-USB-O1-02,DEC. 2011', 2, '1150.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1011, 8, 1, 3, '2016-02-13 02:49:40', '1', '--'),
(1333, 'def.png', 'Usb, 8gb', 'USB, 8GB', 223, 'NINP-USB-O2-02,DEC. 2011', 'NINP-USB-O2-02,DEC. 2011', 2, '1150.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 1021, 1002, 1, 3, '2016-02-13 02:52:02', '1', '--'),
(1334, 'def.png', 'Filing Cabinet ,hermaco, Green', 'Filing Cabinet ,Hermaco, green', 223, 'NRO2-FC-016-00-p', 'NRO2-FC-016-00-p', 2, '350.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 10, 1, 3, '2016-02-13 02:57:42', '1', '--'),
(1335, 'def.png', 'Steel Cabinet With Vault', 'Steel cabinet with Vault', 221, 'NEDA-01-01,03-77', 'NEDA-01-01,03-77', 2, '4000.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-02-13 03:00:36', '1', '--'),
(1336, 'def.png', 'Mark Pedrollo Water Motor Pumps Sn', 'Mark Pedrollo Water Motor Pumps sn', 221, 'NRO2-001-00', 'NRO2-001-00', 2, '0.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 999, 1, 3, '2016-02-13 03:02:08', '1', '--'),
(1337, 'def.png', 'Water Tank With Structure', 'Water Tank with structure', 221, 'NRO2-002-00', 'NRO2-002-00', 2, '0.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 12, 1, 3, '2016-02-13 03:03:56', '1', '--'),
(1338, 'def.png', 'Olympia Model Tipo 24inches Inom 334-1 Sn-8115972', 'Olympia Model TIPO 24inches INOM 334-1 sn-8115972', 223, 'UNDP-001-76-none', 'UNDP-001-76-none', 2, '15000.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 10, 11, 1, 3, '2016-02-13 03:09:27', '1', '--'),
(1339, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'NRO2 01-03, MAY 2014-l', 'NRO2 01-03, MAY 2014-l', 2, '0.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 14, 1, 3, '2016-02-13 03:11:58', '1', '--'),
(1340, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'NRO2 02-03, MAY 2014', 'NRO2 02-03, MAY 2014', 2, '0.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 14, 1, 3, '2016-02-13 03:13:02', '1', '--'),
(1341, 'def.png', '4 Hp Floor Mounted With Inverter Daikin', '4 HP Floor Mounted with Inverter Daikin', 221, 'NRO2 03-03, MAY 2014', 'NRO2 03-03, MAY 2014', 2, '0.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 14, 1, 3, '2016-02-13 03:13:58', '1', '--'),
(1342, 'def.png', 'Samsung Smart Tv 55inches', 'Samsung Smart TV 55inches', 221, 'NINP,JUNE 2014-vv', 'NINP,JUNE 2014-vv', 2, '0.00', 1, 1, '2016-02-12', '0000-00-00', '0000-00-00', '0000-00-00', '', 999, 13, 1, 3, '2016-02-13 03:17:11', '1', '--');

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
  PRIMARY KEY (`id`),
  KEY `particulars` (`particulars`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_items_particulars`
--

INSERT INTO `tbl_items_particulars` (`id`, `particulars`) VALUES
(224, 'Books'),
(222, 'Furniture and Fixtures'),
(223, 'IT Equipments and Parts'),
(221, 'Office Equipments'),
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
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=1014 ;

--
-- Dumping data for table `tbl_items_place`
--

INSERT INTO `tbl_items_place` (`id`, `place`) VALUES
(1, 'FAD'),
(5, 'PMED'),
(6, 'PFPD'),
(7, 'PDI'),
(8, 'ORD'),
(9, 'Library'),
(10, 'COOP'),
(11, 'Cashier'),
(12, 'Stock Room'),
(13, 'Calaba'),
(14, 'Technical'),
(999, 'None'),
(1000, 'Accounting'),
(1001, 'Ante Room'),
(1002, 'Supply'),
(1003, 'GIS'),
(1004, 'DRD'),
(1005, 'Pamegafanan Hall'),
(1006, 'Garage'),
(1007, 'COA'),
(1008, 'PDAC'),
(1009, 'First Floor'),
(1010, 'Second Floor'),
(1011, 'DILG'),
(1012, 'Guest House'),
(1013, 'Installed');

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
(4, 'Disposed');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items_unit`
--

CREATE TABLE IF NOT EXISTS `tbl_items_unit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit` varchar(25) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `tbl_items_unit`
--

INSERT INTO `tbl_items_unit` (`id`, `unit`) VALUES
(1, 'pcs'),
(2, 'unit'),
(3, 'Set'),
(4, 'rolls'),
(5, 'boxes');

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
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `tbl_items_view`
--

INSERT INTO `tbl_items_view` (`id`, `number_of_items`, `particulars_id`) VALUES
(2, 50, 222),
(3, 50, 223),
(4, 10, 224),
(5, 3, 240),
(6, 3, 241),
(7, 3, 250),
(8, 30, 221);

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
(1, 1, 0, 'silentguy'),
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
