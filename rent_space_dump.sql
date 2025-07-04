-- MySQL dump 10.13  Distrib 8.0.41, for Linux (x86_64)
--
-- Host: localhost    Database: rent_space
-- ------------------------------------------------------
-- Server version	8.0.41-0ubuntu0.22.04.1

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
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Квартира'),(2,'Дім');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `city`
--

DROP TABLE IF EXISTS `city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `city` (
  `id` int NOT NULL AUTO_INCREMENT,
  `region_id` int DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `region_id` (`region_id`),
  CONSTRAINT `city_ibfk_1` FOREIGN KEY (`region_id`) REFERENCES `region` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `city`
--

LOCK TABLES `city` WRITE;
/*!40000 ALTER TABLE `city` DISABLE KEYS */;
INSERT INTO `city` VALUES (1,1,'Сімферополь'),(2,1,'Керч'),(3,1,'Ялта'),(4,1,'Євпаторія'),(5,1,'Феодосія'),(6,2,'Вінниця'),(7,2,'Жмеринка'),(8,2,'Козятин'),(9,2,'Могилів-Подільський'),(10,2,'Гайсин'),(11,3,'Луцьк'),(12,3,'Ковель'),(13,3,'Нововолинськ'),(14,3,'Володимир'),(15,3,'Камінь-Каширський'),(16,4,'Дніпро'),(17,4,'Кривий Ріг'),(18,4,'Кам\'янське'),(19,4,'Павлоград'),(20,4,'Нікополь'),(21,5,'Донецьк'),(22,5,'Маріуполь'),(23,5,'Слов’янськ'),(24,5,'Краматорськ'),(25,5,'Макіївка'),(26,6,'Житомир'),(27,6,'Бердичів'),(28,6,'Коростень'),(29,6,'Малин'),(30,6,'Новоград-Волинський'),(31,7,'Ужгород'),(32,7,'Мукачево'),(33,7,'Хуст'),(34,7,'Берегове'),(35,7,'Тячів'),(36,8,'Запоріжжя'),(37,8,'Мелітополь'),(38,8,'Бердянськ'),(39,8,'Енергодар'),(40,8,'Токмак'),(41,9,'Івано-Франківськ'),(42,9,'Коломия'),(43,9,'Калуш'),(44,9,'Надвірна'),(45,9,'Яремче'),(46,10,'Біла Церква'),(47,10,'Бориспіль'),(48,10,'Бровари'),(49,10,'Васильків'),(50,10,'Ірпінь'),(51,11,'Кропивницький'),(52,11,'Олександрія'),(53,11,'Світловодськ'),(54,11,'Знам’янка'),(55,11,'Долинська'),(56,12,'Луганськ'),(57,12,'Сєвєродонецьк'),(58,12,'Лисичанськ'),(59,12,'Рубіжне'),(60,12,'Краснодон'),(61,13,'Львів'),(62,13,'Дрогобич'),(63,13,'Червоноград'),(64,13,'Стрий'),(65,13,'Трускавець'),(66,14,'Миколаїв'),(67,14,'Первомайськ'),(68,14,'Южноукраїнськ'),(69,14,'Вознесенськ'),(70,14,'Очаків'),(71,15,'Одеса'),(72,15,'Ізмаїл'),(73,15,'Білгород-Дністровський'),(74,15,'Чорноморськ'),(75,15,'Южне'),(76,16,'Полтава'),(77,16,'Кременчук'),(78,16,'Лубни'),(79,16,'Миргород'),(80,16,'Горішні Плавні'),(81,17,'Рівне'),(82,17,'Дубно'),(83,17,'Костопіль'),(84,17,'Здолбунів'),(85,17,'Острог'),(86,18,'Суми'),(87,18,'Конотоп'),(88,18,'Шостка'),(89,18,'Охтирка'),(90,18,'Ромни'),(91,19,'Тернопіль'),(92,19,'Чортків'),(93,19,'Кременець'),(94,19,'Бережани'),(95,19,'Збараж'),(96,20,'Харків'),(97,20,'Ізюм'),(98,20,'Лозова'),(99,20,'Куп’янськ'),(100,20,'Чугуїв'),(101,21,'Херсон'),(102,21,'Нова Каховка'),(103,21,'Гола Пристань'),(104,21,'Каховка'),(105,21,'Скадовськ'),(106,22,'Хмельницький'),(107,22,'Кам’янець-Подільський'),(108,22,'Шепетівка'),(109,22,'Славута'),(110,22,'Нетішин'),(111,23,'Черкаси'),(112,23,'Умань'),(113,23,'Сміла'),(114,23,'Золотоноша'),(115,23,'Канів'),(116,24,'Чернівці'),(117,24,'Новодністровськ'),(118,24,'Хотин'),(119,24,'Сторожинець'),(120,24,'Вижниця'),(121,25,'Чернігів'),(122,25,'Ніжин'),(123,25,'Прилуки'),(124,25,'Бахмач'),(125,25,'Новгород-Сіверський'),(126,10,'Київ');
/*!40000 ALTER TABLE `city` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flat`
--

