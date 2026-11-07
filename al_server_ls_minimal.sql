SET FOREIGN_KEY_CHECKS=0;

DROP TABLE IF EXISTS `account_data`;
CREATE TABLE `account_data` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `password` varchar(65) NOT NULL,
  `activated` tinyint(1) NOT NULL DEFAULT 1,
  `access_level` tinyint(3) NOT NULL DEFAULT 0,
  `membership` tinyint(1) NOT NULL DEFAULT 0,
  `last_server` tinyint(2) DEFAULT NULL,
  `last_ip` varchar(50) DEFAULT NULL,
  `last_mac` varchar(50) DEFAULT NULL,
  `ip_force` varchar(50) DEFAULT NULL,
  `expiry_time` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `gameservers`;
CREATE TABLE `gameservers` (
  `id` tinyint(3) NOT NULL,
  `mask` varchar(255) NOT NULL DEFAULT '*',
  `password` varchar(50) NOT NULL DEFAULT '123456',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `gameservers` VALUES (1, '*'127.0.0.1'127.0.0.1', '123456');

DROP TABLE IF EXISTS `account_time`;
CREATE TABLE `account_time` (
  `account_name` varchar(50) NOT NULL,
  `activated` tinyint(1) NOT NULL DEFAULT 1,
  `access_level` tinyint(3) NOT NULL DEFAULT 0,
  `membership` tinyint(1) NOT NULL DEFAULT 0,
  `last_server` tinyint(2) DEFAULT NULL,
  `last_ip` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`account_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `account_rewards`;
CREATE TABLE `account_rewards` (
  `accountId` int(11) NOT NULL,
  `rewardId` int(11) NOT NULL,
  PRIMARY KEY (`accountId`,`rewardId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `banned_ip`;
CREATE TABLE `banned_ip` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mask` varchar(96) NOT NULL DEFAULT '',
  `time_end` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `banned_mac`;
CREATE TABLE `banned_mac` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `address` varchar(20) NOT NULL DEFAULT '',
  `time_end` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `account_bans`;
CREATE TABLE `account_bans` (
  `account_id` int(11) NOT NULL,
  `time_end` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS `ip_bans`;
CREATE TABLE `ip_bans` (
  `mask` varchar(96) NOT NULL DEFAULT '',
  `time_end` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`mask`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

SET FOREIGN_KEY_CHECKS=1;
