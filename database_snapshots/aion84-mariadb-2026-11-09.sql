/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.6.28-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: al_server_gs
-- ------------------------------------------------------
-- Server version	10.6.28-MariaDB-ubu2204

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

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `al_server_gs` /*!40100 DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci */;

USE `al_server_gs`;

--
-- Table structure for table `abyss_rank`
--

DROP TABLE IF EXISTS `abyss_rank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `abyss_rank` (
  `player_id` int(11) NOT NULL,
  `daily_ap` int(11) NOT NULL,
  `weekly_ap` int(11) NOT NULL,
  `ap` int(11) NOT NULL,
  `rank` tinyint(4) NOT NULL DEFAULT 1,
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
/*!40000 ALTER TABLE `abyss_rank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_passports`
--

DROP TABLE IF EXISTS `account_passports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40000 ALTER TABLE `atreian_passports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banned_hdd`
--

DROP TABLE IF EXISTS `banned_hdd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `house_bids` VALUES (0,35347,12000000,'2026-11-08 21:21:45'),(0,63094,112000000,'2026-11-08 21:21:45'),(0,94004,12000000,'2026-11-08 21:21:45'),(0,94040,12000000,'2026-11-08 21:21:45'),(0,94044,12000000,'2026-11-08 21:21:45'),(0,94148,12000000,'2026-11-08 21:21:45'),(0,94168,12000000,'2026-11-08 21:21:45'),(0,94200,12000000,'2026-11-08 21:21:45'),(0,94252,12000000,'2026-11-08 21:21:45'),(0,94280,12000000,'2026-11-08 21:21:45'),(0,94300,12000000,'2026-11-08 21:21:45'),(0,94320,12000000,'2026-11-08 21:21:45'),(0,94456,12000000,'2026-11-08 21:21:45'),(0,94476,12000000,'2026-11-08 21:21:45'),(0,94556,12000000,'2026-11-08 21:21:45'),(0,94564,12000000,'2026-11-08 21:21:45'),(0,94628,12000000,'2026-11-08 21:21:45'),(0,94656,12000000,'2026-11-08 21:21:45'),(0,94736,12000000,'2026-11-08 21:21:45'),(0,94764,12000000,'2026-11-08 21:21:45'),(0,94864,12000000,'2026-11-08 21:21:45'),(0,94952,335000000,'2026-11-08 21:21:45'),(0,95208,335000000,'2026-11-08 21:21:45'),(0,95212,335000000,'2026-11-08 21:21:45'),(0,95312,335000000,'2026-11-08 21:21:45'),(0,95380,335000000,'2026-11-08 21:21:45'),(0,95444,1000000000,'2026-11-08 21:21:45'),(0,95448,112000000,'2026-11-08 21:21:45'),(0,95608,112000000,'2026-11-08 21:21:45'),(0,95704,112000000,'2026-11-08 21:21:45'),(0,95756,112000000,'2026-11-08 21:21:45'),(0,95764,112000000,'2026-11-08 21:21:45'),(0,95784,112000000,'2026-11-08 21:21:45'),(0,95788,112000000,'2026-11-08 21:21:45'),(0,95812,112000000,'2026-11-08 21:21:45'),(0,95892,112000000,'2026-11-08 21:21:45'),(0,95984,112000000,'2026-11-08 21:21:45'),(0,97543,335000000,'2026-11-08 21:21:45'),(0,97715,335000000,'2026-11-08 21:21:45'),(0,97743,335000000,'2026-11-08 21:21:45'),(0,97803,335000000,'2026-11-08 21:21:45'),(0,97859,335000000,'2026-11-08 21:21:45'),(0,97955,12000000,'2026-11-08 21:21:45'),(0,97971,12000000,'2026-11-08 21:21:45'),(0,98027,12000000,'2026-11-08 21:21:45'),(0,98043,12000000,'2026-11-08 21:21:45'),(0,98051,12000000,'2026-11-08 21:21:45'),(0,98063,12000000,'2026-11-08 21:21:45'),(0,98139,12000000,'2026-11-08 21:21:45'),(0,98163,12000000,'2026-11-08 21:21:45'),(0,98203,12000000,'2026-11-08 21:21:45'),(0,98295,12000000,'2026-11-08 21:21:45'),(0,98327,12000000,'2026-11-08 21:21:45'),(0,98415,12000000,'2026-11-08 21:21:45'),(0,98491,12000000,'2026-11-08 21:21:45'),(0,98543,12000000,'2026-11-08 21:21:45'),(0,98627,12000000,'2026-11-08 21:21:45'),(0,98647,12000000,'2026-11-08 21:21:45'),(0,98683,12000000,'2026-11-08 21:21:45'),(0,98687,12000000,'2026-11-08 21:21:45'),(0,98739,12000000,'2026-11-08 21:21:45'),(0,98779,12000000,'2026-11-08 21:21:45'),(0,98803,1000000000,'2026-11-08 21:21:45'),(0,98931,112000000,'2026-11-08 21:21:45'),(0,98971,112000000,'2026-11-08 21:21:45'),(0,99071,112000000,'2026-11-08 21:21:45'),(0,99103,112000000,'2026-11-08 21:21:45'),(0,99135,112000000,'2026-11-08 21:21:45'),(0,99299,112000000,'2026-11-08 21:21:45'),(0,99347,112000000,'2026-11-08 21:21:45'),(0,99363,112000000,'2026-11-08 21:21:45'),(0,99371,112000000,'2026-11-08 21:21:45');
/*!40000 ALTER TABLE `house_bids` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `house_scripts`
--

DROP TABLE IF EXISTS `house_scripts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `houses` VALUES (17571,0,353000,6005,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(17583,0,352000,6002,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(35347,0,353000,6106,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(63070,0,351000,7001,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(63074,0,353000,7006,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(63086,0,352000,7002,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(63094,0,352000,7004,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94004,0,353000,10056,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94016,0,353000,10077,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94040,0,353000,10137,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94044,0,353000,10156,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94132,0,353000,10236,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94148,0,353000,10252,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94168,0,353000,10257,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94200,0,353000,10276,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94220,0,353000,10290,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94252,0,353000,10306,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94280,0,353000,10313,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94300,0,353000,10325,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94308,0,353000,10327,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94320,0,353000,10330,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94332,0,353000,10333,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94368,0,353000,10348,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94388,0,353000,10353,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94400,0,353000,10356,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94416,0,353000,10364,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94456,0,353000,10374,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94476,0,353000,10382,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94540,0,353000,10400,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94556,0,353000,10404,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94564,0,353000,10406,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94628,0,353000,10423,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94636,0,353000,10425,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94644,0,353000,10427,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94656,0,353000,10430,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94668,0,353000,10433,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94736,0,353000,10450,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94764,0,353000,10457,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94808,0,353000,10468,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94820,0,353000,10471,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94864,0,353000,10482,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(94876,0,353000,10485,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94880,0,353000,10486,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94892,0,353000,10489,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94896,0,353000,10490,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(94952,0,351000,10007,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95016,0,351000,10024,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95184,0,351000,10085,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95188,0,351000,10086,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95208,0,351000,10100,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95212,0,351000,10101,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95240,0,351000,10118,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95252,0,351000,10121,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95312,0,351000,10159,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95380,0,351000,10218,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95432,0,350000,10001,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95444,0,350000,10019,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95448,0,352000,10034,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95456,0,352000,10036,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95476,0,352000,10054,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95484,0,352000,10070,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95572,0,352000,10128,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95592,0,352000,10133,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95608,0,352000,10147,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95680,0,352000,10184,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95704,0,352000,10190,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95756,0,352000,10223,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95764,0,352000,10225,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95784,0,352000,10230,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95788,0,352000,10241,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95812,0,352000,10247,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95864,0,352000,10280,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95892,0,352000,10299,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(95912,0,352000,10304,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95932,0,352000,10322,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(95984,0,352000,10379,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(97487,0,351000,20033,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(97491,0,351000,20038,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(97543,0,351000,20058,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(97639,0,351000,20099,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(97715,0,351000,20139,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(97743,0,351000,20158,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(97803,0,351000,20200,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(97839,0,351000,20240,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(97859,0,351000,20318,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(97899,0,353000,20136,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(97955,0,353000,20213,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(97971,0,353000,20217,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(97995,0,353000,20236,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98007,0,353000,20251,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98027,0,353000,20256,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98043,0,353000,20271,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98051,0,353000,20273,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98063,0,353000,20276,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98067,0,353000,20277,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98091,0,353000,20292,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98123,0,353000,20308,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98139,0,353000,20312,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98163,0,353000,20325,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98167,0,353000,20326,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98183,0,353000,20330,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98199,0,353000,20334,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98203,0,353000,20335,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98247,0,353000,20352,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98295,0,353000,20368,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98311,0,353000,20372,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98319,0,353000,20374,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98327,0,353000,20376,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98367,0,353000,20389,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98379,0,353000,20392,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98415,0,353000,20403,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98443,0,353000,20410,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98459,0,353000,20414,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98491,0,353000,20423,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98543,0,353000,20436,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98555,0,353000,20439,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98627,0,353000,20457,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98647,0,353000,20462,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98683,0,353000,20471,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98687,0,353000,20472,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98739,0,353000,20485,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98755,0,353000,20489,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98767,0,353000,20492,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98779,0,353000,20495,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98803,0,350000,20001,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98811,0,350000,20003,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98863,0,352000,20072,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98871,0,352000,20074,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98875,0,352000,20075,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98931,0,352000,20114,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(98943,0,352000,20128,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98959,0,352000,20132,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(98971,0,352000,20135,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(99063,0,352000,20187,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(99071,0,352000,20189,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(99103,0,352000,20207,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(99135,0,352000,20225,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(99147,0,352000,20228,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(99291,0,352000,20319,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(99299,0,352000,20321,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(99311,0,352000,20324,'2026-11-03 13:52:50',256,'SELL_WAIT',1,NULL,'2026-11-03 15:52:50',NULL),(99347,0,352000,20361,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(99363,0,352000,20398,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL),(99371,0,352000,20418,'2026-11-05 00:33:20',256,'SELL_WAIT',1,NULL,'2026-11-05 02:33:20',NULL);
/*!40000 ALTER TABLE `houses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `inventory` VALUES (105182,182216251,2,0,0,'',0,0,105325,0,0,0,0,0,182216251,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105187,182010001,4,0,0,'',0,0,105325,0,0,6,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105188,164000010,1,0,0,'',0,1,105325,0,0,0,0,0,164000010,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105189,188071638,1,0,0,'',0,1,105325,0,0,4,0,0,188071638,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105191,160020000,6,0,0,'',0,1,105325,0,0,9,0,0,160020000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105192,182010002,5,0,0,'',0,0,105325,0,0,10,0,0,182010002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105202,182400001,0,0,0,'',0,0,105185,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105203,100050064,1,0,0,'',0,0,105185,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105205,182400001,1364,0,0,'',0,0,105204,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105206,100050064,1,0,0,'',0,0,105204,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105207,111650061,1,0,0,'',0,0,105185,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105208,115050122,1,0,0,'',0,0,105204,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105209,160020008,10,0,0,'',0,1,105185,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105210,169300002,40,0,0,'',0,0,105185,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105211,162005039,50,0,0,'',0,1,105185,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105212,162005040,50,0,0,'',0,1,105185,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105213,182400001,2728,0,0,'',0,0,105185,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105217,114150053,1,0,0,'',0,0,105226,0,0,5,0,0,114150053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105218,182010000,1,0,0,'',0,0,105226,0,0,6,0,0,182010000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105219,182400001,0,0,0,'',0,0,105213,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105220,100050064,1,0,0,'',0,0,105213,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105221,110650061,1,0,0,'',0,0,105204,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105222,182400001,0,0,0,'',0,0,105221,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105223,100050064,1,0,0,'',0,0,105221,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105224,115050122,1,0,0,'',0,0,105221,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105225,110650061,1,0,0,'',0,0,105221,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105226,115050122,1,0,0,'',0,0,105185,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105227,182400001,0,0,0,'',0,0,105226,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105228,100050064,1,0,0,'',0,0,105226,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105230,115050122,1,0,0,'',0,0,105226,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105232,110650061,1,0,0,'',0,0,105226,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105237,113650061,1,0,0,'',0,0,105226,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105244,111650061,1,0,0,'',0,0,105226,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105246,114650061,1,0,0,'',0,0,105226,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105248,160020008,10,0,0,'',0,1,105226,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105249,169300002,20,0,0,'',0,0,105226,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105250,162005039,50,0,0,'',0,1,105226,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105251,182400001,0,0,0,'',0,0,105250,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105252,100050064,1,0,0,'',0,0,105250,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105253,115050122,1,0,0,'',0,0,105250,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105254,182216252,1,0,0,'',0,0,105325,0,0,1,0,0,182216252,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105255,152150002,1,0,0,'',0,0,105325,0,0,5,0,0,152150002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105256,110650061,1,0,0,'',0,0,105250,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105257,162005000,11,0,0,'',0,1,105325,0,0,12,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105258,113650061,1,0,0,'',0,0,105250,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105259,111650061,1,0,0,'',0,0,105250,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105260,160040083,9,0,0,'',0,1,105325,0,0,13,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105261,114650061,1,0,0,'',0,0,105250,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105262,162005004,9,0,0,'',0,1,105325,0,0,14,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105263,160020008,10,0,0,'',0,1,105250,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105264,169300002,20,0,0,'',0,0,105250,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105265,114150053,1,0,0,'',0,0,105325,0,0,15,0,0,114150053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105266,162005039,50,0,0,'',0,1,105250,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105267,162005040,50,0,0,'',0,1,105250,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105268,182400001,0,0,0,'',0,0,105228,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105270,162005040,50,0,0,'',0,1,105226,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105284,100050064,1,0,0,'',0,0,105228,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105285,115050122,1,0,0,'',0,0,105228,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105286,182400001,0,0,0,'',0,0,105270,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105287,110650061,1,0,0,'',0,0,105228,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105288,113650061,1,0,0,'',0,0,105228,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105289,111650061,1,0,0,'',0,0,105228,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105290,114650061,1,0,0,'',0,0,105228,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105291,100050064,1,0,0,'',0,0,105270,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105292,115050122,1,0,0,'',0,0,105270,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105293,110650061,1,0,0,'',0,0,105270,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105294,113650061,1,0,0,'',0,0,105270,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105295,160020008,10,0,0,'',0,1,105228,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105296,111650061,1,0,0,'',0,0,105270,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105297,114650061,1,0,0,'',0,0,105270,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105298,160020008,10,0,0,'',0,1,105270,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105299,169300002,20,0,0,'',0,0,105270,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105300,162005039,50,0,0,'',0,1,105270,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105301,162005040,50,0,0,'',0,1,105270,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105302,169300002,20,0,0,'',0,0,105228,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105303,162005039,50,0,0,'',0,1,105228,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105304,162005040,50,0,0,'',0,1,105228,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105305,113650061,1,0,0,'',0,0,105221,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105317,101850056,1,0,0,'',0,0,105270,0,0,4,0,0,101850056,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105321,182400001,167,0,0,'',0,0,105305,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105322,100050064,1,0,0,'',0,0,105305,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105323,115050122,1,0,0,'',0,0,105305,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105324,110650061,1,0,0,'',0,0,105305,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105326,182400001,3841,0,0,'',0,0,105325,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105327,100050064,1,0,0,'',0,0,105325,0,0,20,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105328,115050122,1,0,0,'',0,0,105325,0,0,22,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105329,110650061,1,0,0,'',0,0,105325,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105330,113650061,1,0,0,'',0,0,105325,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105331,111650061,1,0,0,'',0,0,105325,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105332,114650061,1,0,0,'',0,0,105325,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105333,160020008,10,0,0,'',0,1,105325,0,0,2,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105334,169300002,28,0,0,'',0,0,105325,0,0,3,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105335,162005039,50,0,0,'',0,1,105325,0,0,7,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105336,162005040,48,0,0,'',0,1,105325,0,0,8,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105337,113650061,1,0,0,'',0,0,105305,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105338,111650061,1,0,0,'',0,0,105305,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105339,114650061,1,0,0,'',0,0,105305,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105340,160020008,10,0,0,'',0,1,105305,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105341,169300002,30,0,0,'',0,0,105305,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105342,162005039,50,0,0,'',0,1,105305,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105343,162005040,50,0,0,'',0,1,105305,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105347,182010003,1,0,0,'',0,0,105325,0,0,16,0,0,182010003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105349,162002024,3,0,0,'',0,1,105270,0,0,5,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105350,164002116,1,0,0,'',0,1,105270,0,0,6,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105356,160040005,1,0,0,'',0,1,105325,0,0,18,0,0,160040005,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105357,160040006,1,0,0,'',0,1,105325,0,0,19,0,0,160040006,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105363,182400001,868,0,0,'',0,0,105362,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105364,100050064,1,0,0,'',0,0,105362,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105379,115050122,1,0,0,'',0,0,105362,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105381,110650061,1,0,0,'',0,0,105362,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105382,152150005,1,0,0,'',0,0,105325,0,0,11,0,0,152150005,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105383,169020003,1,0,0,'',0,0,105325,0,0,1,0,0,169020003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105384,113650061,1,0,0,'',0,0,105362,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105385,111650061,1,0,0,'',0,0,105362,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105386,114650061,1,0,0,'',0,0,105362,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105387,160020008,9,0,0,'',0,1,105362,0,0,2,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105388,169300002,27,0,0,'',0,0,105362,0,0,3,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105389,162005039,49,0,0,'',0,1,105362,0,0,4,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105390,162005040,50,0,0,'',0,1,105362,0,0,5,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105391,182010001,1,0,0,'',0,0,105226,0,0,4,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105392,111650061,1,0,0,'',0,0,105221,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105393,114650061,1,0,0,'',0,0,105221,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105394,160020008,10,0,0,'',0,1,105221,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105395,169300002,20,0,0,'',0,0,105221,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105396,162005039,50,0,0,'',0,1,105221,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105397,162005040,50,0,0,'',0,1,105221,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105398,115050122,1,0,0,'',0,0,105213,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105406,162005000,3,0,0,'',0,1,105362,0,0,6,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105408,160040083,3,0,0,'',0,1,105362,0,0,8,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105409,162005004,1,0,0,'',0,1,105362,0,0,11,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105416,110650061,1,0,0,'',0,0,105213,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105417,188055460,1,0,0,'',0,1,105305,0,0,4,0,0,188055460,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105418,113650061,1,0,0,'',0,0,105213,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105419,111650061,1,0,0,'',0,0,105213,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105420,114650061,1,0,0,'',0,0,105213,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105421,160020008,10,0,0,'',0,1,105213,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105422,169300002,20,0,0,'',0,0,105213,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105423,162005039,50,0,0,'',0,1,105213,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105424,162005040,50,0,0,'',0,1,105213,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105425,110650061,1,0,0,'',0,0,105185,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105440,113650061,1,0,0,'',0,0,105185,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105441,113650061,1,0,0,'',0,0,105204,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105442,114650061,1,0,0,'',0,0,105185,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105443,160020008,10,0,0,'',0,1,105185,0,0,10,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105444,169300002,20,0,0,'',0,0,105185,0,0,11,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105445,162005039,50,0,0,'',0,1,105185,0,0,12,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105446,162005040,50,0,0,'',0,1,105185,0,0,13,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105447,182400001,1364,0,0,'',0,0,105185,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105448,162005000,6,0,0,'',0,1,105185,0,0,14,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105449,182400001,1364,0,0,'',0,0,105447,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105450,100050064,1,0,0,'',0,0,105447,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105451,115050122,1,0,0,'',0,0,105447,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105452,160040083,10,0,0,'',0,1,105185,0,0,15,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105453,162005004,6,0,0,'',0,1,105185,0,0,16,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105454,110650061,1,0,0,'',0,0,105447,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105455,113650061,1,0,0,'',0,0,105447,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105456,111650061,1,0,0,'',0,0,105447,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105457,111650061,1,0,0,'',0,0,105204,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105458,182010005,1,0,0,'',0,0,105185,0,0,18,0,0,182010005,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105459,114650061,1,0,0,'',0,0,105447,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105460,160020008,10,0,0,'',0,1,105447,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105461,169300002,30,0,0,'',0,0,105447,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105462,114650061,1,0,0,'',0,0,105204,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105463,162005039,50,0,0,'',0,1,105447,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105464,162005040,50,0,0,'',0,1,105447,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105465,160020008,10,0,0,'',0,1,105204,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105480,162005000,3,0,0,'',0,1,105447,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105481,182400001,1364,0,0,'',0,0,105465,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105482,160040083,6,0,0,'',0,1,105447,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105483,162005004,3,0,0,'',0,1,105447,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105484,100050064,1,0,0,'',0,0,105465,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105485,115050122,1,0,0,'',0,0,105465,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105486,110650061,1,0,0,'',0,0,105465,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105487,182010001,1,0,0,'',0,0,105447,0,0,7,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105488,113650061,1,0,0,'',0,0,105465,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105489,111650061,1,0,0,'',0,0,105465,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105490,114650061,1,0,0,'',0,0,105465,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105491,160020008,10,0,0,'',0,1,105465,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105492,169300002,30,0,0,'',0,0,105465,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105493,162005039,50,0,0,'',0,1,105465,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105494,162005040,50,0,0,'',0,1,105465,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105495,169300002,30,0,0,'',0,0,105204,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105508,182400001,6136,0,0,'',0,0,105507,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105509,100050064,1,0,0,'',0,0,105507,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105510,115050122,1,0,0,'',0,0,105507,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105514,162005000,3,0,0,'',0,1,105465,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105515,162005039,50,0,0,'',0,1,105204,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105516,160040083,6,0,0,'',0,1,105465,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105517,162005004,3,0,0,'',0,1,105465,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105518,162005040,50,0,0,'',0,1,105204,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105519,110650061,1,0,0,'',0,0,105507,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105521,160020008,10,0,0,'',0,1,105185,0,0,25,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105522,169300002,20,0,0,'',0,0,105185,0,0,26,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105523,162005039,50,0,0,'',0,1,105185,0,0,19,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105524,162005040,50,0,0,'',0,1,105185,0,0,20,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105533,182216249,1,0,0,'',0,0,105185,0,0,0,0,0,182216249,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105539,162005000,3,0,0,'',0,1,105204,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105540,182400001,0,0,0,'',0,0,105519,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105541,160040083,6,0,0,'',0,1,105204,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105542,162005004,3,0,0,'',0,1,105204,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105543,101850056,1,0,0,'',0,0,105204,0,0,7,0,0,101850056,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105544,160040083,3,0,0,'',0,1,105881,0,0,4,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105545,182216247,1,0,0,'',0,0,105881,0,0,0,0,0,182216247,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105546,188073470,1,0,0,'',0,1,105881,0,0,5,0,0,188073470,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105547,188900063,1,0,0,'',1790713745,1,105881,0,0,6,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105548,188073470,1,0,0,'',0,1,105881,0,0,7,0,0,188073470,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105549,188900063,1,0,0,'',1790713746,1,105881,0,0,8,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105550,160040083,3,0,0,'',0,1,105907,0,0,4,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105551,100050064,1,0,0,'',0,0,105519,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105552,115050122,1,0,0,'',0,0,105519,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105553,110650061,1,0,0,'',0,0,105519,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105554,113650061,1,0,0,'',0,0,105519,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105555,111650061,1,0,0,'',0,0,105519,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105556,114650061,1,0,0,'',0,0,105519,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105557,160020008,10,0,0,'',0,1,105519,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105558,169300002,20,0,0,'',0,0,105519,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105559,162005039,50,0,0,'',0,1,105519,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105560,162005040,50,0,0,'',0,1,105519,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105561,182400001,0,0,0,'',0,0,105519,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105576,182400001,0,0,0,'',0,0,105561,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105577,100050064,1,0,0,'',0,0,105561,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105578,115050122,1,0,0,'',0,0,105561,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105579,110650061,1,0,0,'',0,0,105561,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105580,113650061,1,0,0,'',0,0,105561,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105581,111650061,1,0,0,'',0,0,105561,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105582,114650061,1,0,0,'',0,0,105561,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105583,160020008,10,0,0,'',0,1,105561,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105584,169300002,20,0,0,'',0,0,105561,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105585,162005039,50,0,0,'',0,1,105561,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105586,162005040,50,0,0,'',0,1,105561,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105587,100050064,1,0,0,'',0,0,105519,0,0,4,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105602,182400001,868,0,0,'',0,0,105601,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105603,102050064,1,0,0,'',0,0,105601,0,0,0,0,0,102050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105604,102220102,1,0,0,'',0,0,105601,1,0,3,0,0,102220102,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105605,110150061,1,0,0,'',0,0,105601,1,0,8,0,0,110150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105606,113150061,1,0,0,'',0,0,105601,1,0,4096,0,0,113150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105607,111150061,1,0,0,'',0,0,105601,1,0,16,0,0,111150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105608,114150061,1,0,0,'',0,0,105601,1,0,32,0,0,114150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105609,160020008,10,0,0,'',0,1,105601,0,0,1,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105610,169300002,30,0,0,'',0,0,105601,0,0,2,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105611,162005039,50,0,0,'',0,1,105601,0,0,3,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105612,162005040,50,0,0,'',0,1,105601,0,0,4,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105613,182400001,0,0,0,'',0,0,105587,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105628,162005000,3,0,0,'',0,1,105601,0,0,5,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105629,100050064,1,0,0,'',0,0,105587,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105630,160040083,3,0,0,'',0,1,105601,0,0,6,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105631,162005004,3,0,0,'',0,1,105601,0,0,7,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105632,182010001,1,0,0,'',0,0,105601,0,0,8,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105633,115050122,1,0,0,'',0,0,105587,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105634,110650061,1,0,0,'',0,0,105587,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105635,113650061,1,0,0,'',0,0,105587,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105636,111650061,1,0,0,'',0,0,105587,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105637,114650061,1,0,0,'',0,0,105587,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105638,160020008,10,0,0,'',0,1,105587,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105639,169300002,20,0,0,'',0,0,105587,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105640,162005039,50,0,0,'',0,1,105587,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105641,162005040,50,0,0,'',0,1,105587,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105642,115050122,1,0,0,'',0,0,105519,0,0,5,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105657,110650061,1,0,0,'',0,0,105519,0,0,6,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105658,113650061,1,0,0,'',0,0,105519,0,0,7,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105659,111650061,1,0,0,'',0,0,105519,0,0,8,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105660,114650061,1,0,0,'',0,0,105519,0,0,9,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105661,160020008,10,0,0,'',0,1,105519,0,0,10,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105662,169300002,20,0,0,'',0,0,105519,0,0,11,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105663,162005039,50,0,0,'',0,1,105519,0,0,12,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105664,162005040,50,0,0,'',0,1,105519,0,0,13,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105665,182400001,0,0,0,'',0,0,105519,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105666,182400001,0,0,0,'',0,0,105665,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105667,100050064,1,0,0,'',0,0,105665,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105668,115050122,1,0,0,'',0,0,105665,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105669,110650061,1,0,0,'',0,0,105665,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105670,113650061,1,0,0,'',0,0,105665,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105671,111650061,1,0,0,'',0,0,105665,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105672,114650061,1,0,0,'',0,0,105665,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105673,160020008,10,0,0,'',0,1,105665,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105674,169300002,20,0,0,'',0,0,105665,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105675,162005039,50,0,0,'',0,1,105665,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105676,162005040,50,0,0,'',0,1,105665,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105677,100050064,1,0,0,'',0,0,105519,0,0,14,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105692,182400001,0,0,0,'',0,0,105677,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105693,100050064,1,0,0,'',0,0,105677,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105694,115050122,1,0,0,'',0,0,105677,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105695,110650061,1,0,0,'',0,0,105677,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105696,113650061,1,0,0,'',0,0,105677,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105697,111650061,1,0,0,'',0,0,105677,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105698,114650061,1,0,0,'',0,0,105677,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105699,160020008,10,0,0,'',0,1,105677,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105700,169300002,20,0,0,'',0,0,105677,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105701,162005039,50,0,0,'',0,1,105677,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105702,162005040,50,0,0,'',0,1,105677,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105703,115050122,1,0,0,'',0,0,105519,0,0,15,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105718,110650061,1,0,0,'',0,0,105519,0,0,16,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105719,113650061,1,0,0,'',0,0,105519,0,0,17,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105720,111650061,1,0,0,'',0,0,105519,0,0,18,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105721,114650061,1,0,0,'',0,0,105519,0,0,19,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105722,160020008,10,0,0,'',0,1,105519,0,0,20,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105723,169300002,20,0,0,'',0,0,105519,0,0,21,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105724,162005039,50,0,0,'',0,1,105519,0,0,22,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105725,162005040,50,0,0,'',0,1,105519,0,0,23,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105726,182400001,0,0,0,'',0,0,105519,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105727,182400001,0,0,0,'',0,0,105726,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105728,100050064,1,0,0,'',0,0,105726,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105729,115050122,1,0,0,'',0,0,105726,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105730,182400001,0,0,0,'',0,0,105729,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105731,100050064,1,0,0,'',0,0,105729,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105732,115050122,1,0,0,'',0,0,105729,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105733,182400001,1364,0,0,'',0,0,105732,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105734,100150064,1,0,0,'',0,0,105732,1,0,1,0,0,100150064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105735,110550122,1,0,0,'',0,0,105732,1,0,8,0,0,110550122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105736,113550122,1,0,0,'',0,0,105732,1,0,4096,0,0,113550122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105737,111550122,1,0,0,'',0,0,105732,1,0,16,0,0,111550122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105738,114550122,1,0,0,'',0,0,105732,1,0,32,0,0,114550122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105739,160020008,10,0,0,'',0,1,105732,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105740,169300002,30,0,0,'',0,0,105732,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105741,162005039,50,0,0,'',0,1,105732,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105742,162005040,50,0,0,'',0,1,105732,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105743,182400001,1364,0,0,'',0,0,105731,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105758,162005000,3,0,0,'',0,1,105732,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105759,102050064,1,0,0,'',0,0,105731,0,0,0,0,0,102050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105760,160040083,6,0,0,'',0,1,105732,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105761,162005004,3,0,0,'',0,1,105732,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105762,182010000,1,0,0,'',0,0,105732,0,0,7,0,0,182010000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105763,102220102,1,0,0,'',0,0,105731,1,0,3,0,0,102220102,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105764,110150061,1,0,0,'',0,0,105731,1,0,8,0,0,110150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105765,101850056,1,0,0,'',0,0,105732,0,0,8,0,0,101850056,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105766,182010001,2,0,0,'',0,0,105732,0,0,9,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105767,113150061,1,0,0,'',0,0,105731,1,0,4096,0,0,113150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105768,111150061,1,0,0,'',0,0,105731,1,0,16,0,0,111150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105769,114150061,1,0,0,'',0,0,105731,1,0,32,0,0,114150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105770,160020008,10,0,0,'',0,1,105731,0,0,1,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105771,169300002,30,0,0,'',0,0,105731,0,0,2,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105772,162005039,50,0,0,'',0,1,105731,0,0,3,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105773,162005040,50,0,0,'',0,1,105731,0,0,4,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105774,110650061,1,0,0,'',0,0,105729,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105789,162005000,3,0,0,'',0,1,105731,0,0,5,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105790,182400001,1364,0,0,'',0,0,105774,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105791,160040083,6,0,0,'',0,1,105731,0,0,6,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105792,162005004,3,0,0,'',0,1,105731,0,0,7,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105793,100650064,1,0,0,'',0,0,105774,1,0,3,0,0,100650064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105794,110150061,1,0,0,'',0,0,105774,1,0,8,0,0,110150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105795,113150061,1,0,0,'',0,0,105774,1,0,4096,0,0,113150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105796,111150061,1,0,0,'',0,0,105774,1,0,16,0,0,111150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105797,182010000,1,0,0,'',0,0,105731,0,0,8,0,0,182010000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105798,114150061,1,0,0,'',0,0,105774,1,0,32,0,0,114150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105799,160020008,10,0,0,'',0,1,105774,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105800,169300002,30,0,0,'',0,0,105774,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105801,162005039,50,0,0,'',0,1,105774,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105802,162005040,50,0,0,'',0,1,105774,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105803,113650061,1,0,0,'',0,0,105729,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105818,162005000,3,0,0,'',0,1,105774,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105819,182400001,1364,0,0,'',0,0,105803,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105820,160040083,6,0,0,'',0,1,105774,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105821,162005004,3,0,0,'',0,1,105774,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105822,100050064,1,0,0,'',0,0,105803,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105823,115050122,1,0,0,'',0,0,105803,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105824,110650061,1,0,0,'',0,0,105803,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105825,113650061,1,0,0,'',0,0,105803,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105826,111650061,1,0,0,'',0,0,105803,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105827,114650061,1,0,0,'',0,0,105803,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105828,160020008,10,0,0,'',0,1,105803,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105829,169300002,30,0,0,'',0,0,105803,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105830,162005039,50,0,0,'',0,1,105803,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105831,162005040,50,0,0,'',0,1,105803,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105832,111650061,1,0,0,'',0,0,105729,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105847,162005000,3,0,0,'',0,1,105803,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105848,114650061,1,0,0,'',0,0,105729,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105849,160020008,10,0,0,'',0,1,105729,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105850,169300002,20,0,0,'',0,0,105729,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105851,162005039,50,0,0,'',0,1,105729,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105852,162005040,50,0,0,'',0,1,105729,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105853,110650061,1,0,0,'',0,0,105726,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105868,182400001,0,0,0,'',0,0,105853,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105869,100050064,1,0,0,'',0,0,105853,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105870,115050122,1,0,0,'',0,0,105853,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105871,110650061,1,0,0,'',0,0,105853,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105872,113650061,1,0,0,'',0,0,105853,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105873,160040083,6,0,0,'',0,1,105803,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105874,162005004,3,0,0,'',0,1,105803,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105875,111650061,1,0,0,'',0,0,105853,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105876,114650061,1,0,0,'',0,0,105853,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105877,160020008,10,0,0,'',0,1,105853,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105878,169300002,20,0,0,'',0,0,105853,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105879,162005039,50,0,0,'',0,1,105853,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105880,162005040,50,0,0,'',0,1,105853,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105881,113650061,1,0,0,'',0,0,105726,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105896,182400001,167,0,0,'',0,0,105881,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105897,100050064,1,0,0,'',0,0,105881,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105898,115050122,1,0,0,'',0,0,105881,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105899,110650061,1,0,0,'',0,0,105881,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105900,113650061,1,0,0,'',0,0,105881,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105901,111650061,1,0,0,'',0,0,105881,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105902,114650061,1,0,0,'',0,0,105881,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105903,160020008,10,0,0,'',0,1,105881,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105904,169300002,20,0,0,'',0,0,105881,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105905,162005039,50,0,0,'',0,1,105881,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105906,162005040,50,0,0,'',0,1,105881,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105907,111650061,1,0,0,'',0,0,105726,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105922,182400001,167,0,0,'',0,0,105907,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105923,100050064,1,0,0,'',0,0,105907,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105924,115050122,1,0,0,'',0,0,105907,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105925,110650061,1,0,0,'',0,0,105907,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105926,113650061,1,0,0,'',0,0,105907,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105927,111650061,1,0,0,'',0,0,105907,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105928,114650061,1,0,0,'',0,0,105907,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105929,160020008,10,0,0,'',0,1,105907,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105930,169300002,20,0,0,'',0,0,105907,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105931,162005039,50,0,0,'',0,1,105907,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105932,162005040,50,0,0,'',0,1,105907,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105933,114650061,1,0,0,'',0,0,105726,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105934,114150053,1,0,0,'',0,0,105729,0,0,4,0,0,114150053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105949,160020008,10,0,0,'',0,1,105726,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105950,169300002,20,0,0,'',0,0,105726,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105951,162005039,50,0,0,'',0,1,105726,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105952,162005040,50,0,0,'',0,1,105726,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105953,162005000,11,0,0,'',0,1,106016,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105968,182010001,1,0,0,'',0,0,106114,0,0,4,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105969,182400001,0,0,0,'',0,0,105953,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105970,100050064,1,0,0,'',0,0,105953,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105971,115050122,1,0,0,'',0,0,105953,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105972,110650061,1,0,0,'',0,0,105953,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105973,113650061,1,0,0,'',0,0,105953,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105974,111650061,1,0,0,'',0,0,105953,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105975,114650061,1,0,0,'',0,0,105953,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105976,160020008,10,0,0,'',0,1,105953,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105977,169300002,20,0,0,'',0,0,105953,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105978,162005039,50,0,0,'',0,1,105953,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105979,162005040,50,0,0,'',0,1,105953,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105980,100050064,1,0,0,'',0,0,105519,0,0,24,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105995,115050122,1,0,0,'',0,0,105519,0,0,25,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105996,110650061,1,0,0,'',0,0,105519,0,0,26,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105997,113650061,1,0,0,'',0,0,105519,0,0,-1,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105998,111650061,1,0,0,'',0,0,105519,0,0,-1,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(105999,114650061,1,0,0,'',0,0,105519,0,0,-1,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106000,160020008,10,0,0,'',0,1,105519,0,0,65535,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106001,169300002,20,0,0,'',0,0,105519,0,0,65535,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106002,162005039,50,0,0,'',0,1,105519,0,0,65535,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106003,162005040,50,0,0,'',0,1,105519,0,0,65535,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106004,160020000,5,0,0,'',0,1,106016,0,0,10,0,0,160020000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106005,182400001,0,0,0,'',0,0,106004,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106006,100050064,1,0,0,'',0,0,106004,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106007,115050122,1,0,0,'',0,0,106004,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106008,110650061,1,0,0,'',0,0,106004,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106009,113650061,1,0,0,'',0,0,106004,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106010,111650061,1,0,0,'',0,0,106004,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106011,114650061,1,0,0,'',0,0,106004,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106012,160020008,10,0,0,'',0,1,106004,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106013,169300002,20,0,0,'',0,0,106004,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106014,162005039,50,0,0,'',0,1,106004,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106015,162005040,50,0,0,'',0,1,106004,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106031,160040083,19,0,0,'',0,1,106016,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106032,182400001,0,0,0,'',0,0,106031,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106033,100050064,1,0,0,'',0,0,106031,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106034,115050122,1,0,0,'',0,0,106031,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106035,110650061,1,0,0,'',0,0,106031,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106036,113650061,1,0,0,'',0,0,106031,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106037,111650061,1,0,0,'',0,0,106031,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106038,114650061,1,0,0,'',0,0,106031,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106039,160020008,10,0,0,'',0,1,106031,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106040,169300002,20,0,0,'',0,0,106031,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106041,162005039,50,0,0,'',0,1,106031,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106042,162005040,50,0,0,'',0,1,106031,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106043,182400001,3738,0,0,'',0,0,106016,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106058,100050064,1,0,0,'',0,0,106016,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106059,115050122,1,0,0,'',0,0,106016,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106060,110650061,1,0,0,'',0,0,106016,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106061,113650061,1,0,0,'',0,0,106016,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106062,111650061,1,0,0,'',0,0,106016,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106063,114650061,1,0,0,'',0,0,106016,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106064,160020008,10,0,0,'',0,1,106016,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106065,169300002,40,0,0,'',0,0,106016,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106066,162005039,50,0,0,'',0,1,106016,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106067,162005040,50,0,0,'',0,1,106016,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106068,162005004,8,0,0,'',0,1,106016,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106083,160040004,1,0,0,'',0,1,106016,0,0,7,0,0,160040004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106084,101850056,1,0,0,'',0,0,105213,0,0,4,0,0,101850056,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106091,188900063,1,0,0,'',1792441356,1,106016,0,0,16,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106093,188900063,1,0,0,'',1792441357,1,106016,0,0,18,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106094,182010003,1,0,0,'',0,0,106016,0,0,8,0,0,182010003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106096,188900063,1,0,0,'',1792441358,1,106016,0,0,20,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106098,188900063,1,0,0,'',1792441358,1,106016,0,0,22,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106100,182010001,1,0,0,'',0,0,106016,0,0,9,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106101,188900063,1,0,0,'',1792441359,1,106016,0,0,24,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106102,162002024,3,0,0,'',0,1,105213,0,0,5,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106103,164002116,1,0,0,'',0,1,105213,0,0,6,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106105,188900063,1,0,0,'',1792441360,1,106016,0,0,26,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106106,188071638,2,0,0,'',0,1,106016,0,0,13,0,0,188071638,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106107,184000018,1,0,0,'',0,1,106016,0,0,17,0,0,184000018,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106109,164000010,1,0,0,'',0,1,106016,0,0,21,0,0,164000010,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106110,186020035,1,0,0,'',1793039007,0,106016,0,0,23,0,0,186020035,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106113,113650061,1,0,0,'',0,0,105507,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106114,111650061,1,0,0,'',0,0,105507,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106115,182400001,0,0,0,'',0,0,106114,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106116,100050064,1,0,0,'',0,0,106114,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106117,115050122,1,0,0,'',0,0,106114,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106118,110650061,1,0,0,'',0,0,106114,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106119,113650061,1,0,0,'',0,0,106114,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106120,111650061,1,0,0,'',0,0,106114,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106121,114650061,1,0,0,'',0,0,106114,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106122,160020008,10,0,0,'',0,1,106114,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106123,169300002,20,0,0,'',0,0,106114,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106124,162005039,50,0,0,'',0,1,106114,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106125,162005040,50,0,0,'',0,1,106114,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106126,114650061,1,0,0,'',0,0,105507,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106141,160020008,10,0,0,'',0,1,105507,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106142,169300002,40,0,0,'',0,0,105507,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106143,162005039,50,0,0,'',0,1,105507,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106144,162005040,50,0,0,'',0,1,105507,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106160,162005000,11,0,0,'',0,1,105507,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106162,160040083,8,0,0,'',0,1,105507,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106163,162005004,3,0,0,'',0,1,105507,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106179,160040006,1,0,0,'',0,1,105507,0,0,7,0,0,160040006,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106181,182010002,1,0,0,'',0,0,105507,0,0,8,0,0,182010002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106208,100950221,1,0,0,'',0,0,105325,1,0,3,0,0,100950221,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106209,182216247,1,0,0,'',0,0,105325,0,0,2,0,0,182216247,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106227,182400001,5718,0,0,'',0,0,106226,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106228,100050064,1,0,0,'',0,0,106226,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106229,115050122,1,0,0,'',0,0,106226,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106230,110650061,1,0,0,'',0,0,106226,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106231,113650061,1,0,0,'',0,0,106226,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106232,111650061,1,0,0,'',0,0,106226,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106233,114650061,1,0,0,'',0,0,106226,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106234,160020008,10,0,0,'',0,1,106226,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106235,169300002,30,0,0,'',0,0,106226,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106236,162005039,50,0,0,'',0,1,106226,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106237,162005040,50,0,0,'',0,1,106226,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106253,162005000,11,0,0,'',0,1,106226,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106255,160040083,9,0,0,'',0,1,106226,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106256,162005004,8,0,0,'',0,1,106226,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106257,182010000,1,0,0,'',0,0,106226,0,0,7,0,0,182010000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106260,182400001,18452,0,0,'',0,0,106259,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106261,188071452,1,0,0,'',0,1,105325,0,0,21,0,0,188071452,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106262,182010001,1,0,0,'',0,0,106226,0,0,8,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106263,164020508,10,0,0,'',0,1,105325,0,0,23,0,0,164020508,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106264,100050064,1,0,0,'',0,0,106259,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106265,115050122,1,0,0,'',0,0,106259,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106266,110650061,1,0,0,'',0,0,106259,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106267,113650061,1,0,0,'',0,0,106259,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106268,111650061,1,0,0,'',0,0,106259,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106269,114650061,1,0,0,'',0,0,106259,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106270,160020008,10,0,0,'',0,1,106259,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106271,169300002,40,0,0,'',0,0,106259,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106272,182010003,1,0,0,'',0,0,106226,0,0,9,0,0,182010003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106273,162005039,50,0,0,'',0,1,106259,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106274,162005040,50,0,0,'',0,1,106259,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106290,162005000,11,0,0,'',0,1,106259,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106292,160040083,9,0,0,'',0,1,106259,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106312,188071452,3,0,0,'',0,1,106016,0,0,14,0,0,188071452,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106313,164020508,10,0,0,'',0,1,106016,0,0,15,0,0,164020508,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106334,162002024,3,0,0,'',0,1,105325,0,0,17,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106335,164002116,1,0,0,'',0,1,105325,0,0,24,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106353,160020001,5,0,0,'',0,1,105507,0,0,11,0,0,160020001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106395,162002024,2,0,0,'',0,1,106016,0,0,11,0,0,162002024,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106396,164002116,1,0,0,'',0,1,106016,0,0,12,0,0,164002116,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106420,152150001,1,0,0,'',0,0,105507,0,0,9,0,0,152150001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106489,188052574,1,0,0,'',0,1,106226,0,0,10,0,0,188052574,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106491,160020000,5,0,0,'',0,1,106226,0,0,11,0,0,160020000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106503,182010004,1,0,0,'',0,0,106226,0,0,12,0,0,182010004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106872,162005004,8,0,0,'',0,1,106259,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106882,182216251,1,0,0,'',0,0,106259,0,0,0,0,0,182216251,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(106886,182010001,1,0,0,'',0,0,106259,0,0,7,0,0,182010001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107016,152000901,1,0,0,'',0,0,106259,0,0,8,0,0,152000901,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107019,188900063,1,0,0,'',1792873094,1,106259,0,0,10,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107021,188900063,1,0,0,'',1792873095,1,106259,0,0,12,0,0,188900063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107023,160020000,5,0,0,'',0,1,106259,0,0,14,0,0,160020000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107025,169020003,1,0,0,'',0,0,106259,0,0,11,0,0,169020003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107026,184000018,1,0,0,'',0,1,106259,0,0,9,0,0,184000018,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107027,152150003,1,0,0,'',0,0,106259,0,0,13,0,0,152150003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107093,188073210,1,0,0,'',0,1,106259,0,0,15,0,0,188073210,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107098,188073210,1,0,0,'',0,1,106259,0,0,16,0,0,188073210,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107099,188073210,1,0,0,'',0,1,106259,0,0,17,0,0,188073210,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(107100,188073210,1,0,0,'',0,1,106259,0,0,18,0,0,188073210,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119223,160040083,6,0,0,'',0,1,119567,0,0,5,0,0,160040083,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119224,162005004,3,0,0,'',0,1,119567,0,0,6,0,0,162005004,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119225,114150053,1,0,0,'',0,0,119567,0,0,7,0,0,114150053,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119231,182010003,1,0,0,'',0,0,119567,0,0,8,0,0,182010003,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119232,182400001,0,0,0,'',0,0,119230,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119233,102050064,1,0,0,'',0,0,119230,1,0,3,0,0,102050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119234,188070360,1,0,0,'',0,1,119567,0,0,9,0,0,188070360,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119235,102220102,1,0,0,'',0,0,119230,0,0,0,0,0,102220102,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119236,110150061,1,0,0,'',0,0,119230,1,0,8,0,0,110150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119237,113150061,1,0,0,'',0,0,119230,1,0,4096,0,0,113150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119238,111150061,1,0,0,'',0,0,119230,1,0,16,0,0,111150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119239,114150061,1,0,0,'',0,0,119230,1,0,32,0,0,114150061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119240,182010002,1,0,0,'',0,0,119567,0,0,10,0,0,182010002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119241,160020008,10,0,0,'',0,1,119230,0,0,1,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119242,169300002,20,0,0,'',0,0,119230,0,0,2,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119243,162005039,50,0,0,'',0,1,119230,0,0,3,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119244,162005040,50,0,0,'',0,1,119230,0,0,4,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119262,186000509,220,0,0,'',0,0,119230,0,0,0,0,0,186000509,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119568,182400001,2017,0,0,'',0,0,119567,0,0,65535,0,0,182400001,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119569,100050064,1,0,0,'',0,0,119567,1,0,1,0,0,100050064,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119570,115050122,1,0,0,'',0,0,119567,1,0,2,0,0,115050122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119571,110650061,1,0,0,'',0,0,119567,1,0,8,0,0,110650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119572,113650061,1,0,0,'',0,0,119567,1,0,4096,0,0,113650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119573,111650061,1,0,0,'',0,0,119567,1,0,16,0,0,111650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119574,114650061,1,0,0,'',0,0,119567,1,0,32,0,0,114650061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119575,160020008,10,0,0,'',0,1,119567,0,0,0,0,0,160020008,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119576,169300002,30,0,0,'',0,0,119567,0,0,1,0,0,169300002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119577,162005039,50,0,0,'',0,1,119567,0,0,2,0,0,162005039,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119578,162005040,50,0,0,'',0,1,119567,0,0,3,0,0,162005040,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(119594,162005000,3,0,0,'',0,1,119567,0,0,4,0,0,162005000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_cooldowns`
--

DROP TABLE IF EXISTS `item_cooldowns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lumiel_transform` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `lumiel_id` int(11) NOT NULL,
  `points` bigint(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lumiel_transform`
--

LOCK TABLES `lumiel_transform` WRITE;
/*!40000 ALTER TABLE `lumiel_transform` DISABLE KEYS */;
/*!40000 ALTER TABLE `lumiel_transform` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mail`
--

DROP TABLE IF EXISTS `mail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40000 ALTER TABLE `player_achievement_actions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_achievements`
--

DROP TABLE IF EXISTS `player_achievements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40000 ALTER TABLE `player_achievements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_appearance`
--

DROP TABLE IF EXISTS `player_appearance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
  `chin_height` int(11) NOT NULL,
  `cheek_bones` int(11) NOT NULL,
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
INSERT INTO `player_appearance` VALUES (105325,0,13950968,2102302,12418951,10531027,22,18,0,0,0,0,19,1,12418951,2,16,0,25,36,16,133,0,37,46,0,40,196,0,25,0,177,50,133,14,165,0,138,10,9,249,10,247,231,0,37,249,10,7,236,254,0,243,249,1,0,0,0,0,0,0,253,1.04265),(105507,0,13753592,5278935,14464699,14268126,14,51,2,0,0,0,6,1,14464699,2,0,0,0,0,0,0,0,0,167,0,17,0,0,0,0,0,0,163,0,131,178,0,0,0,251,255,247,243,254,0,0,0,0,0,0,0,0,254,0,249,0,0,0,0,0,0,0.969497),(106016,0,14475765,16054778,15781834,12831716,9,2,0,0,0,0,4,1,15781834,3,100,0,56,143,151,162,135,135,10,0,18,201,33,37,143,171,0,16,10,156,25,133,0,0,249,10,247,231,0,37,249,10,7,236,254,9,243,249,1,0,0,0,0,0,0,253,1.04265),(106259,0,12173287,13098233,1449237,9343722,36,4,0,0,5,0,15,1,1449237,3,5,16,80,177,180,163,6,137,71,24,10,135,18,26,134,16,20,33,175,6,1,137,4,129,251,255,247,243,254,0,0,0,0,0,0,255,0,254,0,249,38,0,0,0,0,0,0.969497),(119230,0,12173287,13098233,1449237,9343722,36,4,0,0,5,0,15,1,1449237,3,5,16,80,177,180,163,6,137,71,24,10,135,18,26,134,16,20,33,175,6,1,137,4,129,251,255,247,243,254,0,0,0,0,0,0,255,0,254,0,249,38,0,0,0,0,0,0.969497),(119567,0,14083577,16777215,14873057,14083309,18,24,2,0,0,0,19,1,14873057,3,0,0,37,138,143,138,143,177,0,148,168,165,0,18,133,135,56,146,28,156,0,133,135,156,249,10,247,231,0,37,249,10,7,236,254,254,243,249,1,0,0,0,0,0,0,253,1.04265);
/*!40000 ALTER TABLE `player_appearance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_bind_point`
--

DROP TABLE IF EXISTS `player_bind_point`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_collection_infos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `type` enum('COMMON','ANCIENT','RELIC','EVENT') NOT NULL,
  `level` int(10) NOT NULL DEFAULT 1,
  `exp` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_collection_infos`
--

LOCK TABLES `player_collection_infos` WRITE;
/*!40000 ALTER TABLE `player_collection_infos` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_collection_infos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_collections`
--

DROP TABLE IF EXISTS `player_collections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_cooldowns` VALUES (105507,1150,1792613115678),(106259,1150,1792867182798);
/*!40000 ALTER TABLE `player_cooldowns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_cp`
--

DROP TABLE IF EXISTS `player_cp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40000 ALTER TABLE `player_effects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_emotions`
--

DROP TABLE IF EXISTS `player_emotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_fame` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `fame_id` int(10) NOT NULL,
  `level` int(10) NOT NULL DEFAULT 1,
  `exp` bigint(30) NOT NULL DEFAULT 0,
  `exp_loss` bigint(30) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_fame`
--

LOCK TABLES `player_fame` WRITE;
/*!40000 ALTER TABLE `player_fame` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_fame` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_game_stats`
--

DROP TABLE IF EXISTS `player_game_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_game_stats` VALUES (105325,392,210,583,50,210,100,115,464,2400,0,0,0,0,0,2000,137,100,90,105,0,0,90,0),(105507,366,406,302,50,186,100,115,160,1400,0,0,0,0,0,1500,135,100,90,105,0,0,90,0),(106016,396,447,326,50,210,100,115,189,1400,0,0,0,0,0,1500,135,100,90,105,0,0,90,0),(106259,396,447,326,50,210,100,115,189,1400,0,0,0,0,0,1500,135,100,90,105,0,0,90,0),(119230,139,74,110,50,74,100,95,55,2400,0,377,377,0,0,25000,146,100,100,110,0,0,90,50),(119567,336,356,172,50,136,100,110,103,1400,0,0,0,0,0,1500,135,100,90,90,0,0,90,50);
/*!40000 ALTER TABLE `player_game_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_life_stats`
--

DROP TABLE IF EXISTS `player_life_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_life_stats` VALUES (105325,1351,1042,120),(105507,1331,915,120),(106016,1496,1055,120),(106259,1496,1055,120),(119230,453,417,120),(119567,954,575,120);
/*!40000 ALTER TABLE `player_life_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_luna_shop`
--

DROP TABLE IF EXISTS `player_luna_shop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40000 ALTER TABLE `player_luna_shop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_macrosses`
--

DROP TABLE IF EXISTS `player_macrosses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_minions` VALUES (105325,106266,980010,'Kerubar','D','1','2026-10-21 21:20:16',0,1,'2026-10-21 21:20:16');
/*!40000 ALTER TABLE `player_minions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_monsterbook`
--

DROP TABLE IF EXISTS `player_monsterbook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_quests` VALUES (105325,1000,'COMPLETE',0,1,NULL,0,'2026-08-18 14:54:43'),(105325,1006,'COMPLETE',0,1,NULL,0,'2026-10-21 20:59:08'),(105325,1920,'LOCKED',0,0,NULL,0,NULL),(105325,1921,'LOCKED',0,0,NULL,0,NULL),(105325,1922,'LOCKED',0,0,NULL,0,NULL),(105325,60000,'COMPLETE',0,1,NULL,0,'2026-09-06 01:29:43'),(105325,60001,'COMPLETE',0,1,NULL,0,'2026-09-06 01:30:29'),(105325,60003,'COMPLETE',0,1,NULL,0,'2026-09-06 01:30:59'),(105325,60004,'COMPLETE',0,1,NULL,0,'2026-09-06 01:31:17'),(105325,60005,'COMPLETE',0,1,NULL,0,'2026-09-06 01:33:00'),(105325,60006,'COMPLETE',0,1,NULL,0,'2026-09-06 01:35:43'),(105325,60007,'COMPLETE',0,1,NULL,0,'2026-09-06 01:38:16'),(105325,60008,'COMPLETE',0,1,NULL,0,'2026-09-06 01:38:47'),(105325,60009,'COMPLETE',0,1,NULL,0,'2026-09-06 01:48:04'),(105325,60100,'COMPLETE',0,1,NULL,0,'2026-10-21 21:05:52'),(105325,60101,'START',3,0,NULL,0,NULL),(105325,60200,'START',0,0,NULL,0,NULL),(105325,61100,'NONE',0,0,NULL,0,NULL),(105325,61101,'COMPLETE',0,1,NULL,0,'2026-09-06 01:41:55'),(105325,61102,'COMPLETE',0,1,NULL,0,'2026-09-06 01:44:38'),(105325,90001,'COMPLETE',0,0,NULL,0,'2026-10-21 21:01:24'),(105507,1000,'COMPLETE',0,1,NULL,0,'2026-10-21 22:17:28'),(105507,1006,'COMPLETE',0,1,NULL,0,'2026-10-21 22:51:32'),(105507,1920,'LOCKED',0,0,NULL,0,NULL),(105507,1921,'LOCKED',0,0,NULL,0,NULL),(105507,1922,'LOCKED',0,0,NULL,0,NULL),(105507,60000,'COMPLETE',0,1,NULL,0,'2026-10-21 22:17:54'),(105507,60001,'COMPLETE',0,1,NULL,0,'2026-10-21 22:18:37'),(105507,60003,'COMPLETE',0,1,NULL,0,'2026-10-21 22:19:33'),(105507,60004,'COMPLETE',0,1,NULL,0,'2026-10-21 22:19:49'),(105507,60005,'COMPLETE',0,1,NULL,0,'2026-10-21 22:22:46'),(105507,60006,'COMPLETE',0,1,NULL,0,'2026-10-21 22:24:57'),(105507,60007,'COMPLETE',0,1,NULL,0,'2026-10-21 22:28:09'),(105507,60008,'COMPLETE',0,1,NULL,0,'2026-10-21 22:28:37'),(105507,60009,'COMPLETE',0,1,NULL,0,'2026-10-21 22:39:09'),(105507,60100,'START',2,0,NULL,0,NULL),(105507,60101,'LOCKED',0,0,NULL,0,NULL),(105507,61100,'COMPLETE',0,1,NULL,0,'2026-10-21 22:37:51'),(105507,61101,'COMPLETE',0,1,NULL,0,'2026-10-21 22:33:21'),(105507,90001,'START',0,0,NULL,0,NULL),(106016,1000,'COMPLETE',0,1,NULL,0,'2026-10-19 00:05:36'),(106016,1006,'COMPLETE',0,1,NULL,0,'2026-10-19 18:11:13'),(106016,1920,'LOCKED',0,0,NULL,0,NULL),(106016,1921,'LOCKED',0,0,NULL,0,NULL),(106016,1922,'LOCKED',0,0,NULL,0,NULL),(106016,14043,'LOCKED',0,0,NULL,0,NULL),(106016,15546,'LOCKED',0,0,NULL,0,NULL),(106016,60000,'COMPLETE',0,1,NULL,0,'2026-10-19 00:39:34'),(106016,60001,'COMPLETE',0,1,NULL,0,'2026-10-19 00:40:24'),(106016,60003,'COMPLETE',0,1,NULL,0,'2026-10-19 00:40:51'),(106016,60004,'COMPLETE',0,1,NULL,0,'2026-10-19 00:41:03'),(106016,60005,'COMPLETE',0,1,NULL,0,'2026-10-19 00:43:33'),(106016,60006,'COMPLETE',0,1,NULL,0,'2026-10-19 00:45:42'),(106016,60007,'COMPLETE',0,1,NULL,0,'2026-10-19 00:49:17'),(106016,60008,'COMPLETE',0,1,NULL,0,'2026-10-19 00:49:44'),(106016,60009,'COMPLETE',0,1,NULL,0,'2026-10-19 01:21:39'),(106016,60100,'COMPLETE',0,1,NULL,0,'2026-10-19 18:15:04'),(106016,60101,'COMPLETE',0,1,NULL,0,'2026-10-19 19:47:09'),(106016,60110,'LOCKED',0,0,NULL,0,NULL),(106016,60200,'COMPLETE',0,1,NULL,0,'2026-10-19 19:48:28'),(106016,60201,'LOCKED',0,0,NULL,0,NULL),(106016,60202,'LOCKED',0,0,NULL,0,NULL),(106016,60203,'LOCKED',0,0,NULL,0,NULL),(106016,60204,'LOCKED',0,0,NULL,0,NULL),(106016,60205,'LOCKED',0,0,NULL,0,NULL),(106016,60206,'LOCKED',0,0,NULL,0,NULL),(106016,60207,'LOCKED',0,0,NULL,0,NULL),(106016,60208,'LOCKED',0,0,NULL,0,NULL),(106016,61100,'COMPLETE',0,1,NULL,0,'2026-10-19 01:21:25'),(106016,61101,'COMPLETE',0,1,NULL,0,'2026-10-19 00:53:02'),(106016,61102,'COMPLETE',0,1,NULL,0,'2026-10-19 00:55:25'),(106016,61601,'START',0,0,NULL,0,NULL),(106016,61603,'LOCKED',0,0,NULL,0,NULL),(106016,61623,'COMPLETE',0,1,NULL,0,'2026-10-19 21:12:49'),(106016,90001,'COMPLETE',0,0,NULL,0,'2026-10-19 18:17:36'),(106259,1000,'COMPLETE',0,1,NULL,0,'2026-10-24 20:58:04'),(106259,1006,'COMPLETE',0,1,NULL,0,'2026-10-24 21:24:11'),(106259,1920,'LOCKED',0,0,NULL,0,NULL),(106259,1921,'LOCKED',0,0,NULL,0,NULL),(106259,1922,'LOCKED',0,0,NULL,0,NULL),(106259,19900,'START',0,0,NULL,0,NULL),(106259,60000,'COMPLETE',0,1,NULL,0,'2026-10-24 20:58:39'),(106259,60001,'COMPLETE',0,1,NULL,0,'2026-10-24 20:59:22'),(106259,60003,'COMPLETE',0,1,NULL,0,'2026-10-24 20:59:48'),(106259,60004,'COMPLETE',0,1,NULL,0,'2026-10-24 21:00:02'),(106259,60005,'COMPLETE',0,1,NULL,0,'2026-10-24 21:02:56'),(106259,60006,'COMPLETE',0,1,NULL,0,'2026-10-24 21:04:41'),(106259,60007,'COMPLETE',0,1,NULL,0,'2026-10-24 21:07:19'),(106259,60008,'COMPLETE',0,1,NULL,0,'2026-10-24 21:07:45'),(106259,60009,'COMPLETE',0,1,NULL,0,'2026-10-24 21:17:43'),(106259,60100,'COMPLETE',0,1,NULL,0,'2026-10-24 21:29:36'),(106259,60101,'START',0,0,NULL,0,NULL),(106259,60200,'START',0,0,NULL,0,NULL),(106259,61100,'COMPLETE',0,1,NULL,0,'2026-10-24 21:14:21'),(106259,61101,'COMPLETE',0,1,NULL,0,'2026-10-24 21:11:12'),(106259,61102,'COMPLETE',0,1,NULL,0,'2026-10-24 21:14:05'),(106259,90001,'COMPLETE',0,0,NULL,0,'2026-10-24 21:26:18'),(119230,60000,'START',0,0,NULL,0,NULL),(119567,1000,'COMPLETE',0,1,NULL,0,'2026-10-28 23:44:52'),(119567,1920,'LOCKED',0,0,NULL,0,NULL),(119567,1921,'LOCKED',0,0,NULL,0,NULL),(119567,1922,'LOCKED',0,0,NULL,0,NULL),(119567,60000,'COMPLETE',0,1,NULL,0,'2026-10-28 23:45:13'),(119567,60001,'COMPLETE',0,1,NULL,0,'2026-10-28 23:45:54'),(119567,60003,'COMPLETE',0,1,NULL,0,'2026-11-01 01:04:37'),(119567,60004,'COMPLETE',0,1,NULL,0,'2026-11-01 01:04:58'),(119567,60005,'COMPLETE',0,1,NULL,0,'2026-11-01 01:08:51'),(119567,60006,'COMPLETE',0,1,NULL,0,'2026-11-01 01:10:54'),(119567,60007,'REWARD',4,0,NULL,0,NULL),(119567,60008,'LOCKED',0,0,NULL,0,NULL),(119567,60009,'LOCKED',0,0,NULL,0,NULL);
/*!40000 ALTER TABLE `player_quests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_ranking`
--

DROP TABLE IF EXISTS `player_ranking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_recipes` VALUES (105325,155000001,0),(105325,155000002,0),(105325,155000005,0),(105507,155000001,0),(105507,155000002,0),(105507,155000005,0),(106016,155000001,0),(106016,155000002,0),(106016,155000005,0),(106259,155000001,0),(106259,155000002,0),(106259,155000005,0);
/*!40000 ALTER TABLE `player_recipes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_registered_items`
--

DROP TABLE IF EXISTS `player_registered_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_settings` VALUES (105325,-2,'0'),(105325,-1,'0'),(105325,0,'Í\0\0†n\0\0xœÍ]Ûrã¸E^S•˜Ú÷MDğ^µ™­Ù™qŞò²É³Ë¶äK™’[\Z¯÷«ó	ºÑ¸\r‚}H©fD‘ç€Ğ¸ş¯ø“øIü,~{1‰â›Ø‰gñ\"Ä“8ˆ¿‹D%ş*6êûƒºr7êüV]=ˆ;¸úoñ/q!~T¨NıúY|VŒOâ(N†åÅ½×âMı~—âV]{V˜K`Ó¿.Uš\'@Kõ”êOâoÅiHá¬®ëóguv§¾uúuf‚+xæú×^¥¼Ug&@£Şz†rí²ô÷ªÏ9ÊõµÚşËIË“şu¥W(ÍIù“.ÅI{ŸAÆò|­gÄ¼]+´öíO¯êÊøÒa¦ÈãˆGûæäì”êHëœTnÎ–…C!Ë\rØòRı»R¶¼„Z¦5umĞéùëaú£ú>˜\Z‚µYçû,ó ~‡œë»‹ïr}ú]:z\0ÜZÕyêPóJşR±r§l[+… {ğÛ= °¥Ò÷‰VÕwû¦Z ªeC¾2t9wååµ]Î-º.æ–«¸k…nŠ¹ëUÜB·ÅÜÍ*îV¡»bîvw§Ğ}1w·Š»Wè¡˜»_Å=(ôXÌ=¬â¡îlŠÙÇˆ}RçoÄc¢Å¯úiö\nu§¾o —Ò¼Utâ¾¨Ï\'õù¢¥*‰bO*Ÿúªşö7êúguß_”]GuôU}Qß£:÷UUê£±¿¨ï_¾óø³òç/^N}ŒÎÍg¥Çr†Ç½º‡qv<¨|_Ø³6¥¼1:¾H~|ş?æçáäşÿûhÙ¨ûlïwù˜ìcBç·)›ùçğXûk£¼çË,k|²W~ôIyÓ…âò9Å÷Uıï|uõ{\0üE€÷óçêpª¶úµù§ÃéöâzY­?=]fÄ¸UŸq‘1î‡Ó(	ŒÔ%Æ¸÷M£jh©ûE¶¸¿M£tÏ¹YäŠû×4ª-âŠûÓ4ª+âŠûÏ5Áè@—ıÊfÚ÷zUºÍÖÿ:e£\r”vµ§cYÖªfZ#xT£Ôzøn´–|Q<A{W£î Sÿp\'úÎ¨ºÖYÏsLËzµ¹7İOÖ ¤ûŸ\ZÔZĞêáîª šå¹–—¼Ó¡–¹–¼Ó¡–¹–¼Ó¡R\\;V®Äum«~ëkz…Æ‰?¨´ÿ„–p1Ï\\ËgYÒ‘YÏJg¯Rè«9ÎK¢ÎêüÆ`g5şÊ©páMV%ÇÍyŠC´ïææ<Ç!ºwssô£ñWãşC—g’…Lœ78D]ÈÄ•¸C4LìŸFæ¹Úb.®D¢+æâJĞÍI½À¹=Ìm¢et9w<Û°Œ.ç–«¸9J£ëUÜœO¥ÑÍ*nÎÇÒèv7çsit·Š;öÁW˜cÛ\Z}Vøq2şä÷n9\\	_UÈû\Z‡“…|±q¸º/ö)G-9\\	_¹äp%|qô’Ãñ|/0¼3s;\rDÄ³KáX¯`ıH{*şz€ù ñ¨&˜ç{å)v½B ëÆdjE	?ŸÆWĞ–º…y¬SdÇÈabZÁÒcŒéµ=›ˆ)\\çºèMÏš?Û5=ŠÖmÀqvy,2nÕÅºõİÃ=¨só‘<6äÃódìyg£AwG•)éû®ŒËS‡j[ğI¼	—?Àº!Í7RŠ¬<ÀX­ÔJRÇz;ñ\r¼‡pÎcôŒçÁz—_†›Hõ=a>p%îJA—³¿–ZÁë†÷Ë§ŠÙõ˜äÊÀ•š¶à\0³<mTj)|Èx£¥kğ­Øça¼ÙÀ<Jğ/§ÕÎp—ÛÀ.8¿Û˜ÑlÈ?Ç‡ŒØÂÕÿ“™Å™+°{mÇı%éæ\nß ôi†<,Së4º™—.VÀõPš›LÛRB\ríÀƒ:³±–#TÖ£Û¨ËñcäC)LÌ‚+\n¡åõæ´øbtÈödVhÓu4¾\Z¦Å¶õ¤l½‡ö\nûAçÉxZ9yó)cÜ›A+°8Î[ÒvNà|Ó)-¥Õpı|ë¾ñní¨—hïP)—2TùôRa=¨ …FkUQ)¦ğ!£ßvÆŒ-ô2anSxq%äûÛ\0mŸ]Û(>UÌş÷£½sõöä¼‡ùJœM\"…\\ÊP…ú|íe÷ï„~£Ù+ãA¾J>å\\å\r<íÄ´‹µQˆ½3Ÿ2Vy†ŞğÅô3{³Cã1Ğê¡¼{Xáë\"­åô¡âÙë›ı\Z€½ª„9e_!…_¡ö…Š¾9BŸç³ÅXb:C=Ö-¯¶Ø\rä_·p[ˆ2ãˆ-&Î7cŸ®Ìº–×gp—°È¹ƒ:«#Í½é•.£ˆ{“!û|âƒéJØÊ•ó3±¤,•«Êù¹YR®•å\nåül-)7…Êõ\nåü.)·…ÊÍ\nåüü.)w…Êí\nåüì/)÷…Êİ\nå¾Hy(Tî=åèÍüŞçÒö?áÈs	KŒ¿™ı_Û u¦+æG÷?ÇY»¶.­¯‡Ñ	®vú pwÊ\r´ˆ	‹¼:gßî“Ãı‘8«ò\08×¿„!¦Ÿï`L†»\Z·‘m91<™–ù	ÆèT´wögck–¦r\Z4Ê»ƒœéx²ŠúH	£Ïú~ÒÈ§Ê±Ëw±ËBöú]ìu!{ó.ö&ËîÖ\Zn!ê¾3ì1_\Z‡|wP+¯í˜=êdâ1ª	K(âr#g§éÑ)w%È9\'Îu»<Í¯`š{ˆC¶P¿® Ô¹Õ{fŸg^ŸÇ:¾3ÌL„÷õö	b=Ü!»S,Gc£-ÄGºÖlmn¿ƒòq6wKvï%¾épŞ÷ÑLæ¥(æÆ1ÍWñ‹İ‡¤YËS;µxÂíØsœ<†çqë£ù¸ñ‹ú¾…Ê	zºÏêèÚXi‰·L?=’E®K\\ešKkú¤)4e¡f>btšuf]¨™fS Ùjæ£D§Ùh¶…šùøĞivš]V“ÚXÚ©œÇğ<aœCÅ}ºvãì°‹\\pŞOÏoPIæÑÈù(ô^şcaT³„vœo6V|Q6Çç3. u¾²ÁyÅ¢4¡%Ú@\r°jcuß î££*ÂI\'\\gæJæ¸Úâjh·k×æ¯38š;#zƒhØ<\rÑ²*£ET¬6ÃÙ¨²ÖlÙû®¬%i…2…©-¦e1Åt,¦µÎz•µ0Íå¥0dã\nv,r¨ÁCñzdëµµ´¶æıLZ[óZÒÚš÷Cimİ±¶–ÖÖk#im]Ù•ÒŠ¬½T¤µfŸÉûh1œbmmÙ³÷W[[ö™zílÉÕ¢ÚÚ²‚UxÕY5®äjëq=ë%µg!N«±w_Ùİ )Tå¡8k7Ö”1‡ª=gñÆzTeW@S¨ÖCq¶j¬=q®œC‘E¹n¼ú[eP£E¬E[k÷!ƒq^ÇyTëÙ¼ƒ{àìŞz=¯Øxyç5ÕÖ­µzãÚM¾,oc`¾ê<—¬fg-Ï·Tµ<¨-¢_åpM€ã¼½³vGçï×cU™^«ó\"ƒ*t¶\Z³†ÈáÆ\0ÇµK½-ƒÆÌ©p¸*Àq¥Õ{%‘ë[z¯<pÃ5×¥ò äï·püıö×¿c€ãîwÚ\"Şÿ/¢ÿ¼Pfüo°å8>:mçƒWu&z\Z¼ò¨3=úàµN”W\"ƒ×3 ’+“!j©j¶TF¯¥êÌ3YEH®dÆ¨·¨Ù²½^\Z‘œ•F¯ÏèÀù1D!¹\Z½Õ¹:3Z{ò¥SÁœ¡ø1ÅÆó3~Ä°ñò6fGCÎ{dç¢4~Ü´ñê2?â©Ÿi3q_åÅõ}f\\#ƒÒÅı#üÈSó(ß[ë¬­û …Ød¬è×Éz`Ô•Šå“Ş¨â*S£?Œ>rØ!Âòyp#8™‰7¥7ÂDü…ŒZŸ63Zsã¢~q¥$½‘±ò÷TG­E›¹¯:ˆwx?‘Şˆ‰Xù‘j=+­\\âÒâÇ­õ,åóÛDëØ¶Kzãª<¯UäÔ[QEê¼Ç´Q?À÷Ò2=tPøùüããù“o!¤eâ{2œã@5¾^Ö–‡Ÿ+i,&?\'QÍyÖèáø¶¥6Ö$?Ò¯?!\\~Âá¸rÄºäî—Ÿ­¾\\?×xH¾-£ş‘nÏ!ßÃº\\ò½İ&(>‚¬<ñ÷:Óuœi¦ßn~š®èı…·0§3ç¸£Sï‚8˜•Æx>¼$rïÍ~øxÖ~ŞÇà,>¡q\'Dê½?9¤ã:Ø]køÀ•H½$‡t\\GO)a\r€\"9J_¥t;qWïaEÚí×8\'bÉĞ£âz~oŸÒÏ§uü¸B€Ug¯6qàåäğÈ¨u^í¹uõ=à…[sÑ|eèrf|Øi¥‚K…JO°r}€¡]”ú½[ÚÏü092¹İÕÎN5Ôö\Zzš—JáˆagváNI÷ÌK˜—˜Ò»¢¯`‡U%h_Ä2®„OòÉ¾°Şç1Ä£½œÖ/½ÖF—òöév\'®ÅåéÒ:{³»bg¿h¤Ó ¿¿¿áÁì/‹ŸUÈax×\ntmLLNï‰¨ÍïúbN\'nKpŸnõ®ÍÿNİ3fôœÎoûrJNÅ=“•ÚIß™š¦ã\rŠ«ÖrpÊäÃä9Ç¡Ë^·LáSDøŞ·fÑz3‚K+ğé×)Vâ£y»Fk\"îøôKŠhOz3JµÀï£K™«UÌù<SO±‰ZÚ%ì2cüÖ„%ì2£œµ4KèeÎzg]Ä9£Â\Z9qW­ÿ|D-•„ñç(J­Ÿ½7ûISOø¥±ŒFÖx:lg\"\0½sÒáz=Õ .Åô\nûíN\nñÑì÷Hñø(bÁwdLOÅ¿Á.‡ô¹^¾sõ ÜaÜSş¡ÕÊRÌÙoŒ<÷Ìs˜Úï{0šã•ßÇçJ?s‚\\ÌSÆO³İÏËè˜Uï³¤§sö›ãb¦­:—h™Ò.uÜ\n¥\\êø}-i—zŞ¶¤1qú{¾§$u%Æ½\r\"u%F²iR÷†W\Z÷¦®Äi(æ£7fœ2~‘ÆÎqáâdÿO÷Şj^¥4}¬î_M³§ö¸¦®ò¾™Ú±šºÊûgjÿiêjü!Ã34)¯wq.1´Y†®€¡Ë2ô}‚á>ªŸ&¾µcÚ_ãú4ërº¹’~#ø™Ç	÷Š?e•–ÒÍ•¾A]v‘Æ	vŒN‰±^iªXÇU:JÀQĞÖØg«h~,}GeicÅØå‹oÖŞåªíqevÂrš¥©cÕ´*ztt‚^ßu=s‰nyú5ÊşøÏ½+ı=yà˜ò¹ùı%Ew•fL¨§š_áÒ\\\n|šÜõŒ<‚80öBÄšgëÖ¤$­3<‹cÒøí\".ÏyTŠË><Í\"ÇF#ø>ùx´—ëšXçO3 ÌwĞ†a+Ie[‚Íó ıÅXt“eõ‘Èz¨û›ş}sb ¶’NK\Ze$qº²Ây÷+#hô­úÄ¸ŒOñÒß\0Ğ#œåËó¦ğ)Ş{ûáœá´ºyŞ>ÏûdJrş¬ZI\nâÆ§Ùü¿|A§ãÊø^<ª*Mã+pm‚®ÙgÓzøcçù½¥,n¾¢2sÒzkYÊ2÷äÌ¦ˆ=~ÒædVMÏIíÇü<á_ÁXn êÀ¿‘ƒÏ>|¾;ÿæÑ2–eMÃG¸Ç÷+:”^8ûB1Î\Zµ4ié–1W¦»…üQ$êV—<ßƒªGKLˆ	9ğùĞm²\'Ècçw¨Å[ÅîFáá¹9î*‰¼J`e)“¸§LrÖ	dÀ5	\\“Àµ	\\›Àu	\\á&£r)>©#|o›ÿÆ€%Ôœ«UG&êx6õ!Å–Æ¥ùÎ^t‘fò)¸´üó)ü5ƒ¿áç~8%üpJúá”ôC<;Ï±±ÏN	Ÿ’>;%}vJøì”ğÙ)á³SÂg§„ÏN	Ÿ>;%|Ö•õÑŒ’Â4©ë”Æ•q¿(a÷KoögU†CÓ.–Ôß…â†²ˆî'),(105325,1,'y\0\0\Z\0\0xœíUÛnÂ0={´@{ßºĞTb 1ØlÏ7m(Û`ˆÏŞ\'ì$i«¤\r \"‘Õ¦¶­8qÿpƒzØc…%\ZØa†l0Ç\Z)qG<qmĞ“bBû”ŞÊû7¼â¨ˆZ]Üá–Œk|a›±l\në˜úVÙe|—¼—“¼\n¿Î:Á\'FÊ¶Á‚ë’Òe½a‰¡YÒÅQoU|^ŒèÈÒOñ¶Ëo‹~	oK[åîz@©Ç?°â«Õ-ÿñQ¼ì§»syWiİ²ã+${•Xs½Üû«\\år¢Ïîéó©Oò”“uGošÍËÄÀÈï™5Ó$w½å›õÌYÇ‚SrÄŸX3:aÌŞÀÕtnğÎõn«»$sk_&ä»å@4-–˜_UŒ_`|È»:0‘‘Iï²«VÕt ÚFM3[\\áqÕ-Œ=Êq\'¬Œ¾sŸ#g£Z{%²Ó¦½º{^­^{Î5ğ¥Ùù‚'),(105325,2,'ç\0\0\0è\0\0xœ¥’ËÁ@†?[‰w{ÔÆ\nİyÖ\rZ—¤Ñ!¼µGğÏŒ[BÊYtæüç¿ô´gj9’‘Òä@Â’\r9CZôèèÙ’³P?š³rè”	cÚšêë2¢A]Š[ÌU¥¼w—ÌäPÈa#4!’«Ÿ0Î7¾`-4qI2çiÄĞıƒíİ×šŞ»w³é£7zsá±ê¤sªny÷®ÊõÎ–Ï…Ù\rš°ÛÉóUëÁ´Ùà©l–êj·4ÆmÇ³SU¢Óík}VğşÕù>qHú5¯uûuÖ+wßşypcü‰'),(105507,-2,'0'),(105507,-1,'0'),(105507,0,'Ğ\0\0–n\0\0xœÍ]Ko#¹f®ò{ßDÍ~/fÇãÜrÙälÈ’ü€[²bIãõşêü„U|7‹d{ö3juüŠ,Éb‘lÿ—ı‰ıÄ~f¿±=›Ø\'öíØ+;±\'öÂìïìV±¿²•øş$ØFÜßŠ§ö\0OÿÍşÅnØÕ‰_?³+öögÁøÂì¬XNæîšİ±wñûÄnÙ½xö*0·À&İŠ4/€æâ3©?±¿§Ñ.â¹¼wwâ[¦?‰;<Á;G`¿ö\"å½¸3\Zå-g(—½šş^ésrùRÚşËIŠÊ“üuIoP›“°\'Y‹“¸÷6ƒŒåùZÎˆy»hi;ÒŞÄ“5ØÒa&‘Æii›³tWRÎYäæbX(²l@—·âßZèòZ™”)[ƒLO?÷ÓÅ÷AµlÍ2ß ™\'ö;ä\\–.,åòô%rõÕà–J§öe¾BÍß\n¶£@î„NBmÅšãìvì©d9Q«²´ï¢º=ò•¡Ë¹+\'¯eèrn.Ğu17_Ä]tSÌ]/ânº-ænq·İs·‹¸;î‹¹»EÜ½@ÅÜı\"îA Çbîa÷mgUÌ>ì“¸¿aÏ‘Ãê¦ÙÔƒøŞÀ(%y¯„wâ~®Åç³ø\\‹k.j¢_ã³È§|*¿İë•xşE”ûZèuW_Å÷µøÅ½¯âª‰ıE|ÿò×_„=_;9u127_„l¼æ3¼îEÆÙõ ò}cîŞ˜”îõJ}ôõMôãòÿ1Ÿ0$÷ÿßGÚËJÔØSŞU`cîµ‹ñy¬İÆtæŞÃki¯°ëY–Ød/ìè³°¦Áår6‚ï«øßÚ$ÊmÄïğ7ŞÍŸmÃ±Öê¶æ3xœ\'û‹[e¥üÑ)hlGâV|Æ,c8ÇQ+h=9Æpô£jè©û,[8ŞÆQrä\\e¹Âñ5j‹¸Âñ4êŠ¸Âñ3DM0;uÿ£Ğ™´½^Ô…ì³å¿Nèhµ]\'õiYò²ª™¬,ªÒzøndålQ,AZW#JĞ‰ÿ(‰,Ù\0-C¶Â:iy–)/¯Ve“ãd\r’äøSƒ´dõPºÊófi®¼ÄœuZT+g•çÊY§EÅ¸f®\\±OâÙVü–ÏdEÏiÿ	=á|¹,—%\'‡\'å|rö\"…|š’CY‰EÔI9ÿ€9ØEÌ¿RR(Ë°ˆ&)%ÅMYŠE´æ¦,Ç\"ºsS–t‚Ùø›²7ÆÂ¥™x!e\rQ2Q5n\ráûÇ‘i®¶˜‹ªQ‹èŠ¹¨\Z´1©ÜÛCìlDòèrî0ÚG—sóEÜ”ÅÑõ\"nÊ¦âèf7ecqt»ˆ›²¹8º[ÄÚàÄØ¶ÊB_~ÃÎÊÜÑ-…+á«\nùB[£p¼/´/\nWò…6EáB¯%…+á=—®„/ô^R8šï1àŠí4àuVàRÌ6…e]Ãú‘´Tüõñ {WÄyÃ$Ÿ\"Æ.WdÛ˜T«(á§Ó¸¤¦î!u´b)LÈ£W°ä\\}z©Ï&`ò×¹6à½É¨ù«Y‘³hÙgåKc‘q+îH/Ö®¯ÈîIÜ›¯ˆ¤±>z˜g¥Ïã\rÚUj¦$Ë])\r–§ö¥mÁ6&öÎ¤_şë†:Ş¨SŒ åæj\'­$u(oÇ¾õhœµñ<ërëpHı‡Ÿ\\‰{‚Zõì®¥VÃã ]¿¼tª]ÎI6P¶Ö¤ˆò´A­Åğ>ãÌ–îÀnÜµb—„ùfq”ÆãÏ§¥] ”[O/ßmÔlÖçŸã}Fìá.âÿIE±}æ\nô^›yIº¹„oPû:Bî×©Ìõ2º™*](×CunRc@¨K-´êÔZÄR_²œİn -[Ä\rÅ0!®(øš—1Ìiğ…hŸíE­ĞÆÛhøÔO‹}ëYèzıƒÖ’;°´ræó¦S†Rpo†^Åy†ß“°sãMc )—:”†ëç;X÷\rw[T0îĞöë æÒ)})ÿQÊoôĞ¨­*¨ÅŞgtûÎ±…Q†{Œ1<Å¸ƒ\Zrím€¾OF×Ã>ŠN²¿Cy¤uî¡İ^¼œ÷¯ÄhâHH¥ô¥è1_ZÙ3Ãı;¾İHöJY+%r.å,íLô‹µ’Zg:e(åFÃ“\Zgöj‡Æ³\'«‡úîa…¯dåÓû/ÎØìz-8ªrˆ)»bxŸñ\rZŸo¡h›#Œy.[ˆÕLhÇ²ç•\ZÛ@şe·/3ôØÒhÍù®|ìÃ•YÛ³ãú®“ c‹œ;h³ÒÓÜ«Qé6ğ¸WÉÙ¯`ŸTSÂV.9‰Õ’y¡äjätlVK®%ó’ÓÑZ-¹)”\\/œàjÉm¡äfät|WKî\n%·$§£¿Zr_(¹[ ¹/’<JîÉ\'ÍÜÑçÖŒ?şÌ3‡ÕŒ¿©ı_[¯wÖ3VÌ³~mYZWz\'8»ÚAêÃİ)èW‹¼2gßî“Ãı‘UyŒõç0šé	æç;˜“á®Æm [\n£^TÏüst]Ÿzïìî†Ú,MeeèYŞäLú“U0Fr˜}0ökéT)vş!v^È^ˆ½.do>ÄŞ$ÙíZÃ=xİŠ=ä‹ãïZå™ó¢E•?¦[B¥¹ìÌÙÊtçè:w%È9\'ÆºmæO0Í#ø![h_kèenåÙ×™Õ§±–ïÑ ƒòğNĞn_À×Ã²;ÁrT:Ú‚$[ÍÖäöû8t>.ª´ZïaYÂç˜ã¸ö¬ú0w.¥}î+Ø‡öUí~[Á>›\nv“­`ƒ%)g³ÒÃ˜„İÁg9iÍc×KÓ~äµø¾‡ˆå#ßqu§´–ã-“Ÿö&µ<íÉæ¸ÊdæÖøµL^ “ÊL{Vf] ³.”™ö­Ì¦@fS(3í5Z™mÌ¶PfÚ_´2»™]R¦îs¯õd14ß#§šCû²uc´Øz2”ñ]“i4r>3¹·ÿXèåäĞ–óİø\'¡s<¯q½õêãŒ?i® \'ZAà°?jeä¾ƒ¨¯ª\0Ç	÷pŠÌqµÁÕ›ª	\\[˜¿Nát,uè¢!ó4(DKJ\r¢\"õ´2JG•ÑfK–»2šÔ+–1Lm0-‰i¦#1­ÁPÚ«Œ†ul/†Ñ:Æx+…\Z-Oëz uÍ®i;ãF×´,ntMÛ!7ºîH]s£ëÔ7º®ÌÊi¥µkGÜh³Oä}4JbmtÙ“å«.ûD»¶º¤ZQmtYÁª<…êŒ4ªæjcq=i%µ£!JVcJ_™İ¡1Tå (m7FÔ1…ª¥ñÆXTeVDc¨ÖAQºjŒ>1vN¡´F©\Znœö[%P£A¤F[£÷!±VGYTëè¼ƒ2Pzo‘‡–Ø8y§eZ­¤>[£õÆö›ô88ºl£§ºê{ç¤ÌÎhî©:£y\ZQD¶Já\ZGY{gô8ÊŞ;gÄª£VçxUÂ;èL\r4ĞbiOdôpT¿Ô›:hTŒ…ÂUª­Ş©‰ÔØÒ;õ«‚®ñp´\\]Œ€ty;G—·÷p´ÜÁÃÑå=UŞÁë‹hû‚\'ìopFB°¿ÁÔâhï´ñp”ı\rN}Ô	ïipê£NŒèƒÓ;uPTÎÈ€HªN† §ªÉZªS{Î(d ©šƒÑ¢&ëftFiDRZ\Z1£k¤çm€¤jhtFl”Nµ™Ñè“®Œ‰i=§X9vFÏVNŞÆälÈZOâ¬—FÏ›VN[¦g<•g3mÂï«¿¾OÌk¸W»-”Š¹sj\ZåZkÔuïõ«„İÖÂI¬¼¶R‘|Ü™õi¿ŠâäŞì½v°tì\'üMîÌ„pg¡àAïÓ&fkv^4À/ª–¸3óÑ¬t™ê ·håª=‡¶îÌ˜4+=S­gµ•ÊAX[ô¼µù t~›@cÙwqg^¢[ Íkg)é-«é´Å´Á8@ÒÜ›=tĞ\nèùü£ıùO\n“î!¸a¢G2Œq 4º]Ö†‡•4“ITÊbS–5:8ºo©•65éWcp—@XUØ–lyéhÅàñ¥Æ¹ÆAÒ}™_i÷ Ò#¬Í%=Ú­¼z¡=ÈÊ±wï³~‘fıÛÆ§õ¹ßğbÚ9ÇrWÄA­<†ñğ’È½WûãÃ¨ÿü¾‹?À]<±ñÀ^Xì=@)¤å:˜]lx*`ÍboI!-×‘á©…#¬hON§Ÿêt;ö\0Oa…Úîß8ƒ%bÍ0¢âú~oNí§ÓZ~\\±?À*´»w[s`á¤ğÈ(å¼™Ùuö=àŸ™]s‘|eèrf|/Øy¡›\n%½ÀJöjDïª”ïá’væîˆIáÉî¶¶zª¡µ×0\Zè¸T§vjGîœ´g`ü¼¤pš)¾Kz\r;®*¦÷Iäq%|¼gøüvŸÆhiåzMğÖémd-ï`¿‘ìwÂV\\..g¯v[ìÔõ·ñ4ÈïîoxRûÍÂ³)Íb{|¢•òÉõ{#jµ¼1;íÓ,Vîó½S;ZÜ’Ú3gúÜÆ·4{>%%ÅÑŠí¬ïTK“ş†ö«–rP’µ\rkëL!(Y÷²gòOá{à:ˆ¢õj—@§_&±bWêm­ò\\¨2ÑésQŸúM)U†ßE—2W‹˜ÓyÖ#Å*èisØ<cø…6ÏÈg=Mç¬qÖEœó7,äĞÈ‰»lİóôTæSz†<GéÔò¤è£Ú_\Z;àÖF¬\'8-¶S€ÜI§Óáz½nA)\\Œé\rößâJí÷ˆñ¸(Í‚ïÌ<«‘Š~£]\nér½1|ëÙ7ÄØSÿ¾ÖÊRÌÙ7Ê^™=í§vÇôæhÉcs%Oçœ!×uêøe¶:Yå¾K}\n:¥¿9.dÚŠû‘) R‡½PA¥ßßGP©ç}K¦dş{KbOâiìÛ!bOâi8™&V6|Ò¿7ö$L£}>ısÂ.âØ9#Î!¬Ÿìù´ï±¦¥”¦%ûûWãì±=®±§´mÆv¬ÆÒöÛ\Z{\Z¾WˆÂĞMCÌ*ü]œ9†6ÉĞ0tI†¾€¡0ÁFåéâ{3gĞûÍq^gÍ§›K’oPq¯øKRR.İ\\Ò7hËÖÓ8ÃÑ)2×+MÊÀy•ôp´U:Áh•ÅKT–6”x‚]¾ø¦íW¯Rkµ–’Yš:”z†^EÎÎ0jâ»/pd.‘[~‰dwşgßş‘<PLéÜ|üœDûÔªÄPin.§ÓZ„æ@ßKÎÚ-I©e]àl:ÎIÃ·Ø<§Q1.÷¼xœÇGX#ÌFğıòál\'¬×Z³ÎO7¡ÎwĞ‡a/©½lš÷ı/ú¢«$«‹DNßBíßpËMa4ƒî+és[\\ñä‘šÓÖÆİ×0Gè{ñ	-1ñê¿	 g åKóÆğ1ŞG˜ûaÌğ	zİ4oŸæ}Q59?»V’Bsãé6÷/aè¿Û±V¶ÎªJÓ¸¨>A¶ì‹ê=Ü¹ó¼Dc)ËƒWT*æÉµ–¥,“cOÎ¬ŠØÃ“6gµZğªFNİÌïkühÛÃ¼ü›9xÆğ•áyïô›HËXò2eŸ¡Œ—h9bòüè‹öq–H‹3hY²§GÌZõ`÷?í‰ÚÕÂ’æ{í(Ç„ŸÏ‹n£#A\Zƒ<¿C+Ş\nv;÷ïÍqë(rÁò’Gq1Nå¬#È:‚k\"¸&‚k#¸6‚ë\"¸.ÀMJÊ-û,®ğ=nîr¨9W+®n”×ñªÚCŒ-‹ó]ï\"Îä\"bam¹÷cø;7ÃÏípŠØáµÃ)j‡xw}7Ä†6;ElvŠÚìµÙ)b³SÄf§ˆÍN›\"6;ElvŠØì±Y[×G5KòÓÄëôz^‹v¿ô¬röÔÒh½‹%öwâû÷İŠš'),(105507,1,'r\0\0ª\0\0xœíUÛNÂ@=¾šøï\n[ÚR,Á/Ğç†[”\0E	Ÿí\'xºdo@j|ÓLè2gÎîL¦_¸@l±À6˜à+L±D;\\Càu®#FÄÇŒx‘Ñg<á7d%ô:Èp…K*.ñ†õNeu@‡ô×/÷gÔı=k£æè«SGxÅ@b+Ì¸Îió-…ĞòÅÉ¨k=ş´İ‰áŸÓ?ıTß´ºß´Tİ=ø­š~ÏØïfß7â}´NòËzú+·¯ê\'Ñ5+¾@~´Æ‰¥º÷íÚÿÛß1Á^-×®E¸w0Õ\'¡…¹z6¢z÷|ªNs²n-vó2×8åÿ‰1ÓJíj;Ô)ïÌgÊ<fœ’ÎøÜ˜Ñ9÷l5îPNç€ï.ä3•ó²<[ÅöqàÄ|6=ŒĞPiínÇäÄšŠºÁÄÃjjJ‘7›ÔÑ	=¬–ÃŞ7«;¼ÈËF^\r£n³VéîkŞo\'ğ\r[ëì$'),(106016,-2,'0'),(106016,-1,'0'),(106016,0,'Î\0\0„n\0\0xœÍ]Ér#¹…¯ğ?tÌ}ljk¢§{ä›/¶Ï\nI¤–P‘¢%²5òWûd\"±…RÏÁÁèUõğH\0‰¥Jÿ?‰ŸÅob/&ñI|;ñ\"^Å£xñWñƒ¨ÄŸÅFıü¤îÄ­º¾UwâîşKüS\\ŠªS¿ı,.ÄŸÄã³8Š“ayµW¯ÅxW¿¿Š+q§î½(Ì°éß®Tšg@Kõ”êOâ/ÅiHá¬îëëguu§~êô¯êÊwğÊôo{•òN]™\0zëÊµwÊÒß«>ç(××jûß-\'96.Oú·(½AmNÊŸt-NêÚ;ø2–çk=#æíF¡µïhzSw®Á—3EG<Ú7ï!g÷ tPß´ÎIåælY8²Ü‚-¯Ô¿keË+heZS·¿¦?ªŸÓB°5ë|?€eÅ çºtq)×§/Ñ¥o€[«:Oj¾@Í_)¶£Bî”Mbk¥Äñ\0~»öTºœhU]ÚwÕ]¨\rùÊĞåÜ•—×2t9·Tèº˜[®â®º)æ®Wq7\nİs7«¸[…îŠ¹ÛUÜB÷ÅÜİ*î^¡‡bî~÷ Ğc1÷°Š{„¶³)f#öI]¿O‰#¼ë§Ù+Ô½úy£”æ½PÑ‰ÿùª>ŸÕç«ú.UM´k|VùÔwõOÿûFİÿ¢ÊıUÙuTß~U?¿ªŸ£ºö«úV©Æş¢~şòß¿(şêåÔÇèÜ|QÚø]BÎğ{¯Ê0Î¾*ß—öê¥Méß˜}¿L~|şßççá÷äşÿûhÙ¨\ZûbË»‰|ÌÿîcBç·)›ù×ğ»ö×FyÏ×YÖød¯üè³ò¦KÅås6ŠïWõ¿óIÔmÔïà/¼Ÿ?×†S­ÕoÍ\'ˆ8N÷W0Êjı1)xì2#Ä­úŒ‹Œñ8œFI`¬ õ,1Æ£o\ZUCOİ/²Åãm\Z¥GÎÍ\"W<¾¦QmW<¦Q]W<~Æ¨	fºîT6Ó¾×«ºĞ}¶ş×)m ¶ë¬=Ë²V5Ó\ZÁ£\Z¥ÖÃÏ¶@kÉ·%Á´w5ªú€’è’\rĞ2t+¬³ç˜–õjS6=NÖ ¤ÇŸ\ZÔZĞê¡tUÍò\\ËŠKŞéPË\\KŞéPË\\KŞéP)®ƒ+Wâ“º·U¿ë{z…æ‰?¨´‡p1Ï\\ËgYÒ‘Y/Jg¯Rè»9ÎK¢Îêü\ræ`g5ÿÊ©páMV%ÇÍyŠC´ææ<Ç!ºssô\n³ñ7ãş\ZC—g’…Lœ78D]ÈÄÕ¸C4LìŸFæ¹Úb.®F¢+æâjĞ­I½Âµ=¬m¢et9w¼Ú°Œ.ç–«¸9J£ëUÜœO¥ÑÍ*nÎÇÒèv7çsit·Š;öÁ7XcÛ\Z}Qø[q2şän9\\	_UÈû\Z‡“…|±q¸º/ö)G-9\\	_¹äp%|qô’Ãñ|¯°¼3k;\rDÄ³KáX¯aÿH{*şöëA¯âI}›`7A–S¤Øõn“i%ü|\Z_A[êÖ±N‘U#‡‰yhKÏ0¦×öl\"¦pŸë¢7½jşb÷@ô,Z÷ÇYùòXdÜª+:Šuû+z„{T×æ;\"ylÈ‡æÉØóŞFƒ®D•™)érWÆ‚å©Cµ-øÆ$Ş…ËaßÖ)ÅV`®Öj%©c½øŞC8ç1zÅó`½Ë¯ÃM¤ú0¸÷µ ëÙßK­`\rO‚uÃòò©bv=\'¹…:pµ¦-8À*OÕZ\n2ŞÃléüÆß+öùG˜o6°ÒüË©cµ3”rØ×w3›\rùçø{¸³ú2«Ø!sv¯í¼¿$İ\\áÔ>­û\n\rØ\\B{g\n\\ºX÷Cin2c@lK	-´êÌ^ÄZPYÏno¡-;Ä‘¥01î(„–×k ˜Ó>â‹Ñ!Û³Ù¡M·Ñøn˜ûÖ“²õú+\'wàiä,äÍ§ŒUğlíÀâ<#ìI89ëMc¤´”:VÃıóìûÆ§-´oWĞ2ÇÈÎùt¡Æ¿aŒ\n[Aı3ÚªŠ¸SøÑï9cÆÆ0¦ğãêÇ÷¶Z¡^[{(>UÌşåÑ¾¹‡V{rŞÃj%®%‘B.e¨B#¾ö±\'§wB¯Ñì•ñ_%Ÿr®ò~vbzÅÚ(Ä¾™O«¼ÀXøjF™½9ŸñhõPß=ìïu‘ÖrúPñìÌ~Ì‚cª„e_!…ß í…Š¾9Âˆç³ÅXb:C+Öı®¶Ø-ä_÷o[ˆ1ãx-&ÎwaŸîËº~wgp——°È¹ƒ6«ãÌ½“®¢x{“]ûøÄ\'36”°•+ç×aIY*W+”ó+³¤\\*ËÊùµZRn\n•ëÊùõ[Rn•›ÊùÕ]Rî\n•ÛÊùµ_Rî•»Ê}‘òP¨Ü{Ê¯0šù£Ï•Âyç–3§¿¶AïLóUÌ³~m]Z_£œ[í õAàÙ”[è7ÿyuÎ¾	<%‡§#qMåp¥	CL0;ßÁŒÏ4n#Ûrbx6=ó3ÌĞ©>éäì®ÆÖ,Må4hw9ÓÑd‘æ#Œı¤‘O•c—b—…ìõ‡ØëBöæCìM–İí4ÜAÔ}oØc¾4ùî¡UŞØ/zÔÉÄcÔ–PÄåæÍNÓŸ¡SîJsN\\évyšßÁ4‡l¡}]C/¨s«OÌ¾Ì¼>u|gX:˜ïÚí3Äzx>v§XÆF[ˆt«ÙÚÜ~åãlJKvËßÇt¸ê€§hO¦óçRs_ˆÏphc?šµ<µS‹W Üy=ÇÉcx·;š¿ªŸw°>9ÁH÷E}»1VZâ-ÓÏG¤G‘ëW™æÒ>iÊMY¨™f] YjæcE§Ùh6…šù(Ñi¶šm¡f>>tš]f—Õ¤>–Î)ç1<OØçÄAqŸnİ¸6ì\"\\õÛÀz&òåÑÈù$ôIşcaT³„vœï6V|U6Ç§3.¡w¾…ºÁUÅ¢4Ğm H8\rµ±ºï÷Ñ·*ÂI\'\\gÖJæ¸ÚâjX‹ª\\[˜¿Îàhåtè\r¢aó4DËªŒQ±vÚXg£ÊZ³eË]YKÒşd\nS[LËb\Z‹éXLk1œõ*kaZËKaÈÆœWäPƒ‡âõÈÖkkimÍû™´¶æµ¤µ5ï‡ÒÚºcm-­­;ÖFÒÚº²û¤)Y{©IkÍ>“÷Ñb8ÅÚÚ²gËW[[ö™vílÉµ¢ÚÚ²‚=xÕY5®æjëq=ë%µg!N«±¥¯ìYĞªòPœµk\nê˜CÕŠ³xc=ª²ûŸ)Të¡8[5Ö¸VÎ¡È¢\\\r7^û­2¨Ñ¢FÖ¢­µûÁ8¯ã<ªõlŞA8»·ŞÈÃ+6^ŞyMgõµgk­Ã¸~“ËÃ—m¬À÷Bçï’Õì¬åùª³–çµETà«®	pœ·wÖîˆãü½óF¬*3ju^dPe¢ƒÎÖ@-–DÆ\0ÇõK½­ƒÆ¬©p¸*ÀqµÕ{5‘[z¯>pÃ5×¥ú`äËÛ8¾¼}€ãu‡\0Ç—wp\\y‡ /âıoğ\"\n™ñ¿Á	eÆÿ[ˆã£Ó&Àqş7xõQg¢§Á«:3¢^ïÔA}p52x#\"¹:¢ªfkeôzªÎœ0ãU„äjfŒF‹š­›Ñ¥ÉYiôÆŒ¼‘ŸC´’«¡Ñ±Qk3£µ\'_;¬‰ŠŸSl<?ãg/ocv6ä¼Gfq.JãçM¯-ó3*ğ™6÷U^\\ßgæ52¨İJÅÏü95ò½µÎÚºzˆMÆŠ~k‘¬VA[©X>éÍú(®â8e0ûÃè#‡\",Ÿ7ƒ“™xSz3!<GÄ¯PÈ¨÷i3³57/\Zà7®–¤7ó!V¾LuÔ[´™rÕA¼Ãû‰ôfLÄÊÏTëYmår×?o­g1(Ÿß&²XÇö]Ò›—Päyİ¬\"§ŞŠ*Rç=¦Æ~”–Áì¡ƒVÀ÷ÈŸàÏ2˜|!-?’á\Zªñí²¶<üZIc1ù5‰ÊxlÎ³FÇ÷-µ±&áø™~àøuàò+ÇÕ#¶%W^~µbørã\\ã!ù¾ŒÆWDº3‡üërÉv› ^ø²ò<Æ?éL÷q¥™~wëÓtGŸ/¼ƒ5m\\9ÇóœúÄÁì4Æëá%){oNÃÇ«şóë>ş\0WñùŒ{ñ,RoıÉ!×ÁZÃg\0®Eê} 9¤ã:\n|Fá{\0ÉQúø.¥Û‰{¸û\0;Òî¼Æ	<kv€÷óİiØ|ZÇ;ôØuöOjçÑYNŒZçÍ–Èí«ïÿ$Ü‹æ+C—3ã[ÀN+\\*Tz†ëÔ¢ÔoİÒ~æŸ€ÉáÉ­vvª¡µ×0\ZĞºT\nG;s‚OJº\'^Â¼äpÄ”>}\r\'¬*Aç\"–q%|²O.ğQûn3\\ap/§=Á+¯·Ñµ¼ƒóEºß‰[qyº´ÎŞœ®Ø™ïß\n4Òiß?ßğhÎ—ÅO*ä0<‹ë:ˆ‰6&&§·DÔæÌwc1§÷%x‚O÷z7æ‹_R÷„=e…ë[Ä¾œ’SqOd¥NÒw¦¥éxƒâªµœ2ù0J9Ç¡ë^÷Lá3DøÖ·VÑz3ƒK+ğé×)VâÂ¼[£5‘W&>ı’\"Ú“Ş‹R-ğûèRæjs>Ï4Rl¢v	»Ì¿3a	»Ì(g=Íz™³^ÅYqÎß§°„FN<Uë?QAO%a>E3ä9ŠRëçBÌyÒÔÓ~m,£‘õ\rÛ™@Ÿœ£t¸_O-(‡K1½Áy»“B\\˜ó)E,ø†Ì“©ø÷×å>×›À7®„{Œ{Æ?´ZYŠ9û­ñ€áxSûcFs¼òÇØâ\\é§qNëƒyÆøyvúy³ês–ôÌsÎ~s\\Ì´U×ï=S\ZÁ¥{¡4‚K¿­%àRÏû–4&Nÿ Â·”¤î¤Ó¸wA¤î¤ÓH6Mªlx§±qoêNœ†b>z_Æ)ãiìœç.NöŸğto­æUJÓÇÊáùÕ4{êŒkê.ï›©«©»¼¦ÎŸ¦îÆoâ0<CSÀòŠğçC›eè\nº,C_ÀĞ\'à£úYâ;;g óå8¯O³.§›+é÷ß›uœğ¬øsVi)İ\\é´eiœàÄè”˜ë•¦Š5p^¥£œmMpµŠÖÇÒ%*K+¾Â)_|¯ö.¨Wmks–Ó,M« WÑ³£Œšø¦™KtËÓ¯QöçîMéÉÇ”ÏÍ÷è/)º»´bB#Õü—æJàÓändäÄ±\"Ö<[·&%iáYtœ“ÆïqyÎ£R\\şóáiá80Á·ÉÇ³¸^—ĞÄ:šñu¾ƒ>{IªÛl÷ı/Æ¢›,«DÎĞCİ_ğËÍaˆúJş9-ix–‘Äéê\n×İ¯a Ñwê{â2>ÅK@Ï@p•/Ï›Â§x`î‡k†ĞëæySø<ï³©Éù³j%)ˆŸfóÿîı•kã{ñ¬ª4¯Àõ	ºeŸMïáÏç%úKYÜzEeÖ<¥õÖ²”e:îÉ™M{ü¤ÍÉì¼˜‘“úùuÂ¿%°=ÜBÔ!Ÿ)|ø|wş½£e,Ëš:‡OPÆ+:”^¸úB1Î\Zµ4ié1×¦»ƒüQ$êv—<ß£jGKLˆ	9ğùĞmr$Ècç?ĞŠ·ŠİÍÂÃksÜuyÀÊR&q)N™ä¬È:k¸&k¸6ë¸.ÂMFåJ|Vßğ­mş–Ps®V}»4QÇ‹i)¶4.Íwö¢‹4“HqÄµå_OáoüÍ?÷Ã)á‡SÒ§¤âÕyèjŒ}vJøì”ôÙ)é³SÂg§„ÏN	Ÿ>;%|vJøì”ğÙ)á³®®f–¦Iİ§ô4¯ŒÇE	§_zQygjy4bIıU8!ş@²ˆ´'),(106016,1,'z\0\0\Z\0\0xœíUÛNÂ@=¾šøïŠK/”K‚àèsÃ-J€¢	Ÿí\'xv—6»íğH&ívfÎœ™vv§¸A]l±Ä6˜â9fX!Ã3î!ğˆ\'®=Æ´OèÍğ¡¼ïxÃ+ˆŠ¨u‘à·d\\áëK^ZGÔ×Ê.ãò^N:hÔøuÖ1>1T¶s®JÂzÃ\nC³¢‹ƒŞºôy½Ñ‘¥ãßo;—ß½\nŞ–Xåî•z@9¿oÅ×«XşÚñ²ŸîÎ]ı¥uÍ/‘îíqTa-ôjï¯r•Ë‰Ş»Ç÷§ŞÉNÖ\r½Ùn^¦F>O­™&¹O‹ĞY¾YÏŒuÌ9%‡œñ©5£SÆl\rìHMgg^¨{¬Î’Ì­}FX˜6Ÿê˜f‰	yo9~‰ğ!ÏfèÀ´ı•›TlÔ8yÚ5WÍÂxû8qÂÊè;ß?00rê¹Q¡õÄnUQ‘Å[Õëî5NêuÃù¯şªEù'),(106016,2,'ç\0\0\0è\0\0xœ¥’ËÁ@†?[‰w{ÔÆ\nİyÖ\rZ—¤Ñ!¼µGğÏŒ[BÊYtæüç¿ô´gj9’‘Òä@Â’\r9CZôèèÙ’³P?š³rè”	cÚšêë2¢A]Š[ÌU¥¼w—ÌäPÈa#4!’«Ÿ0Î7¾`-4qI2çiÄĞıƒíİ×šŞ»w³é£7zsá±ê¤sªny÷®ÊõÎ–Ï…Ù\rš°ÛÉóUëÁ´Ùà©l–êj·4ÆmÇ³SU¢Óík}VğşÕù>qHú5¯uûuÖ+wßşypcü‰'),(106259,-2,'0'),(106259,-1,'0'),(106259,0,'Û\0\0¤n\0\0xœÍ]Érä¸…¯ğ?tÌ}ì\"¸GŒ5Ñ›|óÅöY!©JK4«T–ªZ#µ?Á@&‘ ¨ƒ£¢»XäÃ{`\"$Rÿ¿ˆ_Åob/&ñA|;ñ,^Ä£xñWñ“¨ÄŸÅF}PWâVßª«qWÿ%ş).ÅÏ\nÕ©_¿Šñ\'ñGÅø$âdX^ìÙkq#ŞÔïq%îÔµg…¹6ıëJ¥y´TŸA©ş\"şRœ†Îêº>Vgwê[§Qg&¸‚gÀ íUÊ;uf4ê­g(×Ş)Kÿ¨úœ£\\_«í·œäØ¸<é_\'Pz…Òœ”?éRœÔ¹7ğd,Ï×zFÌÛBkßÑşôª®\\ƒ/fŠ<x´oŞCÎîAé ´ÎIåælY8²Ü‚-¯Ô¿keË+¨eZS×¿¦?ªïƒ©!X›u¾À2â?s}wñ]®O_¢KG€[«:Oj>CÉ_)¶£Bî”Mbk¥Äñ\0~»¶Tú>ÑªúnßTt¡Z6ä+C—sW^^ËĞåÜR¡ëbn¹Š»Vè¦˜»^Åİ(t[Ìİ¬ânº+ænWqw\nİsw«¸{…Š¹ûUÜƒBÅÜÃ*îêÎ¦˜}ŒØ\'uşV|K´áU?Í^¡îÕ÷-ôRš÷BE\'şç‹ú|TŸ/êXª’h!Öø¨ò©¯êoÿx£®V÷ıEÙuTG_Õ÷õ=ªs_ÕQ¥>\ZûI}úÁãÏÊŸ¿x9õ1:7Ÿ•6KÈ÷êÆÙñ ò}iÏ^Ú”şñÆ|èø2ùñùŸOœ‡ß“ûÿï£ıe£Jì³½ßMäcş±	yœß¦læŸÃcí¯ò/³<¬ñÉ^ùÑGåM—ŠËçlßWõ¿óIÔmÔïğ—ŞÏŸ«Ã©Úê×æDœ§Û‹+èeµşô<v™{âV}ÆEÆ¸N£$0VP{–ãŞ7ª¡¥îÙâş6Ò=çf‘+î_Ó¨¶ˆ+îOÓ¨®ˆ+î?cÔ£]ö?+›ißëUYè6[ÿë”6PÚuÖeY«šiàQRëá»-ĞZò-DIğí]ºƒNı?Àè; fèZXg=Ï1-ëÕæŞt?Yƒ’îjPkA«‡»«‚h–çZV\\òN‡ZæZòN‡ZæZòN‡JqìX¹Ôµ­ú­¯éY\Z\'ş¤ÒşZÂ=Ä<s-ŸeIGfu>+½J¡¯æt8/qˆ:«ó7ƒÕø+§Ây†C4Y•7ç)Ñ¾››ó‡èŞÍÍyÒŒÆ_øs9\\I2qŞàu!WâÑ0±\Z™çj‹¹¸uˆ®˜‹+A7\'õçö0w¶‰f–ÑåÜñlÃ2ºœ[®âæ<(®Wqs>•F7«¸9K£ÛUÜœÏ¥Ñİ*îØ_amk<ôYáoÅÉø“ß»åp%|U!_ìkNòÅşÅáêB¾Ø§8\\µäp%|qä’Ã•ğÅÑKÇó½ÀğÎÌí4uVrÌ.…c½†õ#í©øëæƒ^Ä7u4Á<oÜƒ,§H±ë]7&S+Jøù4¾‚¶ÔÌc\"«8FóĞ\n–+`L¯íÙDLá:×-DozÖüÙ®èQ´n³ûËc‘q«Îè(Ö­¯èîQ›¯ˆä±!F˜\'cÏ{\rº;ªÌHIßwe,X:TÛ‚oLâMè¸üÖ\ri¾‘RŒ`åÆj] V’:ÖÛ‰ïà=„s£g<Ö»ü2ÜDªïáó+qP\nºœıµÔ\næğ$X7¼_>UÌ®Ç$·P®Ô´˜åi£RKáCÆ{-İ€ßøkÅ>ÿãÍæQš€9u¬v†»ÜvÁùİÆŒfCş9>dÄî¬şŸÌ,vÈ\\İk;î/I7Wø¥O3äa™ê\\ ÑÍ¸t±®‡ÒÜdú€Ø–jhÔ™µˆµ¡²İŞB]vˆŸ#Jab\\Q-¯ç@0§}Ä£C¶\'³B›®£ñÕ0-¶­\'eë=´WØ:OîÀÓ:ÈYÈ›O«àŞZÅqFØ’°sç›ÆHi)u¬†ëç;X÷w[h¿« f‘óéBCÖ‚\nÚg´Uq§ğ!£ßrÆŒ-ô12`Lá9Æ”ïm´|zn=n¡øT1ûÜöÍ=ÔÚsóf+q.qˆr)Cêñµ}¸{\'ô\ZÍ^ÿñUò)ç*oàg\'¦U¬Bì›ù”±Ê3ô…/¦—Ù›ıß­Ê»‡õ½.ÒZN*½ÙY°O•0£ì+¤ğ!ã+Ô½ĞCÑ7Gèñ|¶KLg¨ÅºİÕ»…üëöm1f¯åÑÄùf\"ì³ÀuY×®ãê®’ ã9wPguœ¹7}ÒUoo²ócÿ\0Ÿø`ú†¶råü<,)ËBåj…r~f–”ëBe¹B9?WKÊM¡r½B9?KÊm¡r³B9?»KÊ]¡r»B9?÷KÊ}¡r·B¹/R\n•{Oùz3¿÷¹²ıO8î\\Âãof÷×6hi¼ŠùÑıÏqÖ®­Këëat‚c«¤>Ü›r-âÆã_Â\"¯ÎÙw»äpw$Î©<Îô/aˆéFç;‘áÆmd[CO¦e~‚:•\'íœ=ÂÙØš¥©œñî!g:š¬¢>RÂØs„¾Ÿ4ò©rìò]ì²½~{]ÈŞ¼‹½É²»•†;ˆºï\r{Ì—Æ!ß=ÔÊ;âE:™xŒjÂŠ¸Ü¸Ùiú#tÊ]	rÎ‰3İ.Oó+˜æâ-Ô¯khunõÙç™×ç±ïsAá½@½}‚X÷ÇîËÑØhñ‘®5[›Ûã |œÍİ’İã{‰¯c:œuÀ]´\'Ó†ùc)Š¹/Ä\'³v!}VúÕì…ÛÀHDï|ûdkÕrv—›x†Âíçsœ<†çq«§ù¸ò‹ú¾ƒùË	zÂÏêèÆXq‰·L?]’E¶K\\ešK+ş¤)4e¡f>¢tšuf]¨™%fS Ùjæ£H§Ùh¶…šùøÑivš]V“Úà‹L99Ï¶Ğ9qP\\¨k7Î»Ègu«C%™G#ç7¡wú£%´ã|³±ä‹²9>½q	­÷-”\rÎ:ş¥¹€–h5@Ân©Õ}ƒ¸ª\'œp™K™ãj‹«¡İ®\\[˜¿Îàhfuè\r¢aó4DËªŒQ±vÚXg£ÊZ³eï»²–¤õË¦¶˜–Å4Ó±˜Öb8ëUÖÂ4×—Â+ØÏÈ¡Åë‘­ÖÖÒÚš÷3imÍkIkkŞ¥µuÇÚZZ[w¬¤µue×QS(²öR=’Öš}&ï£ÅpŠµµeÏŞ_mmÙgêµ³%W‹jkË\nÖè9TgÕ¸’«­Çõ¬—Ô…8­ÆŞ}e÷Š¦P•‡â¬İXTPÆªöPœÅëQ•]M¡ZÅÙª±öÄ¹tEåJ¸ñêo•A5²m­İ‡ÆyçQ­góî³{ëõ<¼bãå×tVX{¶Öê9Œk7ù~p°<ü½øV¨óü]²šµ<ßRuÖò<¢¶ˆ\n|•Ã5óöÎÚqœ¿w^Uez­Î‹ªLtĞÙh Æò‘Èà¸v©·eĞ˜9W8®´z¯$r}Kï•®r¸&ÀñºTô€üıv¿ß>ÀñºC€ãïwpÜıA[ÄûßàE2ãƒ×ÊŒÿ\r¶<ÇG§M€ãüoğÊ£ÎDOƒWu¦G¼Ö©ƒòàJdğzDre2D-UÍ–ÊèµTÙÆ!«É•Ìõ5[6£×K#’³Òèõx#?†h#$WB£×c£:WgFkO¾t*˜#?¦Øx~Æ6^ŞÆìhÈyÌâ\\”Æ›6^]æG<Uà3m&î«¼¸¾ÏŒkdPº-Ü?òÇÔ<Ê÷Ö:kë>h!6+úµE²Xu¥bù¤7ê£¸Šã”Áè£vˆ°|ÜNfâMé„pŸ?C!£Ö§ÍŒÖÜ¸h€_\\)IoäC¬ü=ÕQkÑfî«âŞO¤7b\"V~¤ZÏJ+—ƒ¸´øqk=‹Aùü6‘Å:¶í’Ş¸„j ÏëF9õVT‘:ï1mÔğ½´FÔ¾Eş\0ÿøxşƒÁä[i™øç8P¯—µåáçJ\Z‹ÉÏITÆcs5z8¾m©5	Çô«\0ÇÏcÈ\0—Ÿp8®±.¹ûåg+†€/×Ï5’oË¨E¤Û“È÷°.—|o·	Ê… +ÏcüĞtgšé·›Ÿ¦+zÿáÌiãÌ9î÷Ô»$f%2/IÜ{³[>õŸŸ÷ñ8‹ÏoÜ‹\'‘z+Pé¸vW>#p-RïÉ!×Qà3GX HÒÇW)İNÜÃÕX±vû9Nà‰X²ô¨¸ŞïvËæÓ:~\\Á?Àª´¿“›8GğˆÎrrxdÔ:¯öÜºûğß„[sÑ|eèrf|KØi¥‚K…JO°²}€¡]–ú­\\ÚÏü292¹½×ÎN5Ôö\Zzš—JáˆagváNJ÷DL˜—˜Ò»¦¯aV%hßÄ2®„OòÉ>ªßm†+làå´&xåµ6º”w°ÿH·;q-.O—ÖÙ›İ;sü½@#ùıı\rfÿYü$CÃ³¸V ƒ˜hcbrz‹Dmö„7Ğs:q[‚;üt«wcv¸øwê@£§°p~‹Ø—Sr*î‰­ÔNûÎÔ4oP\\µ–ƒS&¦^)‡à8tÙë–)|Æß\n×Á,ZoFpi>ı:ÅJ\\˜wo´&ráî‰O¿¤ˆö¤÷¦Tü>º”¹ZÅœÏ3õ›¨¥]Â.3ÆïTXÂ.3ÊYK³„^æ¬WqÖEœó÷-,¡‘wİúÏOTĞRIOÑy¢Ôú¹Ñ³ß4õt‚_\ZËhd}gÇv&Ğ;ë(®×S\rÊáRL¯°ï¤f¿GŠÇG¾Aódz*şıv9¤Ïõ*ğ¬áŞãŞZ­,ÅœıÖxÀ³pOD‡©ı¾£9^ù}lq®ôÓ:\'ÈõÁ<ƒü4Û½ŒYõ>Lz&:g¿9.fÚªó÷‰–)àRÇ­P\ZÁ¥ßæ’Fp©çmK\Z§á[LRWÒiÜ»\"RWÒi$›&uox¥±qoêJœ†b>zŸÆ)ãiìœÇ.NöŸ\0uoµæUJÓÇÊáşÕ4{jkê*ï›©«©«¼¦öŸ¦®Æoâ0<CSÀòŠpçC›eè\nº,C_ÀĞ\'à£úYã;;f ıç8®O³.§›+é÷…ß›yœp¯øSVi)İ\\é;Ôeiœ`Çè”ë•¦Š5p\\¥£mMp¶ŠæÇÒwT–6V|]¾øŞí]P®Ú×f\',§Yš:V=A«¢GG\'è5ñMØ3—è–§_£ìÿÜ›Ôß“)Ÿ›Ñ_RtWÃÙÔÔ.Í•À§Íù´A{!bÍ³wkR’ÖUÇ1iüî—ç<*Åå??æ	ã£|Û|<Ú‰Ëu	M¬ó§OPæ;hÃ°•¤(¤›ç=Aû‹±è&Ëê#‘3ôP÷üûæ0Ä@m%ÿ—4<ËHâte…óî×0FĞè;õ‰=qŸâ¥¿ G 8Ë—çMáS¼0öÃ9ÃGhuó¼)|÷É”äüY¶’ÄO»ùƒşŠÇµñ½xTUšÆWàÚ]³Ï¦õğÇÎó;zKYÜ|Eeæ<¥õÖ²”e:îÉ™M{ü¤ÍÉ¬<›“ÚùyÂ¿‚%°>ÜBÔAŸ9|øüwş½¤e,Ëš:‡ßàß¯è8RzáìÅ8kÔÒ¤¥[zÄ\\›ìòG‘¨[-\\Bò|ª-1!&äÀçG·É Aÿ@-Ş*v7\nÏÍq×Iäu+H™Ä¥8e’³N ë®Iàš®MàÚ®Kàº7•+ñQá[İü7\n,¡æ\\­:º4QÇ³©)¶4.Íwö¢‹4“HqÄ¥åŸOáoüÍ?÷Ã)á‡SÒ§¤âÙyèlŒ}vJøì”ôÙ)é³SÂg§„ÏN	Ÿ>;%|vJøì”ğÙ)á³®¬f”¦I]§ô4®ŒûE	»_zQy{jy4íbIıÕ8!ş5ìŒ3'),(106259,1,'€\0\0B\0\0xœíUÛNÂ@=¾šøÄw…mK¡	B‚àèsÃ-J€¢R	Ÿí\'xºK›v`x$ZfæÌ™afwøÅ\r:èa‡–¨a‹¾±Ák$xÂ=Ñà»FO‚	íSz¼kï^ñ‚¢Bj=tq‡[2®ñ‰tÏ²)¬cê©¶gñ]ò^N:¨WøMÖ	>0Ò¶\r|/)]ÖÛ,1x%]õVeÀÏ³\nıÿaÛù¥øè—ğRÚ:w¿ĞÊyü_­~(üCDGñÙ<İ“Ë§úCkÊ‰¯œqXbÍõòì¯r•Ë‰9»§Ï§9ÉSnÖ-½É~_Æ&û>;-ã>/Âdùb=sÖ±à–qÇÇbGÇŒÙYØ±ŞÎ5Şy¥ŸmŞœ@ç6¾£&Úÿv‰ñ\nL“Ï–áÙİl:0•)ÒÛªŠ	­LfÕ²˜g®v…\'t ¢\nÊU“²ú˜ãÜT¢.ßÙIÙ…ÆT(ú©ÄT²	›)×Ï:uç:ğ‘âş'),(119230,-2,'0'),(119230,-1,'0'),(119230,0,'ê\0\0`i\0\0xœ­]Ûã¸e^äûÄ¢.–M/‚\r6oyIòÜpÛîFv;m{z{ÿ:²Šw±ŠTO0˜±-\"‹ÅbEjş+~\'~?‰_ÅQLâ‹ø&âM\\Ä‹x\'ññƒhÄŸÄJ}~QwNb§®ïÕİ“x‚»ÿÿ¿ˆ?*Ô ~ı$îÄÄïã«8‹«a¹¸«[ñ >Ôï‹¸êŞ›ÂÜ›şu¯Ê¼Zóı(ş\\·ì7u__¿©«õ©Ë_Ô•	îà•30è_GUòQ]™\0ò–3ÔË>(-¯ô9G½|-íø«	ÇFÕIÿº‚¤wèÍIÙ’îÅI]û\0{AÆúz-gÄº=(´¶mOïêÎlé4“Hã,¶Í\'¨ÙH:©oZÎUÕææX(²ì@—÷êïVéòF˜–y\'$”§ïÇåÏêódFd]ïgĞÌ‹ø\rj®[—¶ryù\Z¹öÛà–J—e¾AÏß+¶³B”NRmå–ãìöôRº¨UİÚåóîŒªE×s7A]ëĞõÜR¡Ûjn¹ˆ»Uè®š»]Äİ)t_Íİ-âîz¨æîq\n½®æq¯z¬æ^/âzSÍ=.âŞÀØYU³oöI]ß‰¯ß\rËêI}î`–Ò¼wA™Üİ°ôf8Óõ»‡Qİ©7‘eÒØ2#ü^ıÙÓqŸGI`lTïEÆt´çQ-XÆºÈ–ï<JÔU‘+ÏyT_Å•ß<j¨âJÇkŠš \ZYAÌºQŸ+¥·F}áï t´‚ŞnY}z–²¬f&kÕ)ikøì+d•lQ,A[W§Z0¨Gh‰nÙ#£S¿ZÖò<SY^kÚ&ÕŸ$I%£i=ÈZCëšhö¤¹ÊKÖéQe®’uzT™«d•ã:¹Ø¼QyÛNE>[¸§36—ş Êş<á|ì\\VÈR’#Y9?+9GUBßåäPVâ-+çïóİT¼ÇI¡,Ã#:V\nÇMYŠGôŸæ¦,Ç#†OsS–tèÿİØ@˜Óp8IV2QÖàm%ÕãÑ±FÉsõÕ\\TzÄPÍEõ Ï/pí¹ú*É@Êèzî4»)£ë¹å\"nÊ‚òèv7eSyt·ˆ›²±<º_ÄMÙ\\=,âNmğrú½±Ğ7…ß‰«±§pvãp5|M%_jkNVò¥öEáÚJ¾Ô¦(\\\Zµp¸\Z¾4ráp5|iôÂáh¾¬9X.ñ<[XÖ¶‰¿^ ã¼¨ŒñEùÑ)3g”KäØõ\Z¤\r“5üt™P‚ÖÍ#dÊ×¨MÀHaRtM}~Ç–x…Q¼…şÁ•U+ë‘~µ‰Ç\"ã^]Ñ±ª_µÕóØ‹º6_gå±1Æ‘W£Ã\'óÍÛZ_\"–°˜Ä‡Ğ÷<°+”Œš2©”ƒø¶aqŞôŠÉÉÙN®¿%®	®å¿€ÆuŸÒÒhdÊ¨3‹è›æšcb–\'ÈsÀÂ\'J4g¹D*á­Ù³œsLÌ‚é¦şÌºÍÆaç¬ß í:ÏJaSV|b×Â&ãKš­-KÓ¹åÆÍœÃ¤,¸~Èq¤ˆ˜áÕ<ƒ¡Ê§÷ãÒèé®J«Gğ$8Q\\<:eÆç­öÉ\nÆóœ/+—H%à³°<Ã¡´Ö¡cæÿÀ|À[{³„ŞŠbÉa(–h¼†+E¦ŒPomWGY7–•CÇÌv¶ÔÖñUà³tš™GÏ™?ÀB®ˆG§Ìo0‡\\Œ×>š\'£_Yşr™XÊ-˜Å(Ö&fy‡A3¤÷méŒ\'íß´6vPOíSöW¥ñ\n¶œ&ª¼	|Úáı\'>ƒÀgÈXÂ\"çÆ”³Æßß\'1æŠ]ú\'ô÷£“\Z¶zÉüj£•,+%7$óëVr[)Y.Ì¯HZÉ]¥ävd~•ÒJî+%w$ók˜VòP)¹_ ™_á´’×•’‡’×U’ÇJÉë@òf¡p¹wsHœw•°–ñW³§bya›¯a}ô|rùµeeCy1`¾q€Ò\'O|wÂçğuXäÕ5û&pï	î9Â•ƒ`ÀõìÆ2½@vz€Œw\níİRËğj<ó+d¨¶?í~´3\\MµY[ÊË°ùĞÔLÇuMf&+#9FYÍ(+ÛjÆ¶’±«fìXF¿>ş‘íàæ|yò=Á({pY ZÈÕÄNÖ²K(ËåsI/3ÌTmíjsN\\ŸõušßÁ2ÏWìa¼lÁ«éÚê}eo3+æ±ï+\'¥]`¾B¼†»ÈŠålt´‡xG‚½«í÷qØzÜLk­ŞÓ¶¤÷±få¸×ìj|R˜»Øø½N=Ú³§Ù¹ßÅ²rœ4†æñÏğø¸ïoêóÖ×&˜©~VßŒVJ¼uòùèÏÊ³‘g‰«Nfé¹³•)+dÊJ™|Äçe¶2ÛJ™|¬çev2»J™|”çeö2ûJ™||çe2V¦õ©wL?yÍ{\\a9lÜ¦G7®ƒúÈÃÏv%²}zgë¹2)¡=ç‡‹ò.JÛ¸[ùğÃ;è·Ğ\'a™;ğA+°}	»uVNîøNû­Ip’ÀÉ7˜]ss\\ëp\Z9š>ãúÊú\r7˜\\bXDGÖi4ˆ”²qˆ†ÔÓÊa(5N›=ÙîÆi²7>\"‡i¦\'1Ã$¦wJ{Ópgr¦Æê¸ıtjP´<«ë‘Ôµtº¦íL:]Ó²¤Ó5m‡Òéz u-®RGÒéZ÷Õ³Òi»4¤Óæš©ûÆa(‰­Óåšl_ët¹fÆµ×%5ŠZ§Ëv&R¨ÁI£z®u·&­¤\r4DÉê\\ë·W1‡j¥íÎi >¦Pm€¢4Ş9‹j`R¨>@Qºêœ>Ğ;…²\Z¥z¸ÆoÃ 6µ!5Ú;½Æ[eQ} óÚ@é½fZbÔ–éµ>’úìÖ9Œ÷›ô<8:ºm›H´\Z{—¤ÌÁiöTƒÓ<h¢[¥p]„£¬}pzGeïC0c5Ì¬5‘AÃDƒëF,‰l\"å—Ö®GYã:è…†‰ÖAOpsË:è	û´)\\áh¹¶?F˜éönï:ÂÑrÇG·wá¨ö‘/¢ío\"\nÉØßÌ„’±¿Ñõâèè´‹p”ıA´Lô4ıÑ23úx§úƒê‘1˜IõÉ˜xª–ì•Mà©sªB6	’ê™M2[´dßl‚Y\Z‘”–6Áœ1€5Ò9DŸ ©Ú36J§ÆÌÆé“î™ølÎ)VÑÃ*¨Û†Í†¼õHç£4:oZc™ÎxšÈfz&îk‚¸~Íä52êİZEç@aNM£BkmY]¯#±b´IZ`•†É¯šÄéLFÙFvL°t|\'™xS™Ğßé\n™xŸÉÖ|^4Â/ª—dùXVºMmâ-z¦]mïĞv\"ƒŒÉ²Ò™j;ë-®ioÑyk;‹Aéúv‰Æ&ƒí¢úöàèÛ¯p¨&‘N[LŸÌô,-£ìa€Q@{ä/ğ—ç¿ï!¤c¢g2\\ã@iô¸l½VÒ9¿&Ñ‹å,kàhßÒ\ZmZé7^Ç_ğ8ªq,ùöÒ«cÄÇÍs]€¤}™_)™ìßÎ°¾–ôl·Šú… ›Àb°E±%ãJ³ıí×§í½£ïÖ´qå÷Dêı\'óL1]¯)ÜG³»;]ïŸ_ñ\'¸Š§	Ä«È½ƒCz®“Ûo†;Ù·\"w>Cz®³Àİõgx`#9[>½kËÄÜ}†gÏ~§Å5Ğ‡ñ<øÌıÏ‘s{š9²hîwW[ÿtüø¯\"~’R‡®gÆ7Ş\\Jğ¥PÒ+<>¶í~Fı†mCá¾‡L~¿ñ\\—¹{¶ÔÁìåÁ=‹şìE,ŸÃY¦üá-ìujÄ«K	WÃ\'+ùd/Ç<Æòhk¶O÷îï¡{ö\0;}´IGe}¹¼œ£Ùq0ß¿UÈÈ—Aşp§Â‹Ùé•Ú\r‡¡YRÀc<îŸ}0;KÂväêUFSÌşä·ë|i9JšµÄP‚âĞ=¨}J|–ßM4ÀÚÖÚäUy	tùeqgŞÈĞ›x‚j]¾$õiß¦AõE]ËÜ,bæël}ü*ñ—%l™1=i_Â–åÌ_”ĞeÎvg[Å9?…_B#\'îRÍE˜ß±%ôÙÂg³\'3·ƒ?ì2\ZY/pé`æk½[Í–Ã(Kšˆ–Ãå˜ŞaÛU!0J¶ÏBi”eÁw·]ÍC¿Y‰C†\\ïßxşÍ!ş4x¬µºsöéõ7áOÊÆ¥Ãyc/ZòçØÒZé“+W¨õÉœS}í .£SV½·Ñ›åô7Ç¥L{uı)ãòªtêyòªtú^<‚*=÷\'yLZşYÄï³ÈİÉ—ño\rÈİÉ—‘d™\\ÛğNç\"ÖÜ´ŒÖì›®Œ]ä±sFŒş}„QôïS¥¥Ô–O%Ç{Hóì¹}¦¹»´mævæîÒö™Ûš»›¾o†ÂĞ]CÎ*â”%†e*–a]Á°Î0œÁFõiØG—Ø=İ˜…çYËåæ’°ŠcÏ½ÇûæÓÌ£çÜú-¸Ofµ&ŞşÊ¶¢Tn.éø	Å\\a_è”É\0kK¥20ÓfR{£o\\“²«`ùÕ•M%^`/¾MöÙŒÖÇÖìw¥dÖ–N¥^Ácélë\n32¾Ÿgı\Z¹õå—HóIÿ~àÏÔbâkó=òKıİx­%w‡*s/ğ”6]Ö#,ÆuˆXrömII+ëç½1ÇMßáëÌ£r\\áÙì<OŒğgÈtğÊiö”ök	mYç§\r¯Ğçğaèm„Sƒåy¯àÛ1Î]±¬!9cõïÉÛMa,ƒõ•ô¹+ixÊHËéû\nW×·hô£ú“ZbŸãµï½ÖÙ\r®ıñ¼9|÷òJ\\I|¯Ëóæğ<ï«éÉùÙ³š–O§…o{·ï¦ß\ZÛK3¶Ú2¡Ê\'è‘}3Ş#ÌËç-úK]ÒõZ|»?³ªbOÏÏ\\Í“ƒ73_Ş¹Z¦×-şÚ£`±şox2ğMà©kş—u,e™º†_¡Ÿ—è9ròâõÙ,‘–g°²´GÌÖø­G¨Ÿ?ı“À’æ{Q£§Ä„˜˜Oyî³şŸÇ Ïo0v÷Šİçõñµ9n›En3X™AÊ,.Ç)³œmÙfp]×ep}×gpC7$¸ÉH¹Ußğıbá9şjÎÕ«o¿˜XãÍŒ‡[—ç»1E)Dä8ÒŞ\n¯çğşa†ŸÛá”±Ã)k‡SÖñê¼öjŠMmvÊØì”µÙ)k³SÆf§ŒÍN›26;elvÊØì”±Ù)c³¾¯Ï&7ŠËäîÛò6›¤æQ\Zaw¥äşÇ#!ş’)óS'),(119230,1,'\0\0$\0\0xœ•’InÂ@E[$î`±\'0(Hvœ\0Ö“\0&‰\râÚÜ€o7XFİJ„zÑÕU¯~\röCÆ\\9rÀãÂš_2vœHù¢MÈnO‘”¥ü+ES6etÆ”	Q}½ÆŒhÑ”â‰oò‡JVyzç¥¿ÈÉã[>C.Ù2/}{İÃ»#Ï¬³¼¹$jüÏÅ•¦¾(š>fIjLa¯­yŞË0U~ÔÏN}ìµ¹öŸ¼ì/QÎµÆ.dú‘¶îÑ“]œ~YİDŸTXQ±NÀ§ƒ‰jJ±¬ƒéZÕ\"WT$»ç –NèìÚ.vráKÅn1»òßÚ¬ïüká1K|'),(119567,-2,'0'),(119567,-1,'0'),(119567,0,'È\0\0†n\0\0xœÍ]Ko#¹f®ò{ßDÍ~/fÇãÜrÙälÈ’ü€[²bIãõşêü„U|7‹d{ö3–»¿úŠ,Éb‘İş/ûû‰ıÌ~c{6±OìÛ±WvbOì…ØßÙ¬be+ñó“¸s`q}+îØÜı7û»a?\nT\'~û™]±¿°?ÆvdgÅr2W×ì½‹ßOì–İ‹{¯slò·[!óh.>ƒĞúû[±ŒÖp÷åõ‹¸º?¥üI\\™à^9ƒüm/$ïÅ•	Ğ¨o9C¹î°ô÷jŸs”ë—ÚöXIRlT™äogĞô­9	’­8‰kïà3ÈX^®åŒX¶;–¾#ıéMÜYƒ/f\Ziœæ‘¾ù\0%{\0MñMê9‹Ò\\…B–\rØòVü[[ŞB/“:eoòô}_ş(~TÁŞ,Ëı–yb¿CÉeíÂZ.—/Ñ«¿=n©Ö¹´¯óZşV°r\'lZ+†Ğà·{@àH%ë‰V•µ}#Ğ•Ù¯]Î]9e-C—ss®‹¹ù\"îZ ›bîzw#Ğm1w³ˆ»è®˜»]Äİ	t_Ìİ-âîz(æîq=s‹¸Gè;«bö1`ŸÄõ\r{Œş]Wf/Pâçf)É{%¢÷s->ŸÅçZ|ç¢%Zˆ5>‹rÊ»ò§û}%îõ¾vÅ·¯âçµø9Šk_Å·J|$öñó—ïüşEøóµSR#KóEèÆïJ†ß{Q‡qö}å¾1WoŒ¤û}¥>úûMôãòÿ1Ÿ°$÷ÿßGúËJ´ØSßUàcîwãóX¿ÙÌ½†ß¥¿6Â{®geXâ“½ğ£ÏÂ›n—ËÙ¾¯âë“¨·¿€¿ñğnùlõV·7Ÿ!â´89^ÜÂ,+õŞLAcóŒ8·â3fÃy8âÀXAïÉ1†³oUÃHİgÙÂù6’3ç*ËÎ¯qT[ÄÎ§qTWÄÎŸ!j‚Õlû…Í¤ïõ¢-ä˜-ÿuÂF+hí:iOË’×UÍtàQĞÖÃÏ¶@WÎ·ÅÁ¤w5¢ø€šÈš\rĞ3d/¬“g™òújU79OÖ IÎ?5hkAWµ«¼h–æÊkÌy§Eå¹rŞiQy®œwZTŒë`ÖÊû$îmÅïòÌ¢èuâBöŸ0î!æ™ërYrzxRÏ¡g/$äİ”ÊK,¢Nêù¬Á.bı•ÒBy†E4I-)nÊS,¢ı07å9Ñ}˜›ò¤¬Æß”¸9†.ÍÄ™(o°ˆº‰jq‹hˆØ?LsµÅ\\T‹ZDWÌEµ ÍIàÚrg« #G—s‡Ù†<ºœ›/â¦<(®qS>G7‹¸)‹£ÛEÜ”ÏÅÑİ\"îĞß Ç¶Uú*ğvVşäÎn)\\	_UÈú\Z…ã…|¡Q¸º/ô)\nF-)\\	_¹¤p%|aô’ÂÑ|\'ÈïTn§¨³‚8b¶–u\rûGÒSñ·\'ÈØ³ø6A7œAò1v¹C ûÆ¤zE	?-ãj–º‡<Ö9°Še¤0!ŞÁ’kŒé¥=›€ÉßçÚ@ô&³æ¯fD®¢åpœÕ/EÆ­¸\"£X»¿\"g¸\'qm¾#’Æú|a•=L4hkT©•’¬w¥,X.íkÛ‚oLìÉ¸ü	ö\ru¾QKŒ`åÖj§­D:Ô·cßÀ{4ÎzŒÌxŒw¹m¸\n´~„Ã/îÄ=A+Èvv÷R+Èáq°®__Z*d—k’\r´m5iÁ²<mĞj1¼Ïø\0«¥;ğw¯Øåa½Ù@¥ñøóÒ¡¶ÔrëÙó»ZÍúüs¼Ïˆ#ÜEü?©,¶Ï\\İk³î/‘›kø­¯3ä~›ÊR £›i äB\r¸ª3p“šB[rè¡xP§ö\"–røšåêv}Ù\"~|(†	YpGÁ·¼Ì`Iû€/Dûl/j‡6ŞGÃ»¾,­gaë=ŒW8ZOîÀÓ:(™Ï›–µàÙ½‹ë$àäæ›Æ@SN:Ô†ûç;Ø÷\rO[T0ïĞ÷ë åÒ’¾–ÿÀ,å÷ƒ\nFh´V´bï3ºcgÈØÂ,Ã=ÆbÜA¹ş6ÀØ\'³ëáEK…ìïPé{è·¯ä=ä+1›8\ZR’¾=çK/{fx~Ç÷É^)rµ¤%çZŞÁÓÎÄ¸X+\r¡w¦%C-¯0Ô<³W\'4=]=´w;|] +/ïk¼8s³µà¬Ê!§ìjˆá}Æ7è}¾‡¢o0ç¹l!V3] Ë‘WZlå—#Ü¢Ì0bK£5ç»Š±/wfíÈû3¸O‚Œ9,rî ÏÊHs¯f¥Û â^%3d¿‚O|RcL	[¹æt&Vkæ…š«šÓ¹Y­¹.ÔÌhNgkµæ¦Ps½@s:ƒ«5·…š›šÓù]­¹+ÔÜ.ĞœÎşjÍ}¡ænæ¾HóP¨¹w4Ÿ`6sgŸ[3ÿø+ÏV3ş¦Îm½ÑY¯X±<rş9ÎÆµe²®>ŒNpuµéÃÓ)W‹¼²dß“Ãó‘˜UyÌõç0šé	Öç;X“á©Æm`[\n£^ÔÈüktİúìì®†Ö,•²:ô*ïJ&ãÉ*˜#9¬>G˜ûµ´TŠˆ²×b¯Ù›±7Iv»×pQ÷ƒbùâ8ä{€^ygÖ¼èQgéCi.»r¶:İ5º.]	rÎ‰¹n[¦ù”y„8dık\r£ ,­<3û:óú4Öò] tPŞ	úíÄzxBv\'XÊF[ˆd¯ÙšÒ~‡.ÇEÕVÛ=¬Kxå0ï€çhÏjs×R:æ¾‚Xö«:ı¶R%/—¶ÚÂ„=±g9iÍc÷GÓqãµøyÊ	fº/âÛ²R·L:zÔútäšã*Ó™ÛÓ×:yN^¨31ZuÎºPg:V´:›M¡Ît”hu¶:ÛBéøĞêì\ntvIzŒ½J´“ÅĞ<şœBh÷ÉŞÙa¹`ŞOæ7tK¦ÑÈùÌäYşcaT“C[Îw+„ÍñùŒ7Ğ6˜Wü!¹‚‘h=€Ãy¨•ÑûqŸşV8Nà¸‡ëT®d«\r®†\\TMàÚÂòu\n§s§sD¯\rY¦A!ZRËhi§•ÁP6ªŒ5[²Ş•±¤Ş¡ŒajƒiILc0‰i\r†²^e,¬sy1Œ¶1æW)Ôà h}ÚÖiknlMû7¶¦uqckÚ¹±uGÚš[w¤¸±uevJc(mí\\?âÆš}¢ì£ÁP\ZkcË¬_mlÙ\'úµµ%Õ‹jcË\nvá)Tg´Q-WëI/©Qº\ZSûÊœ¡*EY»1¨ )Tí (‹7Æ£*³\ZCµŠ²Ucì‰¹r\n¥-Jµpãôß*\Z\rj$-Ú\Z»	Œõ:Ê£ZÇæÔ²{ëÌ<´ÆÆ);­ÓZ} íÙ\Z«§0vÜ¤çÁÁğĞu=+Ğ£Pçø;\'uvÆòôHÕËÓˆÚ *ğU\n×x8ÊÛ;cwÄQşŞ93V•˜µ:\'2¨ÑAgZ KG\"£‡£Æ¥Ş´A£r*®òpTkõNK¤æ–ŞiÜ¤p‡£õêö`¤ëÛy8º¾½‡£õ®ïèá¨úŞXDûßàD<áƒ3ò„ÿ\r¦=GG§‡£üopÚ£NDOƒÓubFœÑ©ƒö ZdpfDRm2#UM¶ÊèŒT:cF!«\0IµÌÌ5Ù6£3K#’²ÒèÌx#½†h$ÕB£3c£vªÏŒÆtëTÓ(zM±rüŒ^1¬œ²ÉÕõÄÙ(^7­œ¾L¯x*ÏgÚDÜW9q}ŸX×p¯u[¨½r×Ô4ÊõÖ:iëŞ!V	+º½…“Xy}¥\"ù¸³êÓqÅÉ½ÕF)ì`é2ØOÄ›ÜY	áI\":CÁƒÑ§M¬Öìºh€ß¨VâÎÊG³ÒuªƒÑ¢MÔ«öâÚO¸³bÒ¬ôJµµVªakÑëÖzƒÒåm‹uäØÅu‰î4¯]U¤´·¬\n´ÓÓó\0=KsoõĞA/ GäOğç?)Lz„à†‰É0ÇÚè~Y:WÒL:\'Q)MyÖèàè±¥VÖÔ8z¥_y8:Á=\\:aqT;b_²õ¥³ƒÇ—šç\ZIez~E¤=sHÏ°¶”ôl·òÚ… +ÇcÜ³Îú>fšõï6?­ïÈó…÷ÓÆÌ9è”§ j§1Ì‡—H ÷^‡³şóë.ş\0Wñ	öÂbïıI!-×ÁœZÃ§\0Ö,öFÒr>¥p„=\0Éiùğ®–Û±¸û;Òö¼Æ<[v€÷ó{ó”~ZÖòãıvİ³Úšsè\'…GF©çÍÔÈî«ïÿÌì‹ä+C—3ã{ÀÎ5X)Ôô;×h}ŠR¾wKú™{&…C&{ºÚÚ©†Ş^Ãl óR1œfØ©DxRÒ>óâ—%…ÓLñSÑk8aU1}.\"+áã…|<Ãç÷û4FóH/×{‚·Îh#[yç‹ä¸öâr¹¸½:]±Sß¿èˆË ¿{¾áI/ŸUHah;\nt­TL®ßQ«3ß9YŸf±šğ\\ï:ÁâÖÔ>c¦Ÿ³Âü–fÏKRZì3Y±“ôêi2ŞĞqÕRJ³öaí)Å!Û^LşSDøŞ·²h½ZÁÅ5ĞòË4VìJ½]£U‘U\'Z>§í©ßŒReø]t)sµˆ9]f=S¬‚‘6‡Í3†oMÈaóŒ|6ÒäĞyÎzg]Ä9£BœxªÖ}>¢‚‘ŠÃzJ¯ç(--Ÿ}TçIcO¸­‘G#ë	Û©@œÓr¸_¯{P\nczƒóvg¸Rç=b<.J³à;2Ïj¦¢ß`—Bº\\oß¹z`ö0ö)ßjesöò€WfŸyö¥İ¹£9ZóÇØÂRÉ§qÎPêƒzÊøevú9Yå9KıÔsÊ~s\\È´×\"#SAI‡£PAI‡ïk‰#(éùØÇ„òÌOIìN\\Æ¾\r\"v\'.ÃI™XİğNcâŞØPFÇ|úç„_Ä±sF\\CØ8Ù}ÆÓ¾·šÖR*jöÏ¯ÆÙcg\\cwißŒXİ¥ı3vş4v7|…¡š†˜Wø§8sm’¡+`è’}Ca8‚Ê§‰ïÍšAŸ/Çu}œ5/7×$ßş ò8şYñ—¤¦œÜ\\Ó7èË6Ò8Ã‰Ñ)²Ö+•\nuàºJF	¸\nÚ*›`¶JçÇâ5*“\r5à”/¾Y{çµ«´ÇZ„¥t–J‡ZÏ0ªÈÕÑfM|×ÎÌ%zËå—hv×ö]é)Å”.Í÷èÏi´wı¬Jì%sËğirZÖ\"4Æ^ˆXòlİI­ëÏ¢ãš4|»ˆ-s\ZãrŸóøËq„Õ¾O>\\í„íšCkÖùÓŒghóŒa8Jê(¤›æ=Ãø‹±è*Éê\"‘Ó÷Pû7ÜzSÍ ÇJú9-®xòHÍiÛ\nóîkX#Hô½ø„˜ÇÇxõß\0+Ìò¥ycøï#¬ı0gø£nš7†Oó¾¨–œ?«V\"¡¹ñi6÷/_è¿Ó±V¾®ªJe\\\rÔ˜ {öEîÚy^£±”•Áæ+*•óäÆ[Ë$ËôØ\'gVEìá“6gµ[ğªfN=~Ì¯küXûÃ¢ü9øLá+Ãç»Óo-cÉë”%|†:~\\£åˆéó³/:ÆY¢-Î uÉ‘1k5‚İCùt$jwsHšïIô£b||>t	ÒäùzñV°ÛU¸m[G‘ë–G<Š‹qò(gAÖ\\Á5\\Áµ\\ÁunRZnÙgñ\rßÛæ¾1 ‡šsµâÛŠ:^Uˆ±Åqq¾‹]Ä™\\DŒ#l-÷zGàïfø¹N?œ¢~8Eı¯ÎK ¯†ØĞg§ˆÏNQŸ¢>;E|vŠøìñÙ)â³SÄg§ˆÏNŸ\">kÛú¨VI¾Lì¾–×ëÊp^äpú¥g•s¦–FëS,±¿ÇØÿ\0öcˆæ'),(119567,1,'\0\0ä\0\0xœí”MNÃ@…?¶H½CÄBB­TÒ\'€uÔ?AÕ6ª›#ğ’i¢„¨*XV^ÌØ~~~\ZıÉCFìX³ÂcËœwrlÈ¸ç‚€+®uzÊdLŸ)›ñ\\eŸxäK¡by#zœ‹qÃ+Å%o¢ùE/ëñşŸ\rñ-~ÓuÊã*–³Ô¹’%Ò{{Ï]Y³~(Z¨ãšôÇñ7ÖÚÿ½÷ÉNö3÷ğÿ4?y¦ÉŞ*›íç5maÊû¼3S%÷q¦Ë›ô,¤c©)kÇ¤‘ªf×ÂNªíàj³xÍ´ÄUw“­QAƒ\né90wSè@õ[L‘6b`ñNE¶r—ª £=â¦…1ïàõj¾sëÂWÊ½«');
/*!40000 ALTER TABLE `player_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_shugo_sweep`
--

DROP TABLE IF EXISTS `player_shugo_sweep`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40000 ALTER TABLE `player_shugo_sweep` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_skill_skins`
--

DROP TABLE IF EXISTS `player_skill_skins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_skills` VALUES (105325,37,1),(105325,39,1),(105325,40,1),(105325,43,1),(105325,44,1),(105325,46,1),(105325,50,1),(105325,51,1),(105325,54,1),(105325,138,1),(105325,139,1),(105325,140,1),(105325,243,1),(105325,245,1),(105325,246,1),(105325,302,1),(105325,371,1),(105325,517,1),(105325,2864,1),(105325,2865,1),(105325,2866,1),(105325,2877,1),(105325,2878,1),(105325,2890,1),(105325,2891,1),(105325,2903,1),(105325,2981,1),(105325,3010,1),(105325,3055,1),(105325,3094,1),(105325,3131,1),(105325,3162,1),(105325,30002,1),(105325,30003,1),(105325,40009,1),(105507,37,1),(105507,39,1),(105507,40,1),(105507,43,1),(105507,44,1),(105507,46,1),(105507,50,1),(105507,51,1),(105507,54,1),(105507,138,1),(105507,139,1),(105507,140,1),(105507,243,1),(105507,245,1),(105507,246,1),(105507,302,1),(105507,371,1),(105507,517,1),(105507,2864,1),(105507,2865,1),(105507,2877,1),(105507,2878,1),(105507,2890,1),(105507,2891,1),(105507,2903,1),(105507,2981,1),(105507,3010,1),(105507,3055,1),(105507,3094,1),(105507,3131,1),(105507,3162,1),(105507,30002,1),(105507,30003,1),(105507,40009,1),(106016,37,1),(106016,39,1),(106016,40,1),(106016,43,1),(106016,44,1),(106016,46,1),(106016,50,1),(106016,51,1),(106016,54,1),(106016,138,1),(106016,139,1),(106016,140,1),(106016,243,1),(106016,245,1),(106016,246,1),(106016,302,1),(106016,371,1),(106016,517,1),(106016,2864,1),(106016,2865,1),(106016,2866,1),(106016,2877,1),(106016,2878,1),(106016,2890,1),(106016,2891,1),(106016,2903,1),(106016,2981,1),(106016,3010,1),(106016,3055,1),(106016,3094,1),(106016,3131,1),(106016,3162,1),(106016,30002,1),(106016,30003,1),(106016,40009,1),(106259,37,1),(106259,39,1),(106259,40,1),(106259,43,1),(106259,44,1),(106259,46,1),(106259,50,1),(106259,51,1),(106259,54,1),(106259,138,1),(106259,139,1),(106259,140,1),(106259,243,1),(106259,245,1),(106259,246,1),(106259,302,1),(106259,371,1),(106259,517,1),(106259,2864,1),(106259,2865,1),(106259,2866,1),(106259,2877,1),(106259,2878,1),(106259,2890,1),(106259,2891,1),(106259,2903,1),(106259,2981,1),(106259,3010,1),(106259,3055,1),(106259,3094,1),(106259,3131,1),(106259,3162,1),(106259,30002,1),(106259,30003,1),(106259,40009,1),(119230,40,1),(119230,103,1),(119230,114,1),(119230,243,1),(119230,245,1),(119230,302,1),(119230,473,1),(119230,4408,1),(119230,5429,1),(119230,30001,1),(119567,37,1),(119567,39,1),(119567,40,1),(119567,43,1),(119567,54,1),(119567,138,1),(119567,139,1),(119567,140,1),(119567,243,1),(119567,245,1),(119567,302,1),(119567,517,1),(119567,2864,1),(119567,2865,1),(119567,2877,1),(119567,2878,1),(119567,2890,1),(119567,2903,1),(119567,30001,1);
/*!40000 ALTER TABLE `player_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_titles`
--

DROP TABLE IF EXISTS `player_titles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `player_titles` VALUES (105325,379,0),(106016,379,0),(106259,379,0);
/*!40000 ALTER TABLE `player_titles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_transform_collections`
--

DROP TABLE IF EXISTS `player_transform_collections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `players` VALUES (105325,'Merygen',2,'vitok',339726,0,1367.66,1490.57,569.038,109,110010000,0,'FEMALE','ELYOS','TEMPLAR','2026-08-18 14:54:05',NULL,'2026-10-21 21:37:38',2,0,0,0,379,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NORMAL',256,0,0,0,0,0,0,0,NULL,0,0),(105507,'Testumka',2,'vitok',139729,0,1358.38,1507.65,569.061,51,110010000,0,'FEMALE','ELYOS','TEMPLAR','2026-10-21 22:17:08',NULL,'2026-10-21 22:55:30',1,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0),(106016,'Testeron',2,'vitok',333135,0,2483.71,377.142,411.375,28,210040000,0,'FEMALE','ELYOS','TEMPLAR','2026-10-19 00:05:24',NULL,'2026-10-19 22:15:59',2,0,0,0,-1,-1,0,0,0,0,375000000,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0),(106259,'Tatemka',2,'vitok',264880,0,1367.32,1492.23,569.038,118,110010000,0,'FEMALE','ELYOS','TEMPLAR','2026-10-24 20:57:50',NULL,'2026-10-24 21:32:38',1,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0),(119230,'Lalala',2,'vitok',0,0,860.848,1211.75,118.651,13,210010000,0,'FEMALE','ELYOS','ARTIST','2026-11-01 08:52:31',NULL,'2026-11-01 10:01:39',0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0),(119567,'Tamtaram',2,'vitok',29499,0,290.097,2075.25,169.75,14,210010000,0,'FEMALE','ELYOS','WARRIOR','2026-10-28 23:44:40',NULL,'2026-11-01 01:14:33',0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,NULL,0,1,0,0,0,0,0,'NONE',0,0,1,NULL,'NEW',256,0,0,0,0,0,0,0,NULL,0,0);
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_cooldowns`
--

DROP TABLE IF EXISTS `portal_cooldowns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `portal_cooldowns` VALUES (105325,310020000,1792648800000,1),(105507,300200000,1793170800000,2),(105507,310020000,1792648800000,1),(106016,300200000,1792562400000,2),(106016,310020000,1792476000000,1),(106259,300200000,1793170800000,2),(106259,310020000,1792908000000,1);
/*!40000 ALTER TABLE `portal_cooldowns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `real_item_rnd_bonus`
--

DROP TABLE IF EXISTS `real_item_rnd_bonus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `server_variables` VALUES ('auctionProlonged','0'),('auctionTime','1794737100'),('houseMaintainTime','1794175200'),('time','163458');
/*!40000 ALTER TABLE `server_variables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `siege_locations`
--

DROP TABLE IF EXISTS `siege_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `siege_locations` VALUES (1011,'BALAUR',0,2),(1014,'BALAUR',0,0),(1016,'BALAUR',0,0),(1017,'BALAUR',0,0),(1018,'BALAUR',0,0),(1019,'BALAUR',0,0),(1511,'BALAUR',0,0),(1512,'BALAUR',0,0),(1513,'BALAUR',0,0),(1514,'BALAUR',0,0),(1515,'BALAUR',0,0),(1516,'BALAUR',0,0),(1517,'BALAUR',0,0),(1518,'BALAUR',0,0),(1519,'BALAUR',0,0),(1521,'BALAUR',0,1),(1921,'BALAUR',0,2),(1931,'BALAUR',0,0),(1932,'BALAUR',0,0),(1933,'BALAUR',0,0),(1934,'BALAUR',0,0),(5021,'BALAUR',0,1),(5022,'BALAUR',0,1),(5023,'BALAUR',0,1),(5024,'BALAUR',0,1),(5025,'BALAUR',0,1),(5026,'BALAUR',0,1),(5027,'BALAUR',0,1),(5028,'BALAUR',0,1),(5029,'BALAUR',0,1),(5030,'BALAUR',0,1),(5031,'BALAUR',0,1);
/*!40000 ALTER TABLE `siege_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `siege_spawns`
--

DROP TABLE IF EXISTS `siege_spawns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `towns` VALUES (1001,1,0,'ELYOS','1970-01-01 07:00:01'),(1002,1,0,'ELYOS','1970-01-01 07:00:01'),(1003,1,0,'ELYOS','1970-01-01 07:00:01'),(1004,1,0,'ELYOS','1970-01-01 07:00:01'),(1005,1,0,'ELYOS','1970-01-01 07:00:01'),(1006,1,0,'ELYOS','1970-01-01 07:00:01'),(1007,1,0,'ELYOS','1970-01-01 07:00:01'),(1008,1,0,'ELYOS','1970-01-01 07:00:01'),(1009,1,0,'ELYOS','1970-01-01 07:00:01'),(1010,1,0,'ELYOS','1970-01-01 07:00:01'),(1011,1,0,'ELYOS','1970-01-01 07:00:01'),(1012,1,0,'ELYOS','1970-01-01 07:00:01'),(1013,1,0,'ELYOS','1970-01-01 07:00:01'),(1014,1,0,'ELYOS','1970-01-01 07:00:01'),(1015,1,0,'ELYOS','1970-01-01 07:00:01'),(1016,1,0,'ELYOS','1970-01-01 07:00:01'),(1017,1,0,'ELYOS','1970-01-01 07:00:01'),(1018,1,0,'ELYOS','1970-01-01 07:00:01'),(1019,1,0,'ELYOS','1970-01-01 07:00:01'),(1020,1,0,'ELYOS','1970-01-01 07:00:01'),(1021,1,0,'ELYOS','1970-01-01 07:00:01'),(1022,1,0,'ELYOS','1970-01-01 07:00:01'),(1023,1,0,'ELYOS','1970-01-01 07:00:01'),(1024,1,0,'ELYOS','1970-01-01 07:00:01'),(1025,1,0,'ELYOS','1970-01-01 07:00:01'),(2001,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2002,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2003,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2004,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2005,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2006,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2007,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2008,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2009,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2010,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2011,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2012,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2013,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2014,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2015,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2016,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2017,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2018,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2019,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2020,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2021,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2022,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2023,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2024,1,0,'ASMODIANS','1970-01-01 07:00:01'),(2025,1,0,'ASMODIANS','1970-01-01 07:00:01');
/*!40000 ALTER TABLE `towns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transformations`
--

DROP TABLE IF EXISTS `transformations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `al_server_ls` /*!40100 DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci */;

USE `al_server_ls`;

--
-- Table structure for table `account_data`
--

DROP TABLE IF EXISTS `account_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `account_data` VALUES (2,'vitok','msIJIrBUMWviOEKlvKfWnyn2nXc=',1,3,0,0,1,'192.168.31.191','10-FF-E0-8A-17-3E',NULL,NULL,NULL,NULL,NULL,NULL,0,0,'2026-11-01 16:17:40'),(3,'vitok33','msIJIrBUMWviOEKlvKfWnyn2nXc=',1,0,0,0,1,'192.168.31.191','10-FF-E0-8A-17-3E',NULL,NULL,NULL,NULL,NULL,NULL,0,0,'2026-11-08 20:32:32');
/*!40000 ALTER TABLE `account_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_playtime`
--

DROP TABLE IF EXISTS `account_playtime`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `account_playtime` VALUES (2,71255235,'2026-11-01 16:17:40'),(3,1972100,'2026-11-08 20:32:32');
/*!40000 ALTER TABLE `account_playtime` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `account_time`
--

DROP TABLE IF EXISTS `account_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `account_time` VALUES (2,'2026-11-08 23:34:43',NULL,136181,0,6381612,NULL),(3,'2026-11-08 22:32:32',NULL,259155,0,0,NULL);
/*!40000 ALTER TABLE `account_time` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banned_ip`
--

DROP TABLE IF EXISTS `banned_ip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
INSERT INTO `gameservers` VALUES (1,'*','123456');
/*!40000 ALTER TABLE `gameservers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_transfers`
--

DROP TABLE IF EXISTS `player_transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = utf8mb4 */;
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

-- Dump completed on 2026-11-08 22:31:08
