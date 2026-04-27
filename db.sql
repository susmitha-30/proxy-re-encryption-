/*
SQLyog Community Edition- MySQL GUI v7.15 
MySQL - 5.5.29 : Database - reencryption
*********************************************************************
*/


/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/`reencryption` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `reencryption`;

/*Table structure for table `cloud` */

DROP TABLE IF EXISTS `cloud`;

CREATE TABLE `cloud` (
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `cost` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `cloud` */

insert  into `cloud`(`username`,`password`,`cost`) values ('cloud','cloud','low');

/* Alter existing tables if needed */
ALTER TABLE `cloud` ADD COLUMN `cost` varchar(100) DEFAULT NULL;
ALTER TABLE `file` ADD COLUMN `blockchain` varchar(100) DEFAULT NULL;
ALTER TABLE `file` ADD COLUMN `cloud` varchar(100) DEFAULT NULL;
ALTER TABLE `enc` ADD COLUMN `cloud` varchar(100) DEFAULT NULL;
ALTER TABLE `request` ADD COLUMN `key3` varchar(100) DEFAULT 'no';

/*Table structure for table `cmaliciuos` */

DROP TABLE IF EXISTS `cmaliciuos`;

CREATE TABLE `cmaliciuos` (
  `filename` varchar(100) DEFAULT NULL,
  `cloud` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `cmaliciuos` */

/*Table structure for table `enc` */

DROP TABLE IF EXISTS `enc`;

CREATE TABLE `enc` (
  `filename` varchar(100) DEFAULT NULL,
  `owner` varchar(100) DEFAULT NULL,
  `f1` text,
  `skey` varchar(100) DEFAULT NULL,
  `f2` text,
  `skey1` varchar(100) DEFAULT NULL,
  `data` text,
  `cloud` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `enc` */

/*Table structure for table `file` */

DROP TABLE IF EXISTS `file`;

CREATE TABLE `file` (
  `id` int(100) NOT NULL AUTO_INCREMENT,
  `file` text,
  `filename` varchar(50) DEFAULT NULL,
  `CDate` varchar(20) DEFAULT NULL,
  `data` text,
  `owner` varchar(40) DEFAULT NULL,
  `pk` varchar(40) DEFAULT NULL,
  `mk` varchar(40) DEFAULT NULL,
  `privatekey` varchar(10) DEFAULT NULL,
  `blockchain` varchar(100) DEFAULT NULL,
  `cloud` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `file` */

insert  into `file`(`id`,`file`,`filename`,`CDate`,`data`,`owner`,`pk`,`mk`,`privatekey`,`blockchain`,`cloud`) values (4,'hi show are you','shiva.txt','2022-12-15','hi show are you\n','shiva','no','no',NULL,NULL,NULL);

/*Table structure for table `judge` */

DROP TABLE IF EXISTS `judge`;

CREATE TABLE `judge` (
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `judge` */

insert  into `judge`(`username`,`password`) values ('judge','judge');

/*Table structure for table `owner` */

DROP TABLE IF EXISTS `owner`;

CREATE TABLE `owner` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password` varchar(1000) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`,`username`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `owner` */

insert  into `owner`(`id`,`username`,`password`,`dob`,`email`,`city`,`contact`) values (1,'shiva','shiva','0000-00-00','shiva.1000projects@gmail.com','sjo','8465');

/*Table structure for table `request` */

DROP TABLE IF EXISTS `request`;

CREATE TABLE `request` (
  `filename` varchar(40) NOT NULL,
  `data` text,
  `owner` varchar(40) DEFAULT NULL,
  `status` varchar(40) DEFAULT NULL,
  `email` varchar(40) DEFAULT NULL,
  `key1` varchar(40) DEFAULT 'no',
  `key2` varchar(40) DEFAULT 'no',
  `key3` varchar(100) DEFAULT 'no',
  PRIMARY KEY (`filename`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `request` */

insert  into `request`(`filename`,`data`,`owner`,`status`,`email`,`key1`,`key2`) values ('shiva.txt','hi show are you','shiva','No','shivakrish191@gmail.com','no','no');

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password` varchar(1000) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`,`username`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `user` */

insert  into `user`(`id`,`username`,`password`,`dob`,`email`,`city`,`contact`) values (1,'shiva','shiva','2019-01-10','shivakrish191@gmail.com','n','945449494');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
