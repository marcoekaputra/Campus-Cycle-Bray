-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_campus_cycle
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (40,'Buku & Diktat Kuliah','buku-diktat-kuliah','Buku teks referensi, modul praktikum, dan catatan kuliah Untirta','book-open',1,'2026-11-22 11:40:49','2026-11-22 11:40:49'),(41,'Elektronik & Gadget','elektronik-gadget','Laptop, monitor, mouse, keyboard, dan perangkat penunjang belajar','device-laptop',1,'2026-11-22 11:40:49','2026-11-22 11:40:49'),(42,'Perlengkapan Kos','perlengkapan-kos','Lemari 4 box, dispenser, rice cooker, meja lipat, dan perabotan kosan','home',1,'2026-11-22 11:40:49','2026-11-22 11:40:49'),(43,'Alat Praktikum & Lab','alat-praktikum-lab','Helm safety proyek, jas lab, kacamata safety, kalkulator saintifik','beaker',1,'2026-11-22 11:40:49','2026-11-22 11:40:49'),(44,'Transportasi Kampus','transportasi-kampus','Sepeda lipat, helm gowes, dan aksesoris mobilitas antar gedung kampus','truck',1,'2026-11-22 11:40:49','2026-11-22 11:40:49'),(45,'Fashion & Merchandise Untirta','fashion-merchandise-untirta','Hoodie maroon, kemeja sidang, jas almamater, dan totebag kampus','sparkles',1,'2026-11-22 11:40:49','2026-11-22 11:40:49');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_messages`
--

DROP TABLE IF EXISTS `chat_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `conversation_id` bigint unsigned NOT NULL,
  `sender_id` bigint unsigned NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `chat_messages_sender_id_foreign` (`sender_id`),
  KEY `chat_messages_conversation_id_created_at_index` (`conversation_id`,`created_at`),
  KEY `chat_messages_is_read_index` (`is_read`),
  CONSTRAINT `chat_messages_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chat_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_messages`
--

