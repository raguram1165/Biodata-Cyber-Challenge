-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: biodata_cyber_event
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `biodata`
--

DROP TABLE IF EXISTS `biodata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biodata` (
  `id` int NOT NULL AUTO_INCREMENT,
  `participant_id` int NOT NULL,
  `position_desired` varchar(150) DEFAULT NULL,
  `biodata_name` varchar(150) DEFAULT NULL,
  `sex` varchar(20) DEFAULT NULL,
  `city_address` text,
  `provincial_address` text,
  `telephone` varchar(50) DEFAULT NULL,
  `cell_phone` varchar(50) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `place_of_birth` varchar(150) DEFAULT NULL,
  `civil_status` varchar(50) DEFAULT NULL,
  `citizenship` varchar(100) DEFAULT NULL,
  `height` varchar(30) DEFAULT NULL,
  `weight` varchar(30) DEFAULT NULL,
  `religion` varchar(100) DEFAULT NULL,
  `spouse_name` varchar(150) DEFAULT NULL,
  `spouse_occupation` varchar(150) DEFAULT NULL,
  `children_name` text,
  `children_date_of_birth` text,
  `father_name` varchar(150) DEFAULT NULL,
  `father_occupation` varchar(150) DEFAULT NULL,
  `mother_name` varchar(150) DEFAULT NULL,
  `mother_occupation` varchar(150) DEFAULT NULL,
  `parent_address` text,
  `languages` text,
  `emergency_contact` varchar(150) DEFAULT NULL,
  `emergency_address_phone` text,
  `elementary_school` varchar(200) DEFAULT NULL,
  `elementary_year` varchar(20) DEFAULT NULL,
  `high_school` varchar(200) DEFAULT NULL,
  `high_school_year` varchar(20) DEFAULT NULL,
  `college` varchar(500) DEFAULT NULL,
  `college_year` varchar(20) DEFAULT NULL,
  `degree_received` varchar(200) DEFAULT NULL,
  `special_skills` text,
  `company_1` varchar(200) DEFAULT NULL,
  `position_1` varchar(150) DEFAULT NULL,
  `employment_1_from` varchar(50) DEFAULT NULL,
  `employment_1_to` varchar(50) DEFAULT NULL,
  `company_2` varchar(200) DEFAULT NULL,
  `position_2` varchar(150) DEFAULT NULL,
  `employment_2_from` varchar(50) DEFAULT NULL,
  `employment_2_to` varchar(50) DEFAULT NULL,
  `reference_1_name` varchar(150) DEFAULT NULL,
  `reference_1_company` varchar(200) DEFAULT NULL,
  `reference_1_position` varchar(150) DEFAULT NULL,
  `reference_1_contact` varchar(50) DEFAULT NULL,
  `reference_2_name` varchar(150) DEFAULT NULL,
  `reference_2_company` varchar(200) DEFAULT NULL,
  `reference_2_position` varchar(150) DEFAULT NULL,
  `reference_2_contact` varchar(50) DEFAULT NULL,
  `res_cert_no` varchar(100) DEFAULT NULL,
  `res_cert_issued_at` varchar(150) DEFAULT NULL,
  `res_cert_issued_on` varchar(50) DEFAULT NULL,
  `sss` varchar(100) DEFAULT NULL,
  `tin` varchar(100) DEFAULT NULL,
  `nbi_no` varchar(100) DEFAULT NULL,
  `passport_no` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_biodata_participant` (`participant_id`),
  CONSTRAINT `fk_biodata_participant` FOREIGN KEY (`participant_id`) REFERENCES `participants` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biodata`
--

LOCK TABLES `biodata` WRITE;
/*!40000 ALTER TABLE `biodata` DISABLE KEYS */;
INSERT INTO `biodata` VALUES (20,21,'Cyber Security Intern','Karthik Raj',NULL,'Chengalpattu, Tamil Nadu',NULL,NULL,NULL,'karthik.raj@example.com','2004-01-09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Sunrise Engineering College',NULL,'B.E. Cyber Security','JavaScript, Problem Solving',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(21,22,'Marine Engineer','Vishnu Prasad Menon',NULL,'14 Marine Drive Rd., Ernakulam, Kochi, Kerala',NULL,NULL,NULL,'vishnu.menon.sample@email.com','1994-12-04',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Cochin University of Science and',NULL,'B.Tech Marine Engineering','Marine propulsion systems, engine maintenance, STCW certified, safety compliance',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(22,23,'Civil Engineer','Arun Kumar Reddy',NULL,'Flat 302, Sri Sai Residency, Kukatpally, Hyderabad, Telangana',NULL,NULL,NULL,'arun.reddy.sample@email.com','1993-09-18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Jawaharlal Nehru Technological',NULL,'B.Tech Civil Engineering','AutoCAD, STAAD.Pro, site supervision, project estimation, quality control',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(23,24,'Senior Graphic Designer','Bharath Krishnan Pillai',NULL,'19 Pattom Palace Rd., Thiruvananthapuram, Kerala',NULL,NULL,NULL,'bharath.pillai.sample@email.com','1993-03-21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Higher',NULL,'Bachelor of Fine Arts – Visual Communication','Adobe Illustrator, Photoshop, InDesign, brand identity design, motion graphics',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(24,25,'Human Resources Manager','Priya Ramesh Nair',NULL,'27 Indiranagar 100 Feet Rd., Bengaluru, Karnataka',NULL,NULL,NULL,'priya.nair.sample@email.com','1992-02-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Higher Secondary,',NULL,'MBA – Human Resource Management','Talent acquisition, HRIS (SAP SuccessFactors), employee relations, policy design',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(25,26,'Mechanical Engineer','Sanjay Varma Kota',NULL,'21 Dwaraka Nagar, Visakhapatnam, Andhra Pradesh',NULL,NULL,NULL,'sanjay.varma.sample@email.com','1991-10-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Andhra University, Visakhapatnam',NULL,'B.Tech Mechanical Engineering','SolidWorks, CNC programming, production planning, Six Sigma (Green Belt)',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(26,27,'Clinical Pharmacist','Swathi Reddy Chowdary',NULL,'8 Renigunta Rd., Tirupati, Andhra Pradesh',NULL,NULL,NULL,'swathi.chowdary.sample@email.com','1995-08-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Sri Padmavathi School of Pharmacy,',NULL,'Doctor of Pharmacy (Pharm.D)','Clinical pharmacology, drug interaction review, patient counseling, hospital pharmacy management',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(27,28,'Cyber Security Intern','Priya Sharma',NULL,'Puducherry',NULL,NULL,NULL,'priya.sharma@example.com','2005-03-21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ABC Engineering College',NULL,'B.E. Cyber Security','Python, Communication, Problem Solving',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(28,29,'Cyber Security Intern','Arjun Kumar',NULL,'Chennai, Tamil Nadu',NULL,NULL,NULL,'arjun.kumar@example.com','2004-06-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ABC Institute of Technology',NULL,'B.E. Cyber Security','Python, Java, HTML, CSS, JavaScript, Cyber Security fundamentals, Web Development',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(29,30,'Secondary School Teacher –','Meenakshi Sundaram',NULL,'8 Anna Nagar Main Rd., Madurai, Tamil Nadu',NULL,NULL,NULL,'meenakshi.sundaram.sample@email.com','1990-07-24',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Madurai Kamaraj University',NULL,'B.Sc. Mathematics, B.Ed.','Curriculum planning, classroom management, remedial teaching, exam evaluation',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:14'),(30,31,'Bank Probationary Officer','Lakshmi Gowda',NULL,'6 Vontikoppal, Mysuru, Karnataka',NULL,NULL,NULL,'lakshmi.gowda.sample@email.com','1996-01-29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'University of Mysore',NULL,'B.Com, MBA – Finance','Core banking systems, loan processing, financial analysis, customer relationship management',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(31,32,'Registered Nurse','Divya Bhaskaran',NULL,'33 RS Puram, Coimbatore, Tamil Nadu',NULL,NULL,NULL,'divya.bhaskaran.sample@email.com','1997-04-16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'PSG College of Nursing, Coimbatore',NULL,'B.Sc. Nursing','Patient care, IV therapy certified, ICU nursing, electronic medical records (EMR)',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(32,33,'Software Engineer','Karthik Subramaniam',NULL,'12 Gandhi Nagar 2nd St., Adyar, Chennai, Tamil Nadu',NULL,NULL,NULL,'karthik.subramaniam.sample@email.com','1995-06-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Anna University, Chennai',NULL,'B.E. Computer Science and Engineering','Java, Python, Spring Boot, AWS, Agile project management',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(33,34,'Cyber Security Intern','Divya Krishnan',NULL,'Coimbatore, Tamil Nadu',NULL,NULL,NULL,'divya.krishnan@example.com','2004-09-07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ABC Engineering College',NULL,'B.E. Cyber Security','Linux, Communication, Research',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(34,35,'Cyber Security Intern','Rahul Anand',NULL,'Madurai, Tamil Nadu',NULL,NULL,NULL,'rahul.anand@example.com','2004-12-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ABC Engineering College',NULL,'B.E. Computer Science','Database Management, Teamwork',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(35,36,'Hotel Operations Manager','Anand Prabhu Shenoy',NULL,'23 Kadri Hills, Mangaluru, Karnataka',NULL,NULL,NULL,'anand.shenoy.sample@email.com','1990-05-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Manipal Academy of Higher',NULL,'Bachelor of Hotel Management','Front office operations, revenue management, staff training, guest relations, Opera PMS',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(36,37,'Architect','Deepika Warrier',NULL,'9 Round East, Thrissur, Kerala',NULL,NULL,NULL,'deepika.warrier.sample@email.com','1994-10-29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'College of Engineering Trivandrum',NULL,'Bachelor of Architecture (B.Arch)','AutoCAD, Revit, SketchUp, sustainable design, project coordination',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(37,38,'Agricultural Extension Officer','Manoj Kumar Halli',NULL,'14 P.J. Extension, Davangere, Karnataka',NULL,NULL,NULL,'manoj.halli.sample@email.com','1992-07-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'University of Agricultural Sciences,',NULL,'B.Sc. Agriculture','Crop management, soil testing, farmer training, government scheme implementation',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(38,39,'Data Analyst','Naveen Chowdary Yalamanchili',NULL,'Plot 45, Mangalagiri, Guntur District, Andhra Pradesh',NULL,NULL,NULL,'naveen.yalamanchili.sample@email.com','1997-02-26',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Vellore Institute of Technology',NULL,'B.Tech Computer Science (Data Science specialization)','Python, SQL, Power BI, Tableau, machine learning fundamentals, statistical analysis',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:15'),(39,40,'Branch Manager','Revathi Ganesan',NULL,'11 Fairlands, Salem, Tamil Nadu',NULL,NULL,NULL,'revathi.ganesan.sample@email.com','1989-12-01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Bharathiar University, Coimbatore',NULL,'M.Com, CAIIB','Branch operations, credit appraisal, risk management, team leadership',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(40,41,'Speech-Language Pathologist','Anjali Balakrishnan',NULL,'12 Fort Rd., Kannur, Kerala',NULL,NULL,NULL,'anjali.balakrishnan.sample@email.com','1996-03-08',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'All India Institute of Speech and',NULL,'Bachelor of Audiology and Speech-Language Pathology (BASLP)','Speech and language assessment, articulation therapy, pediatric therapy, case documentation',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(41,42,'Mechanical Design Engineer','Harish Venkatesan',NULL,'16 Katpadi Rd., Vellore, Tamil Nadu',NULL,NULL,NULL,'harish.venkatesan.sample@email.com','1994-01-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Higher Secondary,',NULL,'B.Tech Mechanical Engineering','SolidWorks, ANSYS, product design, GD&T;, prototype development',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(42,43,'Automobile Sales Manager','Rajesh Naik Bommidi',NULL,'27 Hanamkonda, Warangal, Telangana',NULL,NULL,NULL,'rajesh.bommidi.sample@email.com','1988-08-02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Kakatiya University, Warangal',NULL,'MBA – Marketing','Sales strategy, dealership operations, team management, CRM software, negotiation',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(43,44,'IT Systems Officer','Sowmya Deshpande',NULL,'5 Vidyanagar, Hubballi, Karnataka',NULL,NULL,NULL,'sowmya.deshpande.sample@email.com','1993-06-19',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Karnataka University, Dharwad',NULL,'B.E. Information Science','Core banking systems, network security, SQL, incident management, ITIL',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(44,45,'Production Supervisor – Textiles','Vignesh Alagappan',NULL,'31 Palayamkottai Rd., Tirunelveli, Tamil Nadu',NULL,NULL,NULL,'vignesh.alagappan.sample@email.com','1991-11-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Anna University Regional Campus,',NULL,'B.Tech Textile Technology','Production planning, quality control, spinning & weaving operations, ERP (SAP) reporting',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(45,46,'Warehouse Supervisor','Manikandan Chandrasekaran',NULL,'49, Adyar, Vellore, Tamil Nadu',NULL,NULL,NULL,'manikandan.chandrasekaran@email.com','1986-09-03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SRM Institute',NULL,'B.E. Computer Science','Network Troubleshooting, Linux, Hardware Repair',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(46,47,'Pharmacist','Kavya Mani',NULL,'102, KK Nagar, Vellore, Tamil Nadu',NULL,NULL,NULL,'kavya.mani@email.com','1995-08-13',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'PSG College of Technology',NULL,'B.Ed','Photoshop, Illustrator, CorelDRAW',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(47,48,'Electrician','Deepa Mani',NULL,'121, T. Nagar, Tirunelveli, Tamil Nadu',NULL,NULL,NULL,'deepa.mani@email.com','1985-11-27',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Loyola College',NULL,'M.A. Psychology','Electrical Wiring, Panel Board Maintenance',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:16'),(48,49,'Mechanical Engineer','Kavya Mani',NULL,'102, KK Nagar, Erode, Tamil Nadu',NULL,NULL,NULL,'kavya.mani@email.com','1985-08-10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'PSG College of Technology',NULL,'M.A. Psychology','Tally, GST Filing, MS Excel',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-08-21 10:39:17');
/*!40000 ALTER TABLE `biodata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `challenge_sessions`
--

DROP TABLE IF EXISTS `challenge_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `challenge_sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `session_token` varchar(100) NOT NULL,
  `started_at` datetime NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_token` (`session_token`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `challenge_sessions`
--

LOCK TABLES `challenge_sessions` WRITE;
/*!40000 ALTER TABLE `challenge_sessions` DISABLE KEYS */;
INSERT INTO `challenge_sessions` VALUES (1,'00c9e94c-a6f4-46c1-a7d1-7e58b074d541','2026-08-21 22:53:38','karthik_raj_04',1,'2026-08-21 22:53:38'),(2,'7f97957c-c004-4fed-84a7-aa3f26c994ad','2026-08-21 23:19:21','vishnu_menon_94',1,'2026-08-21 23:19:21'),(3,'3662bfcc-b890-499e-a6ce-9fa485adf4c3','2026-08-21 23:22:42','arun_reddy_93',1,'2026-08-21 23:22:42'),(4,'801c5aa9-afb5-4b41-83cf-0d0221529215','2026-08-21 23:56:37','vishnu_menon_94',1,'2026-08-21 23:56:37'),(5,'59e9d52f-0948-4535-ac05-86750bbb40f5','2026-08-22 01:08:39','vishnu_menon_94',1,'2026-08-22 01:08:39'),(6,'a377fd91-6a86-4871-bfe3-d60d96efb9d9','2026-08-22 07:40:44','vishnu_menon_94',1,'2026-08-22 07:40:44'),(7,'3d2bb728-3409-491b-abe9-b807a18f18de','2026-08-22 07:59:49',NULL,0,'2026-08-22 07:59:49'),(8,'583d387c-ae49-4eff-b874-d192a0e4e8a4','2026-08-22 08:04:15',NULL,0,'2026-08-22 08:04:15'),(9,'f810f390-1f70-4d35-b98b-b393103ba2ad','2026-08-22 08:18:44','vishnu_menon_94',1,'2026-08-22 08:18:44');
/*!40000 ALTER TABLE `challenge_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_attempts`
--

DROP TABLE IF EXISTS `login_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_attempts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `participant_id` int DEFAULT NULL,
  `username_attempted` varchar(100) DEFAULT NULL,
  `success` tinyint(1) DEFAULT '0',
  `attempted_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `participant_id` (`participant_id`),
  CONSTRAINT `login_attempts_ibfk_1` FOREIGN KEY (`participant_id`) REFERENCES `participants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_attempts`
--

LOCK TABLES `login_attempts` WRITE;
/*!40000 ALTER TABLE `login_attempts` DISABLE KEYS */;
INSERT INTO `login_attempts` VALUES (1,21,'karthik_raj_04',1,'2026-08-21 10:48:36'),(2,21,'karthik_raj_04',1,'2026-08-21 13:14:26'),(3,21,'karthik_raj_04',1,'2026-08-21 13:18:31'),(4,21,'karthik_raj_04',1,'2026-08-21 13:28:00'),(5,21,'karthik_raj_04',0,'2026-08-21 13:40:50'),(6,21,'karthik_raj_04',0,'2026-08-21 13:41:00'),(7,21,'karthik_raj_04',1,'2026-08-21 13:44:44'),(8,21,'karthik_raj_04',1,'2026-08-21 13:55:44'),(9,21,'karthik_raj_04',1,'2026-08-21 14:25:11'),(10,21,'karthik_raj_04',0,'2026-08-21 14:25:48'),(11,21,'karthik_raj_04',1,'2026-08-21 14:25:58'),(12,21,'karthik_raj_04',1,'2026-08-21 15:09:54'),(13,21,'karthik_raj_04',1,'2026-08-21 15:12:59'),(14,21,'karthik_raj_04',1,'2026-08-21 16:21:00'),(15,21,'karthik_raj_04',1,'2026-08-21 16:28:53'),(16,21,'karthik_raj_04',1,'2026-08-21 16:31:37'),(17,21,'karthik_raj_04',1,'2026-08-21 17:24:03'),(18,22,'vishnu_menon_94',1,'2026-08-21 17:49:54'),(19,23,'arun_reddy_93',1,'2026-08-21 17:53:05'),(20,22,'vishnu_menon_94',1,'2026-08-21 18:26:52'),(21,22,'vishnu_menon_94',1,'2026-08-21 19:38:58'),(22,22,'vishnu_menon_94',1,'2026-08-22 02:10:55'),(23,21,'karthik_raj_04',0,'2026-08-22 02:33:13'),(24,21,'karthik_raj_04',1,'2026-08-22 02:33:27'),(25,21,'karthik_raj_04',1,'2026-08-22 02:34:11'),(26,21,'karthik_raj_04',1,'2026-08-22 02:35:06'),(27,22,'vishnu_menon_94',1,'2026-08-22 02:48:54');
/*!40000 ALTER TABLE `login_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `participants`
--

DROP TABLE IF EXISTS `participants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participants` (
  `id` int NOT NULL AUTO_INCREMENT,
  `participant_name` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `challenge_id` varchar(50) NOT NULL,
  `attempt_count` int DEFAULT '0',
  `status` enum('ACTIVE','COMPLETED') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `challenge_started_at` datetime DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `challenge_id` (`challenge_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participants`
--

LOCK TABLES `participants` WRITE;
/*!40000 ALTER TABLE `participants` DISABLE KEYS */;
INSERT INTO `participants` VALUES (21,'Karthik Raj','karthik_raj_04','$2b$10$gZ5Z6cTnxeFr/msjSPkA.esZBbPHqjFbjI/O9hZ4LbDSpmLO8/Wya','BIO-001',1,'ACTIVE','2026-08-21 10:39:14','2026-08-21 22:01:14',NULL),(22,'Vishnu Prasad Menon','vishnu_menon_94','$2b$10$fAHf1TbqpgMoRkuXFyA6Gu6M1.YvqTiM.ZV1VSWxFNQFAV/jYl5jy','BIO-002',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(23,'Arun Kumar Reddy','arun_reddy_93','$2b$10$ip.kT3B2auruG.ho7nnR..ydlrUIE2UkF14Vx58Y.oEZeAj6qTqbK','BIO-003',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(24,'Bharath Krishnan Pillai','bharath_pillai_93','$2b$10$yfWLnHLK/E.2DJw65B9lAe/EoDQQxFry7ag0tSsLgoVujjjjz673K','BIO-004',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(25,'Priya Ramesh Nair','priya_nair_92','$2b$10$qHWmTR5UCm1YFjBJxjzW.eeL1ZopvL4Jd5KMubMap12eIKMZabWw6','BIO-005',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(26,'Sanjay Varma Kota','sanjay_kota_91','$2b$10$ZFOdfK9sd7bDfHV2xUl0o..PJwS1OjXXGY2bSNs7nIHNozwgdGvxq','BIO-006',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(27,'Swathi Reddy Chowdary','swathi_chowdary_95','$2b$10$9OOXu6upyStooMbRagiVqeSF2NvNArxqPs/VoFPbdbMAyBRhEZbhu','BIO-007',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(28,'Priya Sharma','priya_sharma_05','$2b$10$ps1xrvC/8cYWk0PSfBbx7OG8e2jyVdDheD3FHc5wCKDgcVyp/O8uy','BIO-008',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(29,'Arjun Kumar','arjun_kumar_04','$2b$10$F6SjKPVuTTiZSTSVvCNuvuMPWNDtk9t2L/4vuVBSg7OgRAnYKdqZW','BIO-009',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(30,'Meenakshi Sundaram','meenakshi_sundaram_90','$2b$10$FzXX5jt9i/5vld1qXkw30ut9lpijXmhASxT0E8/REy17LhTam/Q82','BIO-010',0,'ACTIVE','2026-08-21 10:39:14',NULL,NULL),(31,'Lakshmi Gowda','lakshmi_gowda_96','$2b$10$RgNXqPg0X/EDPDzZxcuCpuP7r3XtQM4HT5wASqfUYaB0XEhZk.MHG','BIO-011',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(32,'Divya Bhaskaran','divya_bhaskaran_97','$2b$10$xb0MxyO4B5Pnycnz.GlG5eJIlGw0UP53v76fu/.EQl8W5KzVu.QWW','BIO-012',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(33,'Karthik Subramaniam','karthik_subramaniam_95','$2b$10$qRl1rg0M/EAeRsid.N6z.ei5h0xW1S95lz1af.NYv3q0dI7ZpXTSm','BIO-013',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(34,'Divya Krishnan','divya_krishnan_04','$2b$10$8TsI4432LKMnD6F1RjZyVeiQqCi1aHG3OuiuxgFnWY9kLhIzEp8Rm','BIO-014',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(35,'Rahul Anand','rahul_anand_04','$2b$10$ZknLG98UZOF5TS3VzxLozeFRUMEF1MXvYvMa/stvv/c9vu82I7d8G','BIO-015',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(36,'Anand Prabhu Shenoy','anand_shenoy_90','$2b$10$rlt2GndnR1yUJtzhVXjFneyHxds3jokG5z1uj4V2z2Q0H5oLrvOIe','BIO-016',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(37,'Deepika Warrier','deepika_warrier_94','$2b$10$J9T6XMefQtoywJetOtGxnOhzttzIxqIV1mqaFMX4seaG1nb1LVOH6','BIO-017',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(38,'Manoj Kumar Halli','manoj_halli_92','$2b$10$4Ot0tDDvhbR.a.pSCRT1sepRK.vfCNRl8ghDZAVgmvDoKM5.42x5u','BIO-018',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(39,'Naveen Chowdary Yalamanchili','naveen_yalamanchili_97','$2b$10$FlIa3cV1gOUorJfvg0mbLesTKh.09VWGPWgebTuzbdquzYGGGdFRO','BIO-019',0,'ACTIVE','2026-08-21 10:39:15',NULL,NULL),(40,'Revathi Ganesan','revathi_ganesan_89','$2b$10$.jmFpByOKgiIHmv/QwrzuODW0hHGY.9yHt4nhNAnb9Roqwj/dysRK','BIO-020',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(41,'Anjali Balakrishnan','anjali_balakrishnan_96','$2b$10$vvdaKm2NycIFynoEi6q4q.lhchgis7hqJw94lDd8BQq1yG7s.n1BO','BIO-021',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(42,'Harish Venkatesan','harish_venkatesan_94','$2b$10$ku7xo2GUKaaR.pm4SBIWVOpT0Iqb.SyHWmsrLUOxJKBhtbBz.F2gK','BIO-022',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(43,'Rajesh Naik Bommidi','rajesh_bommidi_88','$2b$10$xxR33lHiyAOsTYhXe8hereeu/LBHknPBFexr49WJ2MiC4TKSpfAt6','BIO-023',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(44,'Sowmya Deshpande','sowmya_deshpande_93','$2b$10$LFajbiwoHSTq590o/AJMsuzKjjbzJVVgRyXTPzow0gkTUWUU5mAQa','BIO-024',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(45,'Vignesh Alagappan','vignesh_alagappan_91','$2b$10$KOEQoG182CnAt2UmYCc4lOhqZBnVrl69GybhnPp9hA7CEvKBVbTWm','BIO-025',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(46,'Manikandan Chandrasekaran','manikandan_chandrasekaran_86','$2b$10$yd4mhqbB2VdSTEfhVk0uIOd1I38xjON7kxiAybKEJzuKXILNXxZ6C','BIO-026',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(47,'Kavya Mani','kavya_mani_95','$2b$10$qlF2vI.OtsuYVnTeFtqaZeK6F4Z1KwZFluboxT.JRZGpQrrMPSWN.','BIO-027',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(48,'Deepa Mani','deepa_mani_85','$2b$10$k3Cf7pcNjd44h1Zd3.qlXuYLHVkEywXgX7VbCnpWQzdKM52fwKr1O','BIO-028',0,'ACTIVE','2026-08-21 10:39:16',NULL,NULL),(49,'Kavya Mani','kavya_mani_85','$2b$10$Sz3riNfalIjg2O374Hq4UOFgaXU06/huHGtGIS75ezcUSbvFz/cjO','BIO-029',0,'ACTIVE','2026-08-21 10:39:17',NULL,NULL);
/*!40000 ALTER TABLE `participants` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-22 19:58:12
