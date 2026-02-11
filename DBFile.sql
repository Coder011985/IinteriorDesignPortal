CREATE DATABASE  IF NOT EXISTS `interior_design` /*!40100 DEFAULT CHARACTER SET utf8 */;
USE `interior_design`;
-- MySQL dump 10.13  Distrib 5.6.17, for Win32 (x86)
--
-- Host: localhost    Database: interior_design
-- ------------------------------------------------------
-- Server version	5.6.22-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin_login`
--

DROP TABLE IF EXISTS `admin_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admin_login` (
  `aid` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `dt` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`aid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_login`
--

LOCK TABLES `admin_login` WRITE;
/*!40000 ALTER TABLE `admin_login` DISABLE KEYS */;
INSERT INTO `admin_login` VALUES (1,'admin','admin','admin@gmail.com','04/10/2015');
/*!40000 ALTER TABLE `admin_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bid_master`
--

DROP TABLE IF EXISTS `bid_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bid_master` (
  `bid_id` int(11) NOT NULL AUTO_INCREMENT,
  `post_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `bid_amount` int(11) DEFAULT NULL,
  `dt` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`bid_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bid_master`
--

LOCK TABLES `bid_master` WRITE;
/*!40000 ALTER TABLE `bid_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `bid_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrier_job_application_master`
--

DROP TABLE IF EXISTS `carrier_job_application_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `carrier_job_application_master` (
  `cja_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `resume_upload` varchar(300) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `dt` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`cja_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrier_job_application_master`
--

LOCK TABLES `carrier_job_application_master` WRITE;
/*!40000 ALTER TABLE `carrier_job_application_master` DISABLE KEYS */;
INSERT INTO `carrier_job_application_master` VALUES (1,1,'resume/bgBT.jpg',1,'04/Oct/15');
/*!40000 ALTER TABLE `carrier_job_application_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrier_master`
--

DROP TABLE IF EXISTS `carrier_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `carrier_master` (
  `id_carrier` int(11) NOT NULL AUTO_INCREMENT,
  `company` varchar(100) DEFAULT NULL,
  `job_titel` varchar(50) DEFAULT NULL,
  `position` varchar(50) DEFAULT NULL,
  `vacancy` text,
  `exprience` varchar(50) DEFAULT NULL,
  `discription` text,
  `status` tinyint(1) DEFAULT NULL,
  `dt` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_carrier`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrier_master`
--

LOCK TABLES `carrier_master` WRITE;
/*!40000 ALTER TABLE `carrier_master` DISABLE KEYS */;
INSERT INTO `carrier_master` VALUES (1,'SD GROUP INTERIOR','INTERIOR DESIGNER','JUNIOR DESIGNER','3','0-1 YEAR','We are Interior Designing firm based in Ahmedabad. we are looking for Fresh or Experienced Interior Designer for our Ahmedabad office. Interested candidates send mail or call for Interview.',1,'04/Oct/15'),(2,'RAS INTERIOR PVT LTD','INTERIOR DESIGNER','SENIOR DESIGNER','2','3-5 YEARS','We are an interior designing firm and we required a person for making 3 D drawings of our projects. Interested person may contact us on our mail address below.',1,'04/Oct/15');
/*!40000 ALTER TABLE `carrier_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category_master`
--

DROP TABLE IF EXISTS `category_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `category_master` (
  `cat_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`cat_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category_master`
--

LOCK TABLES `category_master` WRITE;
/*!40000 ALTER TABLE `category_master` DISABLE KEYS */;
INSERT INTO `category_master` VALUES (1,'Cabin Furniture'),(2,'Conference Zone'),(3,'Exterior Fassard Work'),(4,'False Ceiling'),(5,'Flooring'),(6,'Modular Kitchens'),(7,'Open Office Furniture'),(8,'Seating Systems'),(10,'Storage and Pedestals'),(11,'Partition System');
/*!40000 ALTER TABLE `category_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `city_master`
--

DROP TABLE IF EXISTS `city_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `city_master` (
  `city_id` int(11) NOT NULL AUTO_INCREMENT,
  `state_id` int(11) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`city_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `city_master`
--

LOCK TABLES `city_master` WRITE;
/*!40000 ALTER TABLE `city_master` DISABLE KEYS */;
INSERT INTO `city_master` VALUES (1,1,'HIMATNAGAR'),(2,1,'AHMEDABAD'),(3,1,'RAJKOT');
/*!40000 ALTER TABLE `city_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client_acc_detail`
--

DROP TABLE IF EXISTS `client_acc_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `client_acc_detail` (
  `cad_id` int(11) NOT NULL AUTO_INCREMENT,
  `c_name` varchar(45) DEFAULT NULL,
  `c_titel` varchar(45) DEFAULT NULL,
  `c_about` text,
  `c_website` varchar(250) DEFAULT NULL,
  `c_logo` varchar(250) DEFAULT NULL,
  `c_panno` varchar(20) DEFAULT NULL,
  `c_paypal_acc` varchar(100) DEFAULT NULL,
  `u_date` varchar(45) DEFAULT NULL COMMENT 'Update Date',
  PRIMARY KEY (`cad_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client_acc_detail`
--

LOCK TABLES `client_acc_detail` WRITE;
/*!40000 ALTER TABLE `client_acc_detail` DISABLE KEYS */;
/*!40000 ALTER TABLE `client_acc_detail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_master`
--

DROP TABLE IF EXISTS `contact_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contact_master` (
  `contact_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `website` varchar(100) DEFAULT NULL,
  `msg` text,
  `dt` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`contact_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_master`
--

LOCK TABLES `contact_master` WRITE;
/*!40000 ALTER TABLE `contact_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `design_contact_master`
--

DROP TABLE IF EXISTS `design_contact_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `design_contact_master` (
  `dcontact_id` int(11) NOT NULL AUTO_INCREMENT,
  `designer_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `deg_id` int(11) DEFAULT NULL,
  `contact_no` varchar(15) DEFAULT NULL,
  `alert_new_design` varchar(10) DEFAULT NULL,
  `ddetailcomfirm` varchar(45) DEFAULT NULL,
  `message` text,
  `dt` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`dcontact_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `design_contact_master`
--

LOCK TABLES `design_contact_master` WRITE;
/*!40000 ALTER TABLE `design_contact_master` DISABLE KEYS */;
INSERT INTO `design_contact_master` VALUES (1,7,1,1,'9409544924','Yes','Yes','I am intrested in your design and  i like your work please contact me....','05/Oct/15');
/*!40000 ALTER TABLE `design_contact_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `design_content_master`
--

DROP TABLE IF EXISTS `design_content_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `design_content_master` (
  `dc_id` int(11) NOT NULL AUTO_INCREMENT,
  `deg_id` int(11) DEFAULT NULL,
  `image` varchar(250) DEFAULT NULL,
  `caption` varchar(250) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`dc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `design_content_master`
--

LOCK TABLES `design_content_master` WRITE;
/*!40000 ALTER TABLE `design_content_master` DISABLE KEYS */;
INSERT INTO `design_content_master` VALUES (4,7,'userupload/pics1.jpg','Purple Cabin Furniture',1),(5,7,'userupload/sp1.jpg','White Cabin Furniture',1),(6,7,'userupload/so--27cc8f225-a86a-4caf-84ce-d24d71a3b509.jpg','Grey Cabin Furniture',1);
/*!40000 ALTER TABLE `design_content_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `design_master`
--

DROP TABLE IF EXISTS `design_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `design_master` (
  `deg_id` int(11) NOT NULL AUTO_INCREMENT,
  `cat_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `d_image` varchar(250) DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `discription` varchar(1000) DEFAULT NULL,
  `ppsf` varchar(100) DEFAULT NULL COMMENT 'Price Per Squere Foot',
  `dt` varchar(50) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`deg_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `design_master`
--

LOCK TABLES `design_master` WRITE;
/*!40000 ALTER TABLE `design_master` DISABLE KEYS */;
INSERT INTO `design_master` VALUES (6,1,1,'userupload/3.jpg','Sai Conference Zone','Hello','3200','05/Oct/15',1),(7,1,1,'userupload/4.jpg','Office Furniture','This is Good Design.','3500','05/Oct/15',1),(8,2,1,'userupload/img.jpg','BREAKOUT ZONE SEATING','Easy plug and play wire management. Aesthetically soothing with minimalistic & functional design','5500','05/Oct/15',1),(9,1,1,'userupload/pics1.jpg','Training And Multipurpose','conference tables personifies simplicity, clarity, lightness, functionality and the era of hi-tech connectivity. Features: Maximised interaction with optiomised space usage.','4000','05/Oct/15',1);
/*!40000 ALTER TABLE `design_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faq_master`
--

DROP TABLE IF EXISTS `faq_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faq_master` (
  `faq_id` int(11) NOT NULL AUTO_INCREMENT,
  `faq_que` text,
  `faq_ans` text,
  `status` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`faq_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faq_master`
--

LOCK TABLES `faq_master` WRITE;
/*!40000 ALTER TABLE `faq_master` DISABLE KEYS */;
INSERT INTO `faq_master` VALUES (1,'I AM DOING A SCHOOL PROJECT. WHERE CAN I GET INFORMATION ON A CAREER IN INTERIOR DESIGN?','You’ve come to the right place. This Web site covers all aspects of careers in interior design, from considering whether it’s the right profession for you to licensing and professional organizations. There are many links to other Web sites that may also be helpful.',1),(2,'WHAT IS THE DIFFERENCE BETWEEN A DECORATOR AND AN INTERIOR DESIGNER?','While interior decorating is an important aspect of interior design, interior design encompasses a much greater scope of practice and professionalism. Interior decorating is the application of finishes, i.e., wallpaper, fabrics, furniture, etc. An interior designer is a professional who identifies, researches and creatively solves problems to interpret the function and quality of the interior environment. A designer is responsible for performing services relative to interior spaces, including programming, design analysis, space planning and aesthetics, using specialized knowledge of interior construction, building codes, equipment, materials and furnishings. Designers are formally trained to prepare drawings and documents relative to the design of interior spaces in order to enhance and protect the health, safety and welfare of the public.',1),(3,'HOW CAN I DECIDE ON THE BEST INTERIOR DESIGN SCHOOL FOR ME?','Deciding on what type of interior design education you would like to pursue is a big challenge. There are so many different types of programs: two years, three years, four years or more, big universities, and private art schools. Before you can make these big decisions, you really should start at square one. Do some investigating: Find out what sort of design they specialize in, who are they accredited by and what that means, how much the program costs, etc. Then, set up an appointment with a faculty member. This is a surefire way to decide whether or not a program is right for you. Ask the faculty member about the types of classes that are offered, the teaching philosophy of the department, what percentage of graduates actually pursue interior design and what types of jobs they have landed. Arming yourself with all the details is the best way to make an informed decision!',1),(4,'WHAT DOES ACCREDITATION MEAN?','In the United States and Canada, accreditation is the voluntary self-regulation process used by colleges, schools and universities, and by specific academic programs like interior design, to maintain high-quality education. Accreditation replaces the government regulation of education found in most other countries around the world. Accreditation is carried out by private, nonprofit organizations formed for this purpose.',1),(5,'DO I HAVE TO USE A DESIGNER’S SERVICES FOR EVERYTHING, OR JUST AS NEEDED?','Every Designer works differently. We are happy to work with you as a consultant and you can either use us for the entire process, or simply for consulting and advice, allowing you to make your own purchases.',1),(6,'WHY DO I NEED AN INTERIOR DESIGNER IF I ALREADY HAVE AN ARCHITECT?','Architects and Interior Designers work very differently. Most Architects work with structure and building design and prefer not to work with details of interiors, such as kitchen and bath design, custom cabinetry and built-ins, color schemes, flooring specifications, and wall and window treatments. Designers can create a master plan for the interior of your entire home or office, which can be implemented in stages, as your budget allows. The ideal design team consists of both an Architect and an Interior Designer in order to cover all aspects of your internal and external spaces.',1),(7,'WHY DO YOU HAVE AN HOURLY FEE AND A MARK-UP ON THE PRODUCT?','The design fee is for design concepts, solutions to the problems, and advice on any purchases. When a product is ordered through the Designer, there is a great deal of time spent on producing purchase orders, ordering cuttings of fabrics, and wall-coverings from current stock for approval. Additionally, time is spent on coordinating deliveries and generally ensuring that the whole process runs smoothly until the item is delivered to the client. The mark-up covers this entire process and assures the clients’ peace of mind.',1),(8,'HIRING AN INTERIOR DESIGNER: HOW DOES IT WORK?','All designers work differently. At BGDB Interior Design, first a phone conversation will help us evaluate your project, and if we may be of help. We then offer a no-charge initial design consultation. In this meeting Breeze will walk through your home or business with you, and speak with you about the specific needs of your interior design or construction project. No actual design is done in this meeting, just an evaluation of the project scope and your particular needs and timing. You can review her portfolio, and learn more about specific projects in the portfolio. After this meeting, a design fee proposal will be sent to you for your review.',1),(9,'CAN I SEE SAMPLES OF YOUR WORK?','The Interiors page on this site has a good sampling of our home design work. Feel free to contact Breeze to see more images of other projects. And please consider following us on Facebook, Twitter and Pinterest!',1),(10,'WHERE DO YOU GET YOUR FURNITURE?','We purchase product from a variety of sources. The Washington Design Center is a great resource to designers. We also use local stores, showrooms, and retail locations, as well as online and catalogue retailers. If our clients have sources that they prefer to work with, we are more than happy to do so. We also work with local custom upholstery and drapery workrooms.',1),(11,'DO WE NEED TO USE YOUR CONTRACTOR OR ARCHITECT?','No. BGDB will work with your builder, or tradespeople. We are more than happy to refer you to those who can help as well. You will not pay us for construction related labor, that is between you and your contractor.',1);
/*!40000 ALTER TABLE `faq_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback_master`
--

DROP TABLE IF EXISTS `feedback_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedback_master` (
  `feedback_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `subject` varchar(50) DEFAULT NULL,
  `message` text,
  `dt` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`feedback_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback_master`
--

LOCK TABLES `feedback_master` WRITE;
/*!40000 ALTER TABLE `feedback_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news_master`
--

DROP TABLE IF EXISTS `news_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news_master` (
  `news_id` int(11) NOT NULL AUTO_INCREMENT,
  `ntype` varchar(50) DEFAULT NULL,
  `news_titel` text,
  `news` text,
  `dt` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`news_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news_master`
--

LOCK TABLES `news_master` WRITE;
/*!40000 ALTER TABLE `news_master` DISABLE KEYS */;
INSERT INTO `news_master` VALUES (1,'DESIGNING','NEW DESIGNING LAUNCH','News Kitchen interior Design is Launch. Please Visit Gallery.','04/Oct/15'),(2,'CARRIER ','NEW JOB POST FOR INTERIOR DESIGNER','Classic Interior is Post for New Job for Interior Designer.','04/Oct/15');
/*!40000 ALTER TABLE `news_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_tabel`
--

DROP TABLE IF EXISTS `order_tabel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `order_tabel` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `clint_id` int(11) DEFAULT NULL,
  `price` varchar(45) DEFAULT NULL,
  `dt` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_tabel`
--

LOCK TABLES `order_tabel` WRITE;
/*!40000 ALTER TABLE `order_tabel` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_tabel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `page_listing_data`
--

DROP TABLE IF EXISTS `page_listing_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `page_listing_data` (
  `id_page_listing_data` int(11) NOT NULL AUTO_INCREMENT,
  `page_for` varchar(45) DEFAULT NULL,
  `page_name` varchar(45) DEFAULT NULL,
  `tblname` text,
  `tbl_coloms` text,
  `tbl_idcolom` text,
  `tbl_currentpage` text,
  `tbl_editpage` text,
  PRIMARY KEY (`id_page_listing_data`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `page_listing_data`
--

LOCK TABLES `page_listing_data` WRITE;
/*!40000 ALTER TABLE `page_listing_data` DISABLE KEYS */;
INSERT INTO `page_listing_data` VALUES (1,'Admin','Category','category_master','*','cat_id','index.php?page=Category','index.php?page=Category&mode=Edit'),(2,'Admin','Subcategory','subcategory_master','*','subcat_id','index.php?page=Subcategory','index.php?page=Subcategory&mode=Edit'),(3,'Admin','ClintAccount','client_acc_detail','*','cad_id','index.php?page=ClintAccount','#'),(4,'Admin','UserAccount','user_account_deatail_master','*','uad_id','index.php?page=UserAccount','#'),(5,'Admin','News','news_master','*','news_id','index.php?page=News','index.php?page=News&mode=Edit'),(6,'Admin','Career','carrier_master','*','id_carrier','index.php?page=Career','index.php?page=Career&mode=Edit'),(7,'Admin','Feedback','feedback_master','*','feedback_id','index.php?page=Feedback','index.php?page=Feedback&mode=Edit'),(8,'Admin','State','state_master','*','state_id','index.php?page=State','index.php?page=State&mode=Edit'),(9,'Admin','CareerApplication','carrier_job_application_master','*','cja_id','index.php?page=CareerApplication','#'),(10,'Admin','City','city_master','*','city_id','index.php?page=City','index.php?page=City&mode=Edit'),(11,'Admin','UserRole','usertype_master','*','ut_id','index.php?page=UserRole','index.php?page=UserRole&mode=Edit'),(12,'Admin','FAQs','faq_master','*','faq_id','index.php?page=FAQs','index.php?page=FAQs&mode=Edit'),(13,'Admin','Registration','registration_master','*','user_id','index.php?page=Registration','#'),(14,'User','Design','design_master','*','deg_id','index.php?page=Design','#'),(15,'User','DesignContent','design_content_master','*','dc_id','index.php?page=DesignContent','#'),(16,'Clint','PostProject','post_project_master','*','post_id','index.php?page=PostProject','index.php?page=PostProject&mode=Edit');
/*!40000 ALTER TABLE `page_listing_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `page_master`
--

DROP TABLE IF EXISTS `page_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `page_master` (
  `page_id` int(11) NOT NULL AUTO_INCREMENT,
  `page_order` int(11) DEFAULT NULL,
  `user_type` varchar(45) DEFAULT NULL,
  `page_menu_name` varchar(45) DEFAULT NULL,
  `page_php_name` text,
  `page_php_add_name` text,
  `page_link` text,
  PRIMARY KEY (`page_id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `page_master`
--

LOCK TABLES `page_master` WRITE;
/*!40000 ALTER TABLE `page_master` DISABLE KEYS */;
INSERT INTO `page_master` VALUES (1,0,'Admin1','Login','Login.php','Login.php','index.php'),(2,2,'Admin','Category','A_AllListData.php','A_AddCategory.php','index.php?page=Category'),(3,3,'Admin1','Subcategory','A_AllListData.php','A_AddSubCategory.php','index.php?page=Subcategory'),(4,4,'Admin','ClintAccount','A_AllListData.php','#','index.php?page=ClintAccount'),(5,5,'Admin','UserAccount','A_AllListData.php','#','index.php?page=UserAccount'),(6,6,'Admin','News','A_AllListData.php','A_AddNewsMaster.php','index.php?page=News'),(7,7,'Admin','Career','A_AllListData.php','A_AddCareerMaster.php','index.php?page=Career'),(8,9,'Admin','Feedback','A_AllListData.php','#','index.php?page=Feedback'),(9,10,'Admin','State','A_AllListData.php','A_AddStateMaster.php','index.php?page=State'),(10,8,'Admin','CareerApplication','A_AllListData.php','#','index.php?page=CareerApplication'),(11,11,'Admin','City','A_AllListData.php','A_AddCityMaster.php','index.php?page=City'),(12,12,'Admin1','UserRole','A_AllListData.php','A_AddUserRoleMaster.php','index.php?page=UserRole'),(13,13,'Admin','FAQs','A_AllListData.php','A_AddFAQsMaster.php','index.php?page=FAQs'),(14,14,'Admin','Registration','A_AllListData.php','#','index.php?page=Registration'),(15,1,'Admin','Dashboard','Home.php','#','index.php?page=Dashboard'),(16,1,'Visiter','Home','Home.php','#','index.php'),(17,2,'Visiter','About','About.php','#','index.php?page=About'),(18,8,'Visiter','Contact','Contact.php','#','index.php?page=Contact'),(19,3,'Visiter','Gallary','Gallary.php','#','index.php?page=Gallary'),(20,0,'Visiter','GallaryDetail','GallaryDetail.php','#','index.php?page=GallaryDetail'),(21,4,'Visiter','Project','Project.php','#','index.php?page=Project'),(22,5,'Visiter','Carrer','Career.php','#','index.php?page=Carrer'),(23,0,'Visiter','CarrerDetails','CareerDetails.php','#','index.php?page=CarrerDetails'),(24,6,'Visiter','OurClints','OurClints.php','#','index.php?page=OurClints'),(25,7,'Visiter','FAQs','FAQs.php','#','index.php?page=FAQs'),(26,1,'User','Design','U_AllListData.php','U_AddDesign.php','index.php?page=Design'),(27,2,'User','DesignContent','U_AllListData.php','U_AddDesignContent.php','index.php?page=DesignContent'),(28,3,'User','EditProfile','EditProfile.php','#','index.php?page=EditProfile'),(29,1,'Clint','EditProfile','EditProfile.php','#','index.php?page=EditProfile'),(30,4,'User','ChagePassword','ChagePassword.php','#','ndex.php?page=ChagePassword'),(31,2,'Clint','ChagePassword','ChagePassword.php','#','ndex.php?page=ChagePassword'),(32,5,'User','Feedback','FeedBack.php','#','index.php?page=Feedback'),(33,3,'Clint','Feedback','FeedBack.php','#','index.php?page=Feedback'),(34,6,'User','Inbox','U_Inbox.php','#','index.php?page=Inbox'),(35,7,'User','UserAccount','U_AccountInformation.php','#','index.php?page=UserAccount'),(36,8,'Visiter','Query','PostQuery.php','#','index.php?page=Query'),(37,9,'Visiter','QueryList','QueryList.php','#','index.php?page=QueryList'),(38,10,'Visiter','QueryAns','QueryListAns.php','#','index.php?page=QueryAns'),(39,11,'Visiter','ProjectDetail','ProjectDetail.php','#','index.php?page=ProjectDetail'),(40,4,'Clint','PostProject','U_AllListData.php','C_PostProject.php','index.php?page=PostProject'),(41,12,'Visiter','RegisterForm','Registration.php','#','index.php?page=RegisterForm'),(42,13,'Visiter','Login','Login.php','#','index.php?page=Login');
/*!40000 ALTER TABLE `page_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_project_master`
--

DROP TABLE IF EXISTS `post_project_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `post_project_master` (
  `post_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `cad_id` int(11) DEFAULT NULL,
  `project_title` varchar(100) DEFAULT NULL,
  `budgect` varchar(50) DEFAULT NULL,
  `project_discription` text,
  `attachment` varchar(300) DEFAULT NULL,
  `duration` varchar(30) DEFAULT NULL,
  `start_date` varchar(50) DEFAULT NULL,
  `last_date` varchar(50) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `dt` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_project_master`
--

LOCK TABLES `post_project_master` WRITE;
/*!40000 ALTER TABLE `post_project_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `post_project_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `q_answer_master`
--

DROP TABLE IF EXISTS `q_answer_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `q_answer_master` (
  `q_ans_id` int(11) NOT NULL AUTO_INCREMENT,
  `query_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `answer` text,
  `date` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`q_ans_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `q_answer_master`
--

LOCK TABLES `q_answer_master` WRITE;
/*!40000 ALTER TABLE `q_answer_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `q_answer_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `query_master`
--

DROP TABLE IF EXISTS `query_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `query_master` (
  `query_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `cat_id` int(11) DEFAULT NULL,
  `subject` varchar(50) DEFAULT NULL,
  `message` text,
  `date` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`query_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `query_master`
--

LOCK TABLES `query_master` WRITE;
/*!40000 ALTER TABLE `query_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `query_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registration_master`
--

DROP TABLE IF EXISTS `registration_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `registration_master` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `ut_id` int(11) DEFAULT NULL,
  `fname` varchar(45) DEFAULT NULL,
  `lname` varchar(45) DEFAULT NULL,
  `gender` varchar(45) DEFAULT NULL,
  `dob` varchar(45) DEFAULT NULL,
  `uname` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `address` text,
  `city_id` int(11) DEFAULT NULL,
  `state_id` int(11) DEFAULT NULL,
  `contact_no` varchar(15) DEFAULT NULL,
  `squ` text,
  `sans` text,
  `dt` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registration_master`
--

LOCK TABLES `registration_master` WRITE;
/*!40000 ALTER TABLE `registration_master` DISABLE KEYS */;
INSERT INTO `registration_master` VALUES (1,2,'Priyank Kumar','Patel','Male','1/2/2004','prince','123456','priyank.patel00762@gmail.com','HMT',1,1,'09409544924','Who is your Best Friend?','GOOD','04/Oct/15');
/*!40000 ALTER TABLE `registration_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `state_master`
--

DROP TABLE IF EXISTS `state_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `state_master` (
  `state_id` int(11) NOT NULL AUTO_INCREMENT,
  `state` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`state_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `state_master`
--

LOCK TABLES `state_master` WRITE;
/*!40000 ALTER TABLE `state_master` DISABLE KEYS */;
INSERT INTO `state_master` VALUES (1,'GUJARAT'),(2,'MAHARATRA'),(3,'RAJASTHAN');
/*!40000 ALTER TABLE `state_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcategory_master`
--

DROP TABLE IF EXISTS `subcategory_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subcategory_master` (
  `subcat_id` int(11) NOT NULL AUTO_INCREMENT,
  `cat_id` int(11) DEFAULT NULL,
  `subcategory` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`subcat_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcategory_master`
--

LOCK TABLES `subcategory_master` WRITE;
/*!40000 ALTER TABLE `subcategory_master` DISABLE KEYS */;
INSERT INTO `subcategory_master` VALUES (1,1,'PLATEFORM'),(2,1,'TABLE');
/*!40000 ALTER TABLE `subcategory_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_account_deatail_master`
--

DROP TABLE IF EXISTS `user_account_deatail_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_account_deatail_master` (
  `uad_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `uabout` text,
  `uimage` varchar(300) DEFAULT NULL,
  `ubanner` varchar(300) DEFAULT NULL,
  `upanno` varchar(50) DEFAULT NULL,
  `upaypal` varchar(50) DEFAULT NULL,
  `up_date` varchar(50) DEFAULT NULL COMMENT 'Update Date',
  PRIMARY KEY (`uad_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_account_deatail_master`
--

LOCK TABLES `user_account_deatail_master` WRITE;
/*!40000 ALTER TABLE `user_account_deatail_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_account_deatail_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usertype_master`
--

DROP TABLE IF EXISTS `usertype_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usertype_master` (
  `ut_id` int(11) NOT NULL AUTO_INCREMENT,
  `usertype` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ut_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usertype_master`
--

LOCK TABLES `usertype_master` WRITE;
/*!40000 ALTER TABLE `usertype_master` DISABLE KEYS */;
INSERT INTO `usertype_master` VALUES (1,'CLIENT'),(2,'USER');
/*!40000 ALTER TABLE `usertype_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'interior_design'
--

--
-- Dumping routines for database 'interior_design'
--
/*!50003 DROP PROCEDURE IF EXISTS `bid_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `bid_masterAddUpdate`(
	 IN _bid_id int(11),
	 IN _post_id int(11),
	 IN _user_id int(11),
	 IN _bid_amount int(11),
	 IN _dt varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM bid_master 
	WHERE
		bid_id = _bid_id ) THEN 
		UPDATE bid_master SET 
				post_id = _post_id,
				user_id = _user_id,
				bid_amount = _bid_amount,
				dt = _dt
		WHERE
			bid_id = _bid_id ;
	ELSE
		INSERT INTO bid_master( bid_id, post_id, user_id, bid_amount, dt)
		VALUES (_bid_id,_post_id,_user_id,_bid_amount,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `bid_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `bid_masterDelete`(
	 IN _bid_id int(11)
)
BEGIN 

	DELETE FROM bid_master 
	WHERE
			bid_id = _bid_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `carrier_job_application_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `carrier_job_application_masterAddUpdate`(
	 IN _cja_id int(11),
	 IN _user_id int(11),
	 IN _resume_upload varchar(300),
	 IN _status tinyint(1),
	 IN _dt varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM carrier_job_application_master 
	WHERE
		cja_id = _cja_id ) THEN 
		UPDATE carrier_job_application_master SET 
				user_id = _user_id,
				resume_upload = _resume_upload,
				status = _status,
				dt = _dt
		WHERE
			cja_id = _cja_id ;
	ELSE
		INSERT INTO carrier_job_application_master( cja_id, user_id, resume_upload, status, dt)
		VALUES (_cja_id,_user_id,_resume_upload,_status,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `carrier_job_application_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `carrier_job_application_masterDelete`(
	 IN _cja_id int(11)
)
BEGIN 

	DELETE FROM carrier_job_application_master 
	WHERE
			cja_id = _cja_id ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `carrier_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `carrier_masterAddUpdate`(
	 IN _id_carrier int(11),
	 IN _company varchar(100),
	 IN _job_titel varchar(50),
	 IN _position varchar(50),
	 IN _vacancy text,
	 IN _exprience varchar(50),
	 IN _discription text,
	 IN _status tinyint(1),
	 IN _dt varchar(45)
)
BEGIN 

	IF EXISTS(SELECT * FROM carrier_master 
	WHERE
		id_carrier = _id_carrier ) THEN 
		UPDATE carrier_master SET 
				company = _company,
				job_titel = _job_titel,
				position = _position,
				vacancy = _vacancy,
				exprience = _exprience,
				discription = _discription,
				status = _status,
				dt = _dt
		WHERE
			id_carrier = _id_carrier ;
	ELSE
		INSERT INTO carrier_master( id_carrier, company, job_titel, position, vacancy, exprience, discription, status, dt)
		VALUES (_id_carrier,_company,_job_titel,_position,_vacancy,_exprience,_discription,_status,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `carrier_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `carrier_masterDelete`(
	 IN _id_carrier int(11)
)
BEGIN 

	DELETE FROM carrier_master 
	WHERE
			id_carrier = _id_carrier;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `category_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `category_masterAddUpdate`(
	 IN _cat_id int(11),
	 IN _category_name varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM category_master 
	WHERE
		cat_id = _cat_id ) THEN 
		UPDATE category_master SET 
				category_name = _category_name
		WHERE
			cat_id = _cat_id ;
	ELSE
		INSERT INTO category_master( cat_id, category_name)
		VALUES (_cat_id,_category_name);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `category_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `category_masterDelete`(
	 IN _cat_id int(11)
)
BEGIN 

	DELETE FROM category_master 
	WHERE
			cat_id = _cat_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `city_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `city_masterAddUpdate`(
	 IN _city_id int(11),
	 IN _state_id int(11),
	 IN _city varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM city_master 
	WHERE
		city_id = _city_id ) THEN 
		UPDATE city_master SET 
				state_id = _state_id,
				city = _city
		WHERE
			city_id = _city_id ;
	ELSE
		INSERT INTO city_master( city_id, state_id, city)
		VALUES (_city_id,_state_id,_city);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `city_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `city_masterDelete`(
	 IN _city_id int(11)
)
BEGIN 

	DELETE FROM city_master 
	WHERE
			city_id = _city_id ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `client_acc_detailAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `client_acc_detailAddUpdate`(
	 IN _cad_id int(11),
	 IN _c_name varchar(45),
	 IN _c_titel varchar(45),
	 IN _c_about text,
	 IN _c_website varchar(250),
	 IN _c_logo varchar(250),
	 IN _c_panno varchar(20),
	 IN _c_paypal_acc varchar(100),
	 IN _u_date varchar(45)
)
BEGIN 

	IF EXISTS(SELECT * FROM client_acc_detail 
	WHERE
		cad_id = _cad_id ) THEN 
		UPDATE client_acc_detail SET 
				c_name = _c_name,
				c_titel = _c_titel,
				c_about = _c_about,
				c_website = _c_website,
				c_logo = _c_logo,
				c_panno = _c_panno,
				c_paypal_acc = _c_paypal_acc,
				u_date = _u_date
		WHERE
			cad_id = _cad_id ;
	ELSE
		INSERT INTO client_acc_detail( cad_id, c_name, c_titel, c_about, c_website, c_logo, c_panno, c_paypal_acc, u_date)
		VALUES (_cad_id,_c_name,_c_titel,_c_about,_c_website,_c_logo,_c_panno,_c_paypal_acc,_u_date);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `client_acc_detailDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `client_acc_detailDelete`(
	 IN _cad_id int(11)
)
BEGIN 

	DELETE FROM client_acc_detail 
	WHERE
			cad_id = _cad_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `contact_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `contact_masterAddUpdate`(
	 IN _contact_id int(11),
	 IN _name varchar(50),
	 IN _email varchar(50),
	 IN _website varchar(100),
	 IN _msg text,
	 IN _dt varchar(45)
)
BEGIN 

	IF EXISTS(SELECT * FROM contact_master 
	WHERE
		contact_id = _contact_id ) THEN 
		UPDATE contact_master SET 
				name = _name,
				email = _email,
				website = _website,
				msg = _msg,
				dt = _dt
		WHERE
			contact_id = _contact_id ;
	ELSE
		INSERT INTO contact_master( contact_id, name, email, website, msg, dt)
		VALUES (_contact_id,_name,_email,_website,_msg,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `contact_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `contact_masterDelete`(
	 IN _contact_id int(11)
)
BEGIN 

	DELETE FROM contact_master 
	WHERE
			contact_id = _contact_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `design_contact_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `design_contact_masterAddUpdate`(
	 IN _dcontact_id int(11),
	 IN _designer_id int(11),
	 IN _user_id int(11),
	 IN _deg_id int(11),
	 IN _contact_no varchar(15),
	 IN _alert_new_design varchar(10),
	 IN _ddetailcomfirm varchar(45),
	 IN _message text,
	 IN _dt varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM design_contact_master 
	WHERE
		dcontact_id = _dcontact_id ) THEN 
		UPDATE design_contact_master SET 
				designer_id = _designer_id,
				user_id = _user_id,
				deg_id = _deg_id,
				contact_no = _contact_no,
				alert_new_design = _alert_new_design,
				ddetailcomfirm = _ddetailcomfirm,
				message = _message,
				dt = _dt
		WHERE
			dcontact_id = _dcontact_id ;
	ELSE
		INSERT INTO design_contact_master( dcontact_id, designer_id, user_id, deg_id, contact_no, alert_new_design, ddetailcomfirm, message, dt)
		VALUES (_dcontact_id,_designer_id,_user_id,_deg_id,_contact_no,_alert_new_design,_ddetailcomfirm,_message,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `design_contact_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `design_contact_masterDelete`(
	 IN _dcontact_id int(11)
)
BEGIN 

	DELETE FROM design_contact_master 
	WHERE
			dcontact_id = _dcontact_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `design_content_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `design_content_masterAddUpdate`(
	 IN _dc_id int(11),
	 IN _deg_id int(11),
	 IN _image varchar(250),
	 IN _caption varchar(250),
	 IN _status tinyint(1)
)
BEGIN 

	IF EXISTS(SELECT * FROM design_content_master 
	WHERE
		dc_id = _dc_id ) THEN 
		UPDATE design_content_master SET 
				deg_id = _deg_id,
				image = _image,
				caption = _caption,
				status = _status
		WHERE
			dc_id = _dc_id ;
	ELSE
		INSERT INTO design_content_master( dc_id, deg_id, image, caption, status)
		VALUES (_dc_id,_deg_id,_image,_caption,_status);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `design_content_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `design_content_masterDelete`(
	 IN _dc_id int(11)
)
BEGIN 

	DELETE FROM design_content_master 
	WHERE
			dc_id = _dc_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `design_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `design_masterAddUpdate`(
	 IN _deg_id int(11),
	 IN _cat_id int(11),
	 IN _user_id int(11),
	 IN _d_image varchar(250),
	 IN _title varchar(50),
	 IN _discription text,
	 IN _ppsf varchar(100),
	 IN _dt varchar(50),
	 IN _status tinyint(1)
)
BEGIN 

	IF EXISTS(SELECT * FROM design_master 
	WHERE
		deg_id = _deg_id ) THEN 
		UPDATE design_master SET 
				cat_id = _cat_id,
				user_id = _user_id,
				d_image = _d_image,
				title = _title,
				discription = _discription,
				ppsf = _ppsf,
				dt = _dt,
				status = _status
		WHERE
			deg_id = _deg_id ;
	ELSE
		INSERT INTO design_master( deg_id, cat_id, user_id, d_image, title, discription, ppsf, dt, status)
		VALUES (_deg_id,_cat_id,_user_id,_d_image,_title,_discription,_ppsf,_dt,_status);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `design_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `design_masterDelete`(
	 IN _deg_id int(11)
)
BEGIN 

	DELETE FROM design_master 
	WHERE
			deg_id = _deg_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `faq_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `faq_masterAddUpdate`(
	 IN _faq_id int(11),
	 IN _faq_que text,
	 IN _faq_ans text,
	 IN _status tinyint(1)
)
BEGIN 

	IF EXISTS(SELECT * FROM faq_master 
	WHERE
		faq_id = _faq_id ) THEN 
		UPDATE faq_master SET 
				faq_que = _faq_que,
				faq_ans = _faq_ans,
				status = _status
		WHERE
			faq_id = _faq_id ;
	ELSE
		INSERT INTO faq_master( faq_id, faq_que, faq_ans, status)
		VALUES (_faq_id,_faq_que,_faq_ans,_status);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `faq_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `faq_masterDelete`(
	 IN _faq_id int(11)
)
BEGIN 

	DELETE FROM faq_master 
	WHERE
			faq_id = _faq_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `feedback_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `feedback_masterAddUpdate`(
	 IN _feedback_id int(11),
	 IN _user_id int(11),
	 IN _subject varchar(50),
	 IN _message text,
	 IN _dt varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM feedback_master 
	WHERE
		feedback_id = _feedback_id ) THEN 
		UPDATE feedback_master SET 
				user_id = _user_id,
				subject = _subject,
				message = _message,
				dt = _dt
		WHERE
			feedback_id = _feedback_id ;
	ELSE
		INSERT INTO feedback_master( feedback_id, user_id, subject, message, dt)
		VALUES (_feedback_id,_user_id,_subject,_message,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `feedback_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `feedback_masterDelete`(
	 IN _feedback_id int(11)
)
BEGIN 

	DELETE FROM feedback_master 
	WHERE
			feedback_id = _feedback_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `news_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `news_masterAddUpdate`(
	 IN _news_id int(11),
	 IN _ntype varchar(50),
	 IN _news_titel text,
	 IN _news text,
	 IN _dt varchar(45)
)
BEGIN 

	IF EXISTS(SELECT * FROM news_master 
	WHERE
		news_id = _news_id ) THEN 
		UPDATE news_master SET 
				ntype = _ntype,
				news_titel = _news_titel,
				news = _news,
				dt = _dt
		WHERE
			news_id = _news_id ;
	ELSE
		INSERT INTO news_master( news_id, ntype, news_titel, news, dt)
		VALUES (_news_id,_ntype,_news_titel,_news,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `news_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `news_masterDelete`(
	 IN _news_id int(11)
)
BEGIN 

	DELETE FROM news_master 
	WHERE
			news_id = _news_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `order_tabelAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `order_tabelAddUpdate`(
	 IN _order_id int(11),
	 IN _clint_id int(11),
	 IN _price varchar(45),
	 IN _dt varchar(45)
)
BEGIN 

	IF EXISTS(SELECT * FROM order_tabel 
	WHERE
		order_id = _order_id ) THEN 
		UPDATE order_tabel SET 
				clint_id = _clint_id,
				price = _price,
				dt = _dt
		WHERE
			order_id = _order_id ;
	ELSE
		INSERT INTO order_tabel( order_id, clint_id, price, dt)
		VALUES (_order_id,_clint_id,_price,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `order_tabelDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `order_tabelDelete`(
	 IN _order_id int(11),
	 IN _clint_id int(11),
	 IN _price varchar(45),
	 IN _dt varchar(45)
)
BEGIN 

	DELETE FROM order_tabel 
	WHERE
			order_id = _order_id ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `post_project_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `post_project_masterAddUpdate`(
	 IN _post_id int(11),
	 IN _user_id int(11),
	 IN _cad_id int(11),
	 IN _project_title varchar(100),
	 IN _budgect varchar(50),
	 IN _project_discription text,
	 IN _attachment varchar(300),
	 IN _duration varchar(30),
	 IN _start_date varchar(50),
	 IN _last_date varchar(50),
	 IN _status tinyint(1),
	 IN _dt varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM post_project_master 
	WHERE
		post_id = _post_id ) THEN 
		UPDATE post_project_master SET 
				user_id = _user_id,
				cad_id = _cad_id,
				project_title = _project_title,
				budgect = _budgect,
				project_discription = _project_discription,
				attachment = _attachment,
				duration = _duration,
				start_date = _start_date,
				last_date = _last_date,
				status = _status,
				dt = _dt
		WHERE
			post_id = _post_id ;
	ELSE
		INSERT INTO post_project_master( post_id, user_id, cad_id, project_title, budgect, project_discription, attachment, duration, start_date, last_date, status, dt)
		VALUES (_post_id,_user_id,_cad_id,_project_title,_budgect,_project_discription,_attachment,_duration,_start_date,_last_date,_status,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `post_project_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `post_project_masterDelete`(
	 IN _post_id int(11)
)
BEGIN 

	DELETE FROM post_project_master 
	WHERE
			post_id = _post_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `query_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `query_masterAddUpdate`(
	 IN _query_id int(11),
	 IN _user_id int(11),
	 IN _cat_id int(11),
	 IN _subject varchar(50),
	 IN _message text,
	 IN _date varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM query_master 
	WHERE
		query_id = _query_id ) THEN 
		UPDATE query_master SET 
				user_id = _user_id,
				cat_id = _cat_id,
				subject = _subject,
				message = _message,
				date = _date
		WHERE
			query_id = _query_id ;
	ELSE
		INSERT INTO query_master( query_id, user_id, cat_id, subject, message, date)
		VALUES (_query_id,_user_id,_cat_id,_subject,_message,_date);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `query_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `query_masterDelete`(
	 IN _query_id int(11)
)
BEGIN 

	DELETE FROM query_master 
	WHERE
			query_id = _query_id ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `q_answer_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `q_answer_masterAddUpdate`(
	 IN _q_ans_id int(11),
	 IN _query_id int(11),
	 IN _user_id int(11),
	 IN _answer text,
	 IN _date varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM q_answer_master 
	WHERE
		q_ans_id = _q_ans_id ) THEN 
		UPDATE q_answer_master SET 
				query_id = _query_id,
				user_id = _user_id,
				answer = _answer,
				date = _date
		WHERE
			q_ans_id = _q_ans_id ;
	ELSE
		INSERT INTO q_answer_master( q_ans_id, query_id, user_id, answer, date)
		VALUES (_q_ans_id,_query_id,_user_id,_answer,_date);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `q_answer_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `q_answer_masterDelete`(
	 IN _q_ans_id int(11)
)
BEGIN 

	DELETE FROM q_answer_master 
	WHERE
			q_ans_id = _q_ans_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `registration_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `registration_masterAddUpdate`(
	 IN _user_id int(11),
	 IN _ut_id int(11),
	 IN _fname varchar(45),
	 IN _lname varchar(45),
	 IN _gender varchar(45),
	 IN _dob varchar(45),
	 IN _uname varchar(45),
	 IN _password varchar(45),
	 IN _email varchar(45),
	 IN _address text,
	 IN _city_id int(11),
	 IN _state_id int(11),
	 IN _contact_no varchar(15),
	 IN _squ text,
	 IN _sans text,
	 IN _dt varchar(45)
)
BEGIN 

	IF EXISTS(SELECT * FROM registration_master 
	WHERE
		user_id = _user_id ) THEN 
		UPDATE registration_master SET 
				ut_id = _ut_id,
				fname = _fname,
				lname = _lname,
				gender = _gender,
				dob = _dob,
				uname = _uname,
				password = _password,
				email = _email,
				address = _address,
				city_id = _city_id,
				state_id = _state_id,
				contact_no = _contact_no,
				squ = _squ,
				sans = _sans,
				dt = _dt
		WHERE
			user_id = _user_id ;
	ELSE
		INSERT INTO registration_master( user_id, ut_id, fname, lname, gender, dob, uname, password, email, address, city_id, state_id, contact_no, squ, sans, dt)
		VALUES (_user_id,_ut_id,_fname,_lname,_gender,_dob,_uname,_password,_email,_address,_city_id,_state_id,_contact_no,_squ,_sans,_dt);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `registration_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `registration_masterDelete`(
	 IN _user_id int(11)
)
BEGIN 

	DELETE FROM registration_master 
	WHERE
			user_id = _user_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `state_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `state_masterAddUpdate`(
	 IN _state_id int(11),
	 IN _state varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM state_master 
	WHERE
		state_id = _state_id ) THEN 
		UPDATE state_master SET 
				state = _state
		WHERE
			state_id = _state_id ;
	ELSE
		INSERT INTO state_master( state_id, state)
		VALUES (_state_id,_state);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `state_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `state_masterDelete`(
	 IN _state_id int(11)
)
BEGIN 

	DELETE FROM state_master 
	WHERE
			state_id = _state_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `subcategory_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `subcategory_masterAddUpdate`(
	 IN _subcat_id int(11),
	 IN _cat_id int(11),
	 IN _subcategory varchar(45)
)
BEGIN 

	IF EXISTS(SELECT * FROM subcategory_master 
	WHERE
		subcat_id = _subcat_id ) THEN 
		UPDATE subcategory_master SET 
				cat_id = _cat_id,
				subcategory = _subcategory
		WHERE
			subcat_id = _subcat_id ;
	ELSE
		INSERT INTO subcategory_master( subcat_id, cat_id, subcategory)
		VALUES (_subcat_id,_cat_id,_subcategory);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `subcategory_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `subcategory_masterDelete`(
	 IN _subcat_id int(11)
)
BEGIN 

	DELETE FROM subcategory_master 
	WHERE
			subcat_id = _subcat_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `usertype_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `usertype_masterAddUpdate`(
	 IN _ut_id int(11),
	 IN _usertype varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM usertype_master 
	WHERE
		ut_id = _ut_id ) THEN 
		UPDATE usertype_master SET 
				usertype = _usertype
		WHERE
			ut_id = _ut_id ;
	ELSE
		INSERT INTO usertype_master( ut_id, usertype)
		VALUES (_ut_id,_usertype);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `usertype_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `usertype_masterDelete`(
	 IN _ut_id int(11)
)
BEGIN 

	DELETE FROM usertype_master 
	WHERE
			ut_id = _ut_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `user_account_deatail_masterAddUpdate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `user_account_deatail_masterAddUpdate`(
	 IN _uad_id int(11),
	 IN _user_id int(11),
	 IN _uabout text,
	 IN _uimage varchar(300),
	 IN _ubanner varchar(300),
	 IN _upanno varchar(50),
	 IN _upaypal varchar(50),
	 IN _up_date varchar(50)
)
BEGIN 

	IF EXISTS(SELECT * FROM user_account_deatail_master 
	WHERE
		uad_id = _uad_id ) THEN 
		UPDATE user_account_deatail_master SET 
				user_id = _user_id,
				uabout = _uabout,
				uimage = _uimage,
				ubanner = _ubanner,
				upanno = _upanno,
				upaypal = _upaypal,
				up_date = _up_date
		WHERE
			uad_id = _uad_id ;
	ELSE
		INSERT INTO user_account_deatail_master( uad_id, user_id, uabout, uimage, ubanner, upanno, upaypal, up_date)
		VALUES (_uad_id,_user_id,_uabout,_uimage,_ubanner,_upanno,_upaypal,_up_date);

	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `user_account_deatail_masterDelete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `user_account_deatail_masterDelete`(
	 IN _uad_id int(11)
)
BEGIN 

	DELETE FROM user_account_deatail_master 
	WHERE
			uad_id = _uad_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2015-10-05 23:26:53