DROP TABLE IF EXISTS `flat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `region_id` int DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `price` double DEFAULT NULL,
  `flat_rating` double DEFAULT NULL,
  `owner_id` int DEFAULT NULL,
  `rooms_count` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `region_id` (`region_id`),
  KEY `city_id` (`city_id`),
  KEY `category_id` (`category_id`),
  KEY `status_id` (`status_id`),
  KEY `owner_id` (`owner_id`),
  CONSTRAINT `flat_ibfk_1` FOREIGN KEY (`region_id`) REFERENCES `region` (`id`) ON DELETE CASCADE,
  CONSTRAINT `flat_ibfk_2` FOREIGN KEY (`city_id`) REFERENCES `city` (`id`) ON DELETE CASCADE,
  CONSTRAINT `flat_ibfk_3` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`) ON DELETE CASCADE,
  CONSTRAINT `flat_ibfk_4` FOREIGN KEY (`status_id`) REFERENCES `status` (`id`) ON DELETE CASCADE,
  CONSTRAINT `flat_ibfk_5` FOREIGN KEY (`owner_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flat`
--

LOCK TABLES `flat` WRITE;
/*!40000 ALTER TABLE `flat` DISABLE KEYS */;
INSERT INTO `flat` VALUES (26,'вул. Стрийська, вул. 5, кв. 62','Dolores magnam eos. Dolore asperiores dolorem nihil in iusto. Error architecto suscipit vel voluptatem excepturi in quas. Qui officiis doloremque vel aut ut dolorum quod.',23,111,1,1,491.92,4,2,7),(27,'пров. Рудного, вул. 1, кв. 325','Voluptatem quidem eum. Et minima hic deserunt saepe mollitia consectetur voluptatem. Quam aut autem nisi repellendus dicta et modi. Rem enim vero. Repellat est assumenda laboriosam.',13,61,1,1,170.52,4.5,2,6),(28,'вул. Городоцька, вул. 6, кв. 73','Quidem quo sunt voluptatum amet. Dolorem autem quis cum. Explicabo voluptatem et nobis quibusdam nulla.',5,21,1,1,229.73,4,2,1),(29,'провулок Ліста, вул. 2, кв. 81','Molestiae vel voluptates expedita quisquam quisquam veritatis. Et nam mollitia maxime. Autem dignissimos molestiae hic explicabo fugiat enim.',20,99,1,1,880.31,4,2,10),(30,'пров. Ліста, вул. 3, кв. 303','Omnis corrupti animi maiores quia sed itaque. Assumenda voluptatum accusantium aut non qui. Ex et culpa enim.',18,90,1,1,453.14,4,2,1),(31,'пл. Зелена, вул. 75, кв. 439','Assumenda facilis sunt. Officiis quasi odio architecto. Nihil blanditiis et. Qui ipsum odit et ipsum.',2,8,1,1,140.46,4,2,8),(32,'проспект Ліста, вул. 152, кв. 195','Labore rerum ut consequatur mollitia reiciendis nobis. Sed assumenda adipisci aut. Fugiat ullam aut nemo. Earum et enim enim quasi nihil a ducimus. Culpa minus ad.',24,116,1,1,532.72,4,2,6),(33,'площа Городоцька, вул. 11, кв. 124','Exercitationem ducimus facere vel autem in corporis id. Et nisi molestias enim atque tempore soluta saepe. Distinctio alias asperiores.',20,96,1,1,827.76,4,2,6),(34,'вулиця Зелена, вул. 86, кв. 357','Ut necessitatibus culpa nostrum veritatis odio omnis perferendis. Eos voluptatem excepturi officiis est ut. Illo nesciunt veritatis. Consequatur quod et reiciendis totam ducimus est assumenda. Dolor quaerat facilis in vel eligendi porro.',21,104,1,1,361.58,4,2,9),(35,'пр. Рудного, вул. 160, кв. 450','Ut sapiente animi debitis voluptatem nihil facilis minus. Dolor ea vero eveniet. Ipsa at excepturi. Quisquam iste enim sit ipsa ea architecto ut.',13,65,1,1,864.77,4,2,8),(36,'проспект Нижанківського, вул. 122, кв. 71','Consequatur quisquam explicabo repellat. Esse hic vitae voluptatem quam labore. Architecto a harum molestiae qui illum eveniet.',20,98,1,1,242.21,4,2,3),(37,'пров. Ліста, вул. 63, кв. 302','Dolorem est aut aut. Consequatur aspernatur velit in corrupti. Quaerat quo exercitationem earum. Alias cumque deserunt et aliquam suscipit sit non. Aut est eius qui iste.',14,67,1,1,170.6,4,2,7),(38,'площа Городоцька, вул. 185, кв. 364','Delectus in non consequatur doloribus deserunt. Tempore est voluptate minus dicta. Rerum nam aut. A debitis non sunt illum.',2,9,1,1,733.4,4,2,8),(39,'провулок Рудного, вул. 155, кв. 60','Dicta sed fuga et qui iure ut similique. Provident perspiciatis in aut. Qui qui quae tenetur ut hic soluta. Incidunt voluptates et minus eaque aliquam. Explicabo sit cum.',5,23,1,1,512.23,4,2,1),(40,'пл. Вузька, вул. 119, кв. 430','Eligendi nostrum quod. Sit ea corporis sed ducimus quia sunt provident. Atque sunt et. Quia totam laudantium eaque.',3,15,1,1,928.87,4,2,8),(41,'пров. Вічева, вул. 139, кв. 381','Minus a in deserunt voluptate iure. Possimus minima tempore sint. Aspernatur nesciunt dolorem voluptatem nam consectetur. Iure molestiae architecto beatae. Soluta minus et.',24,120,1,1,458.09,4,2,4),(42,'пл. Молодіжна, вул. 13, кв. 43','Voluptatem labore aut eveniet repellat. Voluptatum est quam minima. Consequatur ut voluptatem impedit voluptatem. Consequatur a sequi quis quia. Nisi cumque et.',3,14,1,1,429.16,4,2,1),(43,'вул. Стрийська, вул. 1, кв. 331','Cupiditate porro occaecati saepe. Fuga recusandae tempora sunt. Voluptas quia et.',16,77,1,1,368.68,4,2,9),(44,'вул. Вузька, вул. 126, кв. 97','Aliquam similique quia hic est. Tenetur excepturi est. Occaecati non ex reiciendis eius nam voluptates. Labore et atque illo illo ratione sit aut. Dolore consectetur sunt doloremque.',1,2,1,1,577.36,4,2,7),(45,'пров. Вічева, вул. 9, кв. 362','Consequatur ab quia fuga. Dolorem labore ea aliquam id rerum molestias. Non est labore fugit. Eos dolores aut quas. Quae quia reprehenderit perspiciatis consequatur.',11,51,1,1,575.42,4,2,5),(46,'провулок Ліста, вул. 84, кв. 106','Vitae pariatur ullam dolorem dolor sequi dicta saepe. Eius earum sed. Occaecati quaerat molestias voluptate ut facilis exercitationem. Et corrupti id placeat earum pariatur quia. Perferendis eaque temporibus maxime unde itaque dolore necessitatibus.',4,20,1,1,856.65,4,3,6),(47,'пров. Рудного, вул. 2, кв. 412','Molestiae quis et quod velit laudantium. Occaecati et iste. Iste molestias aut quia totam. Vero iste est eligendi.',2,6,1,1,570.01,4.5,3,7),(48,'вул. Молодіжна, вул. 19, кв. 19','Atque odio dolorum temporibus non et. Illum optio quaerat occaecati. Ipsum non at laudantium laborum fugit.',23,115,1,1,301.4,4,3,5),(49,'проспект Вічева, вул. 5, кв. 47','Rerum nesciunt quam. Velit quasi molestiae asperiores et. Dicta aut ut in cum et ratione. Vel qui earum. Sed recusandae adipisci quidem officiis.',25,124,1,1,756.46,4,3,7),(50,'пл. Зелена, вул. 100, кв. 301','Sapiente ut praesentium dolorem quo minus omnis est. Nulla est aperiam consequuntur quia itaque neque. Nesciunt sunt enim repellendus.',19,92,1,1,168.78,4,3,1),(51,'пров. Рудного, вул. 59, кв. 336','Harum nihil sed nisi ullam animi architecto. Enim nostrum voluptas eum tempore id. Excepturi sunt aliquam eos.',20,100,1,1,306.1,4,3,9),(52,'пл. Староміська, вул. 09, кв. 216','Quia et fugiat corrupti error illum. Dolore accusantium exercitationem. Laborum rerum accusamus autem. Dolores voluptatem consequuntur nihil enim error fugit quod. Eum tenetur blanditiis qui est ea veniam.',10,126,1,1,801.22,4,3,4),(53,'пров. Нижанківського, вул. 138, кв. 305','Provident animi ea voluptas iure quibusdam quia. Est maxime necessitatibus et saepe tempore provident aut. Laudantium facere et maiores consequuntur quo. Consequatur aut expedita reiciendis quibusdam soluta repellat iste.',23,112,1,1,742.62,4,3,3),(54,'вул. Городоцька, вул. 92, кв. 219','Laborum recusandae corporis iure at. Quas vel quisquam qui est distinctio odio recusandae. Temporibus est deserunt dolorem id.',24,116,1,1,712.75,4,3,9),(55,'провулок Рудного, вул. 132, кв. 113','Sunt ratione non eveniet itaque accusantium quia perferendis. Aperiam voluptas consequuntur et eaque. Et reiciendis magni optio voluptas aliquid. A magni porro fugit minus quidem rerum.',22,107,1,1,668.99,4,3,8),(56,'площа Молодіжна, вул. 4, кв. 237','Dolore consectetur commodi omnis quas eum. Expedita sint aut accusantium praesentium impedit. Qui earum error enim error sed eum. Quia pariatur laboriosam animi ad qui minus quia. Id animi et veritatis ab qui.',3,11,1,2,271.8,4,3,4),(57,'пров. Нижанківського, вул. 7, кв. 364','Rerum sit architecto voluptas facere. Nulla ducimus sed sed inventore animi aut. Aut aperiam sint aut exercitationem. Repellat non necessitatibus nisi tempora dolorum.',6,27,1,1,515.97,4,3,5),(58,'площа Староміська, вул. 3, кв. 444','Hic sapiente quisquam quaerat velit id. Voluptatem nesciunt et ut earum ea aut aut. Cumque suscipit dolorem et repudiandae eum. Et aut natus autem repellat est veniam.',19,91,1,1,230.09,4,3,5),(59,'вулиця Стрийська, вул. 121, кв. 402','Quia nemo ducimus enim vero excepturi. Natus tempore saepe molestias eligendi. Beatae et temporibus consequatur consequuntur.',4,16,1,1,645.9,4,3,3),(60,'провулок Вічева, вул. 21, кв. 323','Pariatur placeat voluptate. Doloremque perferendis et aut. Unde in est facere et aliquam molestiae.',8,37,1,1,821.61,4,3,10),(61,'проспект Рудного, вул. 122, кв. 350','Ut et ea. Est quidem voluptatem iste. Ut architecto totam temporibus aspernatur fuga. Vel unde mollitia repudiandae.',19,94,1,1,430.02,4,3,2),(62,'пров. Вічева, вул. 81, кв. 323','Nobis cupiditate corrupti tempore. Rerum laboriosam voluptatibus at. Atque veniam quae molestias nemo.',6,30,1,1,142.68,4,3,7),(63,'проспект Вічева, вул. 51, кв. 47','Praesentium in nulla eaque. Maxime voluptatem autem. Nisi aut vero maxime ab. Iure recusandae distinctio molestias minima. Eum labore deleniti quia.',4,16,1,1,279.31,4,3,5),(64,'пр. Нижанківського, вул. 131, кв. 104','Aliquid illum rerum possimus non ut quas. Eos consequatur dignissimos rerum dicta et optio eos. Fuga voluptate numquam vitae.',13,64,1,1,528.14,4,3,5),(65,'пр. Нижанківського, вул. 120, кв. 189','Ratione eos voluptatem vel et omnis veniam nulla. Ut consectetur dolore dignissimos est ipsam et. Quia incidunt magnam illum. Vitae quos inventore iure voluptatem explicabo quibusdam vel.',20,96,1,1,663.83,4,3,10),(66,'площа Зелена, вул. 82, кв. 309','Dolor rerum itaque unde. Cum molestiae expedita repellendus et earum. Reprehenderit sunt et quo aliquid in.',3,12,1,1,913.71,4,4,1),(67,'вул. Молодіжна, вул. 130, кв. 426','Asperiores laborum sint. Dolores quod et et sit asperiores. Officia architecto reiciendis veritatis aliquid est.',23,113,1,1,374.22,4,4,10),(68,'провулок Нижанківського, вул. 145, кв. 240','Aut voluptatum eaque non quia. Amet voluptate quam eos pariatur blanditiis. Porro explicabo molestiae totam quam sequi exercitationem. Expedita dignissimos ad qui dignissimos et.',11,52,1,1,775.54,4,4,10),(69,'площа Староміська, вул. 95, кв. 474','Delectus omnis provident. Voluptate numquam voluptates similique. Deleniti sed voluptatum. Iusto temporibus nostrum corrupti magni non.',11,54,1,3,767.34,4,4,1),(70,'пров. Рудного, вул. 1, кв. 51','Reprehenderit enim et dolores exercitationem inventore dolorem tempora. Cupiditate sit vitae. Voluptatem rem fugiat consectetur dolores voluptatem corporis. Vel omnis quo quasi.',11,55,1,1,240.07,4,4,2),(71,'вулиця Городоцька, вул. 100, кв. 360','Excepturi dignissimos animi et delectus. Recusandae quia facilis fuga laudantium error ea cupiditate. Rem sed voluptas accusantium unde ad incidunt repudiandae.',25,121,1,1,919.26,4,4,9),(72,'вулиця Вузька, вул. 84, кв. 94','Commodi qui aliquid perferendis eum optio corrupti. Ullam voluptatibus sapiente similique. Ex blanditiis qui laborum. Molestiae error autem dicta quia.',21,103,1,1,426.71,4,4,4),(73,'пл. Городоцька, вул. 102, кв. 171','Ducimus reprehenderit eum inventore aspernatur voluptatibus. Ipsum ut dolor excepturi. Eaque quia architecto rerum non quia. Ad rem dolorem aliquam.',1,3,1,1,460.91,4,4,10),(74,'вул. Зелена, вул. 0, кв. 74','Itaque iure consequatur totam. Qui facere ex nostrum quisquam suscipit. Sequi dolorem debitis quibusdam tempore.',19,94,1,1,409.55,4,4,4),(75,'провулок Нижанківського, вул. 6, кв. 247','Alias itaque quasi necessitatibus. Adipisci doloribus quia nemo nemo assumenda. Tenetur quod deleniti eos tempore. Vel earum accusantium ipsum. Dolores facere impedit vitae fugit.',21,102,1,1,191.81,4,4,8),(76,'проспект Вічева, вул. 78, кв. 57','Quo velit dolores ex. Aut provident fugiat sunt rem pariatur sit. Reprehenderit aut architecto pariatur dolore quia omnis distinctio.',15,71,1,1,853.78,4,4,8),(77,'площа Стрийська, вул. 156, кв. 120','Consectetur nam quas eos. Officiis nostrum inventore voluptas quia quaerat aperiam at. Consectetur soluta aut et. Similique ipsam optio cumque ab provident optio.',25,125,1,1,623.63,4,4,1),(78,'вул. Молодіжна, вул. 4, кв. 140','Hic sapiente sed eos. Animi velit quaerat. Sit eligendi deleniti totam nihil ut cumque qui. Commodi sed quo id ut ut quisquam.',4,20,1,1,327.94,4,4,4),(79,'провулок Ліста, вул. 6, кв. 46','Ea dolores atque voluptates fuga. Saepe omnis non nesciunt. Ea est quam et corporis est odio. Necessitatibus ex repellat.',19,92,1,1,712.81,4,4,9),(80,'вулиця Молодіжна, вул. 09, кв. 269','Expedita aperiam est nam rem velit veritatis. Reiciendis dolor natus sed quidem. Ex excepturi provident voluptatibus.',7,32,1,1,492.19,4,4,7),(81,'пров. Рудного, вул. 8, кв. 430','Illo in provident. Iure fugit quasi sed quod ducimus. Eveniet voluptatem quasi distinctio libero.',18,88,1,1,255.28,4,4,7),(82,'провулок Нижанківського, вул. 07, кв. 270','Libero delectus accusantium dolore. Molestias velit sint dignissimos aut perferendis excepturi. Velit maxime placeat voluptatem quos perspiciatis.',8,39,1,1,302.25,4,4,7),(83,'пров. Вічева, вул. 9, кв. 26','Est enim molestiae corrupti aut qui voluptatem. Similique pariatur atque non illo maxime. Molestiae quisquam cupiditate qui qui odit similique.',21,104,1,1,986.82,4,4,8),(84,'вулиця Городоцька, вул. 145, кв. 27','Eos quisquam nesciunt voluptates ut. Qui odio doloribus. Nulla accusantium ad reiciendis explicabo. Iure voluptatem ut atque dolores pariatur. Consequatur rem quae ipsa repellendus autem.',22,110,1,1,217.62,4,4,6),(85,'пл. Стрийська, вул. 7, кв. 444','Consequuntur earum exercitationem voluptatem cumque ratione rerum quam. Totam velit ducimus laboriosam et porro et. Eaque reprehenderit possimus odit suscipit perferendis aut.',21,103,1,1,493.48,4,4,8),(86,'проспект Вічева, вул. 8, кв. 51','Iusto ut autem voluptatibus est culpa. Laudantium consequatur voluptas quia. Odio quas dolor. Quaerat voluptate aperiam praesentium. Nisi est dolores dolores.',16,79,1,1,623.25,4,4,10),(87,'пр. Нижанківського, вул. 5, кв. 4','Rem exercitationem odio magnam. Ut nesciunt porro ullam dolore harum qui. Molestiae qui placeat.',21,103,1,1,325.32,4,4,9),(88,'вул. Стрийська, вул. 74, кв. 465','Et non provident id quia fuga aut quam. Iste fuga quia fugiat qui aspernatur qui consectetur. Inventore sit veniam dolores laudantium quia.',13,63,1,1,355.74,4,4,10),(89,'вул. Городоцька, вул. 68, кв. 472','Consectetur reprehenderit expedita possimus excepturi quo nihil voluptas. Eius quaerat suscipit illum. Impedit eveniet eveniet qui laboriosam.',9,43,1,1,987.93,4,4,2),(90,'вул. Молодіжна, вул. 176, кв. 157','Repudiandae aut tenetur ipsa. Rerum tempora alias. Quibusdam officiis et sit voluptas accusantium perferendis quam.',6,27,1,1,545.53,4,4,6),(91,'проспект Вічева, вул. 163, кв. 366','Qui sed voluptatum natus. Distinctio veniam tempore facilis voluptas illo doloribus id. A dolore iusto esse earum velit. Ut vel earum.',5,21,1,1,358.62,4,4,3),(92,'пр. Ліста, вул. 3, кв. 278','Fuga ipsam sit. Saepe consequatur ducimus. Aut cupiditate quo dolores rerum quo nesciunt. Error reiciendis dolorem quidem ratione quis non officiis. Ipsa qui sequi dolor in eum id incidunt.',2,10,1,1,765.33,4,4,6),(93,'провулок Вічева, вул. 6, кв. 138','Laboriosam alias quos modi saepe et nam iure. At et facere earum rem saepe reiciendis nam. Nihil nemo enim ut fuga soluta libero. Eos eos expedita. Maiores numquam minima sequi est sequi.',20,100,1,1,500.93,4,4,9),(94,'вул. Стрийська, вул. 129, кв. 189','Vero ut deleniti. Consectetur est non laborum voluptas dolorem nisi. Alias modi libero dolore nihil ut aut.',24,119,1,1,747.22,4,5,8),(95,'площа Стрийська, вул. 164, кв. 281','Illo aut officiis est a. Accusamus dolores voluptatem ad non non optio. Amet sint et vel ea qui architecto. Animi enim ut expedita ipsam et praesentium vel. Alias aut qui voluptas quam aut dolore.',9,44,1,1,546.73,4,5,4),(96,'проспект Вічева, вул. 1, кв. 329','Laboriosam aliquam similique doloremque blanditiis eaque. Autem et eveniet enim velit asperiores. Consequatur nihil ut. Dolorum officiis maiores.',7,33,1,1,284.29,4,5,6),(97,'вул. Староміська, вул. 183, кв. 231','Debitis qui sed. Facere sit omnis aliquid libero nostrum non nobis. Voluptatem est dicta et. Voluptatum nostrum natus ex amet tenetur pariatur.',14,68,1,1,747.37,4,5,3),(98,'вул. Молодіжна, вул. 30, кв. 399','Sunt molestias voluptate praesentium consectetur deserunt. At rem eum itaque molestiae. Laboriosam dolores illo quis commodi.',5,24,1,1,821.15,4,5,10),(99,'пр. Нижанківського, вул. 104, кв. 383','Dolor error quam. Voluptas esse modi non. Odit modi autem et inventore quia optio quisquam.',7,33,1,1,871.66,4,5,7),(100,'площа Вузька, вул. 8, кв. 65','Sunt dolor ipsa ex assumenda dignissimos perspiciatis. Officiis consequatur facilis explicabo ut enim laborum. Dolorum est voluptatibus. Excepturi commodi reprehenderit non sed ut quia. Tenetur nisi voluptatem doloribus.',13,62,1,1,702.21,4,5,7),(101,'пров. Вічева, вул. 8, кв. 339','Ea ut et eum ipsum libero. Unde iusto in voluptates qui magni. Error saepe ullam corrupti.',21,104,1,1,763.43,4,5,8),(102,'проспект Рудного, вул. 164, кв. 52','A vel officia expedita. Officiis eos atque quae aliquam et non. Minus blanditiis quos id. Suscipit voluptas enim sunt molestias pariatur.',12,56,1,1,598.23,4,5,2),(103,'провулок Ліста, вул. 125, кв. 349','Repudiandae dolor rerum inventore doloribus totam ut iusto. Ea unde velit molestiae ex nostrum. Aut quaerat non et qui. Nobis inventore libero.',8,38,1,1,217.08,4,5,2),(104,'проспект Вічева, вул. 6, кв. 243','Optio nihil maiores deleniti. Quos rerum deleniti. Quaerat aut vero et eum id aut et. Incidunt illum necessitatibus expedita temporibus laudantium.',2,7,1,1,348.81,4,5,8),(105,'пров. Вічева, вул. 39, кв. 245','Libero ratione quia molestiae reprehenderit quam ut. Sit tempore qui sed repudiandae ipsa. Dolor velit quaerat asperiores asperiores rerum est. Doloremque nobis dolor officia et ut blanditiis. Omnis tenetur quia voluptatum.',16,76,1,1,708.84,4,5,5),(106,'площа Староміська, вул. 71, кв. 471','Quaerat non perspiciatis eum. Quas voluptatum earum. Placeat nisi reprehenderit doloremque. Quo perspiciatis magnam et quia fugit quo amet. Et omnis ad debitis aut est a.',17,82,1,1,310.7,4,5,5),(107,'пров. Нижанківського, вул. 131, кв. 378','Accusantium amet exercitationem. Quisquam voluptate dolores veritatis beatae. Et sed cum unde beatae laborum hic. Sit velit dolorem consequatur architecto vel ipsum quia. Iste dolorum et et sed.',21,102,1,1,531.24,4,5,1),(108,'вул. Староміська, вул. 158, кв. 42','Reiciendis quaerat laborum et omnis sed. Sunt nobis et corrupti saepe. Et qui excepturi illum ut quasi.',8,38,1,1,750.54,4,5,1),(109,'вул. Молодіжна, вул. 59, кв. 459','Quia libero sunt sit itaque debitis. Ut dolores ullam facilis earum cupiditate. Inventore non et minus voluptatem voluptatibus omnis perferendis. Ipsam quas sint iste.',12,56,1,1,713.64,4,5,5),(110,'пл. Вузька, вул. 118, кв. 101','Provident commodi qui dolor distinctio. Qui sed perspiciatis aut repellendus qui dolorem consequatur. Voluptatibus quo esse quia. Magnam voluptatem sit quas. Repudiandae labore autem atque veniam assumenda.',5,24,1,1,686.89,4,5,3),(111,'вулиця Стрийська, вул. 55, кв. 196','Architecto et ut. Aspernatur quos earum. Incidunt nulla possimus perferendis nemo quibusdam eum recusandae.',3,11,1,1,585.14,4,5,8),(112,'пр. Рудного, вул. 1, кв. 198','Dolorum asperiores facere nulla accusantium. Et dolorum eius tempore nam. Consectetur labore id quibusdam. Vitae placeat perferendis enim distinctio dolorem ut architecto.',20,98,1,1,638.37,4,5,8),(113,'площа Староміська, вул. 9, кв. 430','Eligendi eum cum excepturi quos cum ab. Quod ab beatae rerum rerum ducimus. Molestiae maxime veritatis commodi. Placeat est dolores.',1,5,1,1,420.63,4,5,9),(114,'площа Вузька, вул. 166, кв. 22','Porro facilis nam illum. Facere voluptas eum. Qui tempore blanditiis. Itaque laboriosam veritatis voluptatem omnis omnis. Nisi praesentium cum.',22,106,1,1,887.01,4,6,10),(115,'вулиця Староміська, вул. 72, кв. 398','Incidunt aspernatur eos atque ea expedita maiores. Voluptas eligendi sed et accusantium omnis voluptas qui. In deleniti eos.',25,124,1,1,727.08,4,6,9),(116,'провулок Ліста, вул. 77, кв. 169','Adipisci laudantium maiores. Aut ipsa et fuga consequuntur enim qui. Voluptatem iure adipisci ut quia cum commodi ullam. Facere laborum quas tenetur corporis. Nihil unde corrupti.',15,73,1,1,255.15,4,6,10),(117,'пров. Ліста, вул. 1, кв. 175','Et ex quidem commodi tempora et natus. Ut ab assumenda accusamus molestiae ab architecto. Temporibus tempore voluptatem reiciendis. Eum incidunt sapiente necessitatibus.',10,126,1,1,589.54,4,6,2),(118,'вул. Городоцька, вул. 5, кв. 437','Error voluptatibus est et voluptatum explicabo et. Dolorem atque possimus qui molestiae iure saepe totam. Hic et dolor unde.',4,20,1,1,318.06,4,6,2),(119,'вулиця Вузька, вул. 118, кв. 6','Qui explicabo in sapiente. Et praesentium temporibus adipisci accusantium rerum qui. Id in molestiae. Sed a accusamus magni nobis alias consectetur. Quia provident veritatis voluptas et.',24,120,1,1,183.65,4,6,2),(120,'площа Городоцька, вул. 120, кв. 36','Voluptas quos modi deleniti unde et. Et id neque sequi natus asperiores. Saepe voluptatem voluptatem sed animi voluptas voluptatem nemo.',14,69,1,1,636.52,4,6,8),(121,'пл. Молодіжна, вул. 7, кв. 232','Iure dolores explicabo nihil quas. Ducimus iste voluptatum omnis. Quia non eum aperiam sed. Molestiae provident officiis perferendis quo porro velit vel.',25,125,1,1,760.32,4,6,3),(122,'проспект Ліста, вул. 23, кв. 165','Sit nulla quae iste excepturi qui. Rerum est atque vel ut. Quos doloremque ea nemo. Deserunt amet culpa laboriosam nostrum consequatur iure et.',13,61,1,1,537.34,4,6,9),(123,'пл. Стрийська, вул. 190, кв. 446','Totam at culpa aliquid. Voluptatem itaque fugit nemo quia architecto recusandae. In distinctio voluptatem et aut quidem in. Labore necessitatibus cupiditate rerum sed.',4,16,1,1,844.84,4,6,2),(124,'пров. Нижанківського, вул. 3, кв. 311','Culpa non similique aut ut molestiae. Cum architecto dignissimos explicabo quis nobis facilis quidem. Non et dolorum aliquam et amet. Ut et provident. Voluptatem et et rem quibusdam repellendus.',15,73,1,1,390.34,4,6,10),(125,'вул. Молодіжна, вул. 112, кв. 442','Aliquam rerum suscipit. Eos et autem. Officiis neque quia nihil. Perferendis consequatur velit vel quo aut.',23,111,1,1,902.12,4,6,10),(126,'пл. Стрийська, вул. 0, кв. 290','Omnis consectetur consequatur officiis. Rerum at sed est sit minus. Nostrum autem sint quaerat consectetur. Dignissimos et voluptatibus id repellat.',17,82,1,1,548.54,4,6,3),(127,'площа Зелена, вул. 138, кв. 353','Tempore et totam. Officiis architecto rerum cupiditate. Adipisci est maiores vel eveniet. Ut quia qui natus inventore et eius. Ut optio earum voluptas qui dolor suscipit.',22,107,1,1,850.67,4,6,4),(128,'вул. Молодіжна, вул. 0, кв. 198','Iste quia aut dolor consequuntur qui deserunt fugiat. Qui eveniet deserunt nemo qui sit et eos. Nulla labore est natus.',23,111,1,1,205.09,4,6,7),(129,'вулиця Вузька, вул. 3, кв. 16','Quisquam sunt atque. Odit omnis saepe. Voluptatem laboriosam velit.',17,84,1,1,867.47,4,6,1),(130,'пл. Вузька, вул. 155, кв. 339','Et est quia cumque possimus ratione hic non. Perferendis sed repellat repellat maiores sint est. Distinctio deleniti voluptatem. Reprehenderit qui ipsam repudiandae. Necessitatibus eaque itaque.',20,98,1,1,646.5,4,6,5),(131,'вулиця Вузька, вул. 150, кв. 12','Cupiditate sed vero ea qui ut. Sint occaecati vero rerum. Dolorum deleniti voluptas nisi. Ullam repellendus quasi sunt aut nobis. Et eligendi aliquid sint ut.',21,102,1,1,557.17,4,6,4),(132,'вулиця Городоцька, вул. 52, кв. 207','Ut enim maxime. Et sint laboriosam inventore ad. Et tenetur magni. Nesciunt excepturi molestias laborum modi.',21,104,1,1,420.72,4,6,5),(133,'пл. Молодіжна, вул. 6, кв. 427','Odio animi voluptatem. Quia id dolore explicabo voluptatem consequuntur nihil dolore. Corporis debitis velit. Eligendi commodi et dolores et eum ipsam officia.',13,64,1,5,763.76,4,6,9),(134,'пров. Нижанківського, вул. 133, кв. 334','Aut dolor itaque nihil sed. Quisquam deserunt amet ad ut. Fuga optio cupiditate eaque reiciendis. Ducimus tempore magnam.',10,47,1,1,517.79,4,3,7),(135,'пл. Стрийська, вул. 3, кв. 35','Et at deleniti eum delectus. Fugit amet error amet. Animi tenetur illo. Pariatur enim omnis incidunt dolor deserunt.',5,22,1,1,345.58,4,7,1);
/*!40000 ALTER TABLE `flat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ordering`
--

DROP TABLE IF EXISTS `ordering`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ordering` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `flat_id` int DEFAULT NULL,
  `start_date` date NOT NULL,
  `month_count` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `flat_id` (`flat_id`),
  CONSTRAINT `ordering_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ordering_ibfk_2` FOREIGN KEY (`flat_id`) REFERENCES `flat` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordering`
--

LOCK TABLES `ordering` WRITE;
/*!40000 ALTER TABLE `ordering` DISABLE KEYS */;
INSERT INTO `ordering` VALUES (3,3,27,'2025-03-25',-1),(4,2,69,'2025-03-25',6),(5,3,133,'2025-03-25',0),(6,7,27,'2025-03-25',0),(7,2,47,'2025-03-28',-1);
/*!40000 ALTER TABLE `ordering` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `photo`
--

DROP TABLE IF EXISTS `photo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `photo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `flat_id` int DEFAULT NULL,
  `path` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `flat_id` (`flat_id`),
  CONSTRAINT `photo_ibfk_1` FOREIGN KEY (`flat_id`) REFERENCES `flat` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `photo`
--

LOCK TABLES `photo` WRITE;
/*!40000 ALTER TABLE `photo` DISABLE KEYS */;
INSERT INTO `photo` VALUES (8,26,'1015f614-689b-40ee-840c-006359b176fb.jpg'),(9,26,'cd974e62-17eb-441d-a1b7-ee7ea35bbfda.jpg'),(10,26,'3306443f-48e0-474a-b785-066a68fe4e10.jpg'),(11,26,'35ec373a-c29f-4b80-aa3a-3992568b6393.jpg'),(12,27,'caff3fd8-b4fb-469c-a1b9-f6b0f175f21c.jpg'),(13,27,'d69bcb4a-93ec-4acb-8748-09c39968d586.jpg'),(14,27,'fbe3f8ce-7a95-4d25-8577-d00ab58fc485.jpg'),(15,48,'ec19a0f6-e7b3-48b0-9396-7b37d4d4d53a.jpg'),(16,48,'e96b238c-1a9c-4f95-97ae-5951e7c17a71.jpg'),(17,48,'1bf6968b-f242-43cd-a050-174969e5bbbc.jpg'),(18,135,'54341598-bb42-4991-bec3-04d7eca06dda.jpg'),(19,135,'4128f6e8-d789-454b-b1df-5654c55636c8.jpg');
/*!40000 ALTER TABLE `photo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `region`
--

DROP TABLE IF EXISTS `region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `region` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `region`
--

LOCK TABLES `region` WRITE;
/*!40000 ALTER TABLE `region` DISABLE KEYS */;
INSERT INTO `region` VALUES (1,'Автономна Республіка Крим'),(2,'Вінницька область'),(3,'Волинська область'),(4,'Дніпропетровська область'),(5,'Донецька область'),(6,'Житомирська область'),(7,'Закарпатська область'),(8,'Запорізька область'),(9,'Івано-Франківська область'),(10,'Київська область'),(11,'Кіровоградська область'),(12,'Луганська область'),(13,'Львівська область'),(14,'Миколаївська область'),(15,'Одеська область'),(16,'Полтавська область'),(17,'Рівненська область'),(18,'Сумська область'),(19,'Тернопільська область'),(20,'Харківська область'),(21,'Херсонська область'),(22,'Хмельницька область'),(23,'Черкаська область'),(24,'Чернівецька область'),(25,'Чернігівська область');
/*!40000 ALTER TABLE `region` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `from_user_id` int DEFAULT NULL,
  `to_user_id` int DEFAULT NULL,
  `rating` int NOT NULL,
  `text` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `from_user_id` (`from_user_id`),
  KEY `to_user_id` (`to_user_id`),
  CONSTRAINT `review_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `ordering` (`id`) ON DELETE CASCADE,
  CONSTRAINT `review_ibfk_2` FOREIGN KEY (`from_user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `review_ibfk_3` FOREIGN KEY (`to_user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES (1,3,3,2,5,'чудова квартира','2025-03-25 04:42:54'),(2,3,3,2,4,'норм.','2025-03-25 04:46:34'),(3,5,3,6,4,'cghjgjkhklkljl','2025-03-25 08:22:51'),(4,6,7,2,3,'так собі','2025-03-25 12:39:09'),(5,7,2,3,4,'smth','2025-03-25 15:41:47'),(6,7,2,3,5,'okay','2025-03-25 15:42:15');
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status`
--

DROP TABLE IF EXISTS `status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status`
--

LOCK TABLES `status` WRITE;
/*!40000 ALTER TABLE `status` DISABLE KEYS */;
INSERT INTO `status` VALUES (1,'Активний'),(2,'Архів'),(3,'Здається'),(4,'Відгук Клієнта'),(5,'Відгук Орендодавця');
/*!40000 ALTER TABLE `status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `login` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `fio` varchar(255) NOT NULL,
  `city_id` int DEFAULT NULL,
  `region_id` int DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(255) DEFAULT NULL,
  `user_rating` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `city_id` (`city_id`),
  KEY `region_id` (`region_id`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `city` (`id`) ON DELETE CASCADE,
  CONSTRAINT `user_ibfk_2` FOREIGN KEY (`region_id`) REFERENCES `region` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (2,'user1','$2a$10$fpBnwRGVCm2hz82I3k4cxefMcwVmBq02HXEQ93t9l21KPCTSNHJ7y','Іван Петренко',41,9,'1990-05-15','user1@example.com','USER',4),(3,'user2','$2a$10$dP74tK1CcB41iJlwQWBNuu6Ah.ak6v7MlVE3epqYp5DZDuEsArLMu','Марина Коваль',6,2,'1985-09-23','user2@example.com','USER',4.5),(4,'user3','$2a$10$1N60DcPSiOmVpvOW8eVQG.fcDAFZvXa.7owxRi65HOmVqaHAdonWW','Олег Сидоренко',17,4,'1995-07-10','user3@example.com','USER',3),(5,'user4','$2a$10$fjRlkA.Co.y92kFbx4rZSeq5HJOl.zVdBghyi4rmuo7TbI0/pwwQ6','Наталія Шевченко',29,6,'2002-12-05','user4@example.com','USER',3),(6,'user5','$2a$10$c4XXhULT5TU6YpLAI2QD4OWc/GabDKVMBt0lEdDdlB7o6LvRfp0ce','Андрій Бондаренко',77,16,'1988-04-18','user5@example.com','USER',4),(7,'user7','$2a$10$03fab0bRf2N39GPqohfTUuqe8pzeXvjEZiGfX4ZtjQafWHNTR1qC.','fefew fewfw sdv',86,18,'2001-03-25','user7@gmail.com','USER',3);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-25 18:08:35
