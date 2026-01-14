#SXD20|20011|50617|50512|2015.01.07 08:30:04|db_ppeis|0|9|43|
#TA tbl_accounts`3`16384|tbl_employee`2`16384|tbl_items`1`16384|tbl_items_particulars`7`16384|tbl_items_place`6`16384|tbl_items_status`2`16384|tbl_items_unit`13`16384|tbl_items_view`8`16384|tbl_system`1`16384
#EOH

#	TC`tbl_accounts`latin1_swedish_ci	;
CREATE TABLE `tbl_accounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(20) NOT NULL,
  `password` varchar(25) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `position` varchar(50) NOT NULL,
  `designation` varchar(50) NOT NULL,
  `status` enum('1','0','','') NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1	;
#	TD`tbl_accounts`latin1_swedish_ci	;
INSERT INTO `tbl_accounts` VALUES 
(1,'admin','YWRtaW4=','Robert Bumanglag','OJT','FAD - NEDA','1'),
(6,'jinky','amlua3k=','Jinky Donayre','Regional Director','ACCOUNTING  - NEDA','0')	;
#	TC`tbl_employee`latin1_swedish_ci	;
CREATE TABLE `tbl_employee` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `employee` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1	;
#	TD`tbl_employee`latin1_swedish_ci	;
INSERT INTO `tbl_employee` VALUES 
(1,'Robert B. Bumanglag'),
(2,'Kenedy Cariño')	;
#	TC`tbl_items`latin1_swedish_ci	;
CREATE TABLE `tbl_items` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(250) DEFAULT 'def.png',
  `description` varchar(200) NOT NULL,
  `particulars_id` int(11) NOT NULL DEFAULT '0',
  `property_num` varchar(100) NOT NULL,
  `unit_id` int(11) NOT NULL DEFAULT '0',
  `unit_val` int(11) NOT NULL,
  `status_id` int(11) DEFAULT '0',
  `year` varchar(4) NOT NULL,
  `date_acquired` date NOT NULL,
  `rem_gen` varchar(255) NOT NULL,
  `rem_issued_to_id` int(11) NOT NULL DEFAULT '0',
  `place_id` int(11) NOT NULL DEFAULT '0',
  `account_id` int(11) NOT NULL DEFAULT '0',
  `date_added` date NOT NULL,
  PRIMARY KEY (`id`),
  KEY `unit_id` (`unit_id`),
  KEY `place_id` (`place_id`),
  KEY `status_id` (`status_id`),
  KEY `particulars_id` (`particulars_id`),
  KEY `rem_issued_to_id` (`rem_issued_to_id`),
  KEY `account_id` (`account_id`),
  CONSTRAINT `tbl_items_account_id` FOREIGN KEY (`account_id`) REFERENCES `tbl_accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tbl_items_particulars_id` FOREIGN KEY (`particulars_id`) REFERENCES `tbl_items_particulars` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `tbl_items_place_id` FOREIGN KEY (`place_id`) REFERENCES `tbl_items_place` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tbl_items_rem_issued_to_id` FOREIGN KEY (`rem_issued_to_id`) REFERENCES `tbl_employee` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tbl_items_status_id` FOREIGN KEY (`status_id`) REFERENCES `tbl_items_status` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tbl_items_unit_id` FOREIGN KEY (`unit_id`) REFERENCES `tbl_items_unit` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1	;
#	TD`tbl_items`latin1_swedish_ci	;
INSERT INTO `tbl_items` VALUES	;
#	TC`tbl_items_particulars`latin1_swedish_ci	;
CREATE TABLE `tbl_items_particulars` (
  `id` int(11) NOT NULL,
  `particulars` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1	;
#	TD`tbl_items_particulars`latin1_swedish_ci	;
INSERT INTO `tbl_items_particulars` VALUES 
(211,'Office Equipments'),
(222,'Furniture and Fixtures'),
(223,'IT Equipments and Parts'),
(224,'Books'),
(240,'Office Heavy Equipment'),
(241,'Office Vehicle Equipment'),
(250,'Other Office Equipment')	;
#	TC`tbl_items_place`latin1_swedish_ci	;
CREATE TABLE `tbl_items_place` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `place` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1	;
#	TD`tbl_items_place`latin1_swedish_ci	;
INSERT INTO `tbl_items_place` VALUES 
(1,'FAD'),
(4,'PAMEGAFANAN HALL'),
(5,'PMED'),
(6,'PFPD'),
(7,'PDI'),
(8,'ORD')	;
#	TC`tbl_items_status`latin1_swedish_ci	;
CREATE TABLE `tbl_items_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `status` varchar(25) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1	;
#	TD`tbl_items_status`latin1_swedish_ci	;
INSERT INTO `tbl_items_status` VALUES 
(1,'Serviceable'),
(3,'Unserviceable')	;
#	TC`tbl_items_unit`latin1_swedish_ci	;
CREATE TABLE `tbl_items_unit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit` varchar(25) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1	;
#	TD`tbl_items_unit`latin1_swedish_ci	;
INSERT INTO `tbl_items_unit` VALUES 
(1,'pcs'),
(2,'unit'),
(3,'pack'),
(4,'roll'),
(5,'box'),
(6,'bottle'),
(7,'ream'),
(8,'cartridge'),
(9,'ml'),
(10,'kilos'),
(11,'grams'),
(12,'liters'),
(13,'galloon')	;
#	TC`tbl_items_view`latin1_swedish_ci	;
CREATE TABLE `tbl_items_view` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `number_of_items` int(11) DEFAULT '1',
  `particulars_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `particulars_id` (`particulars_id`),
  KEY `particulars_id_2` (`particulars_id`),
  CONSTRAINT `tbl_items_particulars_view` FOREIGN KEY (`particulars_id`) REFERENCES `tbl_items_particulars` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1	;
#	TD`tbl_items_view`latin1_swedish_ci	;
INSERT INTO `tbl_items_view` VALUES 
(1,3,211),
(2,3,222),
(3,3,223),
(4,2,224),
(5,3,240),
(6,3,241),
(7,3,250)	;
#	TC`tbl_system`latin1_swedish_ci	;
CREATE TABLE `tbl_system` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(250) NOT NULL,
  `version` double NOT NULL,
  `copyright` varchar(25) NOT NULL,
  `theme` enum('darkcodes','silentguy','','') NOT NULL,
  `date_edited` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1	;
#	TD`tbl_system`latin1_swedish_ci	;
INSERT INTO `tbl_system` VALUES 
(1,'PPEIS',1.1,'2014','darkcodes','2015-01-05')	;