LOCK TABLES `chat_messages` WRITE;
/*!40000 ALTER TABLE `chat_messages` DISABLE KEYS */;
INSERT INTO `chat_messages` VALUES (1,1,91,'Halo kak Aditya, barang ini masih ready? Kondisinya masih mulus kan?',1,NULL,'2026-11-22 13:28:15','2026-11-22 13:28:15'),(2,1,84,'Halo Marco! Masih ready banget. Kondisi 95% mulus, ga ada coretan. Bisa COD di Gedung FT Cilegon.',1,NULL,'2026-11-22 13:28:15','2026-11-22 13:28:15'),(3,1,91,'Bisa nego dikit gak kak jadi Rp 75.000? Langsung saya checkout sekarang.',0,NULL,'2026-11-22 13:28:15','2026-11-22 13:28:15'),(4,1,91,'Pesan uji coba livewire chat',0,NULL,'2026-11-22 13:30:21','2026-11-22 13:30:21'),(5,2,91,'bisa nego ga bang',0,NULL,'2026-11-23 00:14:24','2026-11-23 00:14:24');
/*!40000 ALTER TABLE `chat_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conversations`
--

DROP TABLE IF EXISTS `conversations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `buyer_id` bigint unsigned NOT NULL,
  `seller_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conversations_seller_id_foreign` (`seller_id`),
  KEY `conversations_product_id_foreign` (`product_id`),
  KEY `conversations_order_id_foreign` (`order_id`),
  KEY `conversations_buyer_id_seller_id_index` (`buyer_id`,`seller_id`),
  KEY `conversations_last_message_at_index` (`last_message_at`),
  CONSTRAINT `conversations_buyer_id_foreign` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conversations_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  CONSTRAINT `conversations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  CONSTRAINT `conversations_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conversations`
--

LOCK TABLES `conversations` WRITE;
/*!40000 ALTER TABLE `conversations` DISABLE KEYS */;
INSERT INTO `conversations` VALUES (1,91,84,40,NULL,'2026-11-22 13:30:21','active','2026-11-22 13:28:15','2026-11-22 13:30:21'),(2,91,86,50,NULL,'2026-11-23 00:14:24','active','2026-11-23 00:14:15','2026-11-23 00:14:24');
/*!40000 ALTER TABLE `conversations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disputes`
--

DROP TABLE IF EXISTS `disputes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disputes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `complainant_id` bigint unsigned NOT NULL,
  `respondent_id` bigint unsigned NOT NULL,
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `proof_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('open','under_review','resolved_refund_buyer','resolved_release_seller','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open' COMMENT 'open: Baru diajukan, under_review: Sedang mediasi, resolved_refund_buyer: Uang kembali ke pembeli, resolved_release_seller: Dana diteruskan ke penjual, rejected: Ditolak',
  `resolution_notes` text COLLATE utf8mb4_unicode_ci,
  `resolved_by` bigint unsigned DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `disputes_order_id_foreign` (`order_id`),
  KEY `disputes_complainant_id_foreign` (`complainant_id`),
  KEY `disputes_respondent_id_foreign` (`respondent_id`),
  KEY `disputes_resolved_by_foreign` (`resolved_by`),
  KEY `disputes_status_order_id_index` (`status`,`order_id`),
  CONSTRAINT `disputes_complainant_id_foreign` FOREIGN KEY (`complainant_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `disputes_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `disputes_resolved_by_foreign` FOREIGN KEY (`resolved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `disputes_respondent_id_foreign` FOREIGN KEY (`respondent_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disputes`
--

LOCK TABLES `disputes` WRITE;
/*!40000 ALTER TABLE `disputes` DISABLE KEYS */;
/*!40000 ALTER TABLE `disputes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2025_01_02_000001_add_nim_to_users_table',1),(5,'2025_01_03_000001_create_categories_table',1),(6,'2025_01_03_000002_create_products_table',1),(7,'2025_01_03_000003_create_price_offers_table',1),(8,'2025_01_03_000004_create_wallets_table',1),(9,'2025_01_03_000005_create_orders_table',1),(10,'2025_01_03_000006_create_wallet_mutations_table',1),(11,'2025_01_03_000007_create_triggers_for_wallets_and_orders',1),(12,'2025_01_03_000008_create_seller_statistics_view',1),(13,'2025_01_03_000009_add_campus_zone_to_products_table',1),(14,'2025_01_04_000001_add_logistics_and_shipping_fields',1),(15,'2025_01_04_000002_update_payment_method_on_orders_table',1),(16,'2025_01_05_000001_create_reviews_table',1),(17,'2025_01_05_000002_update_seller_statistics_view_with_reviews',1),(18,'2025_01_06_000001_create_admin_roles_disputes_and_withdrawals_tables',1),(19,'2025_01_07_000001_create_chats_and_messages_tables',2),(20,'2025_01_08_000001_add_application_fee_va_and_returns_to_orders',3);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Nomor unik transaksi pesanan',
  `buyer_id` bigint unsigned NOT NULL,
  `seller_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `price_offer_id` bigint unsigned DEFAULT NULL,
  `total_amount` decimal(12,2) NOT NULL COMMENT 'Total nilai transaksi yang disepakati',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'wallet',
  `va_bank` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'bca, bri, mandiri',
  `va_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `va_expired_at` timestamp NULL DEFAULT NULL,
  `payment_status` enum('unpaid','paid','refunded') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `delivery_method` enum('pickup','delivery') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pickup' COMMENT 'pickup: Ambil Sendiri / COD, delivery: Campus Delivery (Antar-Kampus)',
  `destination_zone` enum('Cilegon','Sindangsari','Pakupatan','Ciwaru') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `destination_address` text COLLATE utf8mb4_unicode_ci,
  `shipping_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `buyer_app_fee` decimal(14,2) NOT NULL DEFAULT '0.00',
  `seller_app_fee` decimal(14,2) NOT NULL DEFAULT '0.00',
  `net_seller_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `tracking_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Nomor Resi Kurir atau Plat Nomor Mobil Pick-up',
  `meetup_location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Lokasi janji temu serah terima di kampus',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `return_status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none' COMMENT 'none, requested, approved_by_seller, rejected_by_seller, approved_by_admin, completed, cancelled',
  `return_method` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'cod, delivery',
  `return_courier` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_tracking_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_shipping_fee` decimal(14,2) NOT NULL DEFAULT '0.00',
  `return_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_description` text COLLATE utf8mb4_unicode_ci,
  `return_proof_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_refund_amount` decimal(14,2) DEFAULT NULL,
  `return_requested_at` timestamp NULL DEFAULT NULL,
  `return_seller_confirmed_at` timestamp NULL DEFAULT NULL,
  `return_admin_approved_at` timestamp NULL DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_number_unique` (`order_number`),
  KEY `orders_price_offer_id_foreign` (`price_offer_id`),
  KEY `orders_buyer_id_status_index` (`buyer_id`,`status`),
  KEY `orders_seller_id_status_index` (`seller_id`,`status`),
  KEY `orders_product_id_status_index` (`product_id`,`status`),
  CONSTRAINT `orders_buyer_id_foreign` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `orders_price_offer_id_foreign` FOREIGN KEY (`price_offer_id`) REFERENCES `price_offers` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `orders_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (12,'ORD-20261122-LPLYB',91,85,46,NULL,96425.00,'completed','wallet',NULL,NULL,NULL,'paid','pickup',NULL,NULL,0.00,1425.00,1425.00,93575.00,'COD-C0PU2GZL','Titik Temu COD: Kosan Sekitar Gerbang B Untirta Sindangsari','Ekspedisi: COD Kampus (Ketemuan Langsung) - Janji Temu di Area Kampus Penjual | Resi: COD-C0PU2GZL','none',NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-22 14:33:46','2026-11-22 14:34:10',NULL,'2026-11-22 14:33:46','2026-11-22 14:34:10'),(13,'ORD-20261123-PYKZG',91,86,50,NULL,1471750.00,'completed','va_bca','bca','8077756447334','2026-11-24 00:15:01','paid','pickup',NULL,NULL,0.00,21750.00,21750.00,1428250.00,'COD-QHFRXC4S','Titik Temu COD: Parkiran Rektorat Untirta Sindangsari','Ekspedisi: COD Kampus (Ketemuan Langsung) - Janji Temu di Area Kampus Penjual | Resi: COD-QHFRXC4S','none',NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-23 00:15:56',NULL,'2026-11-23 00:15:01','2026-11-23 00:15:56'),(14,'ORD-20261123-LNFPT',91,84,42,NULL,74975.00,'completed','wallet',NULL,NULL,NULL,'paid','delivery','Cilegon','Kosan / Gedung Kuliah Kampus Untirta Cilegon',9000.00,975.00,975.00,73025.00,'SCP-CC202611239380','Ekspedisi: SiCepat Ekspres - HALU (Hemat) ke Kampus Cilegon (Kosan / Gedung Kuliah Kampus Untirta Cilegon)','Ekspedisi: SiCepat Ekspres - HALU (Hemat) | Resi: SCP-CC202611239380','none',NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-23 00:32:41','2026-11-23 00:32:51',NULL,'2026-11-23 00:32:41','2026-11-23 00:32:51');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_auto_disburse_completed_order` AFTER UPDATE ON `orders` FOR EACH ROW BEGIN
                DECLARE v_wallet_id BIGINT UNSIGNED;
                DECLARE v_current_balance DECIMAL(14, 2) DEFAULT 0.00;
                DECLARE v_disburse_amount DECIMAL(14, 2) DEFAULT 0.00;

                -- Eksekusi hanya ketika status pesanan berubah menjadi 'completed'
                IF NEW.status = 'completed' AND (OLD.status != 'completed' OR OLD.status IS NULL) THEN
                    -- Cari data wallet milik penjual (seller)
                    SELECT id, balance INTO v_wallet_id, v_current_balance
                    FROM wallets
                    WHERE user_id = NEW.seller_id
                    LIMIT 1;

                    -- Tentukan nominal pencairan (net_seller_amount atau fallback ke total_amount)
                    IF NEW.net_seller_amount > 0 THEN
                        SET v_disburse_amount = NEW.net_seller_amount;
                    ELSE
                        SET v_disburse_amount = NEW.total_amount;
                    END IF;

                    -- Jika wallet penjual tersedia di sistem
                    IF v_wallet_id IS NOT NULL THEN
                        -- 1. Tambahkan saldo pada wallet penjual
                        UPDATE wallets
                        SET balance = balance + v_disburse_amount,
                            updated_at = NOW()
                        WHERE id = v_wallet_id;

                        -- 2. Catat riwayat mutasi kredit (dana masuk) ke wallet_mutations
                        INSERT INTO wallet_mutations (
                            wallet_id,
                            order_id,
                            type,
                            amount,
                            balance_before,
                            balance_after,
                            description,
                            reference_type,
                            reference_id,
                            created_at,
                            updated_at
                        ) VALUES (
                            v_wallet_id,
                            NEW.id,
                            'credit',
                            v_disburse_amount,
                            v_current_balance,
                            v_current_balance + v_disburse_amount,
                            CONCAT('Pencairan dana pesanan #', NEW.order_number, ' (Potong Biaya Layanan 1.5%)'),
                            'order_disbursement',
                            NEW.id,
                            NOW(),
                            NOW()
                        );

                        -- 3. Perbarui status produk terkait menjadi terjual ('sold')
                        UPDATE products
                        SET status = 'sold',
                            updated_at = NOW()
                        WHERE id = NEW.product_id;
                    END IF;
                END IF;
            END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `price_offers`
--

DROP TABLE IF EXISTS `price_offers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_offers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `buyer_id` bigint unsigned NOT NULL,
  `offered_price` decimal(12,2) NOT NULL COMMENT 'Nominal harga yang ditawar pembeli',
  `message` text COLLATE utf8mb4_unicode_ci COMMENT 'Pesan penawaran dari calon pembeli',
  `status` enum('pending','accepted','rejected','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `seller_note` text COLLATE utf8mb4_unicode_ci COMMENT 'Respon atau catatan dari penjual',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `price_offers_product_id_status_index` (`product_id`,`status`),
  KEY `price_offers_buyer_id_status_index` (`buyer_id`,`status`),
  CONSTRAINT `price_offers_buyer_id_foreign` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `price_offers_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `price_offers`
--

LOCK TABLES `price_offers` WRITE;
/*!40000 ALTER TABLE `price_offers` DISABLE KEYS */;
/*!40000 ALTER TABLE `price_offers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `seller_id` bigint unsigned NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `is_negotiable` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Apakah harga bisa dinegosiasi/ditawar',
  `condition` enum('new','like_new','good','fair') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'good',
  `condition_grade` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Grade kondisi: e.g. Grade A (Mulus), Grade B (Normal)',
  `size_tier` enum('small','medium','bulky') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'small' COMMENT 'Kategori Ukuran: small (Kecil/Reguler), medium (Sedang/Kargo), bulky (Besar/Bulky)',
  `status` enum('available','reserved','sold','archived') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `is_flagged` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Apakah produk ditandai melanggar atau perlu moderasi',
  `takedown_reason` text COLLATE utf8mb4_unicode_ci COMMENT 'Alasan takedown/pembekuan produk oleh admin',
  `campus_zone` enum('Cilegon','Sindangsari','Pakupatan','Ciwaru') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Sindangsari' COMMENT 'Zona Kampus Untirta untuk lokasi serah terima / COD',
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pickup_location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Lokasi COD / Serah terima barang di lingkungan kampus',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_slug_unique` (`slug`),
  KEY `products_seller_id_status_index` (`seller_id`,`status`),
  KEY `products_category_id_status_index` (`category_id`,`status`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `products_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (39,85,42,'Lemari Pakaian Portable 4 Box Modular Kosan (Kondisi Sangat Mulus)','lemari-pakaian-portable-4-box-modular-kosan','Lemari pakaian plastik modular 4 susun andalan anak kosan sekitar kampus Untirta Sindangsari. Rangka besi kokoh, pintu transparan magnetik rapat anti-debu dan kecoa, muat banyak baju gantung & lipat. Dijual karena mau pindah kontrakan setelah wisuda.',165000.00,1,'like_new','Grade S (Mulus Bersih & Lengkap Part)','bulky','available',0,NULL,'Sindangsari','/images/products/lemari-4box.jpg','Kosan Sekitar Gerbang Utama Untirta Sindangsari','2026-11-22 11:40:49','2026-11-22 11:40:49'),(40,84,43,'Helm Safety Proyek SNI FT Untirta Kuning + Rompi Lapangan','helm-safety-proyek-sni-ft-untirta-kuning','Helm proyek resmi standar SNI K3 warna kuning untuk praktikum lapangan Teknik Sipil, Mesin, dan Industri FT Untirta Cilegon. Sudah ada inner strap putar pengatur ukuran kepala dan bonus rompi reflektor hijau scotlite.',75000.00,1,'good','Grade A (Standar SNI Tanpa Retak)','small','available',0,NULL,'Cilegon','/images/products/helm-proyek-ft.jpg','Gedung Laboratorium Terpadu COE FT Untirta Cilegon','2026-11-22 11:40:49','2026-11-22 11:40:49'),(41,84,43,'Kalkulator Saintifik Casio FX-991EX Classwiz Asli FT Untirta','kalkulator-saintifik-casio-fx-991ex-classwiz-asli','Kalkulator wajib untuk ujian dan tugas mahasiswa Teknik Sipil, Mesin, Elektro, Industri, dan Kimia FT Untirta. Layar resolusi tinggi, 552 fungsi matriks/vektor/integral, solar dual power baterai sangat awet. Kondisi tombol prima tidak ada macet.',195000.00,1,'like_new','Grade A (Original & Baterai Awet)','small','available',0,NULL,'Cilegon','/images/products/kalkulator-casio.jpg','Gedung Jurusan Elektro FT Untirta Cilegon','2026-11-22 11:40:49','2026-11-22 11:40:49'),(42,84,40,'Kalkulus Edisi 9 Jilid 1 & 2 - Dale Varberg & Edwin Purcell (Sampul Mika)','kalkulus-edisi-9-dale-varberg-purcell','Buku teks utama kalkulus semester 1 & 2 untuk jurusan Teknik & FMIPA Untirta. Kondisi masih sangat mulus, bersampul mika rapi, tidak ada coretan pulpen mengganggu atau halaman sobek. Sangat menghemat ketimbang beli baru di toko buku.',65000.00,1,'like_new','Grade A (Mulus Bersampul Mika)','small','sold',0,NULL,'Cilegon','/images/products/buku-kalkulus.jpg','Kantin FT Untirta Cilegon / Gedung COE','2026-11-22 11:40:49','2026-11-23 00:32:51'),(43,84,40,'Fisika Dasar Edisi 10 - Halliday Resnick Walker (Bahasa Indonesia)','fisika-dasar-edisi-10-halliday-resnick-walker','Buku rujukan utama praktikum dan kuliah Fisika Dasar I & II Fakultas Teknik Untirta. Membahas mekanika, termodinamika, gelombang, medan elektromagnetik lengkap dengan contoh soal ujian semester.',80000.00,1,'good','Grade A- (Lengkap Tanpa Halaman Hilang)','small','available',0,NULL,'Cilegon','/images/products/buku-fisika.jpg','Perpustakaan FT Untirta Cilegon','2026-11-22 11:40:49','2026-11-22 11:40:49'),(44,88,43,'Jas Lab Untirta Katun Drill Tebal (Size L) + Safety Goggles Anti-Fog','jas-lab-untirta-katun-tebal-size-l-safety-goggles','Jas laboratorium resmi warna putih bahan drill tebal standar praktikum Kimia, Biologi, dan Kedokteran Untirta. Sudah dicuci laundry higienis, kancing lengkap, bonus kacamata safety google bening anti-fog.',55000.00,1,'like_new','Grade A (Sudah Laundry & Bersih)','small','available',0,NULL,'Cilegon','/images/products/jas-lab.jpg','Lobby Gedung D Laboratorium Terpadu','2026-11-22 11:40:49','2026-11-22 11:40:49'),(45,85,42,'Rice Cooker Mini Miyako 0.6L Hemat Listrik 300W Anak Kosan','rice-cooker-mini-miyako-06l-anak-kosan','Rice cooker mungil 0.6 Liter pas untuk 1-2 porsi makan anak kos. Panci teflon anti lengket mulus tidak baret parah, fungsi masak dan warm normal 100%. Daya listrik rendah 300W tidak jepret di meteran kosan.',110000.00,1,'good','Grade A (Fungsi Normal & Kabel Utuh)','medium','available',0,NULL,'Sindangsari','/images/products/rice-cooker.jpg','Depan Rektorat Untirta Sindangsari','2026-11-22 11:40:49','2026-11-22 11:40:49'),(46,85,42,'Kipas Angin Meja Meja Cosmos 12 Inch 3 Speed Angin Kencang Dingin','kipas-angin-meja-cosmos-12-inch-3-speed','Penyelamat hawa panas kamar kosan Serang & Cilegon. Putaran baling-baling kencang, osilasi kiri-kanan lancar senyap tanpa suara berisik. Kabel power panjang dan tombol kecepatan berfungsi baik.',95000.00,1,'good','Grade A- (Angin Kencang Bersih)','medium','sold',0,NULL,'Sindangsari','/images/products/kipas-angin.jpg','Kosan Sekitar Gerbang B Untirta Sindangsari','2026-11-22 11:40:49','2026-11-22 14:34:10'),(47,86,41,'Monitor LED LG 24 Inch IPS Full HD (75Hz FreeSync) Box Lengkap HDMI','monitor-led-lg-24-inch-ips-full-hd','Sangat cocok untuk coding skripsi, riset jurnal, analisis data FEB, dan multitasking tugas kuliah. Panel IPS warna tajam akurat, port HDMI & VGA lancar, no dead-pixel. Lengkap dengan kabel power, adaptor, dan kardus original.',850000.00,1,'like_new','Grade S (Mulus Box Lengkap)','medium','available',0,NULL,'Sindangsari','/images/products/monitor-lg.jpg','Perpustakaan Pusat Untirta Sindangsari','2026-11-22 11:40:49','2026-11-22 11:40:49'),(48,87,42,'Meja Lipat Lesehan Laptop Kayu Mahoni Kokoh + Cup Holder & Slot Tablet','meja-lipat-lesehan-laptop-kayu-mahoni','Meja lipat kokoh untuk belajar di kamar kosan. Dilengkapi lubang cup holder minum dan slot penyangga tablet/smartphone. Kaki besi dilapisi karet anti selip, praktis dilipat saat tidak dipakai.',45000.00,0,'good','Grade A- (Kokoh Bebas Rayap)','small','available',0,NULL,'Pakupatan','/images/products/meja-lipat.jpg','Halte Untirta Pakupatan Serang','2026-11-22 11:40:49','2026-11-22 11:40:49'),(49,85,42,'Kasur Busa Lipat Inoac Single 90x200cm Tebal 10cm Empuk Nyaman','kasur-busa-lipat-inoac-single-90x200cm','Kasur busa lipat merk Inoac asli density tinggi anti-kempes. Sangat empuk untuk tidur nyenyak setelah seharian kuliah praktikum. Sarung resleting bisa dilepas dan dicuci. Dijual karena kamar kosan baru sudah full furnished.',220000.00,1,'good','Grade A (Busa Padat Tidak Amblas)','bulky','available',0,NULL,'Sindangsari','/images/products/kasur-lipat.jpg','Kosan Putri Sindangsari (Bisa Bantu Gotong ke Mobil/Motor)','2026-11-22 11:40:49','2026-11-22 11:40:49'),(50,86,44,'Sepeda Lipat Polygon Urbano 3 - Transportasi Mahasiswa Untirta','sepeda-lipat-polygon-urbano-3-transportasi-kampus','Sangat praktis untuk gowes keliling luasnya kampus Untirta Sindangsari dari gedung Rektorat ke FEB, FISIP, dan Perpustakaan. Shifter 7 speed responsif, rem pakem, ban masih tebal siap pakai tanpa perlu servis.',1450000.00,1,'good','Grade B+ (Siap Gowes Harian)','bulky','sold',0,NULL,'Sindangsari','/images/products/sepeda-lipat.jpg','Parkiran Rektorat Untirta Sindangsari','2026-11-22 11:40:49','2026-11-23 00:15:56'),(51,84,42,'Teko Listrik Pemanas Air Stainless Steel 1.5L Auto Off Cepat Mendidih','teko-listrik-pemanas-air-stainless-15l','Teko listrik andalan anak kosan saat begadang tugas akhir. Mendidihkan air dalam waktu 3 menit untuk seduh kopi, teh, atau mie instan. Fitur auto-off otomatis mati saat air mendidih sehingga aman dari bahaya konslet.',65000.00,1,'like_new','Grade A (Stainless Bersih Berfungsi Normal)','small','available',0,NULL,'Cilegon','/images/products/teko-listrik.jpg','Kantin FT Cilegon / Gedung COE','2026-11-22 11:40:49','2026-11-22 11:40:49'),(52,87,42,'Rak Sepatu Sandal Stainless Steel Susun 4 Tingkat Muat 12 Pasang','rak-sepatu-sandal-stainless-susun-4','Rak sepatu susun 4 tingkat rangka pipa stainless kokoh tidak berkarat. Bikin lorong depan kamar kosan jadi rapi tertata. Muat hingga 12 pasang sepatu kuliah dan sandal.',40000.00,0,'good','Grade A- (Pipa Kokoh Lengkap Sambungan)','medium','available',0,NULL,'Pakupatan','/images/products/rak-sepatu.jpg','Depan Kampus Untirta Pakupatan','2026-11-22 11:40:49','2026-11-22 11:40:49'),(53,84,41,'Mouse Wireless Logitech M220 Silent Click Asli (Baterai Awet 18 Bulan)','mouse-wireless-logitech-m220-silent-click','Mouse original Logitech dengan teknologi Silent Click, tidak berisik saat dipakai ngerjain tugas di perpustakaan atau ruang belajar. Dongle nano USB mulus plug-and-play, bonus baterai AA alkaline baru.',85000.00,1,'like_new','Grade S (Original & Mulus Tanpa Minus)','small','available',0,NULL,'Cilegon','/images/products/mouse-logitech.jpg','Gedung Jurusan Informatika FT Untirta','2026-11-22 11:40:49','2026-11-22 11:40:49'),(54,84,41,'Keyboard Mechanical Royal Kludge RK61 Wireless Bluetooth & Type-C','keyboard-mechanical-royal-kludge-rk61','Keyboard 60% compact favorit mahasiswa teknik informatika. Dilengkapi switch tactile empuk untuk coding santai, koneksi triple mode (Bluetooth 5.0, 2.4Ghz dongle, dan kabel Type-C). Lampu RGB warna-warni dinamis.',290000.00,1,'like_new','Grade A+ (Semua Keycap & Switch Normal)','small','available',0,NULL,'Cilegon','/images/products/keyboard-mechanical.jpg','Lab Komputer FT Untirta Cilegon','2026-11-22 11:40:49','2026-11-22 11:40:49'),(55,87,45,'Hoodie Maroon Edition Untirta Jawara (Size XL) Katun Fleece Tebal','hoodie-maroon-edition-untirta-jawara-size-xl','Merchandise resmi kebanggaan mahasiswa Untirta. Bahan cotton fleece tebal dan hangat untuk kuliah pagi di lab ber-AC. Warna maroon solid tidak luntur, bordir logo Untirta rapi dan berwibawa.',125000.00,1,'like_new','Grade A (Jarang Dipakai & Warna Pekat)','small','available',0,NULL,'Ciwaru','/images/products/hoodie-untirta.jpg','Kampus Untirta Ciwaru / Sekitar Alun-Alun Serang','2026-11-22 11:40:49','2026-11-22 11:40:49'),(56,89,45,'Setelan Kemeja Putih Formal Katun + Celana Bahan Hitam Sidang Skripsi (Size L)','setelan-kemeja-putih-celana-hitam-sidang-skripsi','Pakaian wajib mahasiswa untuk sidang proposal, seminar hasil, dan sidang skripsi / yudisium. Kemeja putih katun tidak terawang, celana bahan wool hitam slim fit rapi. Hanya dipakai sekali saat wisuda.',90000.00,1,'like_new','Grade S (Hanya Dipakai 1x Sidang)','small','available',0,NULL,'Sindangsari','/images/products/kemeja-sidang.jpg','Gedung Fakultas Hukum Untirta Sindangsari','2026-11-22 11:40:49','2026-11-22 11:40:49'),(57,84,43,'Penggaris T-Square Akrilik 80cm + Meja Gambar & Tabung Gambar Drafting FT','penggaris-t-square-80cm-tabung-gambar-teknik','Paket alat gambar teknik lengkap untuk mahasiswa Teknik Sipil, Mesin, dan Arsitektur Untirta Cilegon. Sudah termasuk penggaris T-Square akrilik presisi 80cm, tabung gambar drafting anti-air, dan sepasang segitiga rotring.',85000.00,1,'good','Grade A (Presisi Tanpa Sompal)','medium','available',0,NULL,'Cilegon','/images/products/t-square-drawing.jpg','Studio Gambar Teknik Gedung B FT Untirta','2026-11-22 11:40:49','2026-11-22 11:40:49'),(58,85,42,'Dispenser Air Minum Galon Atas Miyako Hot & Normal Hemat Listrik','dispenser-air-minum-galon-atas-miyako','Dispenser air standing galon atas warna putih bersih. Kran panas berfungsi sangat baik untuk seduh kopi/mie instan saat begadang tugas akhir. Hemat daya, tangki stainless anti karat, bonus galon kosong.',135000.00,1,'good','Grade A (Fungsi Normal 100%)','medium','available',0,NULL,'Sindangsari','/images/products/dispenser-kosan.jpg','Indomaret Point Sindangsari Serang','2026-11-22 11:40:49','2026-11-22 11:40:49');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `reviewer_id` bigint unsigned NOT NULL,
  `seller_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `rating` tinyint unsigned NOT NULL COMMENT 'Nilai 1-5 bintang',
  `comment` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reviews_order_id_unique` (`order_id`),
  KEY `reviews_reviewer_id_foreign` (`reviewer_id`),
  KEY `reviews_product_id_foreign` (`product_id`),
  KEY `reviews_seller_rating_idx` (`seller_id`,`rating`),
  CONSTRAINT `reviews_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_reviewer_id_foreign` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (4,12,91,85,46,5,'','2026-11-22 14:34:14','2026-11-22 14:34:14'),(5,13,91,86,50,5,'','2026-11-23 00:16:02','2026-11-23 00:16:02'),(6,14,91,84,42,5,'','2026-11-23 00:32:54','2026-11-23 00:32:54');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('5kM8vaLU26O4OTDmkFU8bHg3B1f413jSGKuG68VK',82,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJsR0pnaE4wbDgxWEVUN04wWk5VODJUQ3g3Z1hRdjMwSDZ2cW9HcUZwIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAiLCJyb3V0ZSI6ImhvbWUifSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjgyLCJwYXNzd29yZF9oYXNoX3dlYiI6IjM3MGNjMDhhYTE0OWUxOTEyMTA0OWU0MzQyYTQ4MzEyMDIwZjgxOWM2MjIzZjZmYzU0NTdiZGQyNTU2ZjZjZmYifQ==',1795419671),('lto7SwxBGF0Q9GtrPhig9JoyKWrcoEeADDUQiIEY',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJZeUZkS1JIeUJGQWF3VVhBNkdGT1NjUVFQUkY5M3FyVndQZE1kSFV3IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1797050313),('W4Et4OXmLNihixF8V8mRjarWCya0rYirCFHg9odK',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJ6eGk0bXpVR2N0b1hEbUVoeFl3bzFXRjJWZmdwc213ZVlhV3dzUDB2IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1797062875),('XxZlA6CpxeZShsnRWrJey0WlDre68TjxJ8UeLr71',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJMeXN5TjVJMWw5VTJBMnN6UUxucE5OTUd2OVhJelhtbXJzV2g4QXNzIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1796385357);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nim` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Nomor Induk Mahasiswa Untirta',
  `campus_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Nama Kampus Asal',
  `campus_zone` enum('Cilegon','Sindangsari','Pakupatan','Ciwaru') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Sindangsari' COMMENT 'Zona Kampus Utama Mahasiswa / Penjual',
  `role` enum('super_admin','campus_admin','student') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'student' COMMENT 'Peran pengguna: super_admin, campus_admin, student',
  `is_suspended` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Status pembekuan akun pengguna oleh admin',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_nim_unique` (`nim`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (82,'0000000001','Universitas Sultan Ageng Tirtayasa','Cilegon','super_admin',0,'Administrator CampusCycle','admin@campuscycle.id',NULL,'$2y$12$AyHHnXXG/s8mL1Z32Toke.3LLt3acnGnGpf/p/tahgd617FUfCPwW',NULL,'2026-11-22 11:40:47','2026-11-22 11:40:47'),(83,'3330000001','Universitas Sultan Ageng Tirtayasa','Sindangsari','campus_admin',0,'Admin Universitas Untirta','admin@untirta.ac.id',NULL,'$2y$12$s2EnX192KSculuerhBXYRuD9OGBuZXPSFK90/Kaalk8W9AlZqlUx6',NULL,'2026-11-22 11:40:47','2026-11-22 11:40:47'),(84,'3337220001','Universitas Sultan Ageng Tirtayasa','Cilegon','student',0,'Aditya Pratama (FT Cilegon)','aditya.ft@untirta.ac.id',NULL,'$2y$12$31t0d/KJuEAzvadiFYsXFu04fN/15tkg23cqvYVZ8JD3OBr0ZWXSC',NULL,'2026-11-22 11:40:47','2026-11-22 11:40:47'),(85,'6661220002','Universitas Sultan Ageng Tirtayasa','Sindangsari','student',0,'Nadia Salsabila (FISIP Sindangsari)','nadia.fisip@untirta.ac.id',NULL,'$2y$12$Pzn/DPUmseXHnDIUc1fmTOcHa9Wn987OGcSWStzULNzeanajonAHG',NULL,'2026-11-22 11:40:48','2026-11-22 11:40:48'),(86,'2221220004','Universitas Sultan Ageng Tirtayasa','Sindangsari','student',0,'Rizky Alamsyah (FEB Sindangsari)','rizky.feb@untirta.ac.id',NULL,'$2y$12$nEGhA81sJIyVJkAZI9s1Q.DLKP2mRuOVRGmWKzlYQr3YyL/.Ved42',NULL,'2026-11-22 11:40:48','2026-11-22 11:40:48'),(87,'2281220003','Universitas Sultan Ageng Tirtayasa','Pakupatan','student',0,'Dimas Arya (FKIP Pakupatan)','dimas.fkip@untirta.ac.id',NULL,'$2y$12$qoGSwEy8YCrMTW3rlOtRL.SvUnRZ719LS5qavQ8bI78oXiugVKHU2',NULL,'2026-11-22 11:40:48','2026-11-22 11:40:48'),(88,'5551220005','Universitas Sultan Ageng Tirtayasa','Cilegon','student',0,'Sarah Nabila (FK Kedokteran)','sarah.fk@untirta.ac.id',NULL,'$2y$12$zBAdpORm6PExL7mg2bpkfeN90g/0RA9KEXAFAmB21rdFHVPJhV9gC',NULL,'2026-11-22 11:40:48','2026-11-22 11:40:48'),(89,'1111220006','Universitas Sultan Ageng Tirtayasa','Sindangsari','student',0,'Fajar Ramadhan (FH Hukum)','fajar.fh@untirta.ac.id',NULL,'$2y$12$W.crASG1Y7KM8ak.lXhkfeajEpWWAlTm/bgCmx6IX9YG6Wt/JKcDy',NULL,'2026-11-22 11:40:49','2026-11-22 11:40:49'),(90,'4441220007','Universitas Sultan Ageng Tirtayasa','Sindangsari','student',0,'Bima Pangestu (FP Pertanian)','bima.fp@untirta.ac.id',NULL,'$2y$12$7uBpLyCAKIxNmG4v/pc3HemuRPrOq2DT.Ttrrqw4s4qr2rVAsvstS',NULL,'2026-11-22 11:40:49','2026-11-22 11:40:49'),(91,'3337240067','Universitas Sultan Ageng Tirtayasa','Cilegon','student',0,'Marco Eka Putra Naibaho','marco.naibaho@untirta.ac.id',NULL,'$2y$12$hrTOeAwLyvqciZUGhhuLx.CNvWIWaM8tz5xjeQOu8NPkfT/gQoimC',NULL,'2026-11-22 11:40:49','2026-11-22 13:57:36');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_auto_create_user_wallet` AFTER INSERT ON `users` FOR EACH ROW BEGIN
                INSERT INTO wallets (user_id, balance, status, created_at, updated_at)
                VALUES (NEW.id, 0.00, 'active', NOW(), NOW());
            END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `v_seller_statistics`
--

DROP TABLE IF EXISTS `v_seller_statistics`;
/*!50001 DROP VIEW IF EXISTS `v_seller_statistics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_seller_statistics` AS SELECT 
 1 AS `seller_id`,
 1 AS `seller_name`,
 1 AS `seller_email`,
 1 AS `seller_nim`,
 1 AS `seller_campus`,
 1 AS `current_wallet_balance`,
 1 AS `total_products`,
 1 AS `active_products`,
 1 AS `sold_products`,
 1 AS `total_orders`,
 1 AS `completed_orders`,
 1 AS `cancelled_orders`,
 1 AS `total_revenue`,
 1 AS `average_rating`,
 1 AS `total_reviews`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `wallet_mutations`
--

DROP TABLE IF EXISTS `wallet_mutations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet_mutations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `wallet_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `type` enum('credit','debit') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'credit: saldo bertambah, debit: saldo berkurang',
  `amount` decimal(12,2) NOT NULL COMMENT 'Nominal mutasi',
  `balance_before` decimal(14,2) NOT NULL COMMENT 'Saldo sebelum mutasi',
  `balance_after` decimal(14,2) NOT NULL COMMENT 'Saldo setelah mutasi',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Keterangan riwayat transaksi',
  `reference_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Contoh: order_disbursement, order_payment, topup, withdrawal',
  `reference_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `wallet_mutations_order_id_foreign` (`order_id`),
  KEY `wallet_mutations_wallet_id_type_index` (`wallet_id`,`type`),
  KEY `wallet_mutations_reference_type_reference_id_index` (`reference_type`,`reference_id`),
  CONSTRAINT `wallet_mutations_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  CONSTRAINT `wallet_mutations_wallet_id_foreign` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallet_mutations`
--

LOCK TABLES `wallet_mutations` WRITE;
/*!40000 ALTER TABLE `wallet_mutations` DISABLE KEYS */;
INSERT INTO `wallet_mutations` VALUES (6,91,NULL,'credit',100000.00,0.00,100000.00,'Top Up Saldo via Midtrans QRIS #TOPUP-91-1795381098','midtrans_topup',NULL,'2026-11-22 13:58:24','2026-11-22 13:58:24'),(7,91,12,'debit',96425.00,100000.00,3575.00,'Pembayaran Pesanan #ORD-20261122-LPLYB (Termasuk Biaya Layanan Aplikasi 1.5%)','order_payment',12,'2026-11-22 14:33:46','2026-11-22 14:33:46'),(8,85,12,'credit',93575.00,0.00,93575.00,'Pencairan dana pesanan #ORD-20261122-LPLYB (Potong Biaya Layanan 1.5%)','order_disbursement',12,'2026-11-22 21:34:10','2026-11-22 21:34:10'),(9,86,13,'credit',1428250.00,0.00,1428250.00,'Pencairan dana pesanan #ORD-20261123-PYKZG (Potong Biaya Layanan 1.5%)','order_disbursement',13,'2026-11-23 07:15:56','2026-11-23 07:15:56'),(10,91,NULL,'credit',100000.00,3575.00,103575.00,'Top Up Saldo via Midtrans QRIS #TOPUP-91-20261123073228-DIK3','midtrans_topup',NULL,'2026-11-23 00:32:32','2026-11-23 00:32:32'),(11,91,14,'debit',74975.00,103575.00,28600.00,'Pembayaran Pesanan #ORD-20261123-LNFPT (Termasuk Biaya Layanan Aplikasi 1.5%)','order_payment',14,'2026-11-23 00:32:41','2026-11-23 00:32:41'),(12,84,14,'credit',73025.00,0.00,73025.00,'Pencairan dana pesanan #ORD-20261123-LNFPT (Potong Biaya Layanan 1.5%)','order_disbursement',14,'2026-11-23 07:32:51','2026-11-23 07:32:51');
/*!40000 ALTER TABLE `wallet_mutations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wallets`
--

DROP TABLE IF EXISTS `wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `balance` decimal(14,2) NOT NULL DEFAULT '0.00' COMMENT 'Saldo dompet digital pengguna',
  `status` enum('active','frozen','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `wallets_user_id_unique` (`user_id`),
  CONSTRAINT `wallets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallets`
--

LOCK TABLES `wallets` WRITE;
/*!40000 ALTER TABLE `wallets` DISABLE KEYS */;
INSERT INTO `wallets` VALUES (82,82,0.00,'active','2026-11-22 18:40:47','2026-11-22 18:40:47'),(83,83,0.00,'active','2026-11-22 18:40:47','2026-11-22 18:40:47'),(84,84,73025.00,'active','2026-11-22 18:40:47','2026-11-23 07:32:51'),(85,85,93575.00,'active','2026-11-22 18:40:48','2026-11-22 21:34:10'),(86,86,1428250.00,'active','2026-11-22 18:40:48','2026-11-23 07:15:56'),(87,87,0.00,'active','2026-11-22 18:40:48','2026-11-22 18:40:48'),(88,88,0.00,'active','2026-11-22 18:40:48','2026-11-22 18:40:48'),(89,89,0.00,'active','2026-11-22 18:40:49','2026-11-22 18:40:49'),(90,90,0.00,'active','2026-11-22 18:40:49','2026-11-22 18:40:49'),(91,91,28600.00,'active','2026-11-22 18:40:49','2026-11-23 00:32:41');
/*!40000 ALTER TABLE `wallets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `withdrawals`
--

DROP TABLE IF EXISTS `withdrawals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `withdrawals` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `bank_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'BCA, Mandiri, BNI, BRI, Seabank, GoPay, Dana',
  `account_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_holder` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `admin_notes` text COLLATE utf8mb4_unicode_ci,
  `proof_document` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `processed_by` bigint unsigned DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `withdrawals_user_id_foreign` (`user_id`),
  KEY `withdrawals_processed_by_foreign` (`processed_by`),
  KEY `withdrawals_status_user_id_index` (`status`,`user_id`),
  CONSTRAINT `withdrawals_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `withdrawals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `withdrawals`
--

LOCK TABLES `withdrawals` WRITE;
/*!40000 ALTER TABLE `withdrawals` DISABLE KEYS */;
/*!40000 ALTER TABLE `withdrawals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'db_campus_cycle'
--

--
-- Final view structure for view `v_seller_statistics`
--

/*!50001 DROP VIEW IF EXISTS `v_seller_statistics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_seller_statistics` AS select `u`.`id` AS `seller_id`,`u`.`name` AS `seller_name`,`u`.`email` AS `seller_email`,`u`.`nim` AS `seller_nim`,`u`.`campus_name` AS `seller_campus`,coalesce(`w`.`balance`,0.00) AS `current_wallet_balance`,count(distinct `p`.`id`) AS `total_products`,count(distinct (case when (`p`.`status` = 'available') then `p`.`id` end)) AS `active_products`,count(distinct (case when (`p`.`status` = 'sold') then `p`.`id` end)) AS `sold_products`,count(distinct `o`.`id`) AS `total_orders`,count(distinct (case when (`o`.`status` = 'completed') then `o`.`id` end)) AS `completed_orders`,count(distinct (case when (`o`.`status` = 'cancelled') then `o`.`id` end)) AS `cancelled_orders`,coalesce(sum((case when (`o`.`status` = 'completed') then `o`.`total_amount` else 0.00 end)),0.00) AS `total_revenue`,coalesce(`r_agg`.`average_rating`,0.00) AS `average_rating`,coalesce(`r_agg`.`total_reviews`,0) AS `total_reviews` from ((((`users` `u` left join `wallets` `w` on((`u`.`id` = `w`.`user_id`))) left join `products` `p` on((`u`.`id` = `p`.`seller_id`))) left join `orders` `o` on((`u`.`id` = `o`.`seller_id`))) left join (select `reviews`.`seller_id` AS `seller_id`,round(avg(`reviews`.`rating`),2) AS `average_rating`,count(`reviews`.`id`) AS `total_reviews` from `reviews` group by `reviews`.`seller_id`) `r_agg` on((`u`.`id` = `r_agg`.`seller_id`))) group by `u`.`id`,`u`.`name`,`u`.`email`,`u`.`nim`,`u`.`campus_name`,`w`.`balance`,`r_agg`.`average_rating`,`r_agg`.`total_reviews` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 21:48:28
