-- MariaDB dump 10.19  Distrib 10.11.7-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: al_server_gs
-- ------------------------------------------------------
-- Server version	10.11.7-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `al_server_gs`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `al_server_gs` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `al_server_gs`;

--
-- Table structure for table `abyss_rank`
--

DROP TABLE IF EXISTS `abyss_rank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `abyss_rank` (
  `player_id` int(11) NOT NULL,
  `daily_ap` int(11) NOT NULL,
  `weekly_ap` int(11) NOT NULL,
  `ap` int(11) NOT NULL,
  `rank` tinyint(4) NOT NULL DEFAULT 1,
  `top_ranking` int(4) NOT NULL DEFAULT 0,
  `max_rank` tinyint(4) NOT NULL DEFAULT 1,
  `rank_pos` smallint(6) NOT NULL DEFAULT 0,
  `old_rank_pos` smallint(6) NOT NULL DEFAULT 0,
  `daily_kill` int(11) NOT NULL,
  `weekly_kill` int(11) NOT NULL,
  `all_kill` int(11) NOT NULL DEFAULT 0,
  `last_kill` int(11) NOT NULL,
  `last_ap` int(11) NOT NULL,
  `last_update` decimal(20,0) NOT NULL,
  `rank_ap` int(11) NOT NULL DEFAULT 0,
  `daily_gp` int(11) NOT NULL DEFAULT 0,
  `weekly_gp` int(11) NOT NULL DEFAULT 0,
  `gp` int(11) NOT NULL DEFAULT 0,
  `last_gp` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`),
  KEY `rank` (`rank`),
  KEY `rank_pos` (`rank_pos`),
  KEY `gp` (`gp`),
  CONSTRAINT `abyss_rank_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `abyss_rank`
--

LOCK TABLES `abyss_rank` WRITE;
/*!40000 ALTER TABLE `abyss_rank` DISABLE KEYS */;
INSERT INTO `abyss_rank` VALUES
(119038,0,0,0,1,0,1,2,2,0,0,0,0,0,1795125600019,0,0,0,0,0),
(119480,0,0,0,1,0,1,1,1,0,0,0,0,0,1795358453477,0,0,0,0,0);
/*!40000 ALTER TABLE `abyss_rank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_passports`
--

DROP TABLE IF EXISTS `account_passports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `account_passports` (
  `account_id` int(11) NOT NULL,
  `passport_id` int(11) NOT NULL,
  `rewarded` int(11) NOT NULL,
  `arrive_date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`account_id`,`passport_id`,`arrive_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_passports`
--

LOCK TABLES `account_passports` WRITE;
/*!40000 ALTER TABLE `account_passports` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_passports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_stamps`
--

DROP TABLE IF EXISTS `account_stamps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `account_stamps` (
  `account_id` int(11) NOT NULL,
  `stamps` tinyint(4) NOT NULL DEFAULT 0,
  `last_stamp` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_stamps`
--

LOCK TABLES `account_stamps` WRITE;
/*!40000 ALTER TABLE `account_stamps` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_stamps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_transform`
--

DROP TABLE IF EXISTS `account_transform`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `account_transform` (
  `account_id` int(11) NOT NULL,
  `card_id` int(11) NOT NULL,
  `count` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_transform`
--

LOCK TABLES `account_transform` WRITE;
/*!40000 ALTER TABLE `account_transform` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_transform` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `advent`
--

DROP TABLE IF EXISTS `advent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `advent` (
  `account_id` int(11) NOT NULL,
  `last_day_received` date NOT NULL,
  PRIMARY KEY (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `advent`
--

LOCK TABLES `advent` WRITE;
/*!40000 ALTER TABLE `advent` DISABLE KEYS */;
/*!40000 ALTER TABLE `advent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `announcements` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `announce` text NOT NULL,
  `faction` enum('ALL','ASMODIANS','ELYOS') NOT NULL DEFAULT 'ALL',
  `type` enum('SHOUT','ORANGE','YELLOW','WHITE','SYSTEM') NOT NULL DEFAULT 'SYSTEM',
  `delay` int(11) NOT NULL DEFAULT 1800,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcements`
--

LOCK TABLES `announcements` WRITE;
/*!40000 ALTER TABLE `announcements` DISABLE KEYS */;
/*!40000 ALTER TABLE `announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `atreian_passports`
--

DROP TABLE IF EXISTS `atreian_passports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `atreian_passports` (
  `account_id` int(11) NOT NULL,
  `passport_id` int(11) NOT NULL,
  `stamps` int(11) NOT NULL DEFAULT 0,
  `last_stamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `rewarded` tinyint(1) NOT NULL DEFAULT 0,
  `available` int(1) DEFAULT NULL,
  UNIQUE KEY `account_passport` (`account_id`,`passport_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atreian_passports`
--

LOCK TABLES `atreian_passports` WRITE;
/*!40000 ALTER TABLE `atreian_passports` DISABLE KEYS */;
INSERT INTO `atreian_passports` VALUES
(2,11,0,'2026-11-16 17:21:10',0,NULL);
/*!40000 ALTER TABLE `atreian_passports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banned_hdd`
--

DROP TABLE IF EXISTS `banned_hdd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `banned_hdd` (
  `uniId` int(10) NOT NULL AUTO_INCREMENT,
  `hdd_serial` varchar(50) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `details` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`uniId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banned_hdd`
--

LOCK TABLES `banned_hdd` WRITE;
/*!40000 ALTER TABLE `banned_hdd` DISABLE KEYS */;
/*!40000 ALTER TABLE `banned_hdd` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `base_location`
--

DROP TABLE IF EXISTS `base_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `base_location` (
  `id` int(11) NOT NULL,
  `race` enum('ELYOS','ASMODIANS','NPC') NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `base_location`
--

LOCK TABLES `base_location` WRITE;
/*!40000 ALTER TABLE `base_location` DISABLE KEYS */;
/*!40000 ALTER TABLE `base_location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blocks`
--

DROP TABLE IF EXISTS `blocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `blocks` (
  `player` int(11) NOT NULL,
  `blocked_player` int(11) NOT NULL,
  `reason` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`player`,`blocked_player`),
  KEY `blocked_player` (`blocked_player`),
  CONSTRAINT `blocks_ibfk_1` FOREIGN KEY (`player`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `blocks_ibfk_2` FOREIGN KEY (`blocked_player`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blocks`
--

LOCK TABLES `blocks` WRITE;
/*!40000 ALTER TABLE `blocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `blocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bonus_packs`
--

DROP TABLE IF EXISTS `bonus_packs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bonus_packs` (
  `account_id` int(11) NOT NULL,
  `receiving_player` int(11) NOT NULL,
  PRIMARY KEY (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bonus_packs`
--

LOCK TABLES `bonus_packs` WRITE;
/*!40000 ALTER TABLE `bonus_packs` DISABLE KEYS */;
/*!40000 ALTER TABLE `bonus_packs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookmark`
--

DROP TABLE IF EXISTS `bookmark`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bookmark` (
  `player_id` int(11) NOT NULL,
  `name` varchar(27) NOT NULL,
  `world_id` int(11) NOT NULL,
  `x` float NOT NULL,
  `y` float NOT NULL,
  `z` float NOT NULL,
  PRIMARY KEY (`player_id`,`name`),
  CONSTRAINT `bookmark_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookmark`
--

LOCK TABLES `bookmark` WRITE;
/*!40000 ALTER TABLE `bookmark` DISABLE KEYS */;
/*!40000 ALTER TABLE `bookmark` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `broker`
--

DROP TABLE IF EXISTS `broker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `broker` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `item_pointer` int(11) NOT NULL DEFAULT 0,
  `item_id` int(11) NOT NULL,
  `item_count` bigint(20) NOT NULL,
  `item_creator` varchar(50) DEFAULT NULL,
  `price` bigint(20) NOT NULL DEFAULT 0,
  `broker_race` enum('ELYOS','ASMODIAN') NOT NULL,
  `expire_time` timestamp NOT NULL DEFAULT '2010-01-01 02:00:00',
  `settle_time` timestamp NOT NULL DEFAULT '2010-01-01 02:00:00',
  `seller_id` int(11) NOT NULL,
  `is_sold` tinyint(1) NOT NULL,
  `is_settled` tinyint(1) NOT NULL,
  `splitting_available` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `seller_id` (`seller_id`),
  CONSTRAINT `broker_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `broker`
--

LOCK TABLES `broker` WRITE;
/*!40000 ALTER TABLE `broker` DISABLE KEYS */;
/*!40000 ALTER TABLE `broker` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `challenge_tasks`
--

DROP TABLE IF EXISTS `challenge_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `challenge_tasks` (
  `task_id` int(11) NOT NULL,
  `quest_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `owner_type` enum('LEGION','TOWN') NOT NULL,
  `complete_count` int(10) unsigned NOT NULL DEFAULT 0,
  `complete_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`task_id`,`quest_id`,`owner_id`,`owner_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `challenge_tasks`
--

LOCK TABLES `challenge_tasks` WRITE;
/*!40000 ALTER TABLE `challenge_tasks` DISABLE KEYS */;
/*!40000 ALTER TABLE `challenge_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commands_access`
--

DROP TABLE IF EXISTS `commands_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `commands_access` (
  `player_id` int(11) NOT NULL,
  `command` varchar(40) NOT NULL,
  PRIMARY KEY (`player_id`,`command`),
  CONSTRAINT `commands_access_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commands_access`
--

LOCK TABLES `commands_access` WRITE;
/*!40000 ALTER TABLE `commands_access` DISABLE KEYS */;
/*!40000 ALTER TABLE `commands_access` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `craft_cooldowns`
--

DROP TABLE IF EXISTS `craft_cooldowns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `craft_cooldowns` (
  `player_id` int(11) NOT NULL,
  `delay_id` int(10) unsigned NOT NULL,
  `reuse_time` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`player_id`,`delay_id`),
  CONSTRAINT `craft_cooldowns_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `craft_cooldowns`
--

LOCK TABLES `craft_cooldowns` WRITE;
/*!40000 ALTER TABLE `craft_cooldowns` DISABLE KEYS */;
/*!40000 ALTER TABLE `craft_cooldowns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_instance`
--

DROP TABLE IF EXISTS `custom_instance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `custom_instance` (
  `player_id` int(11) NOT NULL,
  `rank` int(11) NOT NULL,
  `last_entry` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `max_rank` int(11) NOT NULL,
  `dps` int(11) NOT NULL,
  PRIMARY KEY (`player_id`),
  KEY `rank` (`rank`),
  KEY `last_entry` (`last_entry`),
  CONSTRAINT `custom_instance_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_instance`
--

LOCK TABLES `custom_instance` WRITE;
/*!40000 ALTER TABLE `custom_instance` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_instance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_instance_records`
--

DROP TABLE IF EXISTS `custom_instance_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `custom_instance_records` (
  `player_id` int(11) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `skill_id` int(11) NOT NULL,
  `player_class_id` int(11) NOT NULL,
  `player_hp_percentage` float NOT NULL,
  `player_mp_percentage` float NOT NULL,
  `player_is_rooted` tinyint(1) NOT NULL,
  `player_is_silenced` tinyint(1) NOT NULL,
  `player_is_bound` tinyint(1) NOT NULL,
  `player_is_stunned` tinyint(1) NOT NULL,
  `player_is_aetherhold` tinyint(1) NOT NULL,
  `player_buff_count` int(11) NOT NULL,
  `player_debuff_count` int(11) NOT NULL,
  `player_is_shielded` tinyint(1) NOT NULL,
  `target_hp_percentage` float DEFAULT NULL,
  `target_mp_percentage` float DEFAULT NULL,
  `target_focuses_player` tinyint(1) DEFAULT NULL,
  `distance` float DEFAULT NULL,
  `target_is_rooted` tinyint(1) DEFAULT NULL,
  `target_is_silenced` tinyint(1) DEFAULT NULL,
  `target_is_bound` tinyint(1) DEFAULT NULL,
  `target_is_stunned` tinyint(1) DEFAULT NULL,
  `target_is_aetherhold` tinyint(1) DEFAULT NULL,
  `target_buff_count` int(11) DEFAULT NULL,
  `target_debuff_count` int(11) DEFAULT NULL,
  `target_is_shielded` tinyint(1) DEFAULT NULL,
  KEY `custom_instance_records_ibfk_1` (`player_id`),
  CONSTRAINT `custom_instance_records_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_instance_records`
--

LOCK TABLES `custom_instance_records` WRITE;
/*!40000 ALTER TABLE `custom_instance_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_instance_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `event` (
  `event_name` varchar(255) NOT NULL,
  `buff_index` int(11) NOT NULL,
  `buff_active_pool_ids` varchar(255) DEFAULT NULL,
  `buff_allowed_days` varchar(255) DEFAULT NULL,
  `last_change` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`event_name`,`buff_index`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_items`
--

DROP TABLE IF EXISTS `event_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `event_items` (
  `player_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `counts` int(10) unsigned NOT NULL,
  PRIMARY KEY (`player_id`,`item_id`) USING BTREE,
  CONSTRAINT `event_items_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_items`
--

LOCK TABLES `event_items` WRITE;
/*!40000 ALTER TABLE `event_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `event_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `f2paccount`
--

DROP TABLE IF EXISTS `f2paccount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `f2paccount` (
  `account_id` int(11) NOT NULL,
  `time` int(11) NOT NULL,
  PRIMARY KEY (`account_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `f2paccount`
--

LOCK TABLES `f2paccount` WRITE;
/*!40000 ALTER TABLE `f2paccount` DISABLE KEYS */;
/*!40000 ALTER TABLE `f2paccount` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faction_packs`
--

DROP TABLE IF EXISTS `faction_packs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faction_packs` (
  `account_id` int(11) NOT NULL,
  `receiving_player` int(11) NOT NULL,
  PRIMARY KEY (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faction_packs`
--

LOCK TABLES `faction_packs` WRITE;
/*!40000 ALTER TABLE `faction_packs` DISABLE KEYS */;
/*!40000 ALTER TABLE `faction_packs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friends`
--

DROP TABLE IF EXISTS `friends`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `friends` (
  `player` int(11) NOT NULL,
  `friend` int(11) NOT NULL,
  `memo` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`player`,`friend`),
  KEY `friend` (`friend`),
  CONSTRAINT `friends_ibfk_1` FOREIGN KEY (`player`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `friends_ibfk_2` FOREIGN KEY (`friend`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friends`
--

LOCK TABLES `friends` WRITE;
/*!40000 ALTER TABLE `friends` DISABLE KEYS */;
/*!40000 ALTER TABLE `friends` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guides`
--

DROP TABLE IF EXISTS `guides`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guides` (
  `guide_id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `title` varchar(80) NOT NULL,
  PRIMARY KEY (`guide_id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `guides_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guides`
--

LOCK TABLES `guides` WRITE;
/*!40000 ALTER TABLE `guides` DISABLE KEYS */;
/*!40000 ALTER TABLE `guides` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guild_quests`
--

DROP TABLE IF EXISTS `guild_quests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guild_quests` (
  `player_id` int(11) NOT NULL,
  `guild_id` int(2) NOT NULL DEFAULT 0,
  `recently_taken_quest` int(6) NOT NULL DEFAULT 0,
  `completion_timestamp` timestamp NULL DEFAULT NULL,
  `currently_started_quest` int(6) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`) USING BTREE,
  CONSTRAINT `guild_quests_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_quests`
--

LOCK TABLES `guild_quests` WRITE;
/*!40000 ALTER TABLE `guild_quests` DISABLE KEYS */;
/*!40000 ALTER TABLE `guild_quests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `headhunting`
--

DROP TABLE IF EXISTS `headhunting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `headhunting` (
  `hunter_id` int(11) NOT NULL,
  `accumulated_kills` int(11) NOT NULL,
  `last_update` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`hunter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `headhunting`
--

LOCK TABLES `headhunting` WRITE;
/*!40000 ALTER TABLE `headhunting` DISABLE KEYS */;
/*!40000 ALTER TABLE `headhunting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `house_bids`
--

DROP TABLE IF EXISTS `house_bids`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `house_bids` (
  `player_id` int(11) NOT NULL,
  `house_id` int(11) NOT NULL,
  `bid` bigint(20) NOT NULL,
  `bid_time` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`player_id`,`house_id`,`bid`),
  KEY `house_id_ibfk_1` (`house_id`),
  CONSTRAINT `house_id_ibfk_1` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `house_bids`
--

LOCK TABLES `house_bids` WRITE;
/*!40000 ALTER TABLE `house_bids` DISABLE KEYS */;
INSERT INTO `house_bids` VALUES
(0,35347,12000000,'2026-11-22 10:05:00'),
(0,63094,112000000,'2026-11-22 10:05:00'),
(0,94004,12000000,'2026-11-22 10:05:00'),
(0,94040,12000000,'2026-11-22 10:05:00'),
(0,94044,12000000,'2026-11-22 10:05:00'),
(0,94148,12000000,'2026-11-22 10:05:00'),
(0,94168,12000000,'2026-11-22 10:05:00'),
(0,94200,12000000,'2026-11-22 10:05:00'),
(0,94252,12000000,'2026-11-22 10:05:00'),
(0,94280,12000000,'2026-11-22 10:05:00'),
(0,94300,12000000,'2026-11-22 10:05:00'),
(0,94320,12000000,'2026-11-22 10:05:00'),
(0,94456,12000000,'2026-11-22 10:05:00'),
(0,94476,12000000,'2026-11-22 10:05:00'),
(0,94556,12000000,'2026-11-22 10:05:00'),
(0,94564,12000000,'2026-11-22 10:05:00'),
(0,94628,12000000,'2026-11-22 10:05:00'),
(0,94656,12000000,'2026-11-22 10:05:00'),
(0,94736,12000000,'2026-11-22 10:05:00'),
(0,94764,12000000,'2026-11-22 10:05:00'),
(0,94864,12000000,'2026-11-22 10:05:00'),
(0,94952,335000000,'2026-11-22 10:05:00'),
(0,95208,335000000,'2026-11-22 10:05:00'),
(0,95212,335000000,'2026-11-22 10:05:00'),
(0,95312,335000000,'2026-11-22 10:05:00'),
(0,95380,335000000,'2026-11-22 10:05:00'),
(0,95444,1000000000,'2026-11-22 10:05:00'),
(0,95448,112000000,'2026-11-22 10:05:00'),
(0,95608,112000000,'2026-11-22 10:05:00'),
(0,95704,112000000,'2026-11-22 10:05:00'),
(0,95756,112000000,'2026-11-22 10:05:00'),
(0,95764,112000000,'2026-11-22 10:05:00'),
(0,95784,112000000,'2026-11-22 10:05:00'),
(0,95788,112000000,'2026-11-22 10:05:00'),
(0,95812,112000000,'2026-11-22 10:05:00'),
(0,95892,112000000,'2026-11-22 10:05:00'),
(0,95984,112000000,'2026-11-22 10:05:00'),
(0,97543,335000000,'2026-11-22 10:05:00'),
(0,97715,335000000,'2026-11-22 10:05:00'),
(0,97743,335000000,'2026-11-22 10:05:00'),
(0,97803,335000000,'2026-11-22 10:05:00'),
(0,97859,335000000,'2026-11-22 10:05:00'),
(0,97955,12000000,'2026-11-22 10:05:00'),
(0,97971,12000000,'2026-11-22 10:05:00'),
(0,98027,12000000,'2026-11-22 10:05:00'),
(0,98043,12000000,'2026-11-22 10:05:00'),
(0,98051,12000000,'2026-11-22 10:05:00'),
(0,98063,12000000,'2026-11-22 10:05:00'),
(0,98139,12000000,'2026-11-22 10:05:00'),
(0,98163,12000000,'2026-11-22 10:05:00'),
(0,98203,12000000,'2026-11-22 10:05:00'),
(0,98295,12000000,'2026-11-22 10:05:00'),
(0,98327,12000000,'2026-11-22 10:05:00'),
(0,98415,12000000,'2026-11-22 10:05:00'),
(0,98491,12000000,'2026-11-22 10:05:00'),
(0,98543,12000000,'2026-11-22 10:05:00'),
(0,98627,12000000,'2026-11-22 10:05:00'),
(0,98647,12000000,'2026-11-22 10:05:00'),
(0,98683,12000000,'2026-11-22 10:05:00'),
(0,98687,12000000,'2026-11-22 10:05:00'),
(0,98739,12000000,'2026-11-22 10:05:00'),
(0,98779,12000000,'2026-11-22 10:05:00'),
(0,98803,1000000000,'2026-11-22 10:05:00'),
(0,98931,112000000,'2026-11-22 10:05:00'),
(0,98971,112000000,'2026-11-22 10:05:00'),
(0,99071,112000000,'2026-11-22 10:05:00'),
(0,99103,112000000,'2026-11-22 10:05:00'),
(0,99135,112000000,'2026-11-22 10:05:00'),
(0,99299,112000000,'2026-11-22 10:05:00'),
(0,99347,112000000,'2026-11-22 10:05:00'),
(0,99363,112000000,'2026-11-22 10:05:00'),
(0,99371,112000000,'2026-11-22 10:05:00');
/*!40000 ALTER TABLE `house_bids` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `house_object_cooldowns`
--

DROP TABLE IF EXISTS `house_object_cooldowns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `house_object_cooldowns` (
  `player_id` int(11) NOT NULL,
  `object_id` int(11) NOT NULL,
  `reuse_time` bigint(20) NOT NULL,
  PRIMARY KEY (`player_id`,`object_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `house_object_cooldowns`
--

LOCK TABLES `house_object_cooldowns` WRITE;
/*!40000 ALTER TABLE `house_object_cooldowns` DISABLE KEYS */;
/*!40000 ALTER TABLE `house_object_cooldowns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `house_scripts`
--

DROP TABLE IF EXISTS `house_scripts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `house_scripts` (
  `house_id` int(11) NOT NULL,
  `index` tinyint(4) NOT NULL,
  `script` mediumtext DEFAULT NULL,
  PRIMARY KEY (`house_id`,`index`) USING BTREE,
  CONSTRAINT `houses_id_ibfk_1` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=16;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `house_scripts`
--

LOCK TABLES `house_scripts` WRITE;
/*!40000 ALTER TABLE `house_scripts` DISABLE KEYS */;
/*!40000 ALTER TABLE `house_scripts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `houses`
--

DROP TABLE IF EXISTS `houses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `houses` (
  `id` int(10) NOT NULL,
  `player_id` int(10) NOT NULL DEFAULT 0,
  `building_id` int(10) NOT NULL,
  `address` int(10) NOT NULL,
  `acquire_time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `settings` int(11) NOT NULL DEFAULT 0,
  `status` enum('ACTIVE','SELL_WAIT','INACTIVE','NOSALE') NOT NULL DEFAULT 'ACTIVE',
  `fee_paid` tinyint(1) NOT NULL DEFAULT 1,
  `next_pay` timestamp NULL DEFAULT NULL,
  `sell_started` timestamp NULL DEFAULT NULL,
  `sign_notice` binary(130) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `address` (`address`) USING BTREE,
  KEY `address_2` (`address`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `houses`
--

LOCK TABLES `houses` WRITE;
/*!40000 ALTER TABLE `houses` DISABLE KEYS */;
INSERT INTO `houses` VALUES
(17571,0,353000,6005,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(17583,0,352000,6002,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(35347,0,353000,6106,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(63070,0,351000,7001,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(63074,0,353000,7006,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(63086,0,352000,7002,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(63094,0,352000,7004,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94004,0,353000,10056,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94016,0,353000,10077,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94040,0,353000,10137,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94044,0,353000,10156,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94132,0,353000,10236,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94148,0,353000,10252,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94168,0,353000,10257,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94200,0,353000,10276,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94220,0,353000,10290,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94252,0,353000,10306,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94280,0,353000,10313,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94300,0,353000,10325,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94308,0,353000,10327,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94320,0,353000,10330,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94332,0,353000,10333,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94368,0,353000,10348,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94388,0,353000,10353,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94400,0,353000,10356,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94416,0,353000,10364,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94456,0,353000,10374,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94476,0,353000,10382,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94540,0,353000,10400,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94556,0,353000,10404,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94564,0,353000,10406,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94628,0,353000,10423,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94636,0,353000,10425,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94644,0,353000,10427,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94656,0,353000,10430,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94668,0,353000,10433,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94736,0,353000,10450,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94764,0,353000,10457,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94808,0,353000,10468,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94820,0,353000,10471,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94864,0,353000,10482,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(94876,0,353000,10485,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94880,0,353000,10486,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94892,0,353000,10489,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94896,0,353000,10490,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(94952,0,351000,10007,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95016,0,351000,10024,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95184,0,351000,10085,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95188,0,351000,10086,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95208,0,351000,10100,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95212,0,351000,10101,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95240,0,351000,10118,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95252,0,351000,10121,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95312,0,351000,10159,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95380,0,351000,10218,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95432,0,350000,10001,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95444,0,350000,10019,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95448,0,352000,10034,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95456,0,352000,10036,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95476,0,352000,10054,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95484,0,352000,10070,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95572,0,352000,10128,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95592,0,352000,10133,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95608,0,352000,10147,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95680,0,352000,10184,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95704,0,352000,10190,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95756,0,352000,10223,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95764,0,352000,10225,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95784,0,352000,10230,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95788,0,352000,10241,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95812,0,352000,10247,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95864,0,352000,10280,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95892,0,352000,10299,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(95912,0,352000,10304,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95932,0,352000,10322,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(95984,0,352000,10379,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(97487,0,351000,20033,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(97491,0,351000,20038,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(97543,0,351000,20058,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(97639,0,351000,20099,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(97715,0,351000,20139,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(97743,0,351000,20158,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(97803,0,351000,20200,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(97839,0,351000,20240,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(97859,0,351000,20318,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(97899,0,353000,20136,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(97955,0,353000,20213,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(97971,0,353000,20217,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(97995,0,353000,20236,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98007,0,353000,20251,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98027,0,353000,20256,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98043,0,353000,20271,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98051,0,353000,20273,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98063,0,353000,20276,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98067,0,353000,20277,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98091,0,353000,20292,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98123,0,353000,20308,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98139,0,353000,20312,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98163,0,353000,20325,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98167,0,353000,20326,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98183,0,353000,20330,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98199,0,353000,20334,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98203,0,353000,20335,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98247,0,353000,20352,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98295,0,353000,20368,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98311,0,353000,20372,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98319,0,353000,20374,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98327,0,353000,20376,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98367,0,353000,20389,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98379,0,353000,20392,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98415,0,353000,20403,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98443,0,353000,20410,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98459,0,353000,20414,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98491,0,353000,20423,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98543,0,353000,20436,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98555,0,353000,20439,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98627,0,353000,20457,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98647,0,353000,20462,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98683,0,353000,20471,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98687,0,353000,20472,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98739,0,353000,20485,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98755,0,353000,20489,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98767,0,353000,20492,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98779,0,353000,20495,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98803,0,350000,20001,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98811,0,350000,20003,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98863,0,352000,20072,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98871,0,352000,20074,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98875,0,352000,20075,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98931,0,352000,20114,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(98943,0,352000,20128,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98959,0,352000,20132,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(98971,0,352000,20135,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(99063,0,352000,20187,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(99071,0,352000,20189,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(99103,0,352000,20207,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(99135,0,352000,20225,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(99147,0,352000,20228,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(99291,0,352000,20319,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(99299,0,352000,20321,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(99311,0,352000,20324,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),
(99347,0,352000,20361,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(99363,0,352000,20398,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),
(99371,0,352000,20418,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL);
/*!40000 ALTER TABLE `houses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `inventory` (
  `item_unique_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `item_count` bigint(20) NOT NULL DEFAULT 0,
  `item_color` int(11) NOT NULL DEFAULT 0,
  `color_expires` int(11) NOT NULL DEFAULT 0,
  `item_creator` varchar(50) DEFAULT NULL,
  `expire_time` int(11) NOT NULL DEFAULT 0,
  `activation_count` int(11) NOT NULL DEFAULT 0,
  `item_owner` int(11) NOT NULL,
  `is_equiped` tinyint(1) NOT NULL DEFAULT 0,
  `is_soul_bound` tinyint(1) NOT NULL DEFAULT 0,
  `slot` bigint(20) NOT NULL DEFAULT 0,
  `item_location` tinyint(1) DEFAULT 0,
  `enchant` tinyint(1) DEFAULT 0,
  `item_skin` int(11) NOT NULL DEFAULT 0,
  `fusioned_item` int(11) NOT NULL DEFAULT 0,
  `optional_socket` int(1) NOT NULL DEFAULT 0,
  `optional_fusion_socket` int(1) NOT NULL DEFAULT 0,
  `charge` mediumint(9) NOT NULL DEFAULT 0,
  `rnd_bonus` smallint(6) DEFAULT NULL,
  `rnd_count` smallint(6) NOT NULL DEFAULT 0,
  `pack_count` smallint(6) NOT NULL DEFAULT 0,
  `authorize` int(11) NOT NULL DEFAULT 0,
  `is_packed` tinyint(1) NOT NULL DEFAULT 0,
  `is_amplified` tinyint(1) NOT NULL DEFAULT 0,
  `buff_skill` int(11) NOT NULL DEFAULT 0,
  `reduction_level` int(11) NOT NULL,
  `luna_reskin` tinyint(1) NOT NULL DEFAULT 0,
  `isEnhance` tinyint(1) NOT NULL DEFAULT 0,
  `enhanceSkillId` int(11) NOT NULL DEFAULT 0,
  `enhanceSkillEnchant` int(11) NOT NULL DEFAULT 0,
  `is_seal` int(1) NOT NULL DEFAULT 0,
  `skin_skill` int(11) NOT NULL DEFAULT 0,
  `grind_socket` int(1) NOT NULL DEFAULT 0,
  `grind_color` int(11) NOT NULL DEFAULT 0,
  `grind_stone` bigint(20) NOT NULL DEFAULT 0,
  `grind_slot` int(10) NOT NULL DEFAULT 0,
  `contaminated` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`item_unique_id`) USING BTREE,
  KEY `item_location` (`item_location`) USING BTREE,
  KEY `index3` (`item_owner`,`item_location`,`is_equiped`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES
(105182,182216251,2,0,0,'',0,0,105325,0,0,0,0,0,182216251,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105187,182010001,4,0,0,'',0,0,105325,0,0,6,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105188,164000010,1,0,0,'',0,1,105325,0,0,0,0,0,164000010,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105189,188071638,1,0,0,'',0,1,105325,0,0,4,0,0,188071638,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105191,160020000,6,0,0,'',0,1,105325,0,0,9,0,0,160020000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105192,182010002,5,0,0,'',0,0,105325,0,0,10,0,0,182010002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105202,182400001,0,0,0,'',0,0,105185,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105203,100050064,1,0,0,'',0,0,105185,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105205,182400001,1364,0,0,'',0,0,105204,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105206,100050064,1,0,0,'',0,0,105204,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105207,111650061,1,0,0,'',0,0,105185,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105208,115050122,1,0,0,'',0,0,105204,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105209,160020008,10,0,0,'',0,1,105185,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105210,169300002,40,0,0,'',0,0,105185,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105211,162005039,50,0,0,'',0,1,105185,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105212,162005040,50,0,0,'',0,1,105185,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105213,182400001,2728,0,0,'',0,0,105185,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105217,114150053,1,0,0,'',0,0,105226,0,0,5,0,0,114150053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105218,182010000,1,0,0,'',0,0,105226,0,0,6,0,0,182010000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105219,182400001,0,0,0,'',0,0,105213,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105220,100050064,1,0,0,'',0,0,105213,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105221,110650061,1,0,0,'',0,0,105204,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105222,182400001,0,0,0,'',0,0,105221,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105223,100050064,1,0,0,'',0,0,105221,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105224,115050122,1,0,0,'',0,0,105221,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105225,110650061,1,0,0,'',0,0,105221,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105226,115050122,1,0,0,'',0,0,105185,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105227,182400001,0,0,0,'',0,0,105226,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105228,100050064,1,0,0,'',0,0,105226,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105230,115050122,1,0,0,'',0,0,105226,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105232,110650061,1,0,0,'',0,0,105226,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105237,113650061,1,0,0,'',0,0,105226,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105244,111650061,1,0,0,'',0,0,105226,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105246,114650061,1,0,0,'',0,0,105226,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105248,160020008,10,0,0,'',0,1,105226,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105249,169300002,20,0,0,'',0,0,105226,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105250,162005039,50,0,0,'',0,1,105226,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105251,182400001,0,0,0,'',0,0,105250,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105252,100050064,1,0,0,'',0,0,105250,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105253,115050122,1,0,0,'',0,0,105250,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105254,182216252,1,0,0,'',0,0,105325,0,0,1,0,0,182216252,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105255,152150002,1,0,0,'',0,0,105325,0,0,5,0,0,152150002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105256,110650061,1,0,0,'',0,0,105250,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105257,162005000,11,0,0,'',0,1,105325,0,0,12,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105258,113650061,1,0,0,'',0,0,105250,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105259,111650061,1,0,0,'',0,0,105250,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105260,160040083,9,0,0,'',0,1,105325,0,0,13,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105261,114650061,1,0,0,'',0,0,105250,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105262,162005004,9,0,0,'',0,1,105325,0,0,14,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105263,160020008,10,0,0,'',0,1,105250,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105264,169300002,20,0,0,'',0,0,105250,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105265,114150053,1,0,0,'',0,0,105325,0,0,15,0,0,114150053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105266,162005039,50,0,0,'',0,1,105250,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105267,162005040,50,0,0,'',0,1,105250,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105268,182400001,0,0,0,'',0,0,105228,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105270,162005040,50,0,0,'',0,1,105226,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105284,100050064,1,0,0,'',0,0,105228,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105285,115050122,1,0,0,'',0,0,105228,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105286,182400001,0,0,0,'',0,0,105270,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105287,110650061,1,0,0,'',0,0,105228,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105288,113650061,1,0,0,'',0,0,105228,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105289,111650061,1,0,0,'',0,0,105228,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105290,114650061,1,0,0,'',0,0,105228,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105291,100050064,1,0,0,'',0,0,105270,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105292,115050122,1,0,0,'',0,0,105270,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105293,110650061,1,0,0,'',0,0,105270,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105294,113650061,1,0,0,'',0,0,105270,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105295,160020008,10,0,0,'',0,1,105228,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105296,111650061,1,0,0,'',0,0,105270,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105297,114650061,1,0,0,'',0,0,105270,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105298,160020008,10,0,0,'',0,1,105270,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105299,169300002,20,0,0,'',0,0,105270,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105300,162005039,50,0,0,'',0,1,105270,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105301,162005040,50,0,0,'',0,1,105270,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105302,169300002,20,0,0,'',0,0,105228,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105303,162005039,50,0,0,'',0,1,105228,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105304,162005040,50,0,0,'',0,1,105228,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105305,113650061,1,0,0,'',0,0,105221,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105317,101850056,1,0,0,'',0,0,105270,0,0,4,0,0,101850056,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105321,182400001,167,0,0,'',0,0,105305,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105322,100050064,1,0,0,'',0,0,105305,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105323,115050122,1,0,0,'',0,0,105305,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105324,110650061,1,0,0,'',0,0,105305,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105326,182400001,3841,0,0,'',0,0,105325,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105327,100050064,1,0,0,'',0,0,105325,0,0,20,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105328,115050122,1,0,0,'',0,0,105325,0,0,22,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105329,110650061,1,0,0,'',0,0,105325,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105330,113650061,1,0,0,'',0,0,105325,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105331,111650061,1,0,0,'',0,0,105325,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105332,114650061,1,0,0,'',0,0,105325,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105333,160020008,10,0,0,'',0,1,105325,0,0,2,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105334,169300002,28,0,0,'',0,0,105325,0,0,3,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105335,162005039,50,0,0,'',0,1,105325,0,0,7,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105336,162005040,48,0,0,'',0,1,105325,0,0,8,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105337,113650061,1,0,0,'',0,0,105305,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105338,111650061,1,0,0,'',0,0,105305,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105339,114650061,1,0,0,'',0,0,105305,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105340,160020008,10,0,0,'',0,1,105305,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105341,169300002,30,0,0,'',0,0,105305,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105342,162005039,50,0,0,'',0,1,105305,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105343,162005040,50,0,0,'',0,1,105305,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105347,182010003,1,0,0,'',0,0,105325,0,0,16,0,0,182010003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105349,162002024,3,0,0,'',0,1,105270,0,0,5,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105350,164002116,1,0,0,'',0,1,105270,0,0,6,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105356,160040005,1,0,0,'',0,1,105325,0,0,18,0,0,160040005,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105357,160040006,1,0,0,'',0,1,105325,0,0,19,0,0,160040006,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105363,182400001,868,0,0,'',0,0,105362,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105364,100050064,1,0,0,'',0,0,105362,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105379,115050122,1,0,0,'',0,0,105362,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105381,110650061,1,0,0,'',0,0,105362,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105382,152150005,1,0,0,'',0,0,105325,0,0,11,0,0,152150005,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105383,169020003,1,0,0,'',0,0,105325,0,0,1,0,0,169020003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105384,113650061,1,0,0,'',0,0,105362,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105385,111650061,1,0,0,'',0,0,105362,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105386,114650061,1,0,0,'',0,0,105362,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105387,160020008,9,0,0,'',0,1,105362,0,0,2,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105388,169300002,27,0,0,'',0,0,105362,0,0,3,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105389,162005039,49,0,0,'',0,1,105362,0,0,4,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105390,162005040,50,0,0,'',0,1,105362,0,0,5,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105391,182010001,1,0,0,'',0,0,105226,0,0,4,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105392,111650061,1,0,0,'',0,0,105221,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105393,114650061,1,0,0,'',0,0,105221,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105394,160020008,10,0,0,'',0,1,105221,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105395,169300002,20,0,0,'',0,0,105221,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105396,162005039,50,0,0,'',0,1,105221,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105397,162005040,50,0,0,'',0,1,105221,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105398,115050122,1,0,0,'',0,0,105213,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105406,162005000,3,0,0,'',0,1,105362,0,0,6,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105408,160040083,3,0,0,'',0,1,105362,0,0,8,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105409,162005004,1,0,0,'',0,1,105362,0,0,11,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105416,110650061,1,0,0,'',0,0,105213,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105417,188055460,1,0,0,'',0,1,105305,0,0,4,0,0,188055460,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105418,113650061,1,0,0,'',0,0,105213,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105419,111650061,1,0,0,'',0,0,105213,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105420,114650061,1,0,0,'',0,0,105213,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105421,160020008,10,0,0,'',0,1,105213,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105422,169300002,20,0,0,'',0,0,105213,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105423,162005039,50,0,0,'',0,1,105213,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105424,162005040,50,0,0,'',0,1,105213,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105425,110650061,1,0,0,'',0,0,105185,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105440,113650061,1,0,0,'',0,0,105185,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105441,113650061,1,0,0,'',0,0,105204,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105442,114650061,1,0,0,'',0,0,105185,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105443,160020008,10,0,0,'',0,1,105185,0,0,10,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105444,169300002,20,0,0,'',0,0,105185,0,0,11,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105445,162005039,50,0,0,'',0,1,105185,0,0,12,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105446,162005040,50,0,0,'',0,1,105185,0,0,13,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105447,182400001,1364,0,0,'',0,0,105185,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105448,162005000,6,0,0,'',0,1,105185,0,0,14,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105449,182400001,1364,0,0,'',0,0,105447,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105450,100050064,1,0,0,'',0,0,105447,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105451,115050122,1,0,0,'',0,0,105447,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105452,160040083,10,0,0,'',0,1,105185,0,0,15,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105453,162005004,6,0,0,'',0,1,105185,0,0,16,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105454,110650061,1,0,0,'',0,0,105447,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105455,113650061,1,0,0,'',0,0,105447,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105456,111650061,1,0,0,'',0,0,105447,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105457,111650061,1,0,0,'',0,0,105204,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105458,182010005,1,0,0,'',0,0,105185,0,0,18,0,0,182010005,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105459,114650061,1,0,0,'',0,0,105447,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105460,160020008,10,0,0,'',0,1,105447,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105461,169300002,30,0,0,'',0,0,105447,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105462,114650061,1,0,0,'',0,0,105204,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105463,162005039,50,0,0,'',0,1,105447,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105464,162005040,50,0,0,'',0,1,105447,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105465,160020008,10,0,0,'',0,1,105204,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105480,162005000,3,0,0,'',0,1,105447,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105481,182400001,1364,0,0,'',0,0,105465,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105482,160040083,6,0,0,'',0,1,105447,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105483,162005004,3,0,0,'',0,1,105447,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105484,100050064,1,0,0,'',0,0,105465,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105485,115050122,1,0,0,'',0,0,105465,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105486,110650061,1,0,0,'',0,0,105465,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105487,182010001,1,0,0,'',0,0,105447,0,0,7,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105488,113650061,1,0,0,'',0,0,105465,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105489,111650061,1,0,0,'',0,0,105465,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105490,114650061,1,0,0,'',0,0,105465,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105491,160020008,10,0,0,'',0,1,105465,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105492,169300002,30,0,0,'',0,0,105465,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105493,162005039,50,0,0,'',0,1,105465,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105494,162005040,50,0,0,'',0,1,105465,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105495,169300002,30,0,0,'',0,0,105204,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105508,182400001,6136,0,0,'',0,0,105507,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105509,100050064,1,0,0,'',0,0,105507,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105510,115050122,1,0,0,'',0,0,105507,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105514,162005000,3,0,0,'',0,1,105465,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105515,162005039,50,0,0,'',0,1,105204,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105516,160040083,6,0,0,'',0,1,105465,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105517,162005004,3,0,0,'',0,1,105465,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105518,162005040,50,0,0,'',0,1,105204,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105519,110650061,1,0,0,'',0,0,105507,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105521,160020008,10,0,0,'',0,1,105185,0,0,25,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105522,169300002,20,0,0,'',0,0,105185,0,0,26,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105523,162005039,50,0,0,'',0,1,105185,0,0,19,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105524,162005040,50,0,0,'',0,1,105185,0,0,20,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105533,182216249,1,0,0,'',0,0,105185,0,0,0,0,0,182216249,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105539,162005000,3,0,0,'',0,1,105204,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105540,182400001,0,0,0,'',0,0,105519,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105541,160040083,6,0,0,'',0,1,105204,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105542,162005004,3,0,0,'',0,1,105204,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105543,101850056,1,0,0,'',0,0,105204,0,0,7,0,0,101850056,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105544,160040083,3,0,0,'',0,1,105881,0,0,4,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105545,182216247,1,0,0,'',0,0,105881,0,0,0,0,0,182216247,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105546,188073470,1,0,0,'',0,1,105881,0,0,5,0,0,188073470,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105547,188900063,1,0,0,'',1790713745,1,105881,0,0,6,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105548,188073470,1,0,0,'',0,1,105881,0,0,7,0,0,188073470,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105549,188900063,1,0,0,'',1790713746,1,105881,0,0,8,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105550,160040083,3,0,0,'',0,1,105907,0,0,4,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105551,100050064,1,0,0,'',0,0,105519,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105552,115050122,1,0,0,'',0,0,105519,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105553,110650061,1,0,0,'',0,0,105519,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105554,113650061,1,0,0,'',0,0,105519,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105555,111650061,1,0,0,'',0,0,105519,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105556,114650061,1,0,0,'',0,0,105519,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105557,160020008,10,0,0,'',0,1,105519,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105558,169300002,20,0,0,'',0,0,105519,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105559,162005039,50,0,0,'',0,1,105519,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105560,162005040,50,0,0,'',0,1,105519,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105561,182400001,0,0,0,'',0,0,105519,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105576,182400001,0,0,0,'',0,0,105561,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105577,100050064,1,0,0,'',0,0,105561,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105578,115050122,1,0,0,'',0,0,105561,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105579,110650061,1,0,0,'',0,0,105561,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105580,113650061,1,0,0,'',0,0,105561,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105581,111650061,1,0,0,'',0,0,105561,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105582,114650061,1,0,0,'',0,0,105561,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105583,160020008,10,0,0,'',0,1,105561,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105584,169300002,20,0,0,'',0,0,105561,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105585,162005039,50,0,0,'',0,1,105561,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105586,162005040,50,0,0,'',0,1,105561,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105587,100050064,1,0,0,'',0,0,105519,0,0,4,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105602,182400001,868,0,0,'',0,0,105601,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105603,102050064,1,0,0,'',0,0,105601,0,0,0,0,0,102050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105604,102220102,1,0,0,'',0,0,105601,1,0,3,0,0,102220102,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105605,110150061,1,0,0,'',0,0,105601,1,0,8,0,0,110150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105606,113150061,1,0,0,'',0,0,105601,1,0,4096,0,0,113150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105607,111150061,1,0,0,'',0,0,105601,1,0,16,0,0,111150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105608,114150061,1,0,0,'',0,0,105601,1,0,32,0,0,114150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105609,160020008,10,0,0,'',0,1,105601,0,0,1,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105610,169300002,30,0,0,'',0,0,105601,0,0,2,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105611,162005039,50,0,0,'',0,1,105601,0,0,3,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105612,162005040,50,0,0,'',0,1,105601,0,0,4,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105613,182400001,0,0,0,'',0,0,105587,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105628,162005000,3,0,0,'',0,1,105601,0,0,5,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105629,100050064,1,0,0,'',0,0,105587,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105630,160040083,3,0,0,'',0,1,105601,0,0,6,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105631,162005004,3,0,0,'',0,1,105601,0,0,7,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105632,182010001,1,0,0,'',0,0,105601,0,0,8,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105633,115050122,1,0,0,'',0,0,105587,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105634,110650061,1,0,0,'',0,0,105587,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105635,113650061,1,0,0,'',0,0,105587,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105636,111650061,1,0,0,'',0,0,105587,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105637,114650061,1,0,0,'',0,0,105587,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105638,160020008,10,0,0,'',0,1,105587,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105639,169300002,20,0,0,'',0,0,105587,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105640,162005039,50,0,0,'',0,1,105587,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105641,162005040,50,0,0,'',0,1,105587,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105642,115050122,1,0,0,'',0,0,105519,0,0,5,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105657,110650061,1,0,0,'',0,0,105519,0,0,6,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105658,113650061,1,0,0,'',0,0,105519,0,0,7,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105659,111650061,1,0,0,'',0,0,105519,0,0,8,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105660,114650061,1,0,0,'',0,0,105519,0,0,9,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105661,160020008,10,0,0,'',0,1,105519,0,0,10,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105662,169300002,20,0,0,'',0,0,105519,0,0,11,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105663,162005039,50,0,0,'',0,1,105519,0,0,12,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105664,162005040,50,0,0,'',0,1,105519,0,0,13,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105665,182400001,0,0,0,'',0,0,105519,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105666,182400001,0,0,0,'',0,0,105665,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105667,100050064,1,0,0,'',0,0,105665,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105668,115050122,1,0,0,'',0,0,105665,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105669,110650061,1,0,0,'',0,0,105665,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105670,113650061,1,0,0,'',0,0,105665,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105671,111650061,1,0,0,'',0,0,105665,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105672,114650061,1,0,0,'',0,0,105665,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105673,160020008,10,0,0,'',0,1,105665,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105674,169300002,20,0,0,'',0,0,105665,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105675,162005039,50,0,0,'',0,1,105665,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105676,162005040,50,0,0,'',0,1,105665,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105677,100050064,1,0,0,'',0,0,105519,0,0,14,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105692,182400001,0,0,0,'',0,0,105677,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105693,100050064,1,0,0,'',0,0,105677,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105694,115050122,1,0,0,'',0,0,105677,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105695,110650061,1,0,0,'',0,0,105677,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105696,113650061,1,0,0,'',0,0,105677,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105697,111650061,1,0,0,'',0,0,105677,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105698,114650061,1,0,0,'',0,0,105677,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105699,160020008,10,0,0,'',0,1,105677,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105700,169300002,20,0,0,'',0,0,105677,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105701,162005039,50,0,0,'',0,1,105677,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105702,162005040,50,0,0,'',0,1,105677,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105703,115050122,1,0,0,'',0,0,105519,0,0,15,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105718,110650061,1,0,0,'',0,0,105519,0,0,16,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105719,113650061,1,0,0,'',0,0,105519,0,0,17,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105720,111650061,1,0,0,'',0,0,105519,0,0,18,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105721,114650061,1,0,0,'',0,0,105519,0,0,19,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105722,160020008,10,0,0,'',0,1,105519,0,0,20,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105723,169300002,20,0,0,'',0,0,105519,0,0,21,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105724,162005039,50,0,0,'',0,1,105519,0,0,22,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105725,162005040,50,0,0,'',0,1,105519,0,0,23,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105726,182400001,0,0,0,'',0,0,105519,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105727,182400001,0,0,0,'',0,0,105726,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105728,100050064,1,0,0,'',0,0,105726,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105729,115050122,1,0,0,'',0,0,105726,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105730,182400001,0,0,0,'',0,0,105729,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105731,100050064,1,0,0,'',0,0,105729,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105732,115050122,1,0,0,'',0,0,105729,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105733,182400001,1364,0,0,'',0,0,105732,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105734,100150064,1,0,0,'',0,0,105732,1,0,1,0,0,100150064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105735,110550122,1,0,0,'',0,0,105732,1,0,8,0,0,110550122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105736,113550122,1,0,0,'',0,0,105732,1,0,4096,0,0,113550122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105737,111550122,1,0,0,'',0,0,105732,1,0,16,0,0,111550122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105738,114550122,1,0,0,'',0,0,105732,1,0,32,0,0,114550122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105739,160020008,10,0,0,'',0,1,105732,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105740,169300002,30,0,0,'',0,0,105732,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105741,162005039,50,0,0,'',0,1,105732,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105742,162005040,50,0,0,'',0,1,105732,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105743,182400001,1364,0,0,'',0,0,105731,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105758,162005000,3,0,0,'',0,1,105732,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105759,102050064,1,0,0,'',0,0,105731,0,0,0,0,0,102050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105760,160040083,6,0,0,'',0,1,105732,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105761,162005004,3,0,0,'',0,1,105732,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105762,182010000,1,0,0,'',0,0,105732,0,0,7,0,0,182010000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105763,102220102,1,0,0,'',0,0,105731,1,0,3,0,0,102220102,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105764,110150061,1,0,0,'',0,0,105731,1,0,8,0,0,110150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105765,101850056,1,0,0,'',0,0,105732,0,0,8,0,0,101850056,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105766,182010001,2,0,0,'',0,0,105732,0,0,9,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105767,113150061,1,0,0,'',0,0,105731,1,0,4096,0,0,113150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105768,111150061,1,0,0,'',0,0,105731,1,0,16,0,0,111150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105769,114150061,1,0,0,'',0,0,105731,1,0,32,0,0,114150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105770,160020008,10,0,0,'',0,1,105731,0,0,1,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105771,169300002,30,0,0,'',0,0,105731,0,0,2,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105772,162005039,50,0,0,'',0,1,105731,0,0,3,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105773,162005040,50,0,0,'',0,1,105731,0,0,4,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105774,110650061,1,0,0,'',0,0,105729,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105789,162005000,3,0,0,'',0,1,105731,0,0,5,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105790,182400001,1364,0,0,'',0,0,105774,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105791,160040083,6,0,0,'',0,1,105731,0,0,6,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105792,162005004,3,0,0,'',0,1,105731,0,0,7,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105793,100650064,1,0,0,'',0,0,105774,1,0,3,0,0,100650064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105794,110150061,1,0,0,'',0,0,105774,1,0,8,0,0,110150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105795,113150061,1,0,0,'',0,0,105774,1,0,4096,0,0,113150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105796,111150061,1,0,0,'',0,0,105774,1,0,16,0,0,111150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105797,182010000,1,0,0,'',0,0,105731,0,0,8,0,0,182010000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105798,114150061,1,0,0,'',0,0,105774,1,0,32,0,0,114150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105799,160020008,10,0,0,'',0,1,105774,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105800,169300002,30,0,0,'',0,0,105774,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105801,162005039,50,0,0,'',0,1,105774,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105802,162005040,50,0,0,'',0,1,105774,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105803,113650061,1,0,0,'',0,0,105729,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105818,162005000,3,0,0,'',0,1,105774,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105819,182400001,1364,0,0,'',0,0,105803,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105820,160040083,6,0,0,'',0,1,105774,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105821,162005004,3,0,0,'',0,1,105774,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105822,100050064,1,0,0,'',0,0,105803,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105823,115050122,1,0,0,'',0,0,105803,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105824,110650061,1,0,0,'',0,0,105803,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105825,113650061,1,0,0,'',0,0,105803,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105826,111650061,1,0,0,'',0,0,105803,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105827,114650061,1,0,0,'',0,0,105803,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105828,160020008,10,0,0,'',0,1,105803,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105829,169300002,30,0,0,'',0,0,105803,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105830,162005039,50,0,0,'',0,1,105803,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105831,162005040,50,0,0,'',0,1,105803,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105832,111650061,1,0,0,'',0,0,105729,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105847,162005000,3,0,0,'',0,1,105803,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105848,114650061,1,0,0,'',0,0,105729,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105849,160020008,10,0,0,'',0,1,105729,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105850,169300002,20,0,0,'',0,0,105729,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105851,162005039,50,0,0,'',0,1,105729,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105852,162005040,50,0,0,'',0,1,105729,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105853,110650061,1,0,0,'',0,0,105726,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105868,182400001,0,0,0,'',0,0,105853,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105869,100050064,1,0,0,'',0,0,105853,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105870,115050122,1,0,0,'',0,0,105853,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105871,110650061,1,0,0,'',0,0,105853,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105872,113650061,1,0,0,'',0,0,105853,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105873,160040083,6,0,0,'',0,1,105803,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105874,162005004,3,0,0,'',0,1,105803,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105875,111650061,1,0,0,'',0,0,105853,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105876,114650061,1,0,0,'',0,0,105853,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105877,160020008,10,0,0,'',0,1,105853,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105878,169300002,20,0,0,'',0,0,105853,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105879,162005039,50,0,0,'',0,1,105853,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105880,162005040,50,0,0,'',0,1,105853,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105881,113650061,1,0,0,'',0,0,105726,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105896,182400001,167,0,0,'',0,0,105881,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105897,100050064,1,0,0,'',0,0,105881,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105898,115050122,1,0,0,'',0,0,105881,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105899,110650061,1,0,0,'',0,0,105881,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105900,113650061,1,0,0,'',0,0,105881,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105901,111650061,1,0,0,'',0,0,105881,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105902,114650061,1,0,0,'',0,0,105881,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105903,160020008,10,0,0,'',0,1,105881,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105904,169300002,20,0,0,'',0,0,105881,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105905,162005039,50,0,0,'',0,1,105881,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105906,162005040,50,0,0,'',0,1,105881,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105907,111650061,1,0,0,'',0,0,105726,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105922,182400001,167,0,0,'',0,0,105907,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105923,100050064,1,0,0,'',0,0,105907,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105924,115050122,1,0,0,'',0,0,105907,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105925,110650061,1,0,0,'',0,0,105907,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105926,113650061,1,0,0,'',0,0,105907,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105927,111650061,1,0,0,'',0,0,105907,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105928,114650061,1,0,0,'',0,0,105907,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105929,160020008,10,0,0,'',0,1,105907,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105930,169300002,20,0,0,'',0,0,105907,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105931,162005039,50,0,0,'',0,1,105907,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105932,162005040,50,0,0,'',0,1,105907,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105933,114650061,1,0,0,'',0,0,105726,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105934,114150053,1,0,0,'',0,0,105729,0,0,4,0,0,114150053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105949,160020008,10,0,0,'',0,1,105726,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105950,169300002,20,0,0,'',0,0,105726,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105951,162005039,50,0,0,'',0,1,105726,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105952,162005040,50,0,0,'',0,1,105726,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105953,162005000,11,0,0,'',0,1,106016,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105968,182010001,1,0,0,'',0,0,106114,0,0,4,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105969,182400001,0,0,0,'',0,0,105953,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105970,100050064,1,0,0,'',0,0,105953,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105971,115050122,1,0,0,'',0,0,105953,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105972,110650061,1,0,0,'',0,0,105953,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105973,113650061,1,0,0,'',0,0,105953,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105974,111650061,1,0,0,'',0,0,105953,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105975,114650061,1,0,0,'',0,0,105953,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105976,160020008,10,0,0,'',0,1,105953,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105977,169300002,20,0,0,'',0,0,105953,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105978,162005039,50,0,0,'',0,1,105953,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105979,162005040,50,0,0,'',0,1,105953,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105980,100050064,1,0,0,'',0,0,105519,0,0,24,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105995,115050122,1,0,0,'',0,0,105519,0,0,25,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105996,110650061,1,0,0,'',0,0,105519,0,0,26,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105997,113650061,1,0,0,'',0,0,105519,0,0,-1,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105998,111650061,1,0,0,'',0,0,105519,0,0,-1,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(105999,114650061,1,0,0,'',0,0,105519,0,0,-1,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106000,160020008,10,0,0,'',0,1,105519,0,0,65535,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106001,169300002,20,0,0,'',0,0,105519,0,0,65535,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106002,162005039,50,0,0,'',0,1,105519,0,0,65535,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106003,162005040,50,0,0,'',0,1,105519,0,0,65535,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106004,160020000,5,0,0,'',0,1,106016,0,0,10,0,0,160020000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106005,182400001,0,0,0,'',0,0,106004,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106006,100050064,1,0,0,'',0,0,106004,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106007,115050122,1,0,0,'',0,0,106004,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106008,110650061,1,0,0,'',0,0,106004,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106009,113650061,1,0,0,'',0,0,106004,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106010,111650061,1,0,0,'',0,0,106004,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106011,114650061,1,0,0,'',0,0,106004,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106012,160020008,10,0,0,'',0,1,106004,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106013,169300002,20,0,0,'',0,0,106004,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106014,162005039,50,0,0,'',0,1,106004,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106015,162005040,50,0,0,'',0,1,106004,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106031,160040083,19,0,0,'',0,1,106016,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106032,182400001,0,0,0,'',0,0,106031,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106033,100050064,1,0,0,'',0,0,106031,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106034,115050122,1,0,0,'',0,0,106031,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106035,110650061,1,0,0,'',0,0,106031,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106036,113650061,1,0,0,'',0,0,106031,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106037,111650061,1,0,0,'',0,0,106031,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106038,114650061,1,0,0,'',0,0,106031,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106039,160020008,10,0,0,'',0,1,106031,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106040,169300002,20,0,0,'',0,0,106031,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106041,162005039,50,0,0,'',0,1,106031,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106042,162005040,50,0,0,'',0,1,106031,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106043,182400001,3738,0,0,'',0,0,106016,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106058,100050064,1,0,0,'',0,0,106016,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106059,115050122,1,0,0,'',0,0,106016,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106060,110650061,1,0,0,'',0,0,106016,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106061,113650061,1,0,0,'',0,0,106016,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106062,111650061,1,0,0,'',0,0,106016,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106063,114650061,1,0,0,'',0,0,106016,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106064,160020008,10,0,0,'',0,1,106016,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106065,169300002,40,0,0,'',0,0,106016,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106066,162005039,50,0,0,'',0,1,106016,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106067,162005040,50,0,0,'',0,1,106016,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106068,162005004,8,0,0,'',0,1,106016,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106083,160040004,1,0,0,'',0,1,106016,0,0,7,0,0,160040004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106084,101850056,1,0,0,'',0,0,105213,0,0,4,0,0,101850056,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106091,188900063,1,0,0,'',1792441356,1,106016,0,0,16,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106093,188900063,1,0,0,'',1792441357,1,106016,0,0,18,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106094,182010003,1,0,0,'',0,0,106016,0,0,8,0,0,182010003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106096,188900063,1,0,0,'',1792441358,1,106016,0,0,20,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106098,188900063,1,0,0,'',1792441358,1,106016,0,0,22,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106100,182010001,1,0,0,'',0,0,106016,0,0,9,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106101,188900063,1,0,0,'',1792441359,1,106016,0,0,24,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106102,162002024,3,0,0,'',0,1,105213,0,0,5,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106103,164002116,1,0,0,'',0,1,105213,0,0,6,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106105,188900063,1,0,0,'',1792441360,1,106016,0,0,26,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106106,188071638,2,0,0,'',0,1,106016,0,0,13,0,0,188071638,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106107,184000018,1,0,0,'',0,1,106016,0,0,17,0,0,184000018,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106109,164000010,1,0,0,'',0,1,106016,0,0,21,0,0,164000010,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106110,186020035,1,0,0,'',1793039007,0,106016,0,0,23,0,0,186020035,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106113,113650061,1,0,0,'',0,0,105507,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106114,111650061,1,0,0,'',0,0,105507,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106115,182400001,0,0,0,'',0,0,106114,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106116,100050064,1,0,0,'',0,0,106114,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106117,115050122,1,0,0,'',0,0,106114,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106118,110650061,1,0,0,'',0,0,106114,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106119,113650061,1,0,0,'',0,0,106114,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106120,111650061,1,0,0,'',0,0,106114,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106121,114650061,1,0,0,'',0,0,106114,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106122,160020008,10,0,0,'',0,1,106114,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106123,169300002,20,0,0,'',0,0,106114,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106124,162005039,50,0,0,'',0,1,106114,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106125,162005040,50,0,0,'',0,1,106114,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106126,114650061,1,0,0,'',0,0,105507,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106141,160020008,10,0,0,'',0,1,105507,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106142,169300002,40,0,0,'',0,0,105507,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106143,162005039,50,0,0,'',0,1,105507,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106144,162005040,50,0,0,'',0,1,105507,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106160,162005000,11,0,0,'',0,1,105507,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106162,160040083,8,0,0,'',0,1,105507,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106163,162005004,3,0,0,'',0,1,105507,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106179,160040006,1,0,0,'',0,1,105507,0,0,7,0,0,160040006,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106181,182010002,1,0,0,'',0,0,105507,0,0,8,0,0,182010002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106208,100950221,1,0,0,'',0,0,105325,1,0,3,0,0,100950221,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106209,182216247,1,0,0,'',0,0,105325,0,0,2,0,0,182216247,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106227,182400001,5718,0,0,'',0,0,106226,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106228,100050064,1,0,0,'',0,0,106226,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106229,115050122,1,0,0,'',0,0,106226,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106230,110650061,1,0,0,'',0,0,106226,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106231,113650061,1,0,0,'',0,0,106226,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106232,111650061,1,0,0,'',0,0,106226,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106233,114650061,1,0,0,'',0,0,106226,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106234,160020008,10,0,0,'',0,1,106226,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106235,169300002,30,0,0,'',0,0,106226,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106236,162005039,50,0,0,'',0,1,106226,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106237,162005040,50,0,0,'',0,1,106226,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106253,162005000,11,0,0,'',0,1,106226,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106255,160040083,9,0,0,'',0,1,106226,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106256,162005004,8,0,0,'',0,1,106226,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106257,182010000,1,0,0,'',0,0,106226,0,0,7,0,0,182010000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106260,182400001,18452,0,0,'',0,0,106259,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106261,188071452,1,0,0,'',0,1,105325,0,0,21,0,0,188071452,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106262,182010001,1,0,0,'',0,0,106226,0,0,8,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106263,164020508,10,0,0,'',0,1,105325,0,0,23,0,0,164020508,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106264,100050064,1,0,0,'',0,0,106259,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106265,115050122,1,0,0,'',0,0,106259,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106266,110650061,1,0,0,'',0,0,106259,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106267,113650061,1,0,0,'',0,0,106259,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106268,111650061,1,0,0,'',0,0,106259,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106269,114650061,1,0,0,'',0,0,106259,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106270,160020008,10,0,0,'',0,1,106259,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106271,169300002,40,0,0,'',0,0,106259,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106272,182010003,1,0,0,'',0,0,106226,0,0,9,0,0,182010003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106273,162005039,50,0,0,'',0,1,106259,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106274,162005040,50,0,0,'',0,1,106259,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106290,162005000,11,0,0,'',0,1,106259,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106292,160040083,9,0,0,'',0,1,106259,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106312,188071452,3,0,0,'',0,1,106016,0,0,14,0,0,188071452,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106313,164020508,10,0,0,'',0,1,106016,0,0,15,0,0,164020508,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106334,162002024,3,0,0,'',0,1,105325,0,0,17,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106335,164002116,1,0,0,'',0,1,105325,0,0,24,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106353,160020001,5,0,0,'',0,1,105507,0,0,11,0,0,160020001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106395,162002024,2,0,0,'',0,1,106016,0,0,11,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106396,164002116,1,0,0,'',0,1,106016,0,0,12,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106420,152150001,1,0,0,'',0,0,105507,0,0,9,0,0,152150001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106489,188052574,1,0,0,'',0,1,106226,0,0,10,0,0,188052574,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106491,160020000,5,0,0,'',0,1,106226,0,0,11,0,0,160020000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106503,182010004,1,0,0,'',0,0,106226,0,0,12,0,0,182010004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106872,162005004,8,0,0,'',0,1,106259,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106882,182216251,1,0,0,'',0,0,106259,0,0,0,0,0,182216251,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(106886,182010001,1,0,0,'',0,0,106259,0,0,7,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107016,152000901,1,0,0,'',0,0,106259,0,0,8,0,0,152000901,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107019,188900063,1,0,0,'',1792873094,1,106259,0,0,10,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107021,188900063,1,0,0,'',1792873095,1,106259,0,0,12,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107023,160020000,5,0,0,'',0,1,106259,0,0,14,0,0,160020000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107025,169020003,1,0,0,'',0,0,106259,0,0,11,0,0,169020003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107026,184000018,1,0,0,'',0,1,106259,0,0,9,0,0,184000018,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107027,152150003,1,0,0,'',0,0,106259,0,0,13,0,0,152150003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107093,188073210,1,0,0,'',0,1,106259,0,0,15,0,0,188073210,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107098,188073210,1,0,0,'',0,1,106259,0,0,16,0,0,188073210,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107099,188073210,1,0,0,'',0,1,106259,0,0,17,0,0,188073210,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(107100,188073210,1,0,0,'',0,1,106259,0,0,18,0,0,188073210,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119039,182400001,167,0,0,'',0,0,119038,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119040,100050064,1,0,0,'',0,0,119038,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119041,115050122,1,0,0,'',0,0,119038,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119042,110650061,1,0,0,'',0,0,119038,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119043,113650061,1,0,0,'',0,0,119038,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119044,111650061,1,0,0,'',0,0,119038,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119045,114650061,1,0,0,'',0,0,119038,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119046,160020008,8,0,0,'',0,1,119038,0,0,65535,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119047,169300002,19,0,0,'',0,0,119038,0,0,65535,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119048,162005039,49,0,0,'',0,1,119038,0,0,65535,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119049,162005040,49,0,0,'',0,1,119038,0,0,65535,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119190,162002024,12,0,0,'',0,1,119480,0,0,65535,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119191,164002116,4,0,0,'',0,1,119480,0,0,65535,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119195,162002024,57,0,0,'',0,1,119038,0,0,65535,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119196,164002116,12,0,0,'',0,1,119038,0,0,65535,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119223,160040083,6,0,0,'',0,1,119567,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119224,162005004,3,0,0,'',0,1,119567,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119225,114150053,1,0,0,'',0,0,119567,0,0,7,0,0,114150053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119231,182010003,1,0,0,'',0,0,119567,0,0,8,0,0,182010003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119232,182400001,0,0,0,'',0,0,119230,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119233,102050064,1,0,0,'',0,0,119230,1,0,3,0,0,102050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119234,188070360,1,0,0,'',0,1,119567,0,0,9,0,0,188070360,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119235,102220102,1,0,0,'',0,0,119230,0,0,0,0,0,102220102,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119236,110150061,1,0,0,'',0,0,119230,1,0,8,0,0,110150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119237,113150061,1,0,0,'',0,0,119230,1,0,4096,0,0,113150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119238,111150061,1,0,0,'',0,0,119230,1,0,16,0,0,111150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119239,114150061,1,0,0,'',0,0,119230,1,0,32,0,0,114150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119240,182010002,1,0,0,'',0,0,119567,0,0,10,0,0,182010002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119241,160020008,10,0,0,'',0,1,119230,0,0,1,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119242,169300002,20,0,0,'',0,0,119230,0,0,2,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119243,162005039,50,0,0,'',0,1,119230,0,0,3,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119244,162005040,50,0,0,'',0,1,119230,0,0,4,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119262,186000509,220,0,0,'',0,0,119230,0,0,0,0,0,186000509,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119432,162005000,5,0,0,'',0,1,119480,0,0,65535,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119433,160040083,9,0,0,'',0,1,119480,0,0,65535,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119434,162005004,2,0,0,'',0,1,119480,0,0,65535,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119481,182400001,3501,0,0,'',0,0,119480,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119482,100050064,1,0,0,'',0,0,119480,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119483,115050122,1,0,0,'',0,0,119480,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119484,110650061,1,0,0,'',0,0,119480,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119485,113650061,1,0,0,'',0,0,119480,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119486,111650061,1,0,0,'',0,0,119480,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119487,114650061,1,0,0,'',0,0,119480,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119488,160020008,8,0,0,'',0,1,119480,0,0,65535,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119489,169300002,27,0,0,'',0,0,119480,0,0,65535,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119490,162005039,49,0,0,'',0,1,119480,0,0,65535,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119491,162005040,49,0,0,'',0,1,119480,0,0,65535,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119568,182400001,2017,0,0,'',0,0,119567,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119569,100050064,1,0,0,'',0,0,119567,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119570,115050122,1,0,0,'',0,0,119567,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119571,110650061,1,0,0,'',0,0,119567,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119572,113650061,1,0,0,'',0,0,119567,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119573,111650061,1,0,0,'',0,0,119567,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119574,114650061,1,0,0,'',0,0,119567,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119575,160020008,10,0,0,'',0,1,119567,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119576,169300002,30,0,0,'',0,0,119567,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119577,162005039,50,0,0,'',0,1,119567,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119578,162005040,50,0,0,'',0,1,119567,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(119594,162005000,3,0,0,'',0,1,119567,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(120068,182216252,1,0,0,'',0,0,119480,0,0,65535,0,0,182216252,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(120069,182010001,1,0,0,'',0,0,119480,0,0,65535,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(120642,182010002,1,0,0,'',0,0,119480,0,0,65535,0,0,182010002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(120643,160020001,1,0,0,'',0,1,119480,0,0,65535,0,0,160020001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(120644,182010004,1,0,0,'',0,0,119480,0,0,65535,0,0,182010004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_cooldowns`
--

DROP TABLE IF EXISTS `item_cooldowns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `item_cooldowns` (
  `player_id` int(11) NOT NULL,
  `delay_id` int(11) NOT NULL,
  `use_delay` int(10) unsigned NOT NULL,
  `reuse_time` bigint(13) NOT NULL,
  PRIMARY KEY (`player_id`,`delay_id`) USING BTREE,
  CONSTRAINT `item_cooldowns_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_cooldowns`
--

LOCK TABLES `item_cooldowns` WRITE;
/*!40000 ALTER TABLE `item_cooldowns` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_cooldowns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_stones`
--

DROP TABLE IF EXISTS `item_stones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `item_stones` (
  `item_unique_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `slot` int(2) NOT NULL,
  `category` int(2) NOT NULL DEFAULT 0,
  `polishNumber` int(11) NOT NULL DEFAULT 0,
  `polishCharge` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`item_unique_id`,`slot`,`category`) USING BTREE,
  CONSTRAINT `item_stones_ibfk_1` FOREIGN KEY (`item_unique_id`) REFERENCES `inventory` (`item_unique_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_stones`
--

LOCK TABLES `item_stones` WRITE;
/*!40000 ALTER TABLE `item_stones` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_stones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `legion_announcement_list`
--

DROP TABLE IF EXISTS `legion_announcement_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `legion_announcement_list` (
  `legion_id` int(11) NOT NULL,
  `announcement` varchar(256) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  KEY `legion_id` (`legion_id`) USING BTREE,
  CONSTRAINT `legion_announcement_list_ibfk_1` FOREIGN KEY (`legion_id`) REFERENCES `legions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `legion_announcement_list`
--

LOCK TABLES `legion_announcement_list` WRITE;
/*!40000 ALTER TABLE `legion_announcement_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `legion_announcement_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `legion_emblems`
--

DROP TABLE IF EXISTS `legion_emblems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `legion_emblems` (
  `legion_id` int(11) NOT NULL,
  `emblem_id` int(1) NOT NULL DEFAULT 0,
  `color_r` int(3) NOT NULL DEFAULT 0,
  `color_g` int(3) NOT NULL DEFAULT 0,
  `color_b` int(3) NOT NULL DEFAULT 0,
  `emblem_type` enum('DEFAULT','CUSTOM') NOT NULL DEFAULT 'DEFAULT',
  `emblem_data` longblob DEFAULT NULL,
  PRIMARY KEY (`legion_id`) USING BTREE,
  CONSTRAINT `legion_emblems_ibfk_1` FOREIGN KEY (`legion_id`) REFERENCES `legions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `legion_emblems`
--

LOCK TABLES `legion_emblems` WRITE;
/*!40000 ALTER TABLE `legion_emblems` DISABLE KEYS */;
/*!40000 ALTER TABLE `legion_emblems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `legion_history`
--

DROP TABLE IF EXISTS `legion_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `legion_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `legion_id` int(11) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `history_type` enum('CREATE','JOIN','KICK','APPOINTED','EMBLEM_REGISTER','EMBLEM_MODIFIED','ITEM_DEPOSIT','ITEM_WITHDRAW','KINAH_DEPOSIT','KINAH_WITHDRAW','LEVEL_UP') NOT NULL,
  `name` varchar(32) DEFAULT NULL,
  `tab_id` smallint(3) NOT NULL DEFAULT 0,
  `description` varchar(30) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `legion_id` (`legion_id`) USING BTREE,
  CONSTRAINT `legion_history_ibfk_1` FOREIGN KEY (`legion_id`) REFERENCES `legions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `legion_history`
--

LOCK TABLES `legion_history` WRITE;
/*!40000 ALTER TABLE `legion_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `legion_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `legion_join_requests`
--

DROP TABLE IF EXISTS `legion_join_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `legion_join_requests` (
  `legionId` int(11) NOT NULL DEFAULT 0,
  `playerId` int(11) NOT NULL DEFAULT 0,
  `playerName` varchar(64) NOT NULL DEFAULT '',
  `playerClassId` int(2) NOT NULL DEFAULT 0,
  `playerRaceId` int(2) NOT NULL DEFAULT 0,
  `playerLevel` int(4) NOT NULL DEFAULT 0,
  `playerGenderId` int(2) NOT NULL DEFAULT 0,
  `joinRequestMsg` varchar(40) NOT NULL DEFAULT '',
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`legionId`,`playerId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `legion_join_requests`
--

LOCK TABLES `legion_join_requests` WRITE;
/*!40000 ALTER TABLE `legion_join_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `legion_join_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `legion_members`
--

DROP TABLE IF EXISTS `legion_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `legion_members` (
  `legion_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `nickname` varchar(10) NOT NULL DEFAULT '',
  `rank` enum('BRIGADE_GENERAL','CENTURION','LEGIONARY','DEPUTY','VOLUNTEER') NOT NULL DEFAULT 'VOLUNTEER',
  `selfintro` varchar(32) DEFAULT '',
  `challenge_score` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`) USING BTREE,
  KEY `player_id` (`player_id`) USING BTREE,
  KEY `legion_id` (`legion_id`) USING BTREE,
  CONSTRAINT `legion_members_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `legion_members_ibfk_2` FOREIGN KEY (`legion_id`) REFERENCES `legions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `legion_members`
--

LOCK TABLES `legion_members` WRITE;
/*!40000 ALTER TABLE `legion_members` DISABLE KEYS */;
/*!40000 ALTER TABLE `legion_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `legions`
--

DROP TABLE IF EXISTS `legions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `legions` (
  `id` int(11) NOT NULL,
  `name` varchar(32) DEFAULT NULL,
  `level` int(1) NOT NULL DEFAULT 1,
  `contribution_points` bigint(20) NOT NULL DEFAULT 0,
  `deputy_permission` int(11) NOT NULL DEFAULT 7692,
  `centurion_permission` int(11) NOT NULL DEFAULT 7176,
  `legionary_permission` int(11) NOT NULL DEFAULT 6144,
  `volunteer_permission` int(11) NOT NULL DEFAULT 2048,
  `disband_time` int(11) NOT NULL DEFAULT 0,
  `rank_cp` int(11) NOT NULL DEFAULT 0,
  `rank_pos` int(11) NOT NULL DEFAULT 0,
  `old_rank_pos` int(11) NOT NULL DEFAULT 0,
  `world_owner` int(11) NOT NULL DEFAULT 0,
  `description` varchar(255) NOT NULL DEFAULT '',
  `joinType` int(1) NOT NULL DEFAULT 0,
  `minJoinLevel` int(3) NOT NULL DEFAULT 0,
  `territory` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name_unique` (`name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `legions`
--

LOCK TABLES `legions` WRITE;
/*!40000 ALTER TABLE `legions` DISABLE KEYS */;
/*!40000 ALTER TABLE `legions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lumiel_transform`
--

DROP TABLE IF EXISTS `lumiel_transform`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lumiel_transform` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `lumiel_id` int(11) NOT NULL,
  `points` bigint(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lumiel_transform`
--

LOCK TABLES `lumiel_transform` WRITE;
/*!40000 ALTER TABLE `lumiel_transform` DISABLE KEYS */;
INSERT INTO `lumiel_transform` VALUES
(1,119038,11,0),
(2,119038,14,0),
(3,119038,17,0),
(4,119480,11,0),
(5,119480,14,0),
(6,119480,17,0);
/*!40000 ALTER TABLE `lumiel_transform` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mail`
--

DROP TABLE IF EXISTS `mail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mail` (
  `mail_unique_id` int(11) NOT NULL,
  `mail_recipient_id` int(11) NOT NULL,
  `sender_name` varchar(26) NOT NULL,
  `mail_title` varchar(32) NOT NULL,
  `mail_message` varchar(1000) NOT NULL,
  `unread` tinyint(4) NOT NULL DEFAULT 1,
  `attached_item_id` int(11) NOT NULL,
  `attached_kinah_count` bigint(20) NOT NULL,
  `express` tinyint(4) NOT NULL DEFAULT 0,
  `recieved_time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`mail_unique_id`) USING BTREE,
  KEY `mail_recipient_id` (`mail_recipient_id`) USING BTREE,
  CONSTRAINT `FK_mail` FOREIGN KEY (`mail_recipient_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mail`
--

LOCK TABLES `mail` WRITE;
/*!40000 ALTER TABLE `mail` DISABLE KEYS */;
/*!40000 ALTER TABLE `mail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `network_ban`
--

DROP TABLE IF EXISTS `network_ban`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `network_ban` (
  `uniId` int(10) NOT NULL AUTO_INCREMENT,
  `ip` varchar(50) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `details` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`uniId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `network_ban`
--

LOCK TABLES `network_ban` WRITE;
/*!40000 ALTER TABLE `network_ban` DISABLE KEYS */;
/*!40000 ALTER TABLE `network_ban` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `old_names`
--

DROP TABLE IF EXISTS `old_names`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `old_names` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `old_name` varchar(50) NOT NULL,
  `new_name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `old_names`
--

LOCK TABLES `old_names` WRITE;
/*!40000 ALTER TABLE `old_names` DISABLE KEYS */;
/*!40000 ALTER TABLE `old_names` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `petitions`
--

DROP TABLE IF EXISTS `petitions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `petitions` (
  `id` bigint(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `type` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `add_data` varchar(255) DEFAULT NULL,
  `time` bigint(11) NOT NULL DEFAULT 0,
  `status` enum('PENDING','IN_PROGRESS','REPLIED') NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `petitions`
--

LOCK TABLES `petitions` WRITE;
/*!40000 ALTER TABLE `petitions` DISABLE KEYS */;
/*!40000 ALTER TABLE `petitions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_achievement_actions`
--

DROP TABLE IF EXISTS `player_achievement_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_achievement_actions` (
  `object_id` int(11) NOT NULL,
  `id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `state` tinyint(1) NOT NULL,
  `step` int(11) NOT NULL DEFAULT 0,
  `start_date` timestamp NULL DEFAULT NULL,
  `end_date` timestamp NULL DEFAULT NULL,
  `type` int(11) NOT NULL,
  `achievement_obj` int(11) NOT NULL,
  PRIMARY KEY (`object_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_achievement_actions`
--

LOCK TABLES `player_achievement_actions` WRITE;
/*!40000 ALTER TABLE `player_achievement_actions` DISABLE KEYS */;
INSERT INTO `player_achievement_actions` VALUES
(120055,5008,119480,1,0,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120054),
(120056,1017,119480,1,0,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120054),
(120057,2024,119480,1,0,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120054),
(120058,3047,119480,1,0,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120054),
(120059,2025,119480,1,0,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120054),
(120060,4009,119480,1,0,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120054),
(120062,5008,119480,2,1,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120061),
(120063,1017,119480,1,2,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120061),
(120064,2024,119480,1,6,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120061),
(120065,3047,119480,1,0,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120061),
(120066,2025,119480,1,0,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120061),
(120067,4009,119480,1,2,'2026-11-24 10:00:42','2026-11-25 07:00:00',1,120061);
/*!40000 ALTER TABLE `player_achievement_actions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_achievements`
--

DROP TABLE IF EXISTS `player_achievements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_achievements` (
  `object_id` int(11) NOT NULL,
  `id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `state` tinyint(1) NOT NULL,
  `step` int(11) NOT NULL DEFAULT 0,
  `type` int(11) NOT NULL,
  `start_date` timestamp NULL DEFAULT NULL,
  `end_date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`object_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_achievements`
--

LOCK TABLES `player_achievements` WRITE;
/*!40000 ALTER TABLE `player_achievements` DISABLE KEYS */;
INSERT INTO `player_achievements` VALUES
(120054,36,119480,1,0,1,'2026-11-24 10:00:42','2026-11-25 07:00:00'),
(120061,36,119480,1,1,1,'2026-11-24 10:00:42','2026-11-25 07:00:00');
/*!40000 ALTER TABLE `player_achievements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_appearance`
--

DROP TABLE IF EXISTS `player_appearance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_appearance` (
  `player_id` int(11) NOT NULL,
  `voice` int(11) NOT NULL,
  `skin_rgb` int(11) NOT NULL,
  `hair_rgb` int(11) NOT NULL,
  `eye_rgb` int(11) NOT NULL,
  `lip_rgb` int(11) NOT NULL,
  `face` int(11) NOT NULL,
  `hair` int(11) NOT NULL,
  `deco` int(11) NOT NULL,
  `tattoo` int(11) NOT NULL,
  `face_contour` int(11) NOT NULL,
  `expression` int(11) NOT NULL,
  `pupil_shape` int(11) NOT NULL,
  `remove_mane` int(11) NOT NULL,
  `right_eye_rgb` int(11) NOT NULL,
  `eye_lash_shape` int(11) NOT NULL,
  `jaw_line` int(11) NOT NULL,
  `forehead` int(11) NOT NULL,
  `eye_height` int(11) NOT NULL,
  `eye_space` int(11) NOT NULL,
  `eye_width` int(11) NOT NULL,
  `eye_size` int(11) NOT NULL,
  `eye_shape` int(11) NOT NULL,
  `eye_angle` int(11) NOT NULL,
  `brow_height` int(11) NOT NULL,
  `brow_angle` int(11) NOT NULL,
  `brow_shape` int(11) NOT NULL,
  `nose` int(11) NOT NULL,
  `nose_bridge` int(11) NOT NULL,
  `nose_width` int(11) NOT NULL,
  `nose_tip` int(11) NOT NULL,
  `cheek` int(11) NOT NULL,
  `lip_height` int(11) NOT NULL,
  `mouth_size` int(11) NOT NULL,
  `lip_size` int(11) NOT NULL,
  `smile` int(11) NOT NULL,
  `lip_shape` int(11) NOT NULL,
  `jaw_height` int(11) NOT NULL,
  `chin_jut` int(11) NOT NULL,
  `ear_shape` int(11) NOT NULL,
  `head_size` int(11) NOT NULL,
  `neck` int(11) NOT NULL,
  `neck_length` int(11) NOT NULL,
  `shoulder_size` int(11) NOT NULL,
  `torso` int(11) NOT NULL,
  `chest` int(11) NOT NULL,
  `waist` int(11) NOT NULL,
  `hips` int(11) NOT NULL,
  `arm_thickness` int(11) NOT NULL,
  `hand_size` int(11) NOT NULL,
  `leg_thickness` int(11) NOT NULL,
  `facial_rate` int(11) NOT NULL,
  `foot_size` int(11) NOT NULL,
  `arm_length` int(11) NOT NULL,
  `leg_length` int(11) NOT NULL,
  `shoulders` int(11) NOT NULL,
  `face_shape` int(11) NOT NULL,
  `pupil_size` int(11) NOT NULL,
  `upper_torso` int(11) NOT NULL,
  `fore_arm_thickness` int(11) NOT NULL,
  `hand_span` int(11) NOT NULL,
  `calf_thickness` int(11) NOT NULL,
  `height` float NOT NULL,
  PRIMARY KEY (`player_id`) USING BTREE,
  CONSTRAINT `player_id_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_appearance`
--

LOCK TABLES `player_appearance` WRITE;
/*!40000 ALTER TABLE `player_appearance` DISABLE KEYS */;
INSERT INTO `player_appearance` VALUES
(105325,0,13950968,2102302,12418951,10531027,22,18,0,0,0,0,19,1,12418951,2,16,0,25,36,16,133,0,37,46,0,40,196,0,25,0,177,50,133,14,165,0,138,10,9,249,10,247,231,0,37,249,10,7,236,254,0,243,249,1,0,0,0,0,0,0,253,1.04265),
(105507,0,13753592,5278935,14464699,14268126,14,51,2,0,0,0,6,1,14464699,2,0,0,0,0,0,0,0,0,167,0,17,0,0,0,0,0,0,163,0,131,178,0,0,0,251,255,247,243,254,0,0,0,0,0,0,0,0,254,0,249,0,0,0,0,0,0,0.969497),
(106016,0,14475765,16054778,15781834,12831716,9,2,0,0,0,0,4,1,15781834,3,100,0,56,143,151,162,135,135,10,0,18,201,33,37,143,171,0,16,10,156,25,133,0,0,249,10,247,231,0,37,249,10,7,236,254,9,243,249,1,0,0,0,0,0,0,253,1.04265),
(106259,0,12173287,13098233,1449237,9343722,36,4,0,0,5,0,15,1,1449237,3,5,16,80,177,180,163,6,137,71,24,10,135,18,26,134,16,20,33,175,6,1,137,4,129,251,255,247,243,254,0,0,0,0,0,0,255,0,254,0,249,38,0,0,0,0,0,0.969497),
(119038,0,13162229,2829099,13668009,12634595,19,15,0,0,0,0,3,1,9617313,2,135,142,158,1,138,18,148,16,159,5,164,192,0,7,7,0,40,165,190,142,67,151,36,0,251,255,247,243,254,0,0,0,0,0,0,2,0,254,0,249,0,0,0,0,0,0,0.969497),
(119230,0,12173287,13098233,1449237,9343722,36,4,0,0,5,0,15,1,1449237,3,5,16,80,177,180,163,6,137,71,24,10,135,18,26,134,16,20,33,175,6,1,137,4,129,251,255,247,243,254,0,0,0,0,0,0,255,0,254,0,249,38,0,0,0,0,0,0.969497),
(119480,0,14146800,8689093,14005430,15651575,14,31,0,0,0,0,6,1,14005430,2,1,0,0,0,0,145,0,143,142,155,62,16,0,31,153,143,156,17,0,158,50,5,44,143,251,255,247,243,254,0,0,0,0,0,0,243,0,254,0,249,0,0,0,0,0,0,0.969497),
(119567,0,14083577,16777215,14873057,14083309,18,24,2,0,0,0,19,1,14873057,3,0,0,37,138,143,138,143,177,0,148,168,165,0,18,133,135,56,146,28,156,0,133,135,156,249,10,247,231,0,37,249,10,7,236,254,254,243,249,1,0,0,0,0,0,0,253,1.04265);
/*!40000 ALTER TABLE `player_appearance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_bind_point`
--

DROP TABLE IF EXISTS `player_bind_point`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_bind_point` (
  `player_id` int(11) NOT NULL,
  `map_id` int(11) NOT NULL,
  `x` float NOT NULL,
  `y` float NOT NULL,
  `z` float NOT NULL,
  `heading` int(3) NOT NULL,
  PRIMARY KEY (`player_id`) USING BTREE,
  CONSTRAINT `player_bind_point_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_bind_point`
--

LOCK TABLES `player_bind_point` WRITE;
/*!40000 ALTER TABLE `player_bind_point` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_bind_point` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_collection_infos`
--

DROP TABLE IF EXISTS `player_collection_infos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_collection_infos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `type` enum('COMMON','ANCIENT','RELIC','EVENT') NOT NULL,
  `level` int(10) NOT NULL DEFAULT 1,
  `exp` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_collection_infos`
--

LOCK TABLES `player_collection_infos` WRITE;
/*!40000 ALTER TABLE `player_collection_infos` DISABLE KEYS */;
INSERT INTO `player_collection_infos` VALUES
(1,119038,'ANCIENT',1,0),
(2,119038,'EVENT',1,0),
(3,119038,'COMMON',1,0),
(4,119038,'RELIC',1,0),
(5,119480,'ANCIENT',1,0),
(6,119480,'COMMON',1,0),
(7,119480,'RELIC',1,0),
(8,119480,'EVENT',1,0);
/*!40000 ALTER TABLE `player_collection_infos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_collections`
--

DROP TABLE IF EXISTS `player_collections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_collections` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `collection_id` int(11) NOT NULL,
  `complete` tinyint(1) NOT NULL DEFAULT 0,
  `step` int(10) NOT NULL DEFAULT 0,
  `item1` tinyint(1) NOT NULL DEFAULT 0,
  `item2` tinyint(1) NOT NULL DEFAULT 0,
  `item3` tinyint(1) NOT NULL DEFAULT 0,
  `item4` tinyint(1) NOT NULL DEFAULT 0,
  `item5` tinyint(1) NOT NULL DEFAULT 0,
  `item6` tinyint(1) NOT NULL DEFAULT 0,
  `item7` tinyint(1) NOT NULL DEFAULT 0,
  `item8` tinyint(1) NOT NULL DEFAULT 0,
  `item9` tinyint(1) NOT NULL DEFAULT 0,
  `item10` tinyint(1) NOT NULL DEFAULT 0,
  `item11` tinyint(1) NOT NULL DEFAULT 0,
  `item12` tinyint(1) NOT NULL DEFAULT 0,
  `item13` tinyint(1) NOT NULL DEFAULT 0,
  `item14` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_collections`
--

LOCK TABLES `player_collections` WRITE;
/*!40000 ALTER TABLE `player_collections` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_collections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_cooldowns`
--

DROP TABLE IF EXISTS `player_cooldowns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_cooldowns` (
  `player_id` int(11) NOT NULL,
  `cooldown_id` int(6) NOT NULL,
  `reuse_delay` bigint(13) NOT NULL,
  PRIMARY KEY (`player_id`,`cooldown_id`) USING BTREE,
  CONSTRAINT `player_cooldowns_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_cooldowns`
--

LOCK TABLES `player_cooldowns` WRITE;
/*!40000 ALTER TABLE `player_cooldowns` DISABLE KEYS */;
INSERT INTO `player_cooldowns` VALUES
(105507,1150,1792613115678),
(106259,1150,1792867182798);
/*!40000 ALTER TABLE `player_cooldowns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_cp`
--

DROP TABLE IF EXISTS `player_cp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_cp` (
  `player_id` int(11) NOT NULL,
  `slot` int(11) NOT NULL,
  `point` int(3) NOT NULL,
  PRIMARY KEY (`player_id`,`slot`) USING BTREE,
  CONSTRAINT `player_cp_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_cp`
--

LOCK TABLES `player_cp` WRITE;
/*!40000 ALTER TABLE `player_cp` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_cp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_cubic`
--

DROP TABLE IF EXISTS `player_cubic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_cubic` (
  `player_id` int(11) NOT NULL,
  `cubic_id` int(11) NOT NULL,
  `rank` int(11) NOT NULL,
  `level` int(11) NOT NULL,
  `stat_value` int(11) NOT NULL,
  `category` int(11) NOT NULL,
  PRIMARY KEY (`player_id`,`cubic_id`) USING BTREE,
  CONSTRAINT `fk_player_cubic` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_cubic`
--

LOCK TABLES `player_cubic` WRITE;
/*!40000 ALTER TABLE `player_cubic` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_cubic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_effects`
--

DROP TABLE IF EXISTS `player_effects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_effects` (
  `player_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `skill_lvl` tinyint(4) NOT NULL,
  `current_time` int(11) NOT NULL,
  `end_time` bigint(13) NOT NULL,
  PRIMARY KEY (`player_id`,`skill_id`) USING BTREE,
  CONSTRAINT `player_effects_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_effects`
--

LOCK TABLES `player_effects` WRITE;
/*!40000 ALTER TABLE `player_effects` DISABLE KEYS */;
INSERT INTO `player_effects` VALUES
(119038,10465,3,1101567,1795283238603),
(119480,11675,1,349326,1795547311204);
/*!40000 ALTER TABLE `player_effects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_emotions`
--

DROP TABLE IF EXISTS `player_emotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_emotions` (
  `player_id` int(11) NOT NULL,
  `emotion` int(11) NOT NULL,
  `remaining` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`emotion`) USING BTREE,
  CONSTRAINT `player_emotions_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_emotions`
--

LOCK TABLES `player_emotions` WRITE;
/*!40000 ALTER TABLE `player_emotions` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_emotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_equipment_setting`
--

DROP TABLE IF EXISTS `player_equipment_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_equipment_setting` (
  `player_id` int(11) NOT NULL,
  `slot` int(255) NOT NULL,
  `display` tinyint(2) NOT NULL DEFAULT 0,
  `m_hand` int(21) NOT NULL DEFAULT 0,
  `s_hand` int(21) NOT NULL DEFAULT 0,
  `helmet` int(21) NOT NULL DEFAULT 0,
  `torso` int(21) NOT NULL DEFAULT 0,
  `glove` int(21) NOT NULL DEFAULT 0,
  `boots` int(21) NOT NULL DEFAULT 0,
  `earrings_left` int(21) NOT NULL DEFAULT 0,
  `earrings_right` int(21) NOT NULL DEFAULT 0,
  `ring_left` int(21) NOT NULL DEFAULT 0,
  `ring_right` int(21) NOT NULL DEFAULT 0,
  `necklace` int(21) NOT NULL DEFAULT 0,
  `shoulder` int(21) NOT NULL DEFAULT 0,
  `pants` int(21) NOT NULL DEFAULT 0,
  `powershard_left` int(21) NOT NULL DEFAULT 0,
  `powershard_right` int(21) NOT NULL DEFAULT 0,
  `wings` int(21) NOT NULL DEFAULT 0,
  `waist` int(21) NOT NULL DEFAULT 0,
  `m_off_hand` int(21) NOT NULL DEFAULT 0,
  `s_off_hand` int(21) NOT NULL DEFAULT 0,
  `plume` int(21) NOT NULL DEFAULT 0,
  `bracelet` int(21) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`slot`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_equipment_setting`
--

LOCK TABLES `player_equipment_setting` WRITE;
/*!40000 ALTER TABLE `player_equipment_setting` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_equipment_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_events_window`
--

DROP TABLE IF EXISTS `player_events_window`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_events_window` (
  `account_id` int(11) NOT NULL DEFAULT 0,
  `event_id` int(11) NOT NULL DEFAULT 0,
  `last_stamp` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `elapsed` int(11) NOT NULL DEFAULT 0,
  `reward_recived_count` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`account_id`,`event_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_events_window`
--

LOCK TABLES `player_events_window` WRITE;
/*!40000 ALTER TABLE `player_events_window` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_events_window` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_fame`
--

DROP TABLE IF EXISTS `player_fame`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_fame` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `fame_id` int(10) NOT NULL,
  `level` int(10) NOT NULL DEFAULT 1,
  `exp` bigint(30) NOT NULL DEFAULT 0,
  `exp_loss` bigint(30) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_fame`
--

LOCK TABLES `player_fame` WRITE;
/*!40000 ALTER TABLE `player_fame` DISABLE KEYS */;
INSERT INTO `player_fame` VALUES
(37,119038,1,1,0,0),
(38,119038,2,1,0,0),
(39,119038,3,1,0,0),
(40,119038,4,1,0,0),
(41,119038,5,1,0,0),
(42,119038,6,1,0,0),
(43,119038,7,1,0,0),
(44,119480,1,1,0,0),
(45,119480,2,1,0,0),
(46,119480,3,1,0,0),
(47,119480,4,1,0,0),
(48,119480,5,1,0,0),
(49,119480,6,1,0,0),
(50,119480,7,1,0,0);
/*!40000 ALTER TABLE `player_fame` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_game_stats`
--

DROP TABLE IF EXISTS `player_game_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_game_stats` (
  `player_id` int(11) NOT NULL,
  `defense_physic` int(11) NOT NULL DEFAULT 1,
  `block` int(11) NOT NULL DEFAULT 1,
  `parry` int(11) NOT NULL DEFAULT 1,
  `magical_critical` int(11) NOT NULL DEFAULT 1,
  `evasion` int(11) NOT NULL DEFAULT 1,
  `precision` int(11) NOT NULL DEFAULT 1,
  `attack` int(11) NOT NULL DEFAULT 1,
  `magical_precision` int(11) NOT NULL DEFAULT 1,
  `attack_speed` int(11) NOT NULL DEFAULT 1,
  `magical_resist` int(11) NOT NULL DEFAULT 1,
  `magical_attack` int(11) NOT NULL DEFAULT 1,
  `main_hand_magical_attack` int(11) NOT NULL DEFAULT 1,
  `off_hand_magical_attack` int(11) NOT NULL DEFAULT 1,
  `physical_critical` int(11) NOT NULL DEFAULT 1,
  `attack_range` int(11) NOT NULL DEFAULT 1,
  `magical_defense` int(11) NOT NULL DEFAULT 1,
  `agility` int(11) NOT NULL DEFAULT 1,
  `knowledge` int(11) NOT NULL DEFAULT 1,
  `will` int(11) NOT NULL DEFAULT 1,
  `magical_boost` int(11) NOT NULL DEFAULT 1,
  `magical_boost_resist` int(11) NOT NULL DEFAULT 1,
  `physical_critical_resist` int(11) NOT NULL DEFAULT 1,
  `magical_critical_resist` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`player_id`) USING BTREE,
  CONSTRAINT `player_game_stats` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_game_stats`
--

LOCK TABLES `player_game_stats` WRITE;
/*!40000 ALTER TABLE `player_game_stats` DISABLE KEYS */;
INSERT INTO `player_game_stats` VALUES
(105325,392,210,583,50,210,100,115,464,2400,0,0,0,0,0,2000,137,100,90,105,0,0,90,0),
(105507,366,406,302,50,186,100,115,160,1400,0,0,0,0,0,1500,135,100,90,105,0,0,90,0),
(106016,396,447,326,50,210,100,115,189,1400,0,0,0,0,0,1500,135,100,90,105,0,0,90,0),
(106259,396,447,326,50,210,100,115,189,1400,0,0,0,0,0,1500,135,100,90,105,0,0,90,0),
(119038,366,381,277,50,161,100,110,132,1400,0,0,0,0,0,1500,135,100,90,90,0,0,90,50),
(119230,139,74,110,50,74,100,95,55,2400,0,377,377,0,0,25000,146,100,100,110,0,0,90,50),
(119480,366,381,277,50,161,100,110,132,1400,0,0,0,0,0,1500,135,100,90,90,95,0,90,50),
(119567,336,356,172,50,136,100,110,103,1400,0,0,0,0,0,1500,135,100,90,90,0,0,90,50);
/*!40000 ALTER TABLE `player_game_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_life_stats`
--

DROP TABLE IF EXISTS `player_life_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_life_stats` (
  `player_id` int(11) NOT NULL,
  `hp` int(11) NOT NULL DEFAULT 1,
  `mp` int(11) NOT NULL DEFAULT 1,
  `fp` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`player_id`) USING BTREE,
  CONSTRAINT `FK_player_life_stats` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_life_stats`
--

LOCK TABLES `player_life_stats` WRITE;
/*!40000 ALTER TABLE `player_life_stats` DISABLE KEYS */;
INSERT INTO `player_life_stats` VALUES
(105325,1351,1042,120),
(105507,1331,915,120),
(106016,1496,1055,120),
(106259,1496,1055,120),
(119038,1122,715,120),
(119230,453,417,120),
(119480,1562,715,120),
(119567,954,575,120);
/*!40000 ALTER TABLE `player_life_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_luna_shop`
--

DROP TABLE IF EXISTS `player_luna_shop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_luna_shop` (
  `player_id` int(10) NOT NULL,
  `free_under` tinyint(1) NOT NULL,
  `free_munition` tinyint(1) NOT NULL,
  `free_chest` tinyint(1) NOT NULL,
  PRIMARY KEY (`player_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_luna_shop`
--

LOCK TABLES `player_luna_shop` WRITE;
/*!40000 ALTER TABLE `player_luna_shop` DISABLE KEYS */;
INSERT INTO `player_luna_shop` VALUES
(119480,1,1,1);
/*!40000 ALTER TABLE `player_luna_shop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_macrosses`
--

DROP TABLE IF EXISTS `player_macrosses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_macrosses` (
  `player_id` int(11) NOT NULL,
  `order` int(3) NOT NULL,
  `macro` text NOT NULL,
  UNIQUE KEY `main` (`player_id`,`order`) USING BTREE,
  CONSTRAINT `player_macrosses_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_macrosses`
--

LOCK TABLES `player_macrosses` WRITE;
/*!40000 ALTER TABLE `player_macrosses` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_macrosses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_minions`
--

DROP TABLE IF EXISTS `player_minions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_minions` (
  `player_id` int(11) NOT NULL,
  `object_id` int(11) NOT NULL AUTO_INCREMENT,
  `minion_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `grade` varchar(11) NOT NULL,
  `level` varchar(11) NOT NULL,
  `birthday` timestamp NOT NULL DEFAULT current_timestamp(),
  `growth_points` int(11) NOT NULL DEFAULT 0,
  `is_lock` bigint(1) NOT NULL DEFAULT 1,
  `despawn_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`object_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=106267 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_minions`
--

LOCK TABLES `player_minions` WRITE;
/*!40000 ALTER TABLE `player_minions` DISABLE KEYS */;
INSERT INTO `player_minions` VALUES
(105325,106266,980010,'Kerubar','D','1','2026-10-21 21:20:16',0,1,'2026-10-21 21:20:16');
/*!40000 ALTER TABLE `player_minions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_monsterbook`
--

DROP TABLE IF EXISTS `player_monsterbook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_monsterbook` (
  `player_id` int(11) NOT NULL,
  `id` int(11) NOT NULL,
  `kill_count` int(11) NOT NULL,
  `level` int(11) NOT NULL,
  `claim_reward` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`id`) USING BTREE,
  CONSTRAINT `fk_player_monsterbook` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_monsterbook`
--

LOCK TABLES `player_monsterbook` WRITE;
/*!40000 ALTER TABLE `player_monsterbook` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_monsterbook` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_motions`
--

DROP TABLE IF EXISTS `player_motions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_motions` (
  `player_id` int(11) NOT NULL,
  `motion_id` int(3) NOT NULL,
  `time` int(11) NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`motion_id`) USING BTREE,
  CONSTRAINT `motions_player_id_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_motions`
--

LOCK TABLES `player_motions` WRITE;
/*!40000 ALTER TABLE `player_motions` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_motions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_npc_factions`
--

DROP TABLE IF EXISTS `player_npc_factions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_npc_factions` (
  `player_id` int(11) NOT NULL,
  `faction_id` int(2) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `time` int(11) NOT NULL,
  `state` enum('NOTING','START','COMPLETE') NOT NULL DEFAULT 'NOTING',
  `quest_id` int(6) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`faction_id`) USING BTREE,
  CONSTRAINT `player_npc_factions_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_npc_factions`
--

LOCK TABLES `player_npc_factions` WRITE;
/*!40000 ALTER TABLE `player_npc_factions` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_npc_factions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_passkey`
--

DROP TABLE IF EXISTS `player_passkey`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_passkey` (
  `account_id` int(11) NOT NULL,
  `passkey` varchar(32) NOT NULL DEFAULT '',
  PRIMARY KEY (`account_id`,`passkey`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_passkey`
--

LOCK TABLES `player_passkey` WRITE;
/*!40000 ALTER TABLE `player_passkey` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_passkey` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_pets`
--

DROP TABLE IF EXISTS `player_pets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_pets` (
  `id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `template_id` int(11) NOT NULL,
  `decoration` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `hungry_level` tinyint(4) NOT NULL DEFAULT 0,
  `feed_progress` int(11) NOT NULL DEFAULT 0,
  `reuse_time` bigint(20) NOT NULL DEFAULT 0,
  `birthday` timestamp NOT NULL DEFAULT current_timestamp(),
  `mood_started` bigint(20) NOT NULL DEFAULT 0,
  `counter` int(11) NOT NULL DEFAULT 0,
  `mood_cd_started` bigint(20) NOT NULL DEFAULT 0,
  `gift_cd_started` bigint(20) NOT NULL DEFAULT 0,
  `dopings` varchar(80) DEFAULT NULL,
  `despawn_time` timestamp NULL DEFAULT NULL,
  `expire_time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_pets`
--

LOCK TABLES `player_pets` WRITE;
/*!40000 ALTER TABLE `player_pets` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_pets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_punishments`
--

DROP TABLE IF EXISTS `player_punishments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_punishments` (
  `player_id` int(11) NOT NULL,
  `punishment_type` enum('PRISON','GATHER','CHARBAN') NOT NULL,
  `start_time` int(10) unsigned DEFAULT 0,
  `duration` int(10) unsigned DEFAULT 0,
  `reason` text DEFAULT NULL,
  PRIMARY KEY (`player_id`,`punishment_type`) USING BTREE,
  CONSTRAINT `player_punishments_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_punishments`
--

LOCK TABLES `player_punishments` WRITE;
/*!40000 ALTER TABLE `player_punishments` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_punishments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_quests`
--

DROP TABLE IF EXISTS `player_quests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_quests` (
  `player_id` int(11) NOT NULL,
  `quest_id` int(10) unsigned NOT NULL DEFAULT 0,
  `status` varchar(10) NOT NULL DEFAULT 'NONE',
  `quest_vars` int(10) unsigned NOT NULL DEFAULT 0,
  `complete_count` int(3) unsigned NOT NULL DEFAULT 0,
  `next_repeat_time` timestamp NULL DEFAULT NULL,
  `reward` smallint(3) DEFAULT NULL,
  `complete_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`player_id`,`quest_id`) USING BTREE,
  CONSTRAINT `player_quests_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_quests`
--

LOCK TABLES `player_quests` WRITE;
/*!40000 ALTER TABLE `player_quests` DISABLE KEYS */;
INSERT INTO `player_quests` VALUES
(105325,1000,'COMPLETE',0,1,NULL,0,'2026-08-18 14:54:43'),
(105325,1006,'COMPLETE',0,1,NULL,0,'2026-10-21 20:59:08'),
(105325,1920,'LOCKED',0,0,NULL,0,NULL),
(105325,1921,'LOCKED',0,0,NULL,0,NULL),
(105325,1922,'LOCKED',0,0,NULL,0,NULL),
(105325,60000,'COMPLETE',0,1,NULL,0,'2026-09-06 01:29:43'),
(105325,60001,'COMPLETE',0,1,NULL,0,'2026-09-06 01:30:29'),
(105325,60003,'COMPLETE',0,1,NULL,0,'2026-09-06 01:30:59'),
(105325,60004,'COMPLETE',0,1,NULL,0,'2026-09-06 01:31:17'),
(105325,60005,'COMPLETE',0,1,NULL,0,'2026-09-06 01:33:00'),
(105325,60006,'COMPLETE',0,1,NULL,0,'2026-09-06 01:35:43'),
(105325,60007,'COMPLETE',0,1,NULL,0,'2026-09-06 01:38:16'),
(105325,60008,'COMPLETE',0,1,NULL,0,'2026-09-06 01:38:47'),
(105325,60009,'COMPLETE',0,1,NULL,0,'2026-09-06 01:48:04'),
(105325,60100,'COMPLETE',0,1,NULL,0,'2026-10-21 21:05:52'),
(105325,60101,'START',3,0,NULL,0,NULL),
(105325,60200,'START',0,0,NULL,0,NULL),
(105325,61100,'NONE',0,0,NULL,0,NULL),
(105325,61101,'COMPLETE',0,1,NULL,0,'2026-09-06 01:41:55'),
(105325,61102,'COMPLETE',0,1,NULL,0,'2026-09-06 01:44:38'),
(105325,90001,'COMPLETE',0,0,NULL,0,'2026-10-21 21:01:24'),
(105507,1000,'COMPLETE',0,1,NULL,0,'2026-10-21 22:17:28'),
(105507,1006,'COMPLETE',0,1,NULL,0,'2026-10-21 22:51:32'),
(105507,1920,'LOCKED',0,0,NULL,0,NULL),
(105507,1921,'LOCKED',0,0,NULL,0,NULL),
(105507,1922,'LOCKED',0,0,NULL,0,NULL),
(105507,60000,'COMPLETE',0,1,NULL,0,'2026-10-21 22:17:54'),
(105507,60001,'COMPLETE',0,1,NULL,0,'2026-10-21 22:18:37'),
(105507,60003,'COMPLETE',0,1,NULL,0,'2026-10-21 22:19:33'),
(105507,60004,'COMPLETE',0,1,NULL,0,'2026-10-21 22:19:49'),
(105507,60005,'COMPLETE',0,1,NULL,0,'2026-10-21 22:22:46'),
(105507,60006,'COMPLETE',0,1,NULL,0,'2026-10-21 22:24:57'),
(105507,60007,'COMPLETE',0,1,NULL,0,'2026-10-21 22:28:09'),
(105507,60008,'COMPLETE',0,1,NULL,0,'2026-10-21 22:28:37'),
(105507,60009,'COMPLETE',0,1,NULL,0,'2026-10-21 22:39:09'),
(105507,60100,'START',2,0,NULL,0,NULL),
(105507,60101,'LOCKED',0,0,NULL,0,NULL),
(105507,61100,'COMPLETE',0,1,NULL,0,'2026-10-21 22:37:51'),
(105507,61101,'COMPLETE',0,1,NULL,0,'2026-10-21 22:33:21'),
(105507,90001,'START',0,0,NULL,0,NULL),
(106016,1000,'COMPLETE',0,1,NULL,0,'2026-10-19 00:05:36'),
(106016,1006,'COMPLETE',0,1,NULL,0,'2026-10-19 18:11:13'),
(106016,1920,'LOCKED',0,0,NULL,0,NULL),
(106016,1921,'LOCKED',0,0,NULL,0,NULL),
(106016,1922,'LOCKED',0,0,NULL,0,NULL),
(106016,14043,'LOCKED',0,0,NULL,0,NULL),
(106016,15546,'LOCKED',0,0,NULL,0,NULL),
(106016,60000,'COMPLETE',0,1,NULL,0,'2026-10-19 00:39:34'),
(106016,60001,'COMPLETE',0,1,NULL,0,'2026-10-19 00:40:24'),
(106016,60003,'COMPLETE',0,1,NULL,0,'2026-10-19 00:40:51'),
(106016,60004,'COMPLETE',0,1,NULL,0,'2026-10-19 00:41:03'),
(106016,60005,'COMPLETE',0,1,NULL,0,'2026-10-19 00:43:33'),
(106016,60006,'COMPLETE',0,1,NULL,0,'2026-10-19 00:45:42'),
(106016,60007,'COMPLETE',0,1,NULL,0,'2026-10-19 00:49:17'),
(106016,60008,'COMPLETE',0,1,NULL,0,'2026-10-19 00:49:44'),
(106016,60009,'COMPLETE',0,1,NULL,0,'2026-10-19 01:21:39'),
(106016,60100,'COMPLETE',0,1,NULL,0,'2026-10-19 18:15:04'),
(106016,60101,'COMPLETE',0,1,NULL,0,'2026-10-19 19:47:09'),
(106016,60110,'LOCKED',0,0,NULL,0,NULL),
(106016,60200,'COMPLETE',0,1,NULL,0,'2026-10-19 19:48:28'),
(106016,60201,'LOCKED',0,0,NULL,0,NULL),
(106016,60202,'LOCKED',0,0,NULL,0,NULL),
(106016,60203,'LOCKED',0,0,NULL,0,NULL),
(106016,60204,'LOCKED',0,0,NULL,0,NULL),
(106016,60205,'LOCKED',0,0,NULL,0,NULL),
(106016,60206,'LOCKED',0,0,NULL,0,NULL),
(106016,60207,'LOCKED',0,0,NULL,0,NULL),
(106016,60208,'LOCKED',0,0,NULL,0,NULL),
(106016,61100,'COMPLETE',0,1,NULL,0,'2026-10-19 01:21:25'),
(106016,61101,'COMPLETE',0,1,NULL,0,'2026-10-19 00:53:02'),
(106016,61102,'COMPLETE',0,1,NULL,0,'2026-10-19 00:55:25'),
(106016,61601,'START',0,0,NULL,0,NULL),
(106016,61603,'LOCKED',0,0,NULL,0,NULL),
(106016,61623,'COMPLETE',0,1,NULL,0,'2026-10-19 21:12:49'),
(106016,90001,'COMPLETE',0,0,NULL,0,'2026-10-19 18:17:36'),
(106259,1000,'COMPLETE',0,1,NULL,0,'2026-10-24 20:58:04'),
(106259,1006,'COMPLETE',0,1,NULL,0,'2026-10-24 21:24:11'),
(106259,1920,'LOCKED',0,0,NULL,0,NULL),
(106259,1921,'LOCKED',0,0,NULL,0,NULL),
(106259,1922,'LOCKED',0,0,NULL,0,NULL),
(106259,19900,'START',0,0,NULL,0,NULL),
(106259,60000,'COMPLETE',0,1,NULL,0,'2026-10-24 20:58:39'),
(106259,60001,'COMPLETE',0,1,NULL,0,'2026-10-24 20:59:22'),
(106259,60003,'COMPLETE',0,1,NULL,0,'2026-10-24 20:59:48'),
(106259,60004,'COMPLETE',0,1,NULL,0,'2026-10-24 21:00:02'),
(106259,60005,'COMPLETE',0,1,NULL,0,'2026-10-24 21:02:56'),
(106259,60006,'COMPLETE',0,1,NULL,0,'2026-10-24 21:04:41'),
(106259,60007,'COMPLETE',0,1,NULL,0,'2026-10-24 21:07:19'),
(106259,60008,'COMPLETE',0,1,NULL,0,'2026-10-24 21:07:45'),
(106259,60009,'COMPLETE',0,1,NULL,0,'2026-10-24 21:17:43'),
(106259,60100,'COMPLETE',0,1,NULL,0,'2026-10-24 21:29:36'),
(106259,60101,'START',0,0,NULL,0,NULL),
(106259,60200,'START',0,0,NULL,0,NULL),
(106259,61100,'COMPLETE',0,1,NULL,0,'2026-10-24 21:14:21'),
(106259,61101,'COMPLETE',0,1,NULL,0,'2026-10-24 21:11:12'),
(106259,61102,'COMPLETE',0,1,NULL,0,'2026-10-24 21:14:05'),
(106259,90001,'COMPLETE',0,0,NULL,0,'2026-10-24 21:26:18'),
(119038,1920,'LOCKED',0,0,NULL,0,NULL),
(119038,1921,'LOCKED',0,0,NULL,0,NULL),
(119038,1922,'LOCKED',0,0,NULL,0,NULL),
(119038,60000,'COMPLETE',0,1,NULL,0,'2026-11-21 17:22:57'),
(119038,60001,'START',1,0,NULL,0,NULL),
(119038,60003,'LOCKED',0,0,NULL,0,NULL),
(119038,60004,'LOCKED',0,0,NULL,0,NULL),
(119038,60005,'LOCKED',0,0,NULL,0,NULL),
(119038,60006,'LOCKED',0,0,NULL,0,NULL),
(119038,60007,'LOCKED',0,0,NULL,0,NULL),
(119038,60008,'LOCKED',0,0,NULL,0,NULL),
(119038,60009,'LOCKED',0,0,NULL,0,NULL),
(119230,60000,'START',0,0,NULL,0,NULL),
(119480,1920,'LOCKED',0,0,NULL,0,NULL),
(119480,1921,'LOCKED',0,0,NULL,0,NULL),
(119480,1922,'LOCKED',0,0,NULL,0,NULL),
(119480,60000,'COMPLETE',0,1,NULL,0,'2026-11-22 17:15:25'),
(119480,60001,'COMPLETE',0,1,NULL,0,'2026-11-22 21:02:55'),
(119480,60003,'COMPLETE',0,1,NULL,0,'2026-11-22 21:03:08'),
(119480,60004,'COMPLETE',0,1,NULL,0,'2026-11-22 21:03:28'),
(119480,60005,'COMPLETE',0,1,NULL,0,'2026-11-22 21:07:26'),
(119480,60006,'COMPLETE',0,1,NULL,0,'2026-11-23 21:23:47'),
(119480,60007,'COMPLETE',0,1,NULL,0,'2026-11-24 18:59:32'),
(119480,60008,'COMPLETE',0,1,NULL,0,'2026-11-24 19:00:21'),
(119480,60009,'START',1,0,NULL,0,NULL),
(119567,1000,'COMPLETE',0,1,NULL,0,'2026-10-28 23:44:52'),
(119567,1920,'LOCKED',0,0,NULL,0,NULL),
(119567,1921,'LOCKED',0,0,NULL,0,NULL),
(119567,1922,'LOCKED',0,0,NULL,0,NULL),
(119567,60000,'COMPLETE',0,1,NULL,0,'2026-10-28 23:45:13'),
(119567,60001,'COMPLETE',0,1,NULL,0,'2026-10-28 23:45:54'),
(119567,60003,'COMPLETE',0,1,NULL,0,'2026-11-01 01:04:37'),
(119567,60004,'COMPLETE',0,1,NULL,0,'2026-11-01 01:04:58'),
(119567,60005,'COMPLETE',0,1,NULL,0,'2026-11-01 01:08:51'),
(119567,60006,'COMPLETE',0,1,NULL,0,'2026-11-01 01:10:54'),
(119567,60007,'REWARD',4,0,NULL,0,NULL),
(119567,60008,'LOCKED',0,0,NULL,0,NULL),
(119567,60009,'LOCKED',0,0,NULL,0,NULL);
/*!40000 ALTER TABLE `player_quests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_ranking`
--

DROP TABLE IF EXISTS `player_ranking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_ranking` (
  `player_id` int(10) NOT NULL,
  `table_id` int(10) NOT NULL,
  `rank` int(10) NOT NULL DEFAULT 0,
  `last_rank` int(10) NOT NULL DEFAULT 0,
  `points` int(10) NOT NULL DEFAULT 0,
  `last_points` int(10) NOT NULL DEFAULT 0,
  `high_points` int(10) NOT NULL DEFAULT 0,
  `low_points` int(10) NOT NULL DEFAULT 0,
  `position_match` int(10) NOT NULL DEFAULT 5,
  PRIMARY KEY (`player_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_ranking`
--

LOCK TABLES `player_ranking` WRITE;
/*!40000 ALTER TABLE `player_ranking` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_ranking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_recipes`
--

DROP TABLE IF EXISTS `player_recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_recipes` (
  `player_id` int(11) NOT NULL,
  `recipe_id` int(11) NOT NULL,
  `production_limit` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`recipe_id`) USING BTREE,
  CONSTRAINT `player_recipes_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_recipes`
--

LOCK TABLES `player_recipes` WRITE;
/*!40000 ALTER TABLE `player_recipes` DISABLE KEYS */;
INSERT INTO `player_recipes` VALUES
(105325,155000001,0),
(105325,155000002,0),
(105325,155000005,0),
(105507,155000001,0),
(105507,155000002,0),
(105507,155000005,0),
(106016,155000001,0),
(106016,155000002,0),
(106016,155000005,0),
(106259,155000001,0),
(106259,155000002,0),
(106259,155000005,0);
/*!40000 ALTER TABLE `player_recipes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_registered_items`
--

DROP TABLE IF EXISTS `player_registered_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_registered_items` (
  `player_id` int(10) NOT NULL,
  `item_unique_id` int(10) NOT NULL,
  `item_id` int(10) NOT NULL,
  `expire_time` int(20) DEFAULT NULL,
  `color` int(11) DEFAULT NULL,
  `color_expires` int(11) NOT NULL DEFAULT 0,
  `owner_use_count` int(10) NOT NULL DEFAULT 0,
  `visitor_use_count` int(10) NOT NULL DEFAULT 0,
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  `z` float NOT NULL DEFAULT 0,
  `h` smallint(3) DEFAULT NULL,
  `area` enum('NONE','INTERIOR','EXTERIOR','ALL','DECOR') NOT NULL DEFAULT 'NONE',
  `floor` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`item_unique_id`,`item_id`) USING BTREE,
  CONSTRAINT `player_regitems_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_registered_items`
--

LOCK TABLES `player_registered_items` WRITE;
/*!40000 ALTER TABLE `player_registered_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_registered_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_settings`
--

DROP TABLE IF EXISTS `player_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_settings` (
  `player_id` int(11) NOT NULL,
  `settings_type` tinyint(1) NOT NULL,
  `settings` blob NOT NULL,
  PRIMARY KEY (`player_id`,`settings_type`) USING BTREE,
  CONSTRAINT `ps_pl_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_settings`
--

LOCK TABLES `player_settings` WRITE;
/*!40000 ALTER TABLE `player_settings` DISABLE KEYS */;
INSERT INTO `player_settings` VALUES
(105325,-2,0x30),
(105325,-1,0x30),
(105325,0,0xCD110000866E0000789CCD5DDB72E3B811455E53957F98DAF74D44F05EB599ADD99971DEF2B2C9B3CBB6E44B9992155B1AAFF7ABF30901BAD1B8110D829E7D48A966449107E7808D06D0B890FEAFF893F849FC2C7E137B31890FE29BD88967F1221EC4933888BF8B1F4425FE2A36EAFB83BA721037EAFC565D3D883BB8FA6FF12F71217E54A84EFDFA597C147F117F568C4FE2284E86E5C59EBD12D7E24DFD7E1197E2565D7B56984B60D3BF2E559A27404BF51994EA4FE26FC56948E1ACAEEBF3677576A7BE75FA177566822B78E6080CFAD75EA5BC55672640A3DE7A8672ED9DB2F4F7AACF39CAF5B5DAFE0FCB498E8DCB93FE7502A55728CD49F9932EC5499D7B039F41C6F27CAD67C4BC5D2BB4F61DED4FAFEACA15F8D261A6C8E38847FBE61DE4EC0E940EEA48EB9C546ECE96854321CB0DD8F252FDBB52B6BC845AA635756DD0E9F9EB61FAA3FA3E981A82B559E7FB1E2CF3207E879CEBBB8BEF727DFA125D3A7A00DC5AD579EA50F3194AFE52B11D1572A76C125B2B85208E7BF0DB3D20B0A5D2F78956D577FBA65AA08FAA6543BE32743977E5E5B50C5DCE2D15BA2EE696ABB86B856E8AB9EB55DC8D42B7C5DCCD2AEE56A1BB62EE761577A7D07D3177B78ABB57E8A198BB5FC53D28F458CC3DACE21EA1EE6C8AD9C7887D52E76FC463A2C508AFFA69F60A75A7BE6FA097D2BC1F5574E27FBEA8CF27F5F9A28EA52A8916628D4F2A9FFAAAFEF68F37EAFA6775DF5F945D4775F4557D7F51DFA33AF7551D55EAA3B1BFA8EF5FBEF3F8B3F2E72F5E4E7D8CCECD67A58DC7127286C7BDBA8771763CA87C5FD8B31736A57FBC311F3ABE487E7CFE3FE613E7E18FE4FEFFFB687FD9A812FB6CEF7713F9987FEC63421EE7B7299BF9E7F058FB6BA3BCE7CB2C0F6B7CB2577EF44979D385E2F2391BC5F755FDEF7C12751BF57B00FC4580F7F3E7EA70AAB6FAB5F90411A7C3E9F6E2127A59AD3F063D058F5D66C49EB8559F719131EE87D328098C15D49E25C6B8F74DA36A68A9FB45B6B8BF4DA374CFB959E48AFBD734AA2DE28AFBD334AA2BE28AFBCF1835C1E84097FD8FCA66DAF77A5516BACDD6FF3A65A30D94769DB5A76359D6AA665A237854A3D47AF86E0BB4967C0B51123C417B57A3EEA053FF0F7027FACE06A819BA16D659CF734CCB7AB5B937DD4FD6A0A4FB9F1AD45AD0EAE1EEAA209AE5B9961597BCD3A196B996BCD3A196B996BCD3A1525C073B56AEC407756DAB7EEB6B7A1685C6893FA8B4FF8496700F31CF5CCB6759D291599DCF4A67AF52E8AB391DCE4B1CA2CEEAFC03C6606735FECAA9709EE1104D5625C7CD798A43B4EFE6E63CC721BA7773739EF402A3F157E303FE1C430E976792854C9C3738445DC8C495B843344CEC9F46E6B9DA622EAE441DA22BE6E24AD0CD49BDC0B93DCC9D6DA21981657439773CDBB08C2EE796ABB8390F4AA3EB55DC9C4FA5D1CD2A6ECEC7D2E8761537E7736974B78A3BF6C1579863DB1A0F7D56F81B7132FEE4F76E395C095F55C817FB1A8793857CB17F71B8BA902FF6290E17472D395C095F1CB9E470257C71F492C3F17C2F3007BC33733B0D449D15C4811CB34BE158AF60FD487B2AFE7A80F9A017F1A88E2698E78D7B90E5142976BD42A0EBC6646A45093F9FC657D096BA8579AC536415C7C861621E5AC1D263058CE9B53D9B88295CE7BA81E84DCF9A3FDB35103D8AD66DC071767F792C326ED5191DC5BAF515DDC33DA873F315913C36E4C308F364EC7967A3417747951929E9FBAE8C05CB53876A5BF08D49BC091D973FC0BA21CD37528A11AC3CC058AD0BD44A52C77A3BF10DBC8770CE63F48CE7C17A975F869B48F53D1C613E7025EE014A4197B3BF965AC11C9E04EB86F7CBA78AD9F598E406CAC0959AB6E000B33C6D546A297CC87807A3A56BF01B7FADD8E71F61BCD9C03C4A13F02FA78ED5CE7097DBC02E38BFDB98D16CC83FC7878CD8C29DD5FF9399C50E992BB07B6DC7FD25E9E60ADFA0F469863C2C539DEB1134BA9902972E56C0F5509A819B4C1F10DB52420DEDC0833AB316B1962354D6A3DB1BA8CB0EF163E443294CCC822B0AA1E5F51C08E6B48FF86274C8F6645668D37534BE1AA6C5B6F5A46CBD87F60AFB41E7C91D785A07390B79F3296315DC9B412BB038CE085BD201764EE07CD318292DA58ED570FD7C07EBBEF16E0BED111BA89768EF5029973254F90FF452613DA8A085466B555129A6F021A3DF76C68C2DF432616E53788E710725E4FBDB006D9F9E5D8FDB283E55CCFE06F7A3BD730FF5F61CE4BC87F94A9C4D1C22855CCA5085FA7CED658F02F7EF847EA3D92BE341BE4A3EE55CE50D3CEDC4B48BB55188BD339F32567986DEF0C5F4337BB343E331D0EAA1BC7B58E1EB22ADE5F4A1E2D9EB9BFD1A80BDAA8439655F21850F195FA1F6851E8ABE39429FE7B3C558623A433DD62DAFB6D80DE45FB7705B8832E3882D8F26CE3713639F05AECCBA961DD767709D041997B0C8B9833AAB23CDBDE9952EA3887B939D21FB157CE283E91D4AD8CA95F333B1A42C0B95AB15CAF9B95952AE0B95E50AE5FC6C2D293785CAF50AE5FC0C2E29B785CACD0AE5FCFC2E297785CAED0AE5FCEC2F29F785CADD0AE5BE48792854EE3DE517E8CDFCDEE7D2F63FE1C873094B8CBF99FD5FDBA075A6112BE647F73FC759BBB62EADAF87D1098EAE7690FA207077CA0DB4881B8F7F098BBC3A67DF04EE93C3FD9138ABF2000C38D7BF8421A607189FEF604C86BB1AB7916D390C313C9996F909C6E8549EB477F60867636B96A6721A34CABB839CE978B28AFA4809A3CF11FA7ED2C8A7CAB1CB77B1CB42F6FA5DEC75217BF32EF626CBEED61A6E21EABE33EC315F1A877C77502BAFED98173DEA64E231AA094B28E2722367A7E98FD1297725C83927CE75BB3CCDAF609A7B8843B650BFAEA015D4B9D57B669F675E9FC73ABE33CC061D4C84F702F5F609623DDC21BB532C4763A32DC447BAD66C6D6EBF8F83F27136774B768FEF25BE8EE970DE01F7D19E4C1BE68FA528E6C631CD57F18BDD87A459CB533BB5780EC2EDD8739C3C86E771EBA3F9B8F18BFABE8519CA097ABACFEAE8DA586989B74C3F1F3D921E45AE4B5C659A4B6BFAA4290B3465A1663E62749A7581665DA8998F159D6653A0D9146AE6A344A7D91668B6859AF9F8D06976059A5D5693DA58DAA99CC7F03C610B9C431007C57DBA76E3ECB08B5C70DE4FCF6F5049E6D1C8F928F45EFE636154B384769C6F36567C5136C7E7332EA075BE81B2C179C51FA2341FA125DA400D90B01F6A6375DF20EEA3A32AC2490627035C67E64AE6B8DAE26A68B76B06D716E6AF33389A3B9D237A8368D83C0D06D1B22AA34554AC9D3616C3D9A8B2D66CD9FBAEAC2569853285A92DA665318DC5742CA6B518CE7A95B530CDE5A53064E30A762C72A8C143F17A64EB81B5B5B4B6E6FD4C5A5BF35AD2DA9AF743696DDDB1B696D6D61D6B23696D5DD995D2148AACBD548FA4B5669FC9FB68319C626D6DD9B3F7575B5BF6997AED6CC9D5A2DADAB28255780ED55935AEE46AEB713DEB25B567214EABB1775FD9DDA02954E5A1386B37D60215943187AA3D1467F1C67A5465574053A8D64371B66AAC3D71AE9C439145B9126EBCFA5B6550A3458DAC455B6BF72183715EC77954EBD9BC837BE0ECDE7A3D0FAFD87879E7359DD507D69EADB57A0EE3DA4DBE1F1C2C0F7F6F636005BE15EA3C7F97AC66672DCFB7549DB53C8FA82DA2025FE5704D80E3BCBDB376471CE7EF9DD76355995EABF322832A131D74B6041AB386C8E1C600C7B54BBD2D83C6CCA970B82AC071A5D57B2591EB5B7AAF3C701590C335018ED7A5F218A007E4EFB70B70FCFDF6018ED71D021C7FBF6380E3EE7708DA22DEFF062FA29019FF1BBC9E5066FC6FB0E581383E3A6D021CE77F83571E75267A1ABCF2A8333DFAE0B54E1D9407572283D73320922B93216AA96AB65446AFA5EACC1E330E594548AE64C6A8B7A8D9B219BD5E1A919C9546AFCFE8C01BF931441B21B9121ABD1E1BD5B93A335A7BF2A553C19C18A1F831C5C6F3337EC4B0F1F236664743CE7B6416E7A2347EDCB4F1EA323FE2A9029F6933715FE5C5F57D665C2383D2C5FD23FC18C81F53F328DF5BEBACADFBA085D864ACE8D716C97A6015D4958AE593DEA88FE22A8E5306A33F8C3E72D821C2F279702338998937A53712C29D44FC0C858C5A9F36335A73E3A2017E71A524BD910FB1F2F75447AD459BB9AF3A8877783F91DE888958F9916A3D2BAD5C0EE2D2E2C7ADF52C06E5F3DB4416EBD8B64B7AE312AA813CAF1B55E4D45B5145EABCC7B4513FC0F7D232183D74500BF816F903FCE3E3F90F06936F21A465E27B329CE34035BE5ED696879F2B692C263F2751198FCD79D6E8E1F8B6A536D6241C3FD2AF021C3F8F21035C7E06C2E1B872C4BAE4EE979FAD1802BE5C3FD77848BE2DA3FE15916ECF21DFC3BA5CF2BDDD2628173E82AC3C8FF1F73AD3759C69A6DF6E7E9AAEE8FD85B730A78D33E7B8A353EF82389895C6783EBC240572EFCD7EF878D67F7EDEC71FE02C3EA171279E44EABD3F39A4E33AD85D6BF814C09548BD112487745C47814F291C610D8022394A1F5FA5743B710757EF6145DAEDD738812762C90ED0A3E27A7E6F9FD2CFA775FCB8427F8055677FAF36718EE0119DE5E4F0C8A8755EED1DB975F53DE01F855B73D17C65E872667C0FD869A5824B854A4FB0727D8012A15D94FABD5BDACFFC1D30391C32B9DDD5CE4E35D4F61A7A039A974AE18861677610E14E49F7CC4B98971C8E98D2BBA2AF60875525685FC432AE844F16F2C905BEB0DEE731C4A3BD9CD6042FBDD64697F20EF617E97627AEC5E5E9D23A7BB3BB62678EBF1568A4D320BFBFBFE1C1EC2F8B9F55C8617816D70A7410136D4C4C4EEF89A8CD9EEF06FA624E276E4B70079F6EF5AECD0E16FF4EDD3366F49C15CE6F11FB724A4EC53D9395DA49DF999AA6E30D8AABD67270CAE4C3E49D3904C7A1CB5EB74CE15344F8DEB70E66D17A33824B2BF0E9D72956E2A379BB466B2217EE9EF8F44B8A684F7A334AB5C0EFA34B99AB55CCF93C534FB1895ADA25EC3263FCD68425EC32A39CB5344BE865CE7A15675DC4397FA3C2121A397157ADFF7C44052D9584F1148D90E7284AAD9F0CBD37FB49534F1FF8A5B18C46D617783A6C672200BD738ED2E17A3DD5A01C2EC5F40AFBED4E0AF1D1ECF748F1F82862C177649E4C4FC5BFC12E87F4B95E05BE73F520DC1B61DC53FEA1D5CA52CCD96F8C073C0BF7CC7398DAEF7B309AE395DFC716E74A3F8D73825C1FCC53C64FB3DDCFCBE89855EFB3A4A79E73F69BE362A6AD3A7F976899D2082E75DC0AA5115CEAF87D2D6904977ADEB6A43171FA7B11BEA72475259DC6BD0D2275259D46B26952F786571A1BF7A6AEC46928E6A337669C327E91C6CE19710CE1E264FF194FF7DE6A5EA5347DAC1CEE5F4DB3A7F6B8A6AEF2BE99DAB19ABACAFB676AFF69EA6AFC1E210EC33334050C29AF0877712E31B45986AE80A1CB32F4050C7D82E1083EAA9F26BEB56306DA5F8EE3FA34EB72BAB9927E23F89D99C709F78A3F659596D2CD95BE415D7691C609768C4E89B15E69AA5803C7553A4AC051D0D6D80467AB687E2C7D47656963C517D8E58B6FD6DE05E5AAED716576C2729AA5A963D513B42A7A7474825E13DF75813D73896E79FA35CAFEF8CFBD2BFD3D79E098F2B9F91EFD25457795664CA8A79A5FE1D25C0A7C9ADCF58C3C823830F642C49A67EBD6A424AD333C8B8E63D2F8ED222ECF79548ACB7F3E3CCD13221CC7114623F83EF978B41397EB129A58E74F339EA0CC77D086612B49655B82CDF39EA0FDC558749365F591C8197AA8FB9B01FE7D731862A0B6927F4E4B1A9E652471BAB2C279F72B182368F4ADFAC49EB88C4FF1D2DF00D023109CE5CBF3A6F029DE7B18FBE19CE103B4BA79DE143ECFFB644A72FEAC5A490AE2C6A7D9FCBF7C417FA7E3CAF85E3CAA2A4DE32B706D82AED967D37AF863E7F91DBD8FA52C0F6EBEA232739ED27A6B59CA321DF7E4CCA6883D7ED2E664560B9E4DCF49EDC7FC3CE15FC112581F6E20EAC0BF9183CF143E0B7CBE3BFFE6D13296654D9DC347B8C7F72B3A8E945E38FB4231CE1AB5340369E9961E3157A605BB85FC5124EA560B97903CDF83AA474B4C880939F0F9D06DB227C86390E777A8C55BC5EE46E1E1B939EE2A89BC4A6065022993B814A74C72D609649DC035095C93C0B5095C9BC075095C17E126A372293EA9237C6F9BFFC68025D49CAB55471726EA7836F521C596C6A5F9CE5E749166F211298EB8B4FCF329FC3583BF9EE1E77E3825FC704AFAE194F4433C3BCF019D8DB1B1CF4E099F9D923E3B257D764AF8EC94F0D929E1B353C267A784CF4E099F9D123E3B257CD695F5D18C92C234A9EB949EC69571BF2861F74B6FF66755868D43D32E96D4DF8513E27F86B288EE),
(105325,1,0x790100001A080000789CED55DB6EC2300C3D7B9DB47F407BDFBAD00B54622031D8176CCF15376D0828DB6088CFDE27EC2469ABA40DA0221E91D5A6B68F8FAD3871FF70830E7AD86385251AD861861F6C30C71A299E710F81473C716DD0936242FB94DE141FCAFB8E37BCE281A8885A0F5DDCE1968C6B7C619BB16C0AEB98FA56D9657C97BC97930EBC0ABFCE3AC12746CAB6C182EB92D265BD6189A159D2C5516F55067C5E8CE8C8D24FF11FB69DCB6F8B8F7E096F4B5BE5EE177A40A9C73FB0E2ABD50F2DFF10F151BCECA7BB7379577F69DDB2E32B24077B1C955873BDDCFBAB5CE572A2CFEEE9F3A94FF2949375476F9ACDCBC4C0C8EF9935D32477BD089DE59BF5CC59C7825372C4199F58333A61CCDEC08ED5746EF0CE0BF56EABBB24736B5F8E110526E4BBE540342D96985F558C5F607CC8BB193A30919149EFB2AB9E5605D574A0DA464D81335B5CE171D52D8C3DCA71811327AC8CBE739F02032367A31B155A7B25B2D3A6BDBA7B5EAD5E7BCE7F35F00FA5D9F982),
(105325,2,0xE7000000E8020000789CA592CB0EC14014863F5B8977107BD4C60ADD7902D60D5A97A417D121BCB547F0CF8C5B4290CA5974E6FCE7BFF4B4676A0C08399291D2E440C28E920D0539435AF4E810E8D91492B3503F169AB372E8940963DA9AEAEB1632A2415D8A055BCC55A5BC7797CCE450C86123342192AB9F30CE3712BE602D34714932E769C41FD0FD83EDDDD79ADEBB77B3E9A3377A73E1B1EAA473AA6E79F7AECAF5CE96150BCF85D90D169AB0DBC91CF355EBC10FB4D9E0A96C96EA6AB734C66DC7B35355A2D3ED6B7D56F0FED5F93E817148FA35AF75FB75D62B77DFFE79700163FC897F),
(105507,-2,0x30),
(105507,-1,0x30),
(105507,0,0xD0110000966E0000789CCD5D4B6F23B91166AE01F21F067BDF44CD7E031B2F66C7E3DC72D9E46CC892FC805BB26249E3F5FEEAFC8490557C378B647BF61008336A757FFC8A2C16C962916CFF97FD89FDC47E66BFB13D9BD827F68DEDD82B3BB127F6C20EECEFEC0756B1BFB295F8FE249E1CD846DCDF8AA707F6004FFFCDFEC56ED88F02D5895F3FB32BF617F667C1F8C28EECAC584EE6EE9ADDB177F1FBC46ED9BD78F62A30B7C0267FDD8A342F80E6E23308A93FB1BF15A7D1122EE2B9BC7F117777E25BA63F893B133CC13B476090BFF622E5BDB833011AE52D672897BD139AFE5EE9738E72F952DAFE0FCB498A8DCA93FC7506496F509B93B027598B93B8F70E36838CE5F95ACE8879BB1368693BD29EDEC49335D8D2612691C6691E699B0F90B3079074105752CE59E4E662582814B26C4097B7E2DF5AE8F2165A9994295B834C4F3FF7D31FC5F741B5106CCD32DF8FA09927F63BE45C962E2CE5F2F42572F5D513E0964A9DA7F665BE42CDDF0AB6A340EE844E426DC5109AE311EC760F08ECA9643951ABB2B4EFA207BA123D1BF295A1CBB92B27AF65E8726E2ED07531375FC45D0B7453CC5D2FE26E04BA2DE66E1671B702DD1573B78BB83B81EE8BB9BB45DCBD400FC5DCFD22EE41A0C762EE6111F7086D6755CC3E06EC93B8BF61CF911EC37FEAA6D90BD483F8DEC0282579AF8477E27EAEC5E7B3F85C8B6B2E6AA2055FE3B3C8A77C2ABFDDEB9578FE4594FB5AE87514575FC5F7B5F81EC5BDAFE2AA121F89FD457CFFF29DD75F843D5F3B39753132375F846CBCE69033BCEE4519C6D9F520F27D63EEDE9894EEF54A7DF4F54DF4E3F2FF319F300F7F24F7FFDF47DACB4AD4D81753DE556063EEB58BF179ACDDC674E6DEC36B69AF8DB09EEB591E96D8642FECE8B3B0A61BC1E5723682EFABF8DFDA24CA6DC4EF01F0371EDECD9F6DC3B1D6EAB6E633789C1627FB8B5B1865A5FCD11B29686C9E1147E2567CC62C63380EC7511C182B683D39C670F48DA36AE8A9FB2C5B38DEC65172E45C65B9C2F1358E6A8BB8C2F1348EEA8AB8C2F133444D303B9075FFA3D099B4BD5ED485ECB3E5BF4EE86805B55D27F56959F2B2AA99AC112CAA11D27AF86E0B64E56C0B511C2C415A57234AD089FF0728892CD9002D43B6C23A697996292FAF566593E3640D92E4F85383B41664F550BACAF36669AEBCC49C755A549E2B679D1695E7CA59A745C5B80E66AE5CB14FE2D956FC96CF641445CF137F1069FF093DE11E7C9EB92C9725278727E57C1172F622857C9A9243598945D44939FF8039D845CCBF525228CBB088262925C54D598A45B41FE6A62CC722BA0F7353967482D9F89BB20137C690C2A599782113650D1651173251356E110DE1FBC79169AEB6988BAA518BE88AB9A81AB431A913DCDB43EC6C154404F2E872EE30DA90479773F345DC9405C5D1F5226ECAA6E2E866113765637174BB889BB2B938BA5BC41DDAE01BC4D8B6CA425F057EC3CECA9EDCD12D852BE1AB0AF9425BA370BC902FB42F0A5717F2853645E142AF25852BE10B3D9714AE842FF45E52389AEF0431E09D8AED34E07556E00752CC3685655DC3FA91B454FCF504F1A0137B165713C479C311249F22C62E570864DB9854AB28E1A7D3B812A4A6EE218E750EB46219294CC8A357B0E45C017D7AA9CF2660F2D7B936E0BDC9A8F9AB590391B368D9071C67E54B6391712BEE482FD6AEAFC811EE49DC9BAF88A4B13E1F7A9867A5CF07E30DDA12556AA624CB5D290D96A7F6A56DC13626F6CEA45FFE04EB863ADEA8538CA0E501E66A9D27AD2475286FC7BE81F5689CB51819F13C18EB72EB701548FD08879F0F5C897B825A90F5ECAEA55610C3E3A05DBFBC74AA905DCE49365007B6D6A4060788F2B441ADC5F03EE303CC96EEC06EDCB562977F84F966037194C6E3CFA70EA55DA0945B4F2F18DF6DD46CD6E79FE37D46ECE12EE2FF4945B17DE60AF45E9B797F49BAB9846F50FB3A42EED7A9CCF50832BA99042A5D2801D74375046E526340A84B0E2DB4030BEAD45AC4520E5FB29CDD6EA02D5BC48F810DC530210BAE28F89A973110CC691FF085689FED45ADD0C6DB68F8D44F8B7DEB59E87A0FFD158E83D6923BB0B40E72E6F3A6538652706F865E81C57986DF930EB07302E34D632029973A9486EBE73B58F70D775B5430EE0FD0F6EBA0E6D2297D29FF8151CA6F0715F4D0A8AD2AA8C518DE6774FBCE90B18551867B8C313CC5B8831A72ED6D80BE4F46D7C33E8A4E15B2BF4379A475EEA1DD5EBC9CF710AFC468E2104848A5F4A5E8315F5AD933C3FD3BBEDD48F64A59902B259D722EE51D2CED4CF48BB592105A673A6528E51546C3931A67F66A87C6B327AB87FAEE6185AF0B64E5D3FB122FCED8EC7A2D38AA728829BB1262789FF10D5A9F6FA1689B238C792E5B88D54C1768C7B2E7951ADB40FE650FB7052F33F4D8D268CDF9AE7CEC0BC39559DBB3E3FA0CAE9320630E8B9C3B68B3D2D3DCAB51E936F0B857C908D9AF60139F541F53C2562E391D89D59279A1E46A81E4746C564BAE0B25F30592D3D15A2DB929945C2F909C8EE06AC96DA1E46681E4747C574BEE0A25B70B24A7A3BF5A725F28B95B20B92F923C144AEE1DC92718CDDCD1E7D68C3FFECC3387D58CBFA9FD5F5BAF77D63356CC8F1C7F8EB37E6D595A571E7A2738BBDA41EA03C3DD291BE811570E7F0E8BBC3267DF18EE93C3FD9118557902068CF5E7309AE909E6E73B9893E1AEC66DA05B0AA3195E54CFFC0273745D9F7AEFEC11EE86DA2C4D6565E859DE03E44CFA9355304672987D8E30F66B19E9542976FE21765EC85E7F88BD2E646F3EC4DE24D9ED5AC33D78DD0F8A3DE48BE390EF015AE59D99F3A2459D953FA65B420EA5B9ECCCD9CA74E7E83A7725C83927C6BA6D9EE64F30CD23F8215B685F6BE805656EE59ED9D799D5A7B196EF02D1A083F2F04ED06E5FC0D7C31DB23BC172543ADA827F245BCDD6E4F6FB38743E2EAAB45AEF6159C2E7980EE30EB88FF6ACFA30772EA57DEE2BD887F655ED7E5BC13E9B0A7693AD609E83252967B3D2C39884DDC16739690CCD63D74BD37EE4B5F8BE8788E50423DF177175A7B496E32D939FF626B53CEDC9E6B8CA64E6D6F8B54C5E209317CA4C7B9056665D20B32E9499F61DADCCA64066532833ED355A996D81CCB65066DA5FB432BB02995D52A6EE73AF12F56431348FDF23A7109A43FB81B27563B4D87A32180794F10E5D936934723E33B9B7FF58E8E5E4D096F3DDF88E27A1733CAF7103BDF506EA06E38C3F0469AEA0275A410BE0B03F6A65E4BE831FA8AFAA00C7091CF7709D8A9DCC71B5C1D5109BAA095C5B98BF4EE1742C758EE815A221F33428444B4A190DA222F5B432184A4795D1664B96BB329AD42B96314C6D302D89690CA62331ADC150DAAB8C86756C2F86D13AC6782B851A1C142D4FEB7A2075CD8DAE693BE346D7B42C6E744DDB2137BAEE485D73A3EB8ED41137BAAECCCA690CA5B59D6B47DC68B34FE47D34184A626D74D993E5AB8D2EFB44BBB6BAA45A516D7459C1AA3C85EA8C34AAE66A63713D6925B5A3214A56634A5F99DDA13154E5A0286D37460315D43185AA1D14A5F1C6585465564463A8D64151BA6A8C3E31764EA1B446A91A6E9CF65B2550A3418DA4465BA3F72181B156475954EBE8BC8332507A6F9D918796D83879A7655AAD0FA43E5BA3F514C6F69BF43838181EBA6CA3A705BA17EA1C7BE7A4CCCE689EEEA93AA3791A511B4405B64AE11A0F47597B67F48E38CADE3B67C4AA12A356E7780655C23BE84C0D34D062694F64F47054BFD49B3A68548C85C2551E8EAAADDEA989D4D8D23BF581AB8214AEF170B45C5D1F038C8074793B0F4797B7F770B4DCC1C3D1E51D3D1C55DEC1EB8B68FB1B1C8F8227EC6F7046429EB0BFC1D407E268EFB4F17094FD0D4E7DD409EF6970EAA34E8CE883D33B75501F548D0CCEC88048AA4E86A0A7AAC95A199D9EAA537BCE28641520A99A1983D1A226EB6674466944525A1A9D31A3036BA4E7106D80A46A6874466C944EB599D1E893AE1D8C8969143DA758397646CF18564EDEC6E46CC85A0F4FE2AC9746CF9B564E5BA6673C9567336DC2EFAB1CBFBE4FCC6BB857BB2D948A9E03B9736A1AE55A6B9DD475EFF510AB8416DDD6C2490BACBCB652917CDC99F569BF8AE2E4DEEC0FBD8F147608B0741EEC0C8E27FC4DEECC847067111DA1E041EFD326666B765E34C02FAA96B833F3D1AC7499EAA0B76813E5AA3D7F87B613EECC98342B3D53AD67B595CA41585BF4BCB59EF9A0747E9B40631DD97771675EA25B20CD6B671529E92DAB02E9B4C5B4C138408FD2DC9B3D74D00AE81EF913FCA3FDF94F0A93EE21B861A247328C71A034BA5DD686878E953406938E4954CA625396353A38BA6FA99536358E9EE9571E8E8E63700F978E40581C558FD8966C79E968C5E0F1A5C6B9C641D27D991E5F1169F720D223ACCD253DDAADBC7AA13DC8CAB11877EFB37E8E9166FDDBC6A7F513B9DFF01E62DA1839C71D9E7257C441AD3C86F1F09214C8BD57FBE3C3A8FFFCBE8B3FC05D3CB1F1C05E58EC3D4029A4E53A985D6C782A60CD626F0849212DD791E1A98523AC01684F4EA70F9FEA743BF6004F1F6185DAEEDF38832562CD0E30A2E2FA7E6F4EEDA7D35A7E5CB13FC02AB4BB775B738E60119DE1A4F0C828E5BC9912D975F63DE09F995D73917C65E872667C2FD879A1049B0A25BDC04AF6016A44EFAA94EFE19276E6EE8849E190C9EEB6B67AAAA1B5D7301AE8B8540CA719766A4711EE9CB46760FCBCA4709A29BE4B7A0D3BAE2AA6F749E471257CBC908F67F8FC769FC6681E69E57A4DF0D6E96D642DEF60BF91EC77C2565C9E2E2E67AF765BECD4F5B70219F134C8EFEE6F7852FBCDC2B30B290CCD627B810E7CA295F2C9F57B236AB507BC313BEDD32C5612EEF3BD533B5ADC92DA3367FADC15C6B7347B3E2525C59ED18AEDACEF544B93FE86F6AB96725092B50D6BEB4C21280E59F7B267F24F15E17BE03A88A2F56A06179740A75F26B16257EA6D1BADF25CA832D1E97312519FFA4D295586DF459732578B98D379D623C52AE86973D83C63F816851C36CFC8673D4D0E9DE7AC1771D6459CF3372CE4D0C889BB6CDDF31215F4541CE6537A863C47E9D4F2A4E8A3DA5F1A3B8DE0D6461E8DAC27382DB6531E80DC49A7D3E17ABD6E41295C8CE90DF6DF9D05E24AEDF788F1B828CD82EFCC3CAB918A7EA35D0AE972BD317C07EB81D937C4D853FFBED6CA52CCD937CA025E993D03EDA776C71EF4E668C91F630B73254FE79C21D70775EAF865B61B3A8F0E59E5BE4B7D0A3AA5BF392E64DA8AFB0F919E298EA05287BD501C41A50EDFDF124750A9E77D4B1C13A67F64FE7B4B624FE269ECDB21624FE26938992656367CD218BF37F6244CA37D3EFD068D73C22EE2D83923CE21AC9FEC9EF9B4EFB1A6A594A60F25FBFB57E3ECB13DAEB1A7B46DC676ACC69ED2F619DB7F1A7B1ABE5788C2D00C4D0143CC2AFC5D9C398636C9D01530744986BE80A18F301CC146E5E9E27B3367D0FBCD715E1F67CDA79B4B926F087F50711C7FAFF84B52522EDD5CD23768CBD6D338C38ED12932D72B4D15CAC07995F4127016B4553AC168958E8FC54B5496369478825DBEF8A6ED9D57AF521F6BB5139692599A3A947A865E45CE8ECE306AE2BB2F70642E915B9E7E896477FE67DF9DFE913C504CE9DC7C8FFC9C44FBD48FAAC49E50696E199E2EA7D35A84E640DF0B114BCEDA2D49A9655DE06C3ACE49C3B78DD83CA751312EF7BC789CC747588E23CC46F0FDF2E16C27ACD71C5AB3CE4F379EA1CE77D087612FA9BD90126C9AF70CFD2FFAA2AB24AB8B444EDF42EDDF1070CB4D613483EE2BE9735B5CF1E4919AD3D615C6DDD7304790E87BF1092D318F8FF1EABF0920672018E54BF3C6F031DE4798FB61CCF0097ADD346F0C9FE67D5135393FBB56924273E3E936F72F61E8BFDBB156B617CEAA4AD3B812A83E41B6EC8BEA3DDCB9F3BC441F6329CB838D57542AE6C98DB596A52C93634FCEAC8AD8C3933667B55AF0AA464EDD7FCCEF6BFC1B6802DBC306BC0EFC9B3978C6F095E179EFF49B48CB58F232650E9FA18C1F97683962F2FCE88BF67196488B336859B2A747CC5AF560F7903FED89DAD5C21C92E67B12ED28C784189F03CF8B6EA323411A833CBF432BDE0A763B0BF7EFCD71EB28721DC1F208924771314E1EE5AC23C83A826B22B826826B23B83682EB22B82EC04D4ACA2DFB2CAEF03D6EEE1B0472A839572BAE6E94D7F1AADA438C2D8E8BF35D1CEF22CEE422621C616DB9F763F83B027F37C3CFED708AD8E114B5C3296A8778779E037D37C486363B456C768ADAEC14B5D92962B353C466A788CD4E119B9D22363B456C768AD8EC14B1595BD747354BF2D3C49EEBF47A5E198E8B1C76BFF4AC72F6D4D268BD8B25F677E218FB1FF7DD8A9A),
(105507,1,0x72010000AA070000789CED55DB4EC240103DBE9AF80F8DEF0A5BDA52122C11C12FD0E7865B94004505099FED2778BA0B646F406A7CD34CE83267CE9E9DEE4CA65FB8401B1D6CB1C01C013698E0032B4CB144813B5C43E01675AE01230546C4C78C167891D1673CE111376425F43AC870854B2A2EF186F54E65754087F4D7122FF767D4FD3D6BA3E6E8AB534778C540622BCCB8CE6919F38D2D85D0F2C5C9A86B3DFE1EB4DD89E19FD33F8EFD54DFB406BA16DFB4549EDD3DF811AD9A7ECFD8EF66DF37E27DB44EF2CB7AFA2BB7AFEA27D1352BBE407EB4C689A5BAF7EDDAFFDBDF31C15E2DD7AE8145B87730D527A185B97A36A27AF77C7FAA4E1E73B26E182D76F332D738E5FF8931D34AED6A3BD429EFCC67CA3C669C9203CEF8DC98D139F76C35EE504EE780EF2EE43395F3B23C5BC5F61C71E0C47C363D8CD05069ED6EC7E4C49A8ABAC1C4C36A6A4A91379BD4D1093DAC96C312DE37AB3BBCC8CB13465E0D8DA36EB356E9EE6BDE6F27F00D5BEBEC24),
(106016,-2,0x30),
(106016,-1,0x30),
(106016,0,0xCE110000846E0000789CCD5DC97223B91185AF8EF03F74CC7D6C166A8F186BA2A77BE49B2FB6CF0A49A4965091A225B235F257FB130C6422B115128552CFC1C1E81655F5F01E90480089A54AFF157F103F899FC56F622F26F1497C133BF1225EC5A3781607F157F183A8C49FC546FDFCA4EE1CC4ADBABE55770FE21EEEFE4BFC535C8A1F15AA53BFFD2C2EC49FC41F15E3B3388A936179B557AFC58D7857BFBF8A2B71A7EEBD28CC15B0E9DFAE549A67404BF51994EA4FE22FC56948E1ACEEEBEB677575A77EEAF4AFEACA0477F0CA1118F46F7B95F24E5D99008D7AEB19CAB577CAD2DFAB3EE728D7D76AFBDF2D2739362E4FFAB71328BD416D4ECA9F742D4EEADA3BF80C3296E76B3D23E6ED46A1B5EF687F7A5377AEC1970E33451E473CDA37EF2167F7A07450DFB4CE49E5E66C593814B2DC822DAFD4BF6B65CB2B68655A53B7069D9EBF1FA63FAA9F07D342B035EB7C3F80651EC57F20E7BA747129D7A72FD1A56F8F805BAB3A4F1D6ABE40CD5F29B6A342EE944D626BA510C4F1007EBB0704F654BA9C68555DDA77D5035DA89E0DF9CAD0E5DC9597D7327439B754E8BA985BAEE2AE15BA29E6AE5771370ADD167337ABB85B85EE8AB9DB55DC9D42F7C5DCDD2AEE5EA18762EE7E15F7A0D06331F7B08A7B84B6B329661F23F6495DBF154F891E23BCEBA7D92BD4BDFA790BA394E6BD50D189FFF9AA3E9FD5E7ABFA2E554DB4106B7C56F9D477F54FFFFB46DDFFA2CAFD55D97554DF7E553FBFAA9FA3BAF6ABFA56A98FC6FEA27EFEF29DDFBF287FFEEAE5D4C7E8DC7C51DAF85D42CEF07BAFCA30CEBE0F2ADF97F6EAA54DE97FDF980F7DBF4C7E7CFEDFE713E7E1F7E4FEFFFB687FD9A81AFB62CBBB897CCCFFEE63421EE7B7299BF9D7F0BBF6D74679CFD7591ED6F864AFFCE8B3F2A64BC5E573368AEF57F5BFF349D46DD4EF03E02F03BC9F3FD78653ADD56FCD2788381D4EF7175730CA6AFD31182978EC32238EC4ADFA8C8B8CF1389C464960ACA0F52C31C6A36F1A55434FDD2FB2C5E36D1AA547CECD22573CBEA6516D11573C9EA6515D11573C7EC6A8096607BAEE7F5436D3BED7ABBAD07DB6FED7291B6DA0B6EBAC3D1DCBB25635D31AC1A31AA5D6C3CFB6406BC9B71025C113B47735AA049DFA7F8092E8920DD032742BACB39EE79896F56A53363D4ED6A0A4C79F1AD45AD0EAA1745510CDF25CCB8A4BDEE950CB5C4BDEE950CB5C4BDEE95029AE839D2B57E293BAB755BFEB7B7A1585E6893FA8B47F879E700F31CF5CCB6759D291599D2F4A67AF52E8BB391DCE4B1CA2CEEAFC0DE6606735FFCAA9709EE1104D5625C7CD798A43B41FE6E63CC721BA0F73739EF40AB3F137E303FE1A430E976792854C9C3738445DC8C4D5B843344CEC9F46E6B9DA622EAE461DA22BE6E26AD0AD49BDC2B53DAC9D6DA2158165743977BCDAB08C2EE796ABB8390F4AA3EB55DC9C4FA5D1CD2A6ECEC7D2E8761537E7736974B78A3BF6C1375863DB1A0F7D51F85B7132FEE48F6E395C095F55C817FB1A8793857CB17F71B8BA902FF6290E17472D395C095F1CB9E470257C71F492C3F17CAFB006BC336B3B0D449D15C4811CB34BE158AF61FF487B2AFEF608EB41AFE2497D9B609D371E419653A4D8F50E816E1B93691525FC7C1A5F415BEA0ED6B14E91551C2387897968074BCF1530A6D7F66C22A6709FEB16A237BD6AFE62F740F42C5AF701C759F9F25864DCAA2B3A8A75FB2B7A847B54D7E63B22796CC88711E6C9D8F3DE4683AE44959929E97257C682E5A943B52DF8C624DE858ECB1F61DF90D61B29C508561E60AED6056A25A963BD9DF806DE4338E7317AC5F360BDCBAFC34DA4FA118E301FB813F708B5A0EBD9DF4BAD600D4F8275C3F2F2A962763D27B9853A70B5A62D38C02A4F1BD55A0A1F32DEC36CE906FCC6DF2BF6F947986F36B08ED204FCCBA963B53394721BD805D7771B339B0DF9E7F890117BB8B3FA7F32ABD821730576AFEDBCBF24DD5CE11BD43EAD90FB0A0DD85C427B19670A5CBA5801F74369056E3263406C4B092DB4030FEACC5EC45A8E5059CF6E6FA12D3BC48F910FA530310BEE288496D76B2098D33EE28BD121DBB3D9A14DB7D1F86E9816FBD693B2F51EFA2B1C079D2777E0691DE42CE4CDA78C55F06C06EDC0E23C23EC4907383981EB4D63A4B4943A56C3FDF31DECFBC6A72DB46F57D032C7C8CEF974A1C6BF618C0A5B4105FD33DAAA8AB853F890D1EF3963C616C6181930A6F01CE30EEAC7F7B6015AA15E5B8F7B283E55CCFE0EE5D1BEB987567B0E72DEC36A25AE250E91422E65A84223BEF6B12781A77742AFD1EC95F11F5F259F72AEF20E7E76627AC5DA28C4BE994F19ABBCC058F86A4699BD399FF11468F550DF3DECEF7591D672FA50F1EC8DCC7ECC8263AA8415655F21850F19DFA0ED851E8ABE39C288E7B3C558623A432BD6FDAEB6D82DE45FF76F5B8831E3782D8F26CE7713619F05EECBBA7E1D77677097041997B0C8B98336ABE3CCBD1993AEA2787B935D1FFB07F8C427333694B0952BE7D7614959162A572B94F32BB3A45C172ACB15CAF9B55A526E0A95EB15CAF9F55B526E0B959B15CAF9D55D52EE0A95DB15CAF9B55F52EE0B95BB15CA7D91F250A8DC7BCAAF309AF9A3CF951D7FC279E71296187F33A7BFB641EF4CF355CC8F1E7F8EB37E6D5D5A5F0FA3139C5BED20F541E0D9945BE811371EFF12167975CEBE093C2587A723714DE5111870A57F09434C8F303BDFC18C0CCF346E23DB72186278363DF333CCD0A93EE9E4EC11AEC6D62C4DE534688E770F39D3D164158D9112E69E238CFDA4914F9563971F629785ECF587D8EB42F6E643EC4D96DDED34DC41D47D6FD863BE340EF9EEA155DED8192F7AD4C9C463D4129650C4E5E6CD4ED39FA153EE4A90734E5CE976799ADFC1340F10876CA17D5D432FA873AB4FCCBECCBC3E8F757C67580B3A9808EF15DAED33C47A783E76A7588EC6465B888F74ABD9DADC7E1F07E5E36C4A4B768FCB12DFC774B8EA80A7684FA60FF3E75214735F88CF700268633F9AB53CB5538B5720DC793DC7C963781EB73B9A8F1BBFAA9F77B03E39C148F7457DBB31565AE22DD3CF478FA44791EB125799E6D28E3E69CA024D59A8998F189D665DA059176AE66345A7D9146836859AF928D169B6059A6DA1663E3E749A5D816697D5A43E96CE29E7313C4FD803E710C441719F6EDDB836EC22175CF5DBC07A26F2E5D1C8F924F449FE636154B384769CEF36567C5536C7A7332EA177BE85BAC155C51FA23417D0136DA00548380DB5B1BAEF10F7D1B72AC2490627035C67D64AE6B8DAE26A588BAA195C5B98BFCEE068E5748EE80DA261F3341844CBAA8C1651B176DA580C67A3CA5AB365CB5D594BD2FE640A535B4CCB621A8BE9584C6B319CF52A6B615ACB4B61C8C6159C57E4508387E2F5C8D6036B6B696DCDFB99B4B6E6B5A4B535EF87D2DABA636D2DADAD3BD646D2DABAB2FBA42914597BA91D496BCD3E93F7D16238C5DADAB267CB575B5BF69976ED6CC9B5A2DADAB2823D780ED55935AEE66AEB713DEB25B567214EABB1A5AFEC59D014AAF2509CB51B6B810AEA9843D51E8AB378633DAAB2FB9F2954EBA1385B35D69EB856CEA1C8A25C0D375EFBAD32A8D1A246D6A2ADB5FB90C138AFE33CAAF56CDE411938BBB7DEC8C32B365EDE794D67F581B5676BAD9EC3B87E931F0707CBC3976D0CACC0F7429DE7EF92D5ECACE5F99EAAB396E711B54554E0AB1CAE09709CB777D6EE88E3FCBDF346AC2A336A755E645065A283CED640032D968F44C600C7F54BBDAD83C6ACA970B82AC071B5D57B35911B5B7AAF3E701790C335018ED7A5FA186004E4CBDB0538BEBC7D80E3758700C797770C705C7987A02FE2FD6FF0220A99F1BFC11B0965C6FF065B1F88E3A3D326C071FE3778F55167A2A7C1AB8F3A33A20F5EEFD4417D70353278230322B93A19A29EAA666B65F47AAACE9C30E3905584E46A668C468B9AAD9BD11BA511C95969F4C68C0EBC919F43B41192ABA1D11BB1519D6B33A3B5275F3B15AC89118A9F536C3C3FE3670C1B2F6F637636E4BC4766712E4AE3E74D1BAF2DF3339E2AF0993613F7555E5CDF67E63532A8DD164AC5CF81FC39358FF2BDB5CEDABA0F7A884DC68A7E6B91AC0756415BA9583EE9CDFA28AEE2386530FBC3E823871D222C9F073783939978537A33213C47C4AF50C8A8F76933B335372F1AE037AE96A437F32156BE4C75D45BB49972D541BCC3FB89F4664CC4CACF54EB596DE57210D7163F6FAD6731289FDF26B258C7F65DD29B97500BE479DDAC22A7DE8A2A52E73DA68DC6017E9496C1ECA18356C0F7C89FE01F1FCF7F32987C0F212D133F92E11A07AAF1EDB2B63CFC5A496331F93589CA786CCEB3460FC7F72DB5B126E1F8997E15E0F8750C19E0F22B100EC7D523B625575E7EB56208F872E35CE321F9BE8CC65744BA3387FC08EB72C98F769BA05EF808B2F23CC63FE94CF771A5997E77EBD374479F2FBC83356D5C39C7F39CFA14C4C1EC34C6EBE12529907B6F4EC3C7ABFEF3EB3EFE0057F1F98C7BF12C526FFDC9211DD7C19E5AC36700AE45EA7D2039A4E33A0A7C46E1087B0014C951FAF82EA5DB897BB8FB003BD2EEBCC6093C116B76801115F7F3DD69D87C5AC78F3BF407D875F64F6A13E7081ED1594E0E8F8C5AE7CD96C8EDABEF01FF24DC9E8BE62B439733E35BC04E2B155C2A547A869DEB03D4089DA2D46FDDD27EE69F80C9E190C99DAD7676AAA1B5D7301AD0BA540A470C3B7382084F4ABA275EC2BCE470C4943E157D0D27AC2A41E7229671257CB2904F2EF051FB6E335C611F70042FA73DC12BAFB7D1B5BC83F345BADF895B7179BAB4CEDE9CAED899EFDF0A34D26990DF3FDFF068CE97C54F2AE4303C8BEB053A8889362626A7B744D4E6CC77036331A713F72578824FF77A37E6048B5F52F784193D6585EB5BC4BE9C9253714F64A54ED277A6A5E97883E2AAB51C9C32F9308D4A3904C7A1EB5EF74CE13344F8D6B70E56D17A33834B2BF0E9D72956E2C2BC5BA335910B57263EFD9222DA93DE8B522DF0FBE852E66A15733ECF34526CA29E7609BBCC18BF336109BBCC28673DCD127A99B35EC5591771CEDFA7B084464E3C55EB3F1F51414F25613E4533E4398A52EBE7421FCC79D2D4D3077E6D2CA391F5159E0DDB9908409F9CA374B85F4F2D28874B31BDC179BB93425C98F31E291E1F452CF886CC9319A9F8F7D7E5903ED79BC037AE1E847B1F8C7BC63FB45A598A39FBADF18017E19E780E53FB630F4673BCF2C7D8E25CE9A7714E90EB8379C6F87976FA79191DB3EA7396F4CC73CE7E735CCCB455D7EF133D531AC1A58E7BA134824B1DBFAD258DE052CFFB9634264EFF20C2B794A4EEA4D3B87741A4EEA4D348364DAA6C78A7B1716FEA4E9C86623E7A5FC629E31769EC9C11E7102E4EF69FF0746FADE6554AD3C7CAE1F9D5347BEA8C6BEA2EEF9BA913ABA9BBBC7FA6CE9FA6EEC66F11E2303C4353C090F28AF014E712439B65E80A18BA2C435FC0D027188EE0A3FA59E23B3B67A0F3E538AF4FB32EA79B2BE9F781DF9B759CF0ACF873566929DD5CE91BB46517699CE0C4E89498EB95A68A35705EA5A3049C056D8D4D70B58AD6C7D2252A4B1B2BBEC2295F7CAFF62EA8576D8F6B731296D32C4D1DAB9EA057D1B3A3138C9AF8A60B1C994B74CBD3AF51F6E77FEE4DE91FC903C794CFCDF7E82F29BABBB4624223D5FC0E97E64AE0D3E46E64E411C481B11722D63C5BB72625699DE159749C93C6EF167179CEA3525CFEF3E1699E10E1388E301BC1B7C9C7B39DB85E97D0C43A7F9AF10475BE833E0C7B49AADB126C9EF704FD2FC6A29B2CAB8F44CED043DD5F0CF0CBCD618881FA4AFE392D69789691C4E9EA0AD7DDAF618EA0D177EA137BE2323EC54B7F0140CF4070952FCF9BC2A7781F60EE876B868FD0EBE67953F83CEFB3A9C9F9B36A2529881B9F66F3FFEE05FD958E6BE37BF1ACAA348DAFC0F509BA659F4DEFE1CF9DE725FA184B591EDC7A4565D63CA5F5D6B294653AEEC9994D117BFCA4CDC9EC16BC989193FA8FF975C2BF8125B03DDC42D4817F21079F297C11F87C77FEBDA3652CCB9A3A874F50C68F2B3A8E945EB8FA4231CE1AB5340369E99E1E31D7A607BB83FC5124EA760B97903CDFA36A474B4C880939F0F9D06D7224C86390E73FD08AB78ADDCDC2C36B73DC7512799DC0CA04522671294E99E4AC13C83A816B12B826816B13B83681EB12B82EC24D46E54A7C56DFF0AD6DFE1B03965073AE567DBB3451C78B690F29B6342ECD77F6A28B34938F4871C4B5E55F4FE16F18FCCD0C3FF7C329E18753D20FA7A41FE2D5790EE86A8C8D7D764AF8EC94F4D929E9B353C267A784CF4E099F9D123E3B257C764AF8EC94F0D929E1B3AEAE8F669614A649DDA7F434AF8CC74509A75F7A5179676A79349D6249FD553821FE0740B288B4),
(106016,1,0x7A0100001A080000789CED55DB4EC240103DBE9AF80F8DEF8A4B2F94044B82E017E873C32D4A80A216099FED2778769736BBED0281F04826ED7666CE9C997676A77FB841075D6CB1C4021E3698E20739665821C333EE21F08827AE1E3D19C6B44FE8CDF0A1BCEF78C32B1E888AA87591E00EB7645CE10BEB1D4B5E5A47D4D7CA2EE313F25E4E3A68D4F875D6313E3154B61C73AE0B4AC27AC30A43B3A28B83DEBAF479BD18D191A51FE3DF6F3B97DF161FBD0ADE9658E5EE957A40398DBF6FC5D7AB1F58FE01DA07F1B29FEECE155DFDA575CD8E2F91EEED7154612DF46AEFAF7295CB89DEBBC7F7A7DEC9134ED60DBDD96E5EA606463E4FAD9926B94F8BD059BE59CF8C75CC3925879CF1A935A353C66C0DEC484D678F675EA87BACCE92CCAD7D05465898369FEA98668909796F39107E89F021CF66E8C0B40C16FD959B0E546CD4133879DA351E57CDC278FB02173871C2CAE83BDF3F303072EAB951A1F515C46E1F555191C5155BD5EBEE354EEA75C3F9AF06FE01AA45F98D),
(106016,2,0xE7000000E8020000789CA592CB0EC14014863F5B8977107BD4C60ADD7902D60D5A97A417D121BCB547F0CF8C5B4290CA5974E6FCE7BFF4B4676A0C08399291D2E440C28E920D0539435AF4E810E8D91492B3503F169AB372E8940963DA9AEAEB1632A2415D8A055BCC55A5BC7797CCE450C86123342192AB9F30CE3712BE602D34714932E769C41FD0FD83EDDDD79ADEBB77B3E9A3377A73E1B1EAA473AA6E79F7AECAF5CE96150BCF85D90D169AB0DBC91CF355EBC10FB4D9E0A96C96EA6AB734C66DC7B35355A2D3ED6B7D56F0FED5F93E817148FA35AF75FB75D62B77DFFE79700163FC897F),
(106259,-2,0x30),
(106259,-1,0x30),
(106259,0,0xDB110000A46E0000789CCD5DC972E4B81185AF8EF03F74CC7DEC22B8478C35D19B7CF3C5F65921A94A4B34AB5496AA5A237FB53FC14026121B9120A89E83A3A2BB58E4C37B602201241652FF157F10BF885FC56F622F26F1417C173BF12C5EC4A3781207F157F193A8C49FC5467D7F50570EE2569DDFAAAB07710F57FF25FE292EC5CF0AD5A95FBF8A0BF127F147C5F8248EE264585EECD96B7123DED4EF177125EED4B56785B90236FDEB4AA57902B4549F41A9FE22FE529C8614CEEABA3E7F566777EA5BA77F516726B882678EC0A07FED55CA3B75660234EAAD6728D7DE294BFFA8FA9CA35C5FABED7FB79CE4D8B83CE95F27507A85D29C943FE9529CD4B937F019642CCFD77A46CCDB8D426BDFD1FEF4AAAE5C832F1D668A3C8E78B46FDE43CEEE41E9A08EB4CE49E5E66C593814B2DC822DAFD4BF6B65CB2BA8655A53D7069D9EBF1EA63FAAEF83A921589B75BE1FC0328FE23F90737D77F15DAE4F5FA24B478F805BAB3A4F1D6A3E43C95F29B6A342EE944D626BA510C4F1007EBB0704B654FA3ED1AAFA6EDF540B74A15A36E42B439773575E5ECBD0E5DC52A1EB626EB98ABB56E8A698BB5EC5DD28745BCCDDACE26E15BA2BE66E5771770ADD177377ABB87B851E8AB9FB55DC83428FC5DCC32AEE11EACEA6987D8CD82775FE567C4BB418E1553FCD5EA1EED5F72DF4529AF7424527FEE78BFA7C549F2FEA58AA926821D6F8A8F2A9AFEA6FFF78A3AE7F56F7FD45D97554475FD5F717F53DAA735FD551A53E1AFB497D7FFAC1E3CFCA9FBF7839F5313A379F95361E4BC8191EF7EA1EC6D9F1A0F27D69CF5EDA94FEF1C67CE8F832F9F1F97F9F4F9C87DF93FBFFEFA3FD65A34AECB3BDDF4DE463FEB18F09799CDFA66CE69FC363EDAF8DF29E2FB33CACF1C95EF9D147E54D978ACBE76C14DF57F5BFF349D46DD4EF01F09701DECF9FABC3A9DAEAD7E613449C0EA7DB8B2BE865B5FE18F4143C7699117BE2567DC645C6B81F4EA3243056507B9618E3DE378DAAA1A5EE17D9E2FE368DD23DE766912BEE5FD3A8B6882BEE4FD3A8AE882BEE3F63D404A3035DF63F2B9B69DFEB5559E8365BFFEB948D3650DA75D69E8E6559AB9A698DE0518D52EBE1BB2DD05AF22D4449F004ED5D8DBA834EFD3FC09DE83B1BA066E85A58673DCF312DEBD5E6DE743F598392EE7F6A506B41AB87BBAB826896E75A565CF24E875AE65AF24E875AE65AF24E874A711DEC58B9121FD4B5ADFAADAFE959141A27FEA4D2FE1D5AC23DC43C732D9F65494766753E2B9DBD4AA1AFE674382F71883AABF33718839DD5F82BA7C27986433459951C37E7290ED1BE9B9BF31C87E8DECDCD79D20B8CC65F8D0FF8730C395C9E49163271DEE01075211357E20ED130B17F1A99E76A8BB9B8127588AE988B2B413727F502E7F63077B689660496D1E5DCF16CC332BA9C5BAEE2E63C288DAE5771733E954637ABB8391F4BA3DB55DC9CCFA5D1DD2AEED8075F618E6D6B3CF459E16FC5C9F893DFBBE570257C55215FEC6B1C4E16F2C5FEC5E1EA42BED8A7385C1CB5E470257C71E492C395F0C5D14B0EC7F3BDC01CF0CECCED34107556100772CC2E8563BD86F523EDA9F8EB11E6835EC4377534C13C6FDC832CA748B1EB15025D3726532B4AF8F934BE82B6D41DCC639D22AB38460E13F3D00A961E2B604CAFEDD9444CE13AD72D446F7AD6FCD9AE81E851B46E038EB3FBCB639171ABCEE828D6ADAFE81EEE519D9BAF88E4B1211F46982763CF7B1B0DBA3BAACC4849DF77652C589E3A54DB826F4CE24DE8B8FC11D60D69BE91528C60E501C66A5DA056923AD6DB89EFE03D84731EA3673C0FD6BBFC32DC44AAEFE108F3812B718F500ABA9CFDB5D40AE6F0245837BC5F3E55CCAEC724B75006AED4B4050798E569A3524BE143C67B182DDD80DFF86BC53EFF08E3CD06E6519A807F3975AC7686BBDC0676C1F9DDC68C6643FE393E64C416EEACFE9FCC2C76C85C81DD6B3BEE2F493757F80EA54F33E46199EA5C8FA0D1CD14B874B102AE87D20CDC64FA80D896126A68071ED499B588B51CA1B21EDDDE425D76889F231F4A6162165C51082DAFE74030A77DC417A343B627B3429BAEA3F1D5302DB6AD2765EB3DB457D80F3A4FEEC0D33AC859C89B4F19ABE0DE0C5A81C57146D8920EB07302E79BC648692975AC86EBE73B58F78D775B68BFABA0668E919DF3E9428D7F431F15D6820ADA67B4551571A7F021A3DF72C68C2DF43132604CE139C61D948FEF6D03B47C7A6E3D6EA1F85431FB1BDC8FF6CD3DD4DA7390F31E662B712E71881472294315EAF1B58F7D13B87B27F41ACD5E19FFF155F229E72A6FE06727A655AC8D42EC9BF994B1CA33F4852FA697D99BFD19DF02AD1ECABB87F5BD2ED25A4E1F2A9EBD9ED98F59B04F9530A3EC2BA4F021E32BD4BDD043D13747E8F17CB6184B4C67A8C5BADDD516BB85FCEBF66D0B31661CAFE5D1C4F96622ECB3C07559D7AEE3EA0CAE9220E3121639775067759CB9377DD255146F6FB2F363FF009FF860FA8612B672E5FC3C2C29CB42E56A85727E669694EB4265B942393F574BCA4DA172BD42393F7F4BCA6DA172B342393FBB4BCA5DA172BB42393FF74BCA7DA172B742B92F521E0A957B4FF9057A33BFF7B9B2FD4F38EE5CC212E36F66F7D736689D69BC8AF9D1FDCF71D6AEAD4BEBEB61748263AB1DA43E08DC9B720B2DE2C6E35FC222AFCED97781BBE4707724CEA93C0203CEF42F6188E91146E73B1891E19EC66D645B0E430C4FA6657E82113A9527ED9C3DC2D9D89AA5A99C068DF1EE21673A9AACA23E52C2D87384BE9F34F2A972ECF25DECB290BD7E177B5DC8DEBC8BBDC9B2BB95863B88BAEF0D7BCC97C621DF3DD4CA1B3BE2458F3A99788C6AC2128AB8DCB8D969FA2374CA5D0972CE8933DD2E4FF32B98E601E2902DD4AF6B6805756EF58ED9E799D7E7B18EEF0C73410713E1BD40BD7D82580FF7C7EE14CBD1D8680BF191AE355B9BDB1FE3A07C9CCDDD92DDE37B89AF633A9C75C05DB427D386F963298AB92FC427B30F8D76217D569EFAD5EC85DBC04844EF7CFB647F6BD57276979B7886C2EDE7739C3C86E771ABA7F9B8F28BFABE83F9CB097AC2CFEAE8C6587189B74C3F1F5D921E45B64B5C659A4B2BFEA4290B3465A1663EA2749A7581665DA8998F259D6653A0D9146AE6A348A7D91668B6859AF9F8D16976059A5D5693DAE08B4C39390CCF13B6D0390471505CA86B37CE1DBBC806670575AB4325994723E737A177FA1F0BA39E25B4E37CB3B1E48BB2393EBD7109ADF72D940DCE3AFE14A5B9809668033540C26EA98DD57D83B8908EAA0827199C0C709D994B99E36A8BABA1DDAE195C5B98BFCEE06866758EE80DA261F3341844CBAA8C1651B176DA580C67A3CA5AB365EFBBB296A4F5CB14A6B69896C53416D3B198D66238EB55D6C234D797C2908D2BD8CFC8A1060FC5EB91AD07D6D6D2DA9AF733696DCD6B496B6BDE0FA5B575C7DA5A5A5B77AC8DA4B57565D7515328B2F6523D92D69A7D26EFA3C5708AB5B565CFDE5F6D6DD967EAB5B325578B6A6BCB0AD6E8395467D5B892ABADC7F5AC97D49E8538ADC6DE7D65F78AA6509587E2ACDD580B5450C61CAAF6509CC51BEB51955D1F4DA15A0FC5D9AAB1F6C4B9740E4516E54AB8F1EA6F95418D1635B2166DADDD870CC6791DE751AD67F30EEE81B37BEBF53CBC62E3E59DD774561F587BB6D6EA398C6B37F97E70B03CFCBD8D8115F856A8F3FC5DB29A9DB53CDF5275D6F23CA2B6880A7C95C335018EF3F6CEDA1D719CBF775E8F55657AADCE8B0CAA4C74D0D91268A0C6F291C818E0B876A9B765D09839170E570538AEB47AAF24727D4BEF9507AE1272B826C0F1BA541E03F480FCFD76018EBFDF3EC0F1BA4380E3EF770C70DCFD0E415BC4FBDFE0451432E37F83D713CA8CFF0DB63C10C747A74D80E3FC6FF0CAA3CE444F83571E75A6471FBCD6A983F2E04A64F07A0644726532442D55CD96CAE8B5549DD981C621AB08C995CC18F516355B36A3D74B2392B3D2E8F5191D78233F866823245742A3D763A33A5767466B4FBE742A981323143FA6D8787EC68F18365EDEC6EC68C8798FCCE25C94C68F9B365E5DE6473C55E0336D26EEABBCB8BECF8C6B6450BA2DDC153F06F2C7D43CCAF7D63A6BEB3E682136192BFAB545B21E580575A562F9A437EAA3B88AE394C1E80FA38F1C7688B07C1EDC084E66E24DE98D84709F113F4321A3D6A7CD8CD6DCB868805F5C29496FE443ACFC3DD5516BD166EEAB0EE21DDE4FA4376222567EA45ACF4A2B9783B8B4F8716B3D8B41F9FC3691C53AB6ED92DEB8846A20CFEB461539F55654913AEF316DD40FF0BDB40C460F1DD402BE45FE00FFF878FE83C1E45B086999F89E0CE738508DAF97B5E5E1E74A1A8BC9CF4954C663739E357A38BE6DA98D3509C78FF4AB00C7CF63C800979F817038AE1CB12EB9FBE5672B86802FD7CF351E926FCBA87F45A4DB93C8F7B02E977C6FB709CA858F202BCF63FC9DD0741D679AE9B79B9FA62B7AFFE11DCC69E3CC39EEF7D4BB240E6625329E0F2F4981DC7BB35B3E9EF59F9FF7F107388BCF6FDC8B27917A2B500EE9B80E76571B3E23702D52EF0BC9211DD751E0330C475803A0488ED2C75729DD4EDCC3D50758B176FB394EE08958B203F4A8B8DEEF76CBE6D33A7E5CC13FC0AAB4BF939B3847F088CE72727864D43AAFF68EDCBAFB1EF0DF845B73D17C65E872667C4BD869A5824B854A4FB0B27D8012A15D96FAAD5CDACFFC1D32391C32B9BDD7CE4E35D4F61A7A039A974AE18861677618E14E4AF7444C98971C8E98D2BBA6AF6107562568DFC432AE844F16F2C9053EAADF6D862B6C038EE0E5B42678E5B536BA9477B0FF48B73B712D2E4F97D6D99BDD173B73FCBD40239D06F9FDFD0D8F66FF59FC24430EC3B3B856A08398686362727A8B446DF68437D017733A715B823BFC74AB776376B8F877EA9E40A3A7B0707E8BD89753722AEE89ADD44EFBCED4341D6F505CB5968353261FA65E2987E03874D9EB96297CC608DF0AD7C12C5A6F467069053EFD3AC54A5C98776FB42672E1EE894FBFA488F6A4F7A6540BFC3EBA94B95AC59CCF33F5149BA8A55DC22E33C6EF5458C22E33CA594BB3845EE6AC5771D6459CF3F72D2CA1911377DDFACF4F54D05249184FD108798EA2D4FAB9D107B3DF34F574825F1ACB68647D8167C7762602D03BEB281DAED7530DCAE1524CAFB01FEFA4101766BF478AC747110BBE41F3647A2AFEFD7639A4CFF52AF08DAC07E1DE17E3DE01105AAD2CC59CFDD678C0B3704F4487A9FDBE07A3395EF97D6C71AEF4D33A27C8F5C13C83FC34DB1DBD8C8E59F53E4C7A263A67BF392E66DAAAF3F78996298DE052C7AD501AC1A58EDFE6924670A9E76D4B1A13A77F10E15B4C5257D269DCBB225257D269249B26756F78A5B1716FEA4A9C86623E7A9FC629E31769EC9C11C7102E4EF69F00756FB5E6554AD3C7CAE1FED5347B6A8F6BEA2AEF9BA91DABA9ABBC7FA6F69FA6AEC66F19E2303C4353C090F28A7017E712439B65E80A18BA2C435FC0D027188EE0A3FA59E33B3B66A0FDE738AE4FB32EA79B2BE9F785DF9B799C70AFF853566929DD5CE93BD46517699C60C7E89418EB95A68A35705CA5A3041C056D8D4D70B68AE6C7D277549636567C815DBEF8DEED5D50AEDA1ED766272CA7599A3A563D41ABA2474727E835F14D18D83397E896A75FA3EC8FFFDC9BD4DF93078E299F9B1FD15F527457C3D9D4D4152ECD95C0A7CDF9B40E411C187B2162CDB3776B5292D6199E55C73169FCEE1197E73C2AC5E53F3F9EE609118EE308A3117CDB7C3CDA89CB75094DACF3A71D4F50E63B68C3B095A428A4049BE73D41FB8BB1E826CBEA239133F450F71705FCFBE630C4406D25FF1C97343CCB48E2746585F3EED73046D0E83BF5893D71199FE2A5BF10A0472038CB97E74DE153BC0F30F6C339C3476875F3BC297C9EF7C994E4FC59B69214C48D4FBBF97F1783FE8AC7B5F1BD7854559AC657E0DA045DB3CFA6F5F0C7CEF33B7A1F4B591EDC7C4565E63CA5F5D6B294653AEEC9994D117BFCA4CDC9AC163C9B9E93DA8FF979C2BF8225B03EDC42D4817F41079F397C16F8FC77FEBDA4652CCB9A3A87DFE01EDFAFE838527AE1EC0BC5386BD4D20CA4A55B7AC45C9B16EC0EF24791A85B2D5C42F27C8FAA1E2D312126E4C0E747B7C99E208F419EFF402DDE2A76370A0FCFCD71D749E475022B134899C4A5386592B34E20EB04AE49E09A04AE4DE0DA04AE4BE0BA083719952BF1511DE15BDDFC370A2CA1E65CAD3ABA3451C7B3A90F29B6342ECD77F6A28B34938F4871C4A5E59F4FE16F18FCCD0C3FF7C329E18753D20FA7A41FE2D9790EE86C8C8D7D764AF8EC94F4D929E9B353C267A784CF4E099F9D123E3B257C764AF8EC94F0D929E1B3AEAC8F669414A6495DA7F434AE8CFB4509BB5F7A51797B6A7934ED6249FDD53821FE0735EC8C33),
(106259,1,0x8001000042080000789CED55DB4EC240103DBE9AF80FC477856D4BA1094282E017E873C32D4A80A252099FED2778BA4B9B9D7681607824135A66E6CC99616677F8C50D3AE861871596A8618B19BEB1C11C6B2478C23D141ED1E0BB464F8209ED537A13BC6BEF1B5EF18207A2426A3D7471875B32AEF18974CFB229AC63EAA9B667F15DF25E4E3AA857F84DD6093E30D2B60D167C2F295DD6DB2C3178255D1DF55665C0CFB3151D0AFD14FF61DB7FF9A5F8E897F052DA3A77BFD003CA79FC03115FAD7E28FC434447F1D93CDD93CBA7FA436BCA89AF101F9C715862CDF5F2ECAF7295CB8939BBA7CFA739C9536ED62DBDC97E5FC61626FB3E133B2DE33E2FC264F9623D73D6B1E0961C71C7C76247C78CD959D8B1DECE35DE79A59F6DDE9C40E736BE1CA30426DAFF7689F10A4C93CF9603E117081FD9DD6C3A30819529D2DBAA8A09AD4C66129E03D5B2980267AE76852774A0A20ACA5593B2FA98E3DC9D54A22EDFD949D985C6015428FAA9C454B2099B29D7CF3A1375E77F3AF00791E2FE0B),
(119230,-2,0x30),
(119230,-1,0x30),
(119230,0,0xEA0F000060690000789CAD5DDB8EE3B811655E03E41F06FB9EC4A22E96814D2F820D366F7949F2DC70DBEE0B46763B6D7B7A7BFF3A7F10B28A77B18A544F3098B12D1D9E228BC56215456AFE2B7E277E143F895FC5514CE28BF8260EE24D5CC48B781527F117F18368C49FC44A7D7E51774E62A7AEEFD5DD937882BBFF16FF12BF883F2AD4A07EFD24EEC41FC4EF15E3AB388BAB61B9B8AB5BF1203ED4EF8BB8178FEADE9BC2DC039BFE75AFCABC025AF3FD28FE5C8DB7EC37755F5FBFA9AB07F5A9CB5FD49509EEE0953330E85F4755F2515D99008DF29633D4CB3E282D7FAFF43947BD7C2DEDF87FAB09C746D549FFBA82A477E8CD49D992EEC5495DFB007B41C6FA7A2D67C4BA3D28B4B61D6D4FEFEACE166CE9349348E32C8FB6CD27A8D913483AA96F5ACE55D5E6E6582814B2EC4097F7EAEF56E9F21E46989679272494A7EFC7E5CFEAF36446088E645DEF67D0CC8BF80D6AAE5B97B67279F91AB9F6DB0BE0964A9D978E65BE41CFDF2BB6B3421E944E526DE51096E319ECF60808F452BA9DA855DDDA0FE5F3EE8C17AA45D77337415DEBD0F5DC52A1DB6A6EB988BB55E8AE9ABB5DC4DD29745FCDDD2DE2EE157AA8E6EE17710F0ABDAEE61E1671AF157AACE65E2FE21E157A53CD3D2EE2DEC0D85955B36F12F6495DDF89AF198F11DF0DCB1C15EA497DEE6096D2BC774199DCDDB0F41566388FD3F5BB8751DDA97F379165D2D832238EFC5EFDD91419D3719F4749606C54EF0F45C674B4E7512D58C6BAC8968EEF3C4A8FD455912B1DCF79545FC5958EDF3C6AA8E24AC76B8A9A201A5941CCBA519F2BA5B7467D1BE1EFA074B482DE6E597D7A96B2AC66266B0316D529696BF8EC2B64956C0B51122C415B57A75A30A87F4768896ED90823A353BF5AD6F23C53595E6BDA26D59F16244925A305693DC85A43EB9A68F6A4B9CA124BD6E95165AE92757A5499AB649D1E95E33AB9D8BC5179DB4E453E5BB8A733361B97FEA0CAFE033CE1117CEC5C56C852922359393F2B39475542DFE5E45056E2112D2BE7EF10F3DD54BCC749A12CC3233A560AC74D598A47F49FE6A62CC723864F7353967481E8FFDDD84098D370389E49563251D6E0116D2513D5E31ED111B1461EC973F5D55C548F7AC450CD45F5A0CF812F70ED08B9FA2AC940CAE87AEE34BB29A3EBB9E5226ECA82F2E876113765537974B7889BB2B13CBA5FC44DD95C1E3D2CE24E6DF01D72FABDB1D03785DF89ABB1A77076E370357C4D255F6A6B144E56F2A5F645E1DA4ABED4A6285C1AB570B81ABE3472E170357C69F4C2E168BE0BAC391D582E8FF13C5B589DD6B689BF5E20E3BCA88CF145F9D1293367944BE4D8F51AA41E0D93190735FC74995082D6CD2364CAD7A88D4DC04861529E744D7D7EC796788551BC85FEC195559D2BEB917E9EB589C722E35E5DD1B1AA5FB5D5F3D88BBA365F67E5B1311FC69157A3C32717F3CDDB5A5F2296B0071B98C487D011F70B3C81B02B17948C9A32A99483F806B66171DE1EF48AC9C9D94EAE1FBF8F25AE09AEE5BF80C6759FD2D26864CAA8338B1DE89BE69A63629627C8731EC016C2274A3467B9442AE106ADD9B39C734CCC821EE9A6FE9DCCBA16CDC661E7ACDFA007ED3A19CF4A6153567C1262D7C226E38D4B9AAD2D174BD3B9E50EC61BCD9CC3A42CB87EC871A48898E1D53C83A1CAA7F7E3D2E8E9AE4AAB47F0243813515C3C3A65C6E7ADF6C90AC6F39C2F2B974825E0B3B0033CC3A19EB4D6A163E6FFC07CC05B7B0E13B384DE8A62C96128960368BC862B45A68C1F506F6D5747185937969543C7CC76B6D4D6F155E0B3749A9947CF993FC042AE159E8847A7CC6F30875C8CD73E9A27A35F59FE729958CA2D98C528D61C26667987114133A4F76DE91B8C27EDDFB43676504FED53F61057A5F10A8FB69C1F26AABC097CDAE1FD273E83C06701C858C222E701C6948EB38EC6DFDF2731E68A5D05FA27F4F717A3931AB67AC9FC6AA3952C2B25370B24F3EB8F56725B29592E90CCAF485AC95DA5E47681647E95D24AEE2B25770B24F36B9856F25029B95F20995FE1B492D79592870592D75592C74AC9EB40F20566A17006B97773489C7795B096F157B3A7621F79619BAF617DF47C729EF9B565654379183160BE7180D227814F7C77C2E7F07558E4D535FB2670EF09EE39C295831760C0F5EC12C632BD40767A808C05770AED13DD5218CBF06A3CF32B64A8B63FED7EB4335C4DB5595BCACBB0F9D013D44CC7754D66262B23394659CD282B19DB6AC6B692B1AB66EC5846BF3EFE0891ED13E0E67C791CF23DC1287B7059205AC8D5C44ED6B24B28CBE573492F33CC546DED6A90734E5C9FF5759ADFC132CF1057EC61BC6CC1ABE9DAEA7D656F332BE6B19EEF062B1E2713A55D601CBE42BC86BBC80E8AE56C74B48778478F82BDABEDF771D87ADC4C6BADDED3B6A4F7B11C66E5B8D7EC6A7C5298BBD8F818BD4E3DDAB3A7D9B9DFC5B2729C3486E6F1CFF0F8B8EF6FEAF311D6D72698A97E56DF1E8C564ABC75F2F9E8CFCAB3916789AB4E66E9B9B395292B64CA4A997CC4E765B61532DB4A997CACE765761532BB4A997C94E765F61532FB4A997C7CE7650E15320756A6F5A9774C3F790CCD137B5C0E61396CDCA64737AE83FAC8C3CF76251CB27D157A67EBB9321E29A13DE7878BF22E4ADBB85BF917F0C33BE8159DB70ED02761993BF0412BB07D09BB75564EEE07F84EFBAD497092C0C90837985D73735CEB701A399A3E9DE3FACAFA0D0637985C628E581B4447D66934889E94B2718886D4D3CA61281D354E9B3DD9EEC669B2373E2287691DA627319DC30C24A677184A7B8DD3706772A61CC6EAB881FD74146A0C50B43CABEB91D4B574BAA6ED4C3A5DD3B2A4D3356D87D2E97A20752D9DAE075247D2E95AF70CD5B3D269BB348EA4D3E69AA9FBC6612889ADD3E59A6C5FEB74B966C6B5D725358A5AA7CB06762652A8C149A37AAE7516B726ADA40D3444C9EA5CEB1BB75731876A0214A5EDCE69A0813EA6506D80A234DE398B6A600452A83E4051BAEA9C3E1BD03B85B21AA57AB80BC66FC3A0360EB52135DA3BBD8F0CC65B1D65517DA0F301DA40E9BD0F661E5A6217D49D96E9B53E92FAEC9DD6398CF79BF43C383A1EBA6D9B480BB4171A027B97A4CCC1699EF65483D33C8D681DA2015BA5705D84A3AC7D707A471C65EF43306335CCAC35049141C3440783EB810E462C1D896C221CE597D6AE0F104759E33AE885868918D6414F7073CB3AE80F09FBB4295C17E168B9B63F469801E9F60E118E6EEF3AC2D172C70847B77713E1A8F68E912FA2ED6F0C220AC9D8DF18CC8492B1BFD1F507E2E8E8B48B7094FD8D417FB44CF43406FDD13233FA1878A701FA83EA913198191049F5C99878AA96EC954DE0A90673AA8142360992EA994D325BB464DF6C82591A91949636C19C318035D239449F20A91EDA0433364AA7C6CCC6E993EE1D9D99F86C8FCE2956819DD119C32AA8DB86CD86BCF54816E7A3343A6F5A056399CE789AC8667A26EE6B82B87ECDE43532EADD1E5A45E740614E4DA3426B6D595DAF230FB162B4188E16495A60138D9586C9AF9AC402E9084C46D91F461F1C764CB0741D7C06279978530699D008DFE9150A99789F9EC9D67C5E34C22FAA976490F95856BA4D6DE22D7AA65D6D14EFD07622838CC9B2D2996A3BEB2DAE06696FD1796B3B8B41E9FA7689C6062683EDA2FAF6E07FE80CDBAF0B70A826914E5B4C9FCC03F42C2DA3EC618051407BE42FF0978EE7BF180CEF21A463A267325CE34069F4B86C1D0FBD56D2390CBF26D1188BE52C6B13E068DFD21A6D5A1C9DE937118E5EC790118E5F81F038AA1F712CF9F6D2AB1563C4C7CD735D80A47D999D5F112999ECDFCEB0BE96F46CB78AFA858E209BC062B045B125E34AB3FDEDD7A7ED1DBDA3EF11D6B471E51CF744EAFD0B27F34C315D0FAF2981DC47B3BB3B5DEF9F5F0FF127B88AA7099EC4ABC8BD0583437AAE93DB6F863BD9B722773E9E437AAEB3C0DDF56778066023395B3EBD6BCB1DC413DC7D8667CF7EA7C535D00587F13CF8CCFD04CF91737B9A390CB268EE77575BFF74FC08F8AF227E925287AE67C637DE5C174AF0A550D22B3C7F3E81B6ED7E46FD86196D43E1BE140E874C7EBFF15C97B97BB6D4C1ECE5C13D8BFEEC452C9FC359A6FC9EE12DEC756AC49DAB4B0957C3272BF964812F1EC73CC6F2686BB64FF7EE03EFA17BF6003B7DB41F4947657DB9BC9CA3D9177130DFBF55C8C89741FE70A7C28BD9E995DA0D87A159528FC0633C0FEE9F7D303B4BC276E4EA554653CCFEE40FB7EB7C69394A9AB5C4501B1482E2D03DA87D4A7C9605DF4D34C0DAD6DAE455790974F965121B7167DEC8D09B78826A135DBE2411F569DFA641F5450E5DCBDC2C62E6EB6C7DFC2AF197256C99313D695FC29619E5CC5F94D065CE7611675BC5393F855F422327EE52CD9D4598DFB125F4D9C267B32733B7833FEC81321A592F708EE960E66BBD5BCD96C3284B9A8896C3E598DE618FDB5521304AB6CF42699465C177B75DCD1C43BF598943865CEF02DF057812FECD21FE3478ACB5BA1273F69DE9F537E14FCAC6A5C37905632F5AF2E7D8D25AE9932B57A8F5C99C537D9DED202EA35356BDB7D19E9BE5F437C7A54C7B75FD29E38DF208AA74EA79F208AA74FA5E8F3C822A3DF727794C5AFE59C4EFB3C8DDC997F16F0DC8DDC9979164995CDBF04EE722D6DC9DB48C8DD6EC9B15AE8C5DE4B173468CFE7D841B9E51F4EF53A5A5D4964F25C77B48F3ECB97DA6B9BBB46DE6768DE6EED2F699DB039ABB9BBE6F86C2D00C5D0543CE2AE29D9425869E65182A180696615DC1B0CE309CC146F569D847970FD83DDD9885E759CBE5E6920EB08A63CFBDC7FBE6D311CCA3E7DCFA2DB84F66B526DE0BFECAB6A2546E2EE91BF8091FC55C615FE894C9006B4BA532301FD3110866527BA36F5C93B2AB60F916D5954D255E60172FBE4DF610D98CD6C7D6EC77A564D6964EA55EC163E96CEB0A3332BE9F0167FD1AB9F5E597480EF349FF7EE0CFD48162E26BF33DF24B12FDDD78AD2577872A732FF094365DD6232C07C675885872F66D49492BEB06E7BD31C74DDF8DE1EBCCA3725CE1D9EC3C4F8CF01C67C874F01DCA69F694F66B096D59E7A70DAFD0E707F061E8816D845383E579AFE0DB31CE5DB1AC211239630BF5EFC90EDB4D612C83F595F4B92B6978CA48CBE9FB0A57D7B7907F68F4A3FA935A62199FE3B5EFBDD6D90DAEFDF1BC397C8EF719F24A5C497C01AFCBF3E6F03CEFABE9C9F9D9B39A12961B4FA7856F7BB7EFA6DF1ADB4B33B6DA32A104CA27E8917D33DE23CCCBE72DFA1C4B5D1DD2F58F5A7C1DBB3F0FB3AA624FCFCF5CCD938337335FDEB95AA6D72DFE1DDA8FA36007B106FE6F107832F04DE0A96BFE9D97752C6599BA865FA18D9F97E83972F2E2F51C1BD92C919667B0B2B47F47CCD6F8AD47A89F8D3FFD93C01292E67B51A3A7C4849898034F79EEB3FE9FC720CF6F3076F78ADDE7F5F1B5396E9B456E33589941CA2C2EC729B39C6D06D966705D06D765707D06D7677043063724B8C948B9177F55DFF0FD62E139FE126ACED5AB6FBF9858E3CD8C871C5B1E97E7BB0531459E2944E438D2DE0AAFE7F00F04FE61869FDBE194B1C3296B8753D60EF1EABC06F66A8A4D6D76CAD8EC94B5D9296BB353C666A78CCD4E199B9D32363B656C76CAD8EC94B1D92963B3BEAFCF26378ACBE4EEDBF2369BA4E6511A6177A5E4FEC72321FE079229F353),
(119230,1,0x0701000024030000789C9592496EC24010451F5B24EE60B1271E30284804769C00D61693000126890DE2DADC806F375846DD4A847AD1D555AF7E0DF68D0643C65C3972C0E3C29A5F32769C48F9A24DC807816E4F9194A5FC2B4553366574C694091D517DBDC68C68D194E2896FF2874A5679177AE7A5BFC81FC9E35B3E432ED9322F7D197BDD071DC3BB23CFACB3BCB9148F247F6AFCCF19C595A6BE289A3E66496A4C61AFAD79DECB30557ED4CF4E7DECB58DB9F69FBCEC2F51CEB5C62E6407FA1E91B6EED1935D9C7E59DD449F545851B14EC0A783896A4AB1AC8183E95AD5220715575424BBE72006964EE8ECDA9E2E7672E14BC56E8D31BBF2DFDAACEFFC6BE10E314B7C90),
(119480,-2,0x30),
(119480,-1,0x30),
(119480,1,0xF10001003C003F0078006D006C002000760065007200730069006F006E003D00220031002E0030002200200065006E0063006F00640069006E0067003D0022005500540046002D003100360022003F003E000D000A003C006F007000740069006F006E0073003E000D000A003C0062006F007400740069006E0067003E003C002F0062006F007400740069006E0067003E000D000A003C0063006800610069006E0073006B0069006C006C003E003C002F0063006800610069006E0073006B0069006C006C003E000D000A003C0063007500730074006F006D005F0063006800610069006E0073006B0069006C006C003E003C002F0063007500730074006F006D005F0063006800610069006E0073006B0069006C006C003E000D000A003C0064006500760061006E0069006F006E005F0073006B0069006C006C005F00730065007400740069006E0067003E003C002F0064006500760061006E0069006F006E005F0073006B0069006C006C005F00730065007400740069006E0067003E000D000A003C0071007500690063006B006200610072005F006F007000740069006F006E005F00650078003E000D000A003C00710062003E0030002000320031002000350030003000300036003C002F00710062003E003C00710062003E003100200032003100200032003800360034003C002F00710062003E003C00710062003E0032002000320031002000350030003000300032003C002F00710062003E003C00710062003E00330020003200310020003200340035003C002F00710062003E003C00710062003E0039002000320031002000350030003000300031003C002F00710062003E003C00710062003E00310030002000320031002000350030003000300034003C002F00710062003E003C00710062003E003100310020003200310020003200340033003C002F00710062003E000D000A003C002F0071007500690063006B006200610072005F006F007000740069006F006E005F00650078003E000D000A003C002F006F007000740069006F006E0073003E000D000A000000),
(119567,-2,0x30),
(119567,-1,0x30),
(119567,0,0xC8110000866E0000789CCD5D4B6F23B91166AE01F21F067BDF44CD7E031B2F66C7E3DC72D9E46CC892FC805BB26249E3F5FEEAFC8490557C378B647BF610083396BBBFFA8A2C16C96291DDFE2FFB13FB89FDCC7E637B36B14FEC1BDBB15776624FEC851DD8DFD90FAC627F652BF1F393B873601B717D2BEE1ED803DCFD37FB17BB613F0A54277EFB995DB1BFB03F0BC617766467C5723257D7EC8EBD8BDF4FEC96DD8B7BAF02730B6CF2B75B21F302682E3E83D0FA13FB5BB18CD67011F7E5F58BB8BA133FA5FC495C99E00E5E390283FC6D2F24EFC59509D0A86F3943B9EE9DB0F4F76A9F7394EB97DAF67F5849526C5499E46F67D0F406AD39097F92AD38896BEFE033C8585EAEE58C58B63B8196BE23FDE94DDC59832F1D661A699CE691BEF900257B004D07F14DEA398BD25C0C0B8542960DD8F256FC5B0B5BDE422F933A656F90F2F47D5FFE287E1E540FC1DE2CCBFD08967962BF43C965EDC25A2E972FD1ABBF3D016EA9D6B9B4AFF3155AFE56B01D0572276C125A2B86D01C8FE0B77B40E04825EB895695B57D1723D09518D990AF0C5DCE5D39652D4397737381AE8BB9F922EE5AA09B62EE7A117723D06D3177B388BB15E8AE98BB5DC4DD09745FCCDD2DE2EE057A28E6EE17710F023D16730F8BB847E83BAB62F631609FC4F50D7B8E8C18FE5D57662F500FE2E7066629C97B25A213F7732D3E9FC5E75A7CE7A2255A88353E8B72CABBF2A7FB7D25EE7F11F5BE16761DC5B7AFE2E7B5F8398A6B5FC5B74A7C24F617F1F397EFFCFE45F8F3B5535217234BF345E8C6EF1C4A86DF7B518771F67D10E5BE31576F8CA4FB7DA53EFAFB4DF4E3F2FF319FB00C7F24F7FFDF47FACB4AB4D81753DF55E063EE7717E3F358BF8DD9CCBD86DFA5BF36C27BAE676558E293BDF0A3CFC29B6E0497CBD908BEAFE27FEB93A8B711BF0F80BFF1F06EF96C1F8EF556B7379F21E2B438395EDCC22C2BF58FDE4C4163F38C3813B7E2336619C379388EE2C05841EFC93186B36F1C55C348DD67D9C2F9368E9233E72ACB15CEAF71545BC415CEA7715457C415CE9F216A82D5816CFB1F85CDA4EFF5A22DE4982DFF75C2462B68ED3A694FCB92D755CD748DE0518DD0D6C3CFB64057CEB710C5C113A47735A2069DF87F809AC89A0DD033642FAC939E6799F2FA6A5537394FD6A049CE3F35686B41570FB5ABBC6896E6CA6BCC79A745E5B972DE695179AE9C775A548CEB60D6CA15FB24EE6DC5EFF29ECCA2E875E20F42F69F3012EE21E699EB7259727A7852CF17A1672F24E4DD941ECA4B2CA24EEAF907ACC12E62FD95D24279864534492D296ECA532CA2FD3037E53916D17D989BF2A413ACC6DF940FB83986142ECDC40B99286FB088BA90896A718B6888D83F8E4C73B5C55C548B5A4457CC45B5A0CD499DE0DA1E7267AB20239047977387D9863CBA9C9B2FE2A63C288EAE1771533E1547378BB8291F8BA3DB45DC94CFC5D1DD22EED007DF20C7B6551EFA2AF01B7656FEE4CE6E295C095F55C817FA1A85E3857CA17F51B8BA902FF4290A17462D295C095F18B9A470257C61F492C2D17C27C801EF546EA781A8B382389062B61296750DFB47D253F1B727C8079DD8B3F836419E379C41F2123176B94320FBC6A47A45093F2DE36A9096BA873CD639B08A65A430218FDEC1926B058CE9A53D9B80C9DFE7DA40F426B3E6AF660F44AEA2E518709CD52F8D45C6ADB822A358BBBF2267B827716DBE2392C6FA7C18619E953D1F4C34686B54A99592AC77A52C582EED6BDB826F4CEC9DC9B8FC09F60D75BE514B8C60E501D66A9DA7AD443AD4B763DFC07B34CE7A8CCC781E8C77B96DB80AB47E84C32F07EEC43D412BC87676F7522BC8E171B0AE5F5F5A2A64976B920DB4816D3569C101B23C6DD06A31BCCFF800ABA53BF01B77AFD8E51F61BDD9401EA5F1F8F3D2A1B60BD472EBD905F3BB8D5ACDFAFC73BCCF8823DC45FC3FA92CB6CF5C81DD6BB3EE2F919B6BF806ADAF33E47E9BCA528FA0A39B69A0E4420DB81FAA3370939A03425B72E8A11D7850A7F6229672F89AE5EA76037DD9227E0C7C288609597047C1B7BCCC816049FB802F44FB6C2F6A8736DE47C3BBBE2C8EAD6761EB3D8C57380F5A4FEEC0D33A2899CF9B960CB5E0D90CBD038BEB0C7F241DE0E404E69BC640534E3AD486FBE73BD8F70D4F5B5430EF0FD0F7EBA0E5D292BE96FFC02CE5F7830A4668B45615B4620CEF33BA6367C8D8C22CC33DC6189E62DC410BB9FE36C0D827B3EBE118454B85ECEF501FE99D7BE8B717AFE43DE42B319B38041A5292BE163DE74B2F7B66787EC7F71BC95E290F72B5A425E75ADEC1D3CEC4B8582B0DA177A625432DAF301B9ED43CB35727349E3D5D3DB4770F3B7C5DA02B2FEF6BBC3873B31BB5E0ACCA21A7EC6A88E17DC637E87DBE87A26F8E30E7B96C2156335DA01FCB91575A6C03E59723DC16A2CC30624BA335E7BB8AB12F0C7766EDC88EFB33B84F828C392C72EEA0CFCA4873AF66A5DB20E25E253364BF824F7C52634C095BB9E67426566BE6859AAB059AD3B959ADB92ED4CC17684E676BB5E6A65073BD40733A83AB35B7859A9B059AD3F95DADB92BD4DC2ED09CCEFE6ACD7DA1E66E81E6BE48F350A8B977349F603673679F5B33FFF82BCF1C5633FEA6CE7F6DBDD159AF58B13C72FE39CEC6B565B2AE3E8C4E7075B503E903C3D3291B1811570E7F0E8BBCB264DF189E93C3F3919855790206CCF5E7309AE909D6E73B5893E1A9C66D605B0AA3195ED4C8FC026B74DD9EFAECEC11AE86D62C95B23AF42AEF014A26E3C92A982339AC3E4798FBB58EB4548A9D7F889D17B2D71F62AF0BD99B0FB1374976BBD7700F51F783620FF9E238E47B805E7967D6BCE85167158FE99E9043692EBB72B63ADD35BA2E5D0972CE89B96E5BA6F91D94798438640BFD6B0DA3A02CAD3C33FB3AF3FA34D6F25D201B745011DE09FAED0BC47A78427627588ECA465B888F64AFD99AD27E1F872EC745D556DB3DAC4B781FE530EF80E768CF6A0C73D7523AE6BE8258F6AB3AFDB652252F97B6DAC21C843DB16739690CCD63F747D371E3B5F8790F19CA0966BA2FE2DB9DB2528EB74C7F3A7AD4FA74E49AE32AD399DBD3D73A79814E5EA8331D315A9D7581CEBA50673A56B43A9B029D4DA1CE74946875B6053ADB429DE9F8D0EAEC0A7476499D7A8CBD4AB493C5D03CFE089C42680E1DF7C9DE8DD9611BB960DE4FE637744BA6D1C8F9CCE459FE63615493435BCE77132B9E84CDF1F98C1B189D37D0369857FC2190B9829168053D80C379A895D1FB0E719FFE5605384EE0B887EB54AE648EAB0DAE865C544DE0DAC2F2750AA773A77344AF100D59A641215A52CB68101569A795C15036AA8C355BB2DE95B1A4DEA18C616A8369494C63301D89690D86B25E652CAC7379318CB631E65729D4E0A0687DDAD603696B6E6C4DFB1937B6A67571636BDA0FB9B17547DA9A1B5B77A48DB8B17565764A63286DED5C3FE2C69A7DA2ECA3C1501A6B63CB9EAC5F6D6CD927FAB5B525D58B6A63CB0A76E1295467B4512D571B8FEB492FA91D0B51BA1A53FBCA9C068DA12A074559BB3116A8A08D2954EDA0288B37C6A32AB3031A43B50E8AB25563EC89B9720AA52D4AB570E3F4DF2A811A0D6A242DDA1ABB0F098CF53ACAA35AC7E61DD481B27BEBCC3CB4C6C6293BADD35A7D20EDD91AABA73076DCA4E7C1C1F0D0751B3D2BD0A350E7F83B277576C6F2F448D519CBD388DA202AF0550AD77838CADB3B6377C451FEDE3933569598B53A2732A812D141675AA0811E4B4722A387A3C6A5DEB441A3722A14AEF270546BF54E4BA4E696DE690FDC05A4708D87A3F5EAF6186006A4EBDB7938BABEBD87A3F50E1E8EAEEFE8E1A8FA0EDE5844FBDFE044143CE17F833313F284FF0DA63D104747A78D87A3FC6F70DAA34E444F83D31E7562461F9CD1A983F6A05A6470660644526D320423554DB6CAE88C549D3A634621AB0049B5CC18CC1635D936A3334B2392B2D2E8CC191D7823BD86680324D542A33363A376AACF8CC69E74EB549013D3287A4DB172FC8C5E31AC9CB28DC9D590F51E9EC4D9288D5E37AD9CBE4CAF782ACF67DA44DC5739717D9F58D770AF755BA815BD0672D7D434CAF5D63A69EBDE1B2156092BBABD85931E58797DA522F9B8B3EAD37115C5C9BDD51F461F29EC1060E932D8151C4FC49BDC5909E149223A43C183D1A74DACD6ECBA6880DFA856E2CECA47B3D275AA83D1A24DD4ABF6E21DDA4FB8B362D2ACF44AB59EB556AA04616BD1EBD67A1683D2E56D028B75E4D8C59D7589EE8134AF5D55A4B4B7AC0AB4D31ED306F3003D4B736FF5D0412FA047E44FF08F8EE73F294C7A84E086899EC930C781DAE87E591B1E3A57D2184C3A2751298F4D79D6E8E0E8B1A556D6D4387AA55F79383A8FC13D5C3A036171543B625FB2F5A5B31583C7979AE71A07498F657A7E45A43D7348CFB0B694F46CB7F2DA858E202BC763DCB3CEFA3E669AF5EF363FADEFC8F385F790D3C6CC399EE894A7200E6AA731CC87974820F75E9D870FB3FEF3EB2EFE0057F1098D07F6C262EFFD49212DD7C19C5AC3A700D62CF6469014D2721D193EA570843D001DC969F9F0AE96DBB107B8FB083BD2F6BCC6193C115B76801915F7F37BF3947E5AD6F2E30EFD01769DDDB3DA9A73048FE80C27854746A9E7CDD4C8EEABEF01FFCCEC9E8BE42B439733E37BC0CE0B355829D4F4023BD70768117D8A52BE774BFA997B02268543267BBADADAA986DE5EC36CA0F352319C66D8A913447852D23EF3E2972585D34CF153D16B386155317D2E228F2BE1E3857C3CC3E7F7FB3446F3482FD77B82B7CE68235B7907E78BE4B813F6E272B9B89EBD3A5DB153DFBF15E888CB20BF7BBEE1499D2F0B9F55486168163B0A741013AD544CAEDF1351AB33DF8D39599F66B19AF05CEF9D3AC1E2D6D43E63A69FB3C2FC9666CF4B525AEC3359B193F49DEA6932DED071D5520E4AB3F661ED9D2904C521DB5E8E4CFE5344F8DEB70EB268BD5AC1C535D0F2CB3456EC4ABD5DA355910B55275A3EA711EDA9DF8C5265F85D742973B588395D663D53AC82913687CD33866F4DC861F38C7C36D2E4D079CE7A11675DC4397FA3420E8D9C78AAD67D3EA282918AC37A4AAF90E7282D2D9F0C7D54E749634F1FB8AD914723EB099E0EDBA908409E9CD372B85FAF7B500A17637A83F3766781B852E73D623C2E4AB3E03B32CF6AA6A2DF609742BA5C6F0CDFB97A60F68D30F6297FDF6A651273F68DF28057669F79F6A5DDB907A3395AF3C7D8C252C9A771CE50EA837ACAF86576FA398F0E59E5394BFDD473CA7E735CC8B415D71F2223531C414987A3501C414987EF6B892328E9F9D812C784F28FCC7F4F49EC4E5CC6BE0D2276272EC3499958DDF04E63E2DED89D5046C77CFA8D19E7845FC4B173465C43D838D97DC6D3BEB79AD6522A1F6AF6CFAFC6D963675C637769DF8C9D588DDDA5FD3376FE3476377C8F1085A1199A02869857F8A738730C6D92A12B60E8920C7D01431F6138828FCAA789EFCD9A419F2FC7757D9C352F37D724DF08FEA0F238FE59F197A4A69CDC5CD337E8CB36D238C389D129B2D62B950A75E0BA4A4609B80ADA2A9B60B64AE7C7E2352A930D359EE0942FBE597BE7B5ABB4C75A9D84A574964A875ACF30AAC8D5D119664D7CD705CECC257ACBE5976876D77FF65DE91F2903C5942ECDF7E8CF69B477FDAC4AEC0E2573CBF069725AD6223407C65E8858F26CDD1249ADEB02CFA2E39A347CBB882D731A15E3729F0F8FF3F808CB7184D508BE4F3E5CED84ED9A436BD6F9D38C6768F31D8C61384AEA28A4049BE63DC3F88BB1E82AC9EA2291D3F750FB3703DC7A5318CDA0C74AFA392DAE78F248CD69DB0AF3EE6B582348F4BDF8849E98C7C778F5DF00902B10CCF2A57963F818EF23ACFD3067F804A36E9A37864FF3BEA8969C3FAB5622A1B9F16936F72F5FE8BFD3B156BE17AEAA4A655C0DD498207BF6458D1EEEDA795EA38FB19495C1E62B2A95F3E4C65BCB24CBF4D827675645ECE1933667B55BF0AA664E3D7ECCAF6BFC1B5802FBC306A20EFC1B39F84CE12BC3E7BBD36F1E2D63C9EB94257C863A7E5CA3E588E9F3B32F3AC659A22DCEA075C9911E316B3582DD43F974246A770B73489AEF49F4A31C13627C0E7C3E741B9D09D218E4F91D7AF156B0DB55B87F6D8E5B4791EB089647903C8A8B71F228671D41D6115C13C135115C1BC1B5115C17C175016E525A6ED967F10DDFDBE6BE3120879A73B5E2DB8D8A3A5E557F88B1C57171BE8B135DC4995C448C236C2DF77A0C7F47E0EF66F8B91F4E113F9CA27E3845FD10AFCE4BA0AF86D8D067A788CF4E519F9DA23E3B457C768AF8EC14F1D929E2B353C467A788CF4E119F9D223E6BDBFAA85649BE4CECBE96D7EBCA705EE470FAA5679573A69646EB532CB1BF0BC7D8FF00F66388E6),
(119567,1,0x1F010000E4050000789CED944D4EC3400C853FB648BD43C41E424208AD54D21D278075D43F41D5360512AA1E9B23F09269A28419A82A58565ECCD87E7E7E1A8DFDC9194346EC58B3C263CB9C7772166CC8B8E782802BAE757ACA644C159F299BF15C659F78E4814BA1627923127A9C8B71C32BC59E256FA213F945152FEB13F1FE9F0DF12D7ED375CA0BE32A96B3D4B99225D27B7B90CF5D59B37E285AA8E39AF4C71EF137D6DAFFBDF7C94EF617337FF7F0FF343F79A6C9DE2A9BEDE7356D61CAFBBC335325F77115A6CB9BF42CA463A9291D6BC7A49D1D91AA66D7C24EAAEDE0116AB378CDB4C4557793AD5141830AE90B113930771653E840F55B4C9190366260F1044E45B67297AAA0A33DE2A68531EFE01FF56ABE73EBC21757CABDAB);
/*!40000 ALTER TABLE `player_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_shugo_sweep`
--

DROP TABLE IF EXISTS `player_shugo_sweep`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_shugo_sweep` (
  `player_id` int(11) NOT NULL,
  `free_dice` int(10) NOT NULL DEFAULT 0,
  `sweep_step` int(10) NOT NULL DEFAULT 0,
  `board_id` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_shugo_sweep`
--

LOCK TABLES `player_shugo_sweep` WRITE;
/*!40000 ALTER TABLE `player_shugo_sweep` DISABLE KEYS */;
INSERT INTO `player_shugo_sweep` VALUES
(119480,5,0,1);
/*!40000 ALTER TABLE `player_shugo_sweep` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_skill_skins`
--

DROP TABLE IF EXISTS `player_skill_skins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_skill_skins` (
  `player_id` int(11) NOT NULL DEFAULT 0,
  `skin_id` int(11) NOT NULL DEFAULT 0,
  `remaining` bigint(22) DEFAULT 0,
  `active` int(1) DEFAULT 0,
  PRIMARY KEY (`player_id`,`skin_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_skill_skins`
--

LOCK TABLES `player_skill_skins` WRITE;
/*!40000 ALTER TABLE `player_skill_skins` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_skill_skins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_skills`
--

DROP TABLE IF EXISTS `player_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_skills` (
  `player_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `skill_level` int(3) NOT NULL DEFAULT 1,
  PRIMARY KEY (`player_id`,`skill_id`) USING BTREE,
  CONSTRAINT `player_skills_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_skills`
--

LOCK TABLES `player_skills` WRITE;
/*!40000 ALTER TABLE `player_skills` DISABLE KEYS */;
INSERT INTO `player_skills` VALUES
(105325,37,1),
(105325,39,1),
(105325,40,1),
(105325,43,1),
(105325,44,1),
(105325,46,1),
(105325,50,1),
(105325,51,1),
(105325,54,1),
(105325,138,1),
(105325,139,1),
(105325,140,1),
(105325,243,1),
(105325,245,1),
(105325,246,1),
(105325,302,1),
(105325,371,1),
(105325,517,1),
(105325,2864,1),
(105325,2865,1),
(105325,2866,1),
(105325,2877,1),
(105325,2878,1),
(105325,2890,1),
(105325,2891,1),
(105325,2903,1),
(105325,2981,1),
(105325,3010,1),
(105325,3055,1),
(105325,3094,1),
(105325,3131,1),
(105325,3162,1),
(105325,30002,1),
(105325,30003,1),
(105325,40009,1),
(105507,37,1),
(105507,39,1),
(105507,40,1),
(105507,43,1),
(105507,44,1),
(105507,46,1),
(105507,50,1),
(105507,51,1),
(105507,54,1),
(105507,138,1),
(105507,139,1),
(105507,140,1),
(105507,243,1),
(105507,245,1),
(105507,246,1),
(105507,302,1),
(105507,371,1),
(105507,517,1),
(105507,2864,1),
(105507,2865,1),
(105507,2877,1),
(105507,2878,1),
(105507,2890,1),
(105507,2891,1),
(105507,2903,1),
(105507,2981,1),
(105507,3010,1),
(105507,3055,1),
(105507,3094,1),
(105507,3131,1),
(105507,3162,1),
(105507,30002,1),
(105507,30003,1),
(105507,40009,1),
(106016,37,1),
(106016,39,1),
(106016,40,1),
(106016,43,1),
(106016,44,1),
(106016,46,1),
(106016,50,1),
(106016,51,1),
(106016,54,1),
(106016,138,1),
(106016,139,1),
(106016,140,1),
(106016,243,1),
(106016,245,1),
(106016,246,1),
(106016,302,1),
(106016,371,1),
(106016,517,1),
(106016,2864,1),
(106016,2865,1),
(106016,2866,1),
(106016,2877,1),
(106016,2878,1),
(106016,2890,1),
(106016,2891,1),
(106016,2903,1),
(106016,2981,1),
(106016,3010,1),
(106016,3055,1),
(106016,3094,1),
(106016,3131,1),
(106016,3162,1),
(106016,30002,1),
(106016,30003,1),
(106016,40009,1),
(106259,37,1),
(106259,39,1),
(106259,40,1),
(106259,43,1),
(106259,44,1),
(106259,46,1),
(106259,50,1),
(106259,51,1),
(106259,54,1),
(106259,138,1),
(106259,139,1),
(106259,140,1),
(106259,243,1),
(106259,245,1),
(106259,246,1),
(106259,302,1),
(106259,371,1),
(106259,517,1),
(106259,2864,1),
(106259,2865,1),
(106259,2866,1),
(106259,2877,1),
(106259,2878,1),
(106259,2890,1),
(106259,2891,1),
(106259,2903,1),
(106259,2981,1),
(106259,3010,1),
(106259,3055,1),
(106259,3094,1),
(106259,3131,1),
(106259,3162,1),
(106259,30002,1),
(106259,30003,1),
(106259,40009,1),
(119038,37,1),
(119038,39,1),
(119038,40,1),
(119038,43,1),
(119038,54,1),
(119038,138,1),
(119038,139,1),
(119038,140,1),
(119038,243,1),
(119038,245,1),
(119038,302,1),
(119038,517,1),
(119038,2864,1),
(119038,2865,1),
(119038,2877,1),
(119038,2878,1),
(119038,2890,1),
(119038,2903,1),
(119038,30001,1),
(119230,40,1),
(119230,103,1),
(119230,114,1),
(119230,243,1),
(119230,245,1),
(119230,302,1),
(119230,473,1),
(119230,4408,1),
(119230,5429,1),
(119230,30001,1),
(119480,37,1),
(119480,39,1),
(119480,40,1),
(119480,43,1),
(119480,54,1),
(119480,138,1),
(119480,139,1),
(119480,140,1),
(119480,243,1),
(119480,245,1),
(119480,302,1),
(119480,517,1),
(119480,2864,1),
(119480,2865,1),
(119480,2877,1),
(119480,2878,1),
(119480,2890,1),
(119480,2903,1),
(119480,30001,1),
(119567,37,1),
(119567,39,1),
(119567,40,1),
(119567,43,1),
(119567,54,1),
(119567,138,1),
(119567,139,1),
(119567,140,1),
(119567,243,1),
(119567,245,1),
(119567,302,1),
(119567,517,1),
(119567,2864,1),
(119567,2865,1),
(119567,2877,1),
(119567,2878,1),
(119567,2890,1),
(119567,2903,1),
(119567,30001,1);
/*!40000 ALTER TABLE `player_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_titles`
--

DROP TABLE IF EXISTS `player_titles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_titles` (
  `player_id` int(11) NOT NULL,
  `title_id` int(11) NOT NULL,
  `remaining` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`title_id`) USING BTREE,
  CONSTRAINT `player_titles_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_titles`
--

LOCK TABLES `player_titles` WRITE;
/*!40000 ALTER TABLE `player_titles` DISABLE KEYS */;
INSERT INTO `player_titles` VALUES
(105325,379,0),
(106016,379,0),
(106259,379,0);
/*!40000 ALTER TABLE `player_titles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_transform_collections`
--

DROP TABLE IF EXISTS `player_transform_collections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_transform_collections` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `collection_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_transform_collections`
--

LOCK TABLES `player_transform_collections` WRITE;
/*!40000 ALTER TABLE `player_transform_collections` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_transform_collections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_transformation`
--

DROP TABLE IF EXISTS `player_transformation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_transformation` (
  `player_id` int(10) NOT NULL,
  `panel_id` int(5) NOT NULL DEFAULT 0,
  `item_id` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_transformation`
--

LOCK TABLES `player_transformation` WRITE;
/*!40000 ALTER TABLE `player_transformation` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_transformation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_vars`
--

DROP TABLE IF EXISTS `player_vars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_vars` (
  `player_id` int(11) NOT NULL,
  `param` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `time` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`player_id`,`param`) USING BTREE,
  CONSTRAINT `player_vars_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_vars`
--

LOCK TABLES `player_vars` WRITE;
/*!40000 ALTER TABLE `player_vars` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_vars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_wardrobe`
--

DROP TABLE IF EXISTS `player_wardrobe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_wardrobe` (
  `player_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `slot` int(11) NOT NULL,
  `reskin_count` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`item_id`) USING BTREE,
  CONSTRAINT `player_wardrobe_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_wardrobe`
--

LOCK TABLES `player_wardrobe` WRITE;
/*!40000 ALTER TABLE `player_wardrobe` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_wardrobe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_world_bans`
--

DROP TABLE IF EXISTS `player_world_bans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_world_bans` (
  `player` int(11) NOT NULL,
  `by` varchar(255) NOT NULL,
  `duration` bigint(11) NOT NULL,
  `date` bigint(11) NOT NULL,
  `reason` varchar(255) NOT NULL,
  PRIMARY KEY (`player`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_world_bans`
--

LOCK TABLES `player_world_bans` WRITE;
/*!40000 ALTER TABLE `player_world_bans` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_world_bans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `players` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `account_id` int(11) NOT NULL,
  `account_name` varchar(50) NOT NULL,
  `exp` bigint(20) NOT NULL DEFAULT 0,
  `recoverexp` bigint(20) NOT NULL DEFAULT 0,
  `x` float NOT NULL,
  `y` float NOT NULL,
  `z` float NOT NULL,
  `heading` int(11) NOT NULL,
  `world_id` int(11) NOT NULL,
  `world_owner` int(11) NOT NULL DEFAULT 0,
  `gender` enum('MALE','FEMALE') NOT NULL,
  `race` enum('ASMODIANS','ELYOS') NOT NULL,
  `player_class` enum('WARRIOR','GLADIATOR','TEMPLAR','SCOUT','ASSASSIN','RANGER','MAGE','SORCERER','SPIRIT_MASTER','PRIEST','CLERIC','CHANTER','ENGINEER','GUNNER','ARTIST','RIDER','BARD','PAINTER') NOT NULL,
  `creation_date` timestamp NULL DEFAULT NULL,
  `deletion_date` timestamp NULL DEFAULT NULL,
  `last_online` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `cube_expands` tinyint(1) NOT NULL DEFAULT 0,
  `advanced_stigma_slot_size` tinyint(1) NOT NULL DEFAULT 0,
  `warehouse_size` tinyint(1) NOT NULL DEFAULT 0,
  `mailbox_letters` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `title_id` int(3) NOT NULL DEFAULT -1,
  `bonus_title_id` int(3) NOT NULL DEFAULT -1,
  `dp` int(3) NOT NULL DEFAULT 0,
  `soul_sickness` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `reposte_energy` bigint(20) NOT NULL DEFAULT 0,
  `pvp_exp` bigint(20) NOT NULL DEFAULT 0,
  `goldenstar_energy` bigint(20) NOT NULL DEFAULT 0,
  `silverstar_energy` bigint(20) NOT NULL DEFAULT 0,
  `growth_energy` bigint(20) NOT NULL DEFAULT 0,
  `bg_points` int(11) NOT NULL DEFAULT 0,
  `online` tinyint(1) NOT NULL DEFAULT 0,
  `note` text DEFAULT NULL,
  `mentor_flag_time` int(11) NOT NULL DEFAULT 0,
  `initial_gamestats` int(11) NOT NULL DEFAULT 0,
  `last_transfer_time` decimal(20,0) NOT NULL DEFAULT 0,
  `fatigue` int(11) NOT NULL DEFAULT 0,
  `fatigueRecover` int(11) NOT NULL DEFAULT 0,
  `fatigueReset` int(11) NOT NULL DEFAULT 0,
  `joinRequestLegionId` int(11) NOT NULL DEFAULT 0,
  `joinRequestState` enum('NONE','DENIED','ACCEPTED') NOT NULL DEFAULT 'NONE',
  `frenzy_points` int(4) NOT NULL DEFAULT 0 COMMENT 'Upgrade Arcade FrenzyPoints',
  `frenzy_count` int(1) NOT NULL DEFAULT 0,
  `show_inventory` int(1) NOT NULL DEFAULT 1,
  `bonus_buff_time` timestamp NULL DEFAULT NULL,
  `bonus_type` enum('RETURN','NEW','NORMAL') NOT NULL DEFAULT 'NORMAL',
  `wardrobe_size` int(4) NOT NULL,
  `wardrobe_slot` int(11) NOT NULL DEFAULT 2,
  `luna_consume_count` int(11) NOT NULL DEFAULT 0,
  `muni_keys` int(11) NOT NULL DEFAULT 0,
  `luna_consume` int(11) NOT NULL DEFAULT 0,
  `toc_floor` int(11) NOT NULL DEFAULT 0,
  `minion_energy` int(11) NOT NULL DEFAULT 0,
  `last_minion` int(11) NOT NULL DEFAULT 0,
  `minion_function` timestamp NULL DEFAULT NULL,
  `world_play_time` int(11) NOT NULL DEFAULT 0,
  `last_transfo` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name_unique` (`name`) USING BTREE,
  KEY `account_id` (`account_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES
(105325,'Merygen',2,'vitok',339726,0,1367.66,1490.57,569.038,109,110010000,0,'FEMALE','ELYOS','TEMPLAR','2026-08-18 14:54:05',NULL,'2026-10-21 21:37:38',2,0,0,0,379,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NORMAL',256,0,0,0,0,0,0,0,NULL,0,0),
(105507,'Testumka',2,'vitok',139729,0,1358.38,1507.65,569.061,51,110010000,0,'FEMALE','ELYOS','TEMPLAR','2026-10-21 22:17:08',NULL,'2026-10-21 22:55:30',1,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0),
(106016,'Testeron',2,'vitok',333135,0,2483.71,377.142,411.375,28,210040000,0,'FEMALE','ELYOS','TEMPLAR','2026-10-19 00:05:24',NULL,'2026-10-19 22:15:59',2,0,0,0,-1,-1,0,0,0,0,375000000,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0),
(106259,'Tatemka',2,'vitok',264880,0,1367.32,1492.23,569.038,118,110010000,0,'FEMALE','ELYOS','TEMPLAR','2026-10-24 20:57:50',NULL,'2026-10-24 21:32:38',1,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0),
(119038,'Testim2',2,'vitok',54990,0,755.867,1166.99,105.307,72,210010000,0,'FEMALE','ELYOS','WARRIOR','2026-11-15 19:50:30',NULL,'2026-11-21 19:57:42',0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,2,0,0,0,0,0,0,NULL,0,0),
(119230,'Lalala',2,'vitok',0,0,860.848,1211.75,118.651,13,210010000,0,'FEMALE','ELYOS','ARTIST','2026-11-01 08:52:31',NULL,'2026-11-01 10:01:39',0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0),
(119480,'Novinka',2,'vitok',57531,0,872,1188,111.5,0,210030000,0,'FEMALE','ELYOS','WARRIOR','2026-11-21 20:07:57',NULL,'2026-11-24 19:02:41',0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,2,0,0,0,0,0,0,NULL,0,0),
(119567,'Tamtaram',2,'vitok',29499,0,290.097,2075.25,169.75,14,210010000,0,'FEMALE','ELYOS','WARRIOR','2026-10-28 23:44:40',NULL,'2026-11-01 01:14:33',0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0);
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_cooldowns`
--

DROP TABLE IF EXISTS `portal_cooldowns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `portal_cooldowns` (
  `player_id` int(11) NOT NULL,
  `world_id` int(11) NOT NULL,
  `reuse_time` bigint(13) NOT NULL,
  `entry_count` int(2) NOT NULL,
  PRIMARY KEY (`player_id`,`world_id`) USING BTREE,
  CONSTRAINT `portal_cooldowns_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal_cooldowns`
--

LOCK TABLES `portal_cooldowns` WRITE;
/*!40000 ALTER TABLE `portal_cooldowns` DISABLE KEYS */;
INSERT INTO `portal_cooldowns` VALUES
(105325,310020000,1792648800000,1),
(105507,300200000,1793170800000,2),
(105507,310020000,1792648800000,1),
(106016,300200000,1792562400000,2),
(106016,310020000,1792476000000,1),
(106259,300200000,1793170800000,2),
(106259,310020000,1792908000000,1),
(119480,300200000,1795590000000,2);
/*!40000 ALTER TABLE `portal_cooldowns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `real_item_rnd_bonus`
--

DROP TABLE IF EXISTS `real_item_rnd_bonus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `real_item_rnd_bonus` (
  `id` int(100) NOT NULL AUTO_INCREMENT,
  `item_obj_id` int(11) NOT NULL DEFAULT 0,
  `stat_name` varchar(50) DEFAULT NULL,
  `stat_val` int(11) DEFAULT NULL,
  `is_fusion` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `real_item_rnd_bonus`
--

LOCK TABLES `real_item_rnd_bonus` WRITE;
/*!40000 ALTER TABLE `real_item_rnd_bonus` DISABLE KEYS */;
/*!40000 ALTER TABLE `real_item_rnd_bonus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `server_variables`
--

DROP TABLE IF EXISTS `server_variables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `server_variables` (
  `key` varchar(30) NOT NULL,
  `value` varchar(30) NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server_variables`
--

LOCK TABLES `server_variables` WRITE;
/*!40000 ALTER TABLE `server_variables` DISABLE KEYS */;
INSERT INTO `server_variables` VALUES
('auctionProlonged','0'),
('auctionTime','1795946700'),
('houseMaintainTime','1795989600'),
('time','334349');
/*!40000 ALTER TABLE `server_variables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `siege_locations`
--

DROP TABLE IF EXISTS `siege_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `siege_locations` (
  `id` int(11) NOT NULL,
  `race` enum('ELYOS','ASMODIANS','BALAUR') NOT NULL,
  `legion_id` int(11) NOT NULL,
  `occupy_count` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `siege_locations`
--

LOCK TABLES `siege_locations` WRITE;
/*!40000 ALTER TABLE `siege_locations` DISABLE KEYS */;
INSERT INTO `siege_locations` VALUES
(1011,'BALAUR',0,1),
(1014,'BALAUR',0,0),
(1016,'BALAUR',0,0),
(1017,'BALAUR',0,0),
(1018,'BALAUR',0,0),
(1019,'BALAUR',0,0),
(1511,'BALAUR',0,0),
(1512,'BALAUR',0,0),
(1513,'BALAUR',0,0),
(1514,'BALAUR',0,0),
(1515,'BALAUR',0,0),
(1516,'BALAUR',0,0),
(1517,'BALAUR',0,0),
(1518,'BALAUR',0,0),
(1519,'BALAUR',0,0),
(1521,'BALAUR',0,2),
(1921,'BALAUR',0,1),
(1931,'BALAUR',0,0),
(1932,'BALAUR',0,0),
(1933,'BALAUR',0,0),
(1934,'BALAUR',0,0),
(5021,'BALAUR',0,1),
(5022,'BALAUR',0,1),
(5023,'BALAUR',0,1),
(5024,'BALAUR',0,1),
(5025,'BALAUR',0,1),
(5026,'BALAUR',0,1),
(5027,'BALAUR',0,1),
(5028,'BALAUR',0,1),
(5029,'BALAUR',0,1),
(5030,'BALAUR',0,1),
(5031,'BALAUR',0,1);
/*!40000 ALTER TABLE `siege_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `siege_spawns`
--

DROP TABLE IF EXISTS `siege_spawns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `siege_spawns` (
  `spawn_id` int(10) NOT NULL,
  `siege_id` int(10) NOT NULL,
  `race` enum('ELYOS','ASMODIANS','BALAUR') NOT NULL,
  `protector` int(10) DEFAULT 0,
  `stype` enum('PEACE','GUARD','ARTIFACT','PROTECTOR','MINE','PORTAL','GENERATOR','SPRING','RACEPROTECTOR','UNDERPASS') DEFAULT NULL,
  PRIMARY KEY (`spawn_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `siege_spawns`
--

LOCK TABLES `siege_spawns` WRITE;
/*!40000 ALTER TABLE `siege_spawns` DISABLE KEYS */;
/*!40000 ALTER TABLE `siege_spawns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skill_motions`
--

DROP TABLE IF EXISTS `skill_motions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `skill_motions` (
  `motion_name` varchar(255) NOT NULL DEFAULT '',
  `weapon_type` varchar(255) NOT NULL,
  `off_weapon_type` varchar(255) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `attack_speed` int(11) NOT NULL,
  `race` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `time` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`motion_name`,`skill_id`,`attack_speed`,`weapon_type`,`off_weapon_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skill_motions`
--

LOCK TABLES `skill_motions` WRITE;
/*!40000 ALTER TABLE `skill_motions` DISABLE KEYS */;
/*!40000 ALTER TABLE `skill_motions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `spawns`
--

DROP TABLE IF EXISTS `spawns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spawns` (
  `spawn_id` int(10) NOT NULL AUTO_INCREMENT,
  `npc_id` int(10) NOT NULL,
  `npc_name` varchar(50) NOT NULL DEFAULT '',
  `map_id` int(10) NOT NULL,
  `pool_size` int(5) NOT NULL DEFAULT 1,
  `anchor` varchar(100) DEFAULT NULL,
  `handler` enum('RIFT','STATIC') DEFAULT NULL,
  `spawn_time` enum('ALL','DAY','NIGHT') NOT NULL DEFAULT 'ALL',
  `walker_id` int(10) NOT NULL DEFAULT 0,
  `random_walk` int(10) NOT NULL DEFAULT 0,
  `static_id` int(10) NOT NULL DEFAULT 0,
  `fly` tinyint(1) NOT NULL DEFAULT 0,
  `respawn_time` int(10) NOT NULL DEFAULT 0,
  `last_despawn_time` timestamp NULL DEFAULT NULL,
  `date_added` timestamp NOT NULL DEFAULT current_timestamp(),
  `author` varchar(50) NOT NULL DEFAULT 'system',
  PRIMARY KEY (`spawn_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spawns`
--

LOCK TABLES `spawns` WRITE;
/*!40000 ALTER TABLE `spawns` DISABLE KEYS */;
/*!40000 ALTER TABLE `spawns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `special_landing`
--

DROP TABLE IF EXISTS `special_landing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `special_landing` (
  `id` int(2) NOT NULL,
  `type` enum('SPAWN','DESPAWN') NOT NULL DEFAULT 'DESPAWN'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `special_landing`
--

LOCK TABLES `special_landing` WRITE;
/*!40000 ALTER TABLE `special_landing` DISABLE KEYS */;
/*!40000 ALTER TABLE `special_landing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `surveys`
--

DROP TABLE IF EXISTS `surveys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `surveys` (
  `unique_id` int(11) NOT NULL AUTO_INCREMENT,
  `owner_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `item_count` decimal(20,0) NOT NULL DEFAULT 1,
  `html_text` text NOT NULL,
  `html_radio` varchar(100) NOT NULL DEFAULT 'accept',
  `used` tinyint(1) NOT NULL DEFAULT 0,
  `used_time` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`unique_id`) USING BTREE,
  KEY `owner_id` (`owner_id`) USING BTREE,
  CONSTRAINT `surveys_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `surveys`
--

LOCK TABLES `surveys` WRITE;
/*!40000 ALTER TABLE `surveys` DISABLE KEYS */;
/*!40000 ALTER TABLE `surveys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tasks` (
  `id` int(5) NOT NULL,
  `task_type` enum('SHUTDOWN','RESTART') NOT NULL,
  `trigger_type` enum('FIXED_IN_TIME') NOT NULL,
  `trigger_param` text NOT NULL,
  `exec_param` text DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `towns`
--

DROP TABLE IF EXISTS `towns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `towns` (
  `id` int(11) NOT NULL,
  `level` int(11) NOT NULL DEFAULT 1,
  `points` int(10) NOT NULL DEFAULT 0,
  `race` enum('ELYOS','ASMODIANS') NOT NULL,
  `level_up_date` timestamp NOT NULL DEFAULT '1970-01-01 07:00:01',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `towns`
--

LOCK TABLES `towns` WRITE;
/*!40000 ALTER TABLE `towns` DISABLE KEYS */;
INSERT INTO `towns` VALUES
(1001,1,0,'ELYOS','1970-01-01 07:00:01'),
(1002,1,0,'ELYOS','1970-01-01 07:00:01'),
(1003,1,0,'ELYOS','1970-01-01 07:00:01'),
(1004,1,0,'ELYOS','1970-01-01 07:00:01'),
(1005,1,0,'ELYOS','1970-01-01 07:00:01'),
(1006,1,0,'ELYOS','1970-01-01 07:00:01'),
(1007,1,0,'ELYOS','1970-01-01 07:00:01'),
(1008,1,0,'ELYOS','1970-01-01 07:00:01'),
(1009,1,0,'ELYOS','1970-01-01 07:00:01'),
(1010,1,0,'ELYOS','1970-01-01 07:00:01'),
(1011,1,0,'ELYOS','1970-01-01 07:00:01'),
(1012,1,0,'ELYOS','1970-01-01 07:00:01'),
(1013,1,0,'ELYOS','1970-01-01 07:00:01'),
(1014,1,0,'ELYOS','1970-01-01 07:00:01'),
(1015,1,0,'ELYOS','1970-01-01 07:00:01'),
(1016,1,0,'ELYOS','1970-01-01 07:00:01'),
(1017,1,0,'ELYOS','1970-01-01 07:00:01'),
(1018,1,0,'ELYOS','1970-01-01 07:00:01'),
(1019,1,0,'ELYOS','1970-01-01 07:00:01'),
(1020,1,0,'ELYOS','1970-01-01 07:00:01'),
(1021,1,0,'ELYOS','1970-01-01 07:00:01'),
(1022,1,0,'ELYOS','1970-01-01 07:00:01'),
(1023,1,0,'ELYOS','1970-01-01 07:00:01'),
(1024,1,0,'ELYOS','1970-01-01 07:00:01'),
(1025,1,0,'ELYOS','1970-01-01 07:00:01'),
(2001,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2002,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2003,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2004,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2005,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2006,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2007,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2008,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2009,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2010,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2011,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2012,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2013,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2014,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2015,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2016,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2017,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2018,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2019,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2020,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2021,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2022,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2023,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2024,1,0,'ASMODIANS','1970-01-01 07:00:01'),
(2025,1,0,'ASMODIANS','1970-01-01 07:00:01');
/*!40000 ALTER TABLE `towns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transformations`
--

DROP TABLE IF EXISTS `transformations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `transformations` (
  `player_id` int(11) NOT NULL,
  `transformation_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `grade` varchar(11) NOT NULL,
  `count` int(11) NOT NULL,
  PRIMARY KEY (`player_id`,`transformation_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transformations`
--

LOCK TABLES `transformations` WRITE;
/*!40000 ALTER TABLE `transformations` DISABLE KEYS */;
/*!40000 ALTER TABLE `transformations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_reward`
--

DROP TABLE IF EXISTS `web_reward`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_reward` (
  `unique` int(11) NOT NULL AUTO_INCREMENT,
  `item_owner` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `item_count` decimal(20,0) NOT NULL DEFAULT 1,
  `rewarded` tinyint(1) NOT NULL DEFAULT 0,
  `added` varchar(70) DEFAULT '',
  `received` varchar(70) DEFAULT '',
  PRIMARY KEY (`unique`) USING BTREE,
  KEY `item_owner` (`item_owner`) USING BTREE,
  CONSTRAINT `web_reward_ibfk_1` FOREIGN KEY (`item_owner`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_reward`
--

LOCK TABLES `web_reward` WRITE;
/*!40000 ALTER TABLE `web_reward` DISABLE KEYS */;
/*!40000 ALTER TABLE `web_reward` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weddings`
--

DROP TABLE IF EXISTS `weddings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weddings` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `player1` int(11) NOT NULL,
  `player2` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `player1` (`player1`) USING BTREE,
  KEY `player2` (`player2`) USING BTREE,
  CONSTRAINT `weddings_ibfk_1` FOREIGN KEY (`player1`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `weddings_ibfk_2` FOREIGN KEY (`player2`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weddings`
--

LOCK TABLES `weddings` WRITE;
/*!40000 ALTER TABLE `weddings` DISABLE KEYS */;
/*!40000 ALTER TABLE `weddings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'al_server_gs'
--

--
-- Dumping routines for database 'al_server_gs'
--

--
-- Current Database: `al_server_ls`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `al_server_ls` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `al_server_ls`;

--
-- Table structure for table `account_data`
--

DROP TABLE IF EXISTS `account_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `account_data` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `password` varchar(65) NOT NULL,
  `activated` tinyint(1) NOT NULL DEFAULT 1,
  `access_level` tinyint(3) NOT NULL DEFAULT 0,
  `membership` tinyint(3) NOT NULL DEFAULT 0,
  `old_membership` tinyint(3) NOT NULL DEFAULT 0,
  `last_server` tinyint(3) NOT NULL DEFAULT -1,
  `last_ip` varchar(20) DEFAULT NULL,
  `last_mac` varchar(20) NOT NULL DEFAULT 'xx-xx-xx-xx-xx-xx',
  `ip_force` varchar(20) DEFAULT NULL,
  `expire` date DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `question` varchar(50) DEFAULT NULL,
  `answer` varchar(50) DEFAULT NULL,
  `balance` float DEFAULT NULL,
  `luna` bigint(13) NOT NULL DEFAULT 0,
  `return_account` tinyint(1) NOT NULL DEFAULT 0,
  `return_end` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_data`
--

LOCK TABLES `account_data` WRITE;
/*!40000 ALTER TABLE `account_data` DISABLE KEYS */;
INSERT INTO `account_data` VALUES
(2,'vitok','msIJIrBUMWviOEKlvKfWnyn2nXc=',1,3,0,0,1,'127.0.0.1','10-FF-E0-8A-17-3E',NULL,NULL,NULL,NULL,NULL,NULL,0,0,'2026-11-17 18:56:57'),
(3,'vitok33','msIJIrBUMWviOEKlvKfWnyn2nXc=',1,0,0,0,1,'192.168.31.191','10-FF-E0-8A-17-3E',NULL,NULL,NULL,NULL,NULL,NULL,0,0,'2026-11-08 20:32:32');
/*!40000 ALTER TABLE `account_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_playtime`
--

DROP TABLE IF EXISTS `account_playtime`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `account_playtime` (
  `account_id` int(10) unsigned NOT NULL,
  `accumulated_online` int(10) unsigned NOT NULL DEFAULT 0,
  `lastupdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`account_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_playtime`
--

LOCK TABLES `account_playtime` WRITE;
/*!40000 ALTER TABLE `account_playtime` DISABLE KEYS */;
INSERT INTO `account_playtime` VALUES
(2,129216406,'2026-11-24 18:55:14'),
(3,1972100,'2026-11-08 20:32:32');
/*!40000 ALTER TABLE `account_playtime` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_rewards`
--

DROP TABLE IF EXISTS `account_rewards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `account_rewards` (
  `uniqId` int(11) NOT NULL AUTO_INCREMENT,
  `accountId` int(11) NOT NULL,
  `added` varchar(70) NOT NULL DEFAULT '',
  `points` decimal(20,0) NOT NULL DEFAULT 0,
  `received` varchar(70) NOT NULL DEFAULT '0',
  `rewarded` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`uniqId`),
  KEY `FK_account_rewards` (`accountId`),
  CONSTRAINT `FK_account_rewards` FOREIGN KEY (`accountId`) REFERENCES `account_data` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_rewards`
--

LOCK TABLES `account_rewards` WRITE;
/*!40000 ALTER TABLE `account_rewards` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_rewards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_time`
--

DROP TABLE IF EXISTS `account_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `account_time` (
  `account_id` int(11) NOT NULL,
  `last_active` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `expiration_time` timestamp NULL DEFAULT NULL,
  `session_duration` int(10) DEFAULT 0,
  `accumulated_online` int(10) DEFAULT 0,
  `accumulated_rest` int(10) DEFAULT 0,
  `penalty_end` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`account_id`) USING BTREE,
  CONSTRAINT `FK_account_time` FOREIGN KEY (`account_id`) REFERENCES `account_data` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_time`
--

LOCK TABLES `account_time` WRITE;
/*!40000 ALTER TABLE `account_time` DISABLE KEYS */;
INSERT INTO `account_time` VALUES
(2,'2026-11-24 18:55:14',NULL,432394,432394,0,NULL),
(3,'2026-11-08 22:32:32',NULL,259155,0,0,NULL);
/*!40000 ALTER TABLE `account_time` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banned_ip`
--

DROP TABLE IF EXISTS `banned_ip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `banned_ip` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mask` varchar(45) NOT NULL,
  `time_end` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `mask` (`mask`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banned_ip`
--

LOCK TABLES `banned_ip` WRITE;
/*!40000 ALTER TABLE `banned_ip` DISABLE KEYS */;
/*!40000 ALTER TABLE `banned_ip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banned_mac`
--

DROP TABLE IF EXISTS `banned_mac`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `banned_mac` (
  `uniId` int(10) NOT NULL AUTO_INCREMENT,
  `address` varchar(20) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `details` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`uniId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banned_mac`
--

LOCK TABLES `banned_mac` WRITE;
/*!40000 ALTER TABLE `banned_mac` DISABLE KEYS */;
/*!40000 ALTER TABLE `banned_mac` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gameservers`
--

DROP TABLE IF EXISTS `gameservers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gameservers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mask` varchar(45) NOT NULL,
  `password` varchar(65) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gameservers`
--

LOCK TABLES `gameservers` WRITE;
/*!40000 ALTER TABLE `gameservers` DISABLE KEYS */;
INSERT INTO `gameservers` VALUES
(1,'127.0.0.1','123456');
/*!40000 ALTER TABLE `gameservers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_transfers`
--

DROP TABLE IF EXISTS `player_transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_transfers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `source_server` tinyint(3) NOT NULL,
  `target_server` tinyint(3) NOT NULL,
  `source_account_id` int(11) NOT NULL,
  `target_account_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `time_added` varchar(100) DEFAULT NULL,
  `time_performed` varchar(100) DEFAULT NULL,
  `time_done` varchar(100) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_transfers`
--

LOCK TABLES `player_transfers` WRITE;
/*!40000 ALTER TABLE `player_transfers` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_transfers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `svstats`
--

DROP TABLE IF EXISTS `svstats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `svstats` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `server` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `current` int(11) NOT NULL DEFAULT 0,
  `max` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `svstats`
--

LOCK TABLES `svstats` WRITE;
/*!40000 ALTER TABLE `svstats` DISABLE KEYS */;
/*!40000 ALTER TABLE `svstats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tasks` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `task_type` enum('SHUTDOWN','RESTART','CLEAN_ACCOUNTS') NOT NULL,
  `trigger_type` enum('FIXED_IN_TIME','AFTER_RESTART') NOT NULL,
  `exec_param` text DEFAULT NULL,
  `trigger_param` text NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'al_server_ls'
--

--
-- Dumping routines for database 'al_server_ls'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-24 22:45:48
