-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: trainmanagement
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `BookingID` int NOT NULL AUTO_INCREMENT,
  `UserID` int NOT NULL,
  `TrainID` int NOT NULL,
  `StaffID` int DEFAULT NULL,
  `FromStationID` int NOT NULL,
  `ToStationID` int NOT NULL,
  `BookingDate` datetime DEFAULT NULL,
  `TravelDate` datetime NOT NULL,
  `BookingStatus` enum('Confirmed','Pending','Cancelled') NOT NULL,
  PRIMARY KEY (`BookingID`),
  KEY `UserID` (`UserID`),
  KEY `TrainID` (`TrainID`),
  KEY `FromStationID` (`FromStationID`),
  KEY `ToStationID` (`ToStationID`),
  KEY `StaffID` (`StaffID`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`TrainID`) REFERENCES `train` (`TrainID`),
  CONSTRAINT `booking_ibfk_3` FOREIGN KEY (`FromStationID`) REFERENCES `station` (`StationID`),
  CONSTRAINT `booking_ibfk_4` FOREIGN KEY (`ToStationID`) REFERENCES `station` (`StationID`),
  CONSTRAINT `booking_ibfk_5` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`),
  CONSTRAINT `booking_chk_1` CHECK ((`FromStationID` <> `ToStationID`))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES (1,1,1,NULL,1,2,'2024-04-05 10:30:00','2024-04-08 13:00:00','Confirmed'),(2,2,2,NULL,2,1,'2024-04-06 11:00:00','2024-04-11 15:00:00','Pending'),(3,3,5,22,3,2,'2024-04-07 08:45:00','2024-04-15 12:00:00','Confirmed'),(4,4,12,NULL,2,3,'2024-04-08 08:24:12','2024-04-10 22:00:00','Confirmed'),(5,5,9,NULL,3,1,'2024-04-09 10:17:23','2024-04-15 19:00:00','Pending');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operatingschedule`
--

DROP TABLE IF EXISTS `operatingschedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operatingschedule` (
  `ScheduleID` int NOT NULL AUTO_INCREMENT,
  `TrainID` int NOT NULL,
  `DayOfWeek` enum('Mon','Tue','Wed','Thu','Fri','Sat','Sun') NOT NULL,
  `OperatingTime` time NOT NULL,
  `EndOperatingTime` time NOT NULL,
  PRIMARY KEY (`ScheduleID`),
  UNIQUE KEY `TrainID` (`TrainID`,`DayOfWeek`),
  CONSTRAINT `operatingschedule_ibfk_1` FOREIGN KEY (`TrainID`) REFERENCES `train` (`TrainID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operatingschedule`
--

LOCK TABLES `operatingschedule` WRITE;
/*!40000 ALTER TABLE `operatingschedule` DISABLE KEYS */;
INSERT INTO `operatingschedule` VALUES (1,12,'Mon','08:00:00','19:00:00'),(2,11,'Mon','08:00:00','19:00:00'),(3,10,'Mon','08:00:00','19:00:00'),(4,8,'Mon','08:00:00','19:00:00'),(5,7,'Mon','08:00:00','19:00:00'),(6,1,'Mon','08:00:00','19:00:00'),(7,12,'Tue','08:00:00','19:00:00'),(8,11,'Tue','08:00:00','19:00:00'),(9,10,'Tue','08:00:00','19:00:00'),(10,8,'Tue','08:00:00','19:00:00'),(11,7,'Tue','08:00:00','19:00:00'),(12,1,'Tue','08:00:00','19:00:00'),(13,12,'Wed','08:00:00','19:00:00'),(14,11,'Wed','08:00:00','19:00:00'),(15,10,'Wed','08:00:00','19:00:00'),(16,8,'Wed','08:00:00','19:00:00'),(17,7,'Wed','08:00:00','19:00:00'),(18,1,'Wed','08:00:00','19:00:00'),(19,12,'Thu','08:00:00','19:00:00'),(20,11,'Thu','08:00:00','19:00:00'),(21,10,'Thu','08:00:00','19:00:00'),(22,8,'Thu','08:00:00','19:00:00'),(23,7,'Thu','08:00:00','19:00:00'),(24,1,'Thu','08:00:00','19:00:00'),(25,12,'Fri','08:00:00','19:00:00'),(26,11,'Fri','08:00:00','19:00:00'),(27,10,'Fri','08:00:00','19:00:00'),(28,8,'Fri','08:00:00','19:00:00'),(29,7,'Fri','08:00:00','19:00:00'),(30,1,'Fri','08:00:00','19:00:00'),(31,12,'Sat','08:00:00','19:00:00'),(32,11,'Sat','08:00:00','19:00:00'),(33,10,'Sat','08:00:00','19:00:00'),(34,8,'Sat','08:00:00','19:00:00'),(35,7,'Sat','08:00:00','19:00:00'),(36,1,'Sat','08:00:00','19:00:00'),(37,12,'Sun','08:00:00','19:00:00'),(38,11,'Sun','08:00:00','19:00:00'),(39,10,'Sun','08:00:00','19:00:00'),(40,8,'Sun','08:00:00','19:00:00'),(41,7,'Sun','08:00:00','19:00:00'),(42,1,'Sun','08:00:00','19:00:00'),(65,5,'Mon','20:00:00','07:00:00'),(66,4,'Mon','20:00:00','07:00:00'),(67,3,'Mon','20:00:00','07:00:00'),(68,5,'Tue','20:00:00','07:00:00'),(69,4,'Tue','20:00:00','07:00:00'),(70,3,'Tue','20:00:00','07:00:00'),(71,5,'Wed','20:00:00','07:00:00'),(72,4,'Wed','20:00:00','07:00:00'),(73,3,'Wed','20:00:00','07:00:00'),(74,5,'Thu','20:00:00','07:00:00'),(75,4,'Thu','20:00:00','07:00:00'),(76,3,'Thu','20:00:00','07:00:00'),(77,5,'Fri','20:00:00','07:00:00'),(78,4,'Fri','20:00:00','07:00:00'),(79,3,'Fri','20:00:00','07:00:00'),(81,9,'Mon','00:00:00','23:59:59'),(82,6,'Mon','00:00:00','23:59:59'),(83,2,'Mon','00:00:00','23:59:59'),(84,9,'Tue','00:00:00','23:59:59'),(85,6,'Tue','00:00:00','23:59:59'),(86,2,'Tue','00:00:00','23:59:59'),(87,9,'Wed','00:00:00','23:59:59'),(88,6,'Wed','00:00:00','23:59:59'),(89,2,'Wed','00:00:00','23:59:59'),(90,9,'Thu','00:00:00','23:59:59'),(91,6,'Thu','00:00:00','23:59:59'),(92,2,'Thu','00:00:00','23:59:59'),(93,9,'Fri','00:00:00','23:59:59'),(94,6,'Fri','00:00:00','23:59:59'),(95,2,'Fri','00:00:00','23:59:59'),(96,9,'Sat','00:00:00','23:59:59'),(97,6,'Sat','00:00:00','23:59:59'),(98,2,'Sat','00:00:00','23:59:59');
/*!40000 ALTER TABLE `operatingschedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passenger`
--

DROP TABLE IF EXISTS `passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passenger` (
  `PassengerID` int NOT NULL AUTO_INCREMENT,
  `BookingID` int NOT NULL,
  `SeatID` int NOT NULL,
  `PassengerName` varchar(100) NOT NULL,
  `Age` int DEFAULT NULL,
  `Nationality` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`PassengerID`),
  UNIQUE KEY `SeatID` (`SeatID`,`BookingID`),
  KEY `BookingID` (`BookingID`),
  CONSTRAINT `passenger_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `booking` (`BookingID`),
  CONSTRAINT `passenger_ibfk_2` FOREIGN KEY (`SeatID`) REFERENCES `seat` (`SeatID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passenger`
--

LOCK TABLES `passenger` WRITE;
/*!40000 ALTER TABLE `passenger` DISABLE KEYS */;
INSERT INTO `passenger` VALUES (1,1,1,'Alice Smith',28,'USA'),(2,1,2,'Bob Johnson',32,'Canada'),(3,1,4,'Charlie Lee',40,'UK'),(4,2,5,'Dana Kim',35,'South Korea');
/*!40000 ALTER TABLE `passenger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `route`
--

DROP TABLE IF EXISTS `route`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `route` (
  `RouteID` int NOT NULL AUTO_INCREMENT,
  `TrainID` int NOT NULL,
  `StationID` int NOT NULL,
  `Sequence` int NOT NULL,
  `DepartureTime` time DEFAULT NULL,
  `ArrivalTime` time DEFAULT NULL,
  `DistanceFromPrev` decimal(6,2) DEFAULT NULL,
  PRIMARY KEY (`RouteID`),
  UNIQUE KEY `TrainID` (`TrainID`,`Sequence`),
  KEY `StationID` (`StationID`),
  CONSTRAINT `route_ibfk_1` FOREIGN KEY (`TrainID`) REFERENCES `train` (`TrainID`) ON DELETE CASCADE,
  CONSTRAINT `route_ibfk_2` FOREIGN KEY (`StationID`) REFERENCES `station` (`StationID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `route`
--

LOCK TABLES `route` WRITE;
/*!40000 ALTER TABLE `route` DISABLE KEYS */;
INSERT INTO `route` VALUES (1,1,1,1,'08:00:00','12:10:00',0.00),(2,1,2,2,'08:00:00','10:05:00',120.50),(3,1,3,3,'08:00:00','12:05:00',150.25);
/*!40000 ALTER TABLE `route` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seat`
--

DROP TABLE IF EXISTS `seat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seat` (
  `SeatID` int NOT NULL AUTO_INCREMENT,
  `TrainID` int NOT NULL,
  `CoachNumber` varchar(10) NOT NULL,
  `SeatNumber` int NOT NULL,
  `ClassType` varchar(20) NOT NULL,
  PRIMARY KEY (`SeatID`),
  UNIQUE KEY `TrainID` (`TrainID`,`CoachNumber`,`SeatNumber`),
  CONSTRAINT `seat_ibfk_1` FOREIGN KEY (`TrainID`) REFERENCES `train` (`TrainID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seat`
--

LOCK TABLES `seat` WRITE;
/*!40000 ALTER TABLE `seat` DISABLE KEYS */;
INSERT INTO `seat` VALUES (1,1,'A',1,'First Class'),(2,1,'A',2,'First Class'),(3,1,'A',3,'First Class'),(4,1,'A',4,'First Class'),(5,1,'A',5,'First Class'),(6,1,'A',6,'First Class'),(7,1,'A',7,'First Class'),(8,1,'A',8,'First Class'),(9,1,'A',9,'First Class'),(10,1,'A',10,'First Class'),(11,1,'B',1,'Economy'),(12,1,'B',2,'Economy'),(13,1,'B',3,'Econony'),(14,1,'B',4,'Econony'),(15,1,'B',5,'Econony'),(16,1,'B',6,'Econony'),(17,1,'B',7,'Econony'),(18,1,'B',8,'Econony'),(19,1,'B',9,'Econony'),(20,1,'B',10,'Econony');
/*!40000 ALTER TABLE `seat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `StaffID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `TitleOfCourtesy` varchar(10) DEFAULT NULL,
  `BirthDate` date DEFAULT NULL,
  `HireDate` date NOT NULL,
  `City` varchar(50) DEFAULT NULL,
  `Region` varchar(50) DEFAULT NULL,
  `Country` varchar(50) DEFAULT NULL,
  `StaffStatus` enum('Active','Off-Duty') DEFAULT 'Active',
  `WorkPlace` enum('Train','Station') NOT NULL,
  `PhoneNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`StaffID`),
  UNIQUE KEY `PhoneNumber` (`PhoneNumber`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Quincy','Jones','Mr.','1990-10-21','2016-11-10',NULL,NULL,'USA','Active','Train','017253641'),(2,'Rose','Banks','Ms.','1999-01-31','2016-02-12',NULL,NULL,'USA','Active','Station','016755678'),(3,'Rosie','Spring','Ms.','2000-08-19','2022-04-16',NULL,NULL,'USA','Active','Train','097215677'),(4,'Bob','PuffBalls','Mr.','1995-06-07','2017-07-01',NULL,NULL,'USA','Off-Duty','Train','097245699'),(5,'John','Sanderson','Mr.','1970-08-01','2010-01-25',NULL,NULL,'USA','Active','Train','016780987'),(6,'Marshall','Thompson','Mr.','1980-09-23','2009-09-09',NULL,NULL,'USA','Active','Station','018900921'),(7,'Jen','Anders','Ms.','1996-07-09','2018-01-26',NULL,NULL,'USA','Off-Duty','Station','012685475'),(8,'Manny','Robinson','Mr.','1976-08-19','2005-10-01',NULL,NULL,'USA','Active','Train','017882121'),(9,'Linda','Robinson','Mrs.','1979-05-16','2006-01-12',NULL,NULL,'USA','Active','Train','017654309'),(10,'Stacy','Rawn','Ms.','1990-09-10','2020-01-03',NULL,NULL,'USA','Active','Train','016784520'),(11,'Vinny','Livewire','Mr.','1982-07-18','2014-09-11',NULL,NULL,'USA','Active','Station','092171238'),(12,'Stacy','Morningstar','Ms,','1997-02-28','2023-01-27',NULL,NULL,'USA','Active','Station','016785332'),(13,'Gwen','Jones','Mrs.','1993-09-10','2021-09-10',NULL,NULL,'USA','Active','Station','092875401'),(14,'Maria','Crests','Mrs.','1978-01-20','2001-10-12',NULL,NULL,'USA','Active','Train','018227842'),(15,'Manny','Johnson','Mr.','1988-09-19','2002-02-27',NULL,NULL,'USA','Active','Train','012918201'),(16,'Johnson','Stars','Mr.','1967-12-01','1998-12-29',NULL,NULL,'USA','Active','Station','098909875'),(17,'Johnny','Stars','Mr.','1967-12-01','1998-12-29',NULL,NULL,'USA','Active','Train','012474927'),(18,'Harold','Split','Mr.','1999-03-03','2025-09-30',NULL,NULL,'USA','Active','Train','092898172'),(19,'Manny','Marijuana','Mr.','1989-07-09','2010-09-21',NULL,NULL,'USA','Off-Duty','Train','092475527'),(20,'Jana','Mana','Mrs.','1978-10-10','2010-03-20',NULL,NULL,'USA','Active','Station','091823625'),(21,'Gideon','Blues','Mr.','1988-02-02','2018-09-11',NULL,NULL,'USA','Active','Train','019201832'),(22,'Mary','Mcadams','Ms.','1997-02-28','2024-05-01',NULL,NULL,'USA','Active','Station','016789532'),(23,'Crack','Yu','Mr.','1988-07-31','2025-04-19',NULL,NULL,'USA','Active','Train','019210911'),(24,'Jen','Ny','Mrs.','1971-08-09','2000-03-01',NULL,NULL,'USA','Active','Station','097765432'),(25,'Jones','Smokes','Mr.','1978-09-11','2003-09-01',NULL,NULL,'USA','Active','Train','091827359'),(26,'Moon','McAnderson','Ms.','1998-02-12','2021-07-23',NULL,NULL,'USA','Active','Station','092928237'),(27,'Marie','Stargazer','Ms.','1989-11-20','2014-02-09',NULL,NULL,'USA','Active','Station','016787654'),(28,'Lucifer','Langstrom','Mr.','1981-12-10','2009-01-31',NULL,NULL,'USA','Off-Duty','Train','09218276'),(29,'Ian','Anders','Mr.','1972-04-30','2000-07-09',NULL,NULL,'USA','Active','Station','019237357'),(30,'Christian','Lando','Mr.','1979-08-18','2017-09-22',NULL,NULL,'USA','Active','Train','098763654'),(31,'Linda','Moon','Mrs.','1991-09-12','2020-10-28',NULL,NULL,'USA','Off-Duty','Station','017866543'),(32,'Mia','Crests','Ms.','1988-01-29','2012-09-11',NULL,NULL,'USA','Active','Train','019234528'),(33,'Lancy','Langstrom','Ms.','2005-04-24','2025-07-07',NULL,NULL,'USA','Active','Station','016098725'),(34,'Meal','Armstrong','Mr.','1976-08-19','2019-08-17',NULL,NULL,'USA','Active','Train','097654321'),(35,'Fed','Sheeran','Mrs.','1988-09-10','2018-09-19',NULL,NULL,'USA','Active','Train','019287632'),(36,'Aaron','Robinson','Mr.','1970-05-31','1999-01-30',NULL,NULL,'USA','Active','Train','017625162'),(37,'Manny','Manhalen','Mr.','1984-06-24','2016-01-18',NULL,NULL,'USA','Active','Station','019283189'),(38,'Jake','Doug','Mr.','1989-10-24','2022-05-16',NULL,NULL,'USA','Active','Train','092448899'),(39,'John(Johnathan)','Wilson','Mr.','1963-07-29','1988-01-09',NULL,NULL,'USA','Active','Train','097909876'),(40,'Brick','Thompson','Mr.','1976-09-12','2011-07-23',NULL,NULL,'USA','Active','Train','015661838'),(41,'Flash','Harrison','Mr.','1990-12-12','2019-12-29',NULL,NULL,'USA','Active','Train','016764359'),(42,'Jenny','Skates','Ms.','1995-09-12','2021-06-17',NULL,NULL,'USA','Active','Station','017654666'),(43,'Harry','Hansel','Mr.','1987-10-28','2019-09-17',NULL,NULL,'USA','Active','Train','017899999'),(44,'JP','J.Harris','Mr.','1984-08-19','2020-12-23',NULL,NULL,'USA','Active','Station','018921092'),(45,'Elliot','Gordon','Mr.','1969-10-17','1999-12-30',NULL,NULL,'USA','Active','Train',' 019283993'),(46,'Doug','Wade','Mr.','1988-01-31','2017-09-11',NULL,NULL,'USA','Active','Station','017889128'),(47,'June','Sander','Ms.','1987-10-23','2014-11-09',NULL,NULL,'USA','Off-Duty','Train','018777777'),(48,'May','Tinkerson','Mrs.','1979-09-09','1999-10-20',NULL,NULL,'USA','Active','Station','092909991'),(49,'April','Cogs','Ms.','1996-01-02','2016-08-09',NULL,NULL,'USA','Active','Train','017223332'),(50,'Miles','Thorns','Mr.','1991-02-27','2019-09-28',NULL,NULL,'USA','Active','Station','023888909'),(51,'Lynn','West','Ms.','1995-05-19','2020-03-17',NULL,NULL,'USA','Off-Duty','Station','097897555'),(52,'Lily','McCorvus','Ms.','1999-01-20','2023-09-17',NULL,NULL,'USA','Active','Station','070122321'),(53,'Leslie','Evan','Mr.','1988-07-10','2019-09-10',NULL,NULL,'USA','Active','Station','070899899'),(54,'Neil','McRooney','Mr.','1977-11-20','2017-02-12',NULL,NULL,'USA','Active','Station','012898222'),(55,'Lydia','Carpenter','Mrs.','1970-12-09','2000-10-20',NULL,NULL,'USA','Active','Train','089821123'),(56,'Jay','Stewart','Mr.','1989-07-21','2017-09-29',NULL,NULL,'USA','Active','Train','016897544'),(57,'Ronald','McDonaldo','Mr.','1980-02-20','2004-09-01',NULL,NULL,'USA','Off-Duty','Train','017898221'),(58,'Kevin','DeBurger','Mr.','1980-10-20','2022-10-20',NULL,NULL,'USA','Active','Train','018921232'),(59,'Kevin','DeBrownie','Mr.','1984-04-24','2014-11-12',NULL,NULL,'USA','Active','Train','019293842'),(60,'Nathan','Brown','Mr.','1990-12-09','2022-06-24',NULL,NULL,'USA','Active','Train','092123433');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `station`
--

DROP TABLE IF EXISTS `station`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `station` (
  `StationID` int NOT NULL AUTO_INCREMENT,
  `StationName` varchar(100) NOT NULL,
  `Location` varchar(100) DEFAULT NULL,
  `StationCode` char(10) NOT NULL,
  `PlatformNumber` int DEFAULT NULL,
  PRIMARY KEY (`StationID`),
  UNIQUE KEY `StationCode` (`StationCode`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `station`
--

LOCK TABLES `station` WRITE;
/*!40000 ALTER TABLE `station` DISABLE KEYS */;
INSERT INTO `station` VALUES (1,'New York City Railway','NYC','5LBTZ1',1),(2,'High Railway','Florida','HY7U12',2),(3,'American Railway','CA','FL0SDQ',3);
/*!40000 ALTER TABLE `station` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stationstaffschedule`
--

DROP TABLE IF EXISTS `stationstaffschedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stationstaffschedule` (
  `ScheduleID` int NOT NULL AUTO_INCREMENT,
  `StaffID` int NOT NULL,
  `StationID` int NOT NULL,
  `DayOfWeek` enum('Mon','Tue','Wed','Thu','Fri','Sat','Sun') NOT NULL,
  `StartShift` time NOT NULL,
  `EndShift` time NOT NULL,
  `Position` enum('Manager','Assistant','Ticket Agent') NOT NULL,
  PRIMARY KEY (`ScheduleID`),
  UNIQUE KEY `unique_schedule` (`StaffID`,`StationID`,`DayOfWeek`,`StartShift`,`EndShift`,`Position`),
  KEY `StationID` (`StationID`)
) ENGINE=InnoDB AUTO_INCREMENT=146 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stationstaffschedule`
--

LOCK TABLES `stationstaffschedule` WRITE;
/*!40000 ALTER TABLE `stationstaffschedule` DISABLE KEYS */;
INSERT INTO `stationstaffschedule` VALUES (1,2,1,'Mon','09:00:00','20:00:00','Manager'),(2,2,1,'Tue','09:00:00','20:00:00','Manager'),(3,2,1,'Wed','09:00:00','20:00:00','Manager'),(4,2,1,'Thu','09:00:00','20:00:00','Manager'),(5,2,1,'Fri','09:00:00','20:00:00','Manager'),(6,2,1,'Sat','09:00:00','20:00:00','Manager'),(7,2,1,'Sun','09:00:00','20:00:00','Manager'),(8,6,2,'Mon','09:00:00','20:00:00','Manager'),(9,6,2,'Tue','09:00:00','20:00:00','Manager'),(10,6,2,'Wed','09:00:00','20:00:00','Manager'),(11,6,2,'Thu','09:00:00','20:00:00','Manager'),(12,6,2,'Fri','09:00:00','20:00:00','Manager'),(13,6,2,'Sat','09:00:00','20:00:00','Manager'),(14,6,2,'Sun','09:00:00','20:00:00','Manager'),(15,7,3,'Mon','09:00:00','20:00:00','Manager'),(16,7,3,'Tue','09:00:00','20:00:00','Manager'),(17,7,3,'Wed','09:00:00','20:00:00','Manager'),(18,7,3,'Thu','09:00:00','20:00:00','Manager'),(19,7,3,'Fri','09:00:00','20:00:00','Manager'),(20,7,3,'Sat','09:00:00','20:00:00','Manager'),(21,7,3,'Sun','09:00:00','20:00:00','Manager'),(22,11,1,'Mon','09:00:00','20:00:00','Manager'),(23,11,1,'Tue','09:00:00','20:00:00','Manager'),(24,11,1,'Wed','09:00:00','20:00:00','Manager'),(25,11,1,'Thu','09:00:00','20:00:00','Manager'),(26,11,1,'Fri','09:00:00','20:00:00','Manager'),(27,11,1,'Sat','09:00:00','20:00:00','Manager'),(28,11,1,'Sun','09:00:00','20:00:00','Manager'),(78,12,1,'Mon','20:00:00','07:00:00','Ticket Agent'),(79,12,1,'Tue','20:00:00','07:00:00','Ticket Agent'),(80,12,1,'Wed','20:00:00','07:00:00','Ticket Agent'),(81,12,1,'Thu','20:00:00','07:00:00','Ticket Agent'),(82,12,1,'Fri','20:00:00','07:00:00','Ticket Agent'),(83,12,1,'Sat','20:00:00','07:00:00','Ticket Agent'),(84,12,1,'Sun','20:00:00','07:00:00','Ticket Agent'),(29,13,1,'Mon','09:00:00','20:00:00','Ticket Agent'),(30,13,1,'Tue','09:00:00','20:00:00','Ticket Agent'),(31,13,1,'Wed','09:00:00','20:00:00','Ticket Agent'),(32,13,1,'Thu','09:00:00','20:00:00','Ticket Agent'),(33,13,1,'Fri','09:00:00','20:00:00','Ticket Agent'),(34,13,1,'Sat','09:00:00','20:00:00','Ticket Agent'),(35,13,1,'Sun','09:00:00','20:00:00','Ticket Agent'),(36,16,1,'Mon','09:00:00','20:00:00','Ticket Agent'),(37,16,1,'Tue','09:00:00','20:00:00','Ticket Agent'),(38,16,1,'Wed','09:00:00','20:00:00','Ticket Agent'),(39,16,1,'Thu','09:00:00','20:00:00','Ticket Agent'),(40,16,1,'Fri','09:00:00','20:00:00','Ticket Agent'),(41,16,1,'Sat','09:00:00','20:00:00','Ticket Agent'),(42,16,1,'Sun','09:00:00','20:00:00','Ticket Agent'),(43,20,1,'Mon','09:00:00','20:00:00','Ticket Agent'),(44,20,1,'Tue','09:00:00','20:00:00','Ticket Agent'),(45,20,1,'Wed','09:00:00','20:00:00','Ticket Agent'),(46,20,1,'Thu','09:00:00','20:00:00','Ticket Agent'),(47,20,1,'Fri','09:00:00','20:00:00','Ticket Agent'),(48,20,1,'Sat','09:00:00','20:00:00','Ticket Agent'),(49,20,1,'Sun','09:00:00','20:00:00','Ticket Agent'),(50,22,2,'Mon','09:00:00','20:00:00','Ticket Agent'),(51,22,2,'Tue','09:00:00','20:00:00','Ticket Agent'),(52,22,2,'Wed','09:00:00','20:00:00','Ticket Agent'),(53,22,2,'Thu','09:00:00','20:00:00','Ticket Agent'),(54,22,2,'Fri','09:00:00','20:00:00','Ticket Agent'),(55,22,2,'Sat','09:00:00','20:00:00','Ticket Agent'),(56,22,2,'Sun','09:00:00','20:00:00','Ticket Agent'),(57,24,2,'Mon','09:00:00','20:00:00','Ticket Agent'),(58,24,2,'Tue','09:00:00','20:00:00','Ticket Agent'),(59,24,2,'Wed','09:00:00','20:00:00','Ticket Agent'),(60,24,2,'Thu','09:00:00','20:00:00','Ticket Agent'),(61,24,2,'Fri','09:00:00','20:00:00','Ticket Agent'),(62,24,2,'Sat','09:00:00','20:00:00','Ticket Agent'),(63,24,2,'Sun','09:00:00','20:00:00','Ticket Agent'),(64,26,3,'Mon','09:00:00','20:00:00','Ticket Agent'),(65,26,3,'Tue','09:00:00','20:00:00','Ticket Agent'),(66,26,3,'Wed','09:00:00','20:00:00','Ticket Agent'),(67,26,3,'Thu','09:00:00','20:00:00','Ticket Agent'),(68,26,3,'Fri','09:00:00','20:00:00','Ticket Agent'),(69,26,3,'Sat','09:00:00','20:00:00','Ticket Agent'),(70,26,3,'Sun','09:00:00','20:00:00','Ticket Agent'),(71,27,3,'Mon','09:00:00','20:00:00','Ticket Agent'),(72,27,3,'Tue','09:00:00','20:00:00','Ticket Agent'),(73,27,3,'Wed','09:00:00','20:00:00','Ticket Agent'),(74,27,3,'Thu','09:00:00','20:00:00','Ticket Agent'),(75,27,3,'Fri','09:00:00','20:00:00','Ticket Agent'),(76,27,3,'Sat','09:00:00','20:00:00','Ticket Agent'),(77,27,3,'Sun','09:00:00','20:00:00','Ticket Agent'),(85,29,1,'Mon','09:00:00','20:00:00','Assistant'),(112,29,1,'Mon','20:00:00','09:00:00','Assistant'),(86,29,1,'Tue','09:00:00','20:00:00','Assistant'),(111,29,1,'Sun','20:00:00','09:00:00','Assistant'),(90,31,1,'Tue','09:00:00','20:00:00','Assistant'),(89,31,1,'Wed','09:00:00','20:00:00','Assistant'),(108,31,1,'Sat','20:00:00','09:00:00','Assistant'),(107,31,1,'Sun','20:00:00','09:00:00','Assistant'),(93,33,1,'Wed','09:00:00','20:00:00','Assistant'),(94,33,1,'Thu','09:00:00','20:00:00','Assistant'),(103,33,1,'Fri','20:00:00','09:00:00','Assistant'),(104,33,1,'Sat','20:00:00','09:00:00','Assistant'),(98,37,1,'Thu','09:00:00','20:00:00','Assistant'),(100,37,1,'Thu','20:00:00','09:00:00','Assistant'),(97,37,1,'Fri','09:00:00','20:00:00','Assistant'),(99,37,1,'Fri','20:00:00','09:00:00','Assistant'),(95,42,1,'Wed','20:00:00','09:00:00','Assistant'),(96,42,1,'Thu','20:00:00','09:00:00','Assistant'),(101,42,1,'Fri','09:00:00','20:00:00','Assistant'),(102,42,1,'Sat','09:00:00','20:00:00','Assistant'),(92,44,1,'Tue','20:00:00','09:00:00','Assistant'),(91,44,1,'Wed','20:00:00','09:00:00','Assistant'),(106,44,1,'Sat','09:00:00','20:00:00','Assistant'),(105,44,1,'Sun','09:00:00','20:00:00','Assistant'),(110,46,1,'Mon','09:00:00','20:00:00','Assistant'),(87,46,1,'Mon','20:00:00','09:00:00','Assistant'),(88,46,1,'Tue','20:00:00','09:00:00','Assistant'),(109,46,1,'Sun','09:00:00','20:00:00','Assistant'),(114,48,2,'Mon','09:00:00','20:00:00','Assistant'),(113,48,2,'Tue','09:00:00','20:00:00','Assistant'),(115,48,2,'Wed','09:00:00','20:00:00','Assistant'),(126,48,2,'Fri','20:00:00','09:00:00','Assistant'),(125,48,2,'Sat','20:00:00','09:00:00','Assistant'),(127,48,2,'Sun','20:00:00','09:00:00','Assistant'),(118,50,2,'Wed','09:00:00','20:00:00','Assistant'),(116,50,2,'Thu','09:00:00','20:00:00','Assistant'),(117,50,2,'Fri','09:00:00','20:00:00','Assistant'),(121,51,2,'Wed','20:00:00','09:00:00','Assistant'),(119,51,2,'Thu','20:00:00','09:00:00','Assistant'),(123,51,2,'Fri','09:00:00','20:00:00','Assistant'),(120,51,2,'Fri','20:00:00','09:00:00','Assistant'),(122,51,2,'Sat','09:00:00','20:00:00','Assistant'),(124,51,2,'Sun','09:00:00','20:00:00','Assistant'),(128,52,3,'Mon','09:00:00','20:00:00','Assistant'),(129,52,3,'Tue','09:00:00','20:00:00','Assistant'),(130,52,3,'Wed','09:00:00','20:00:00','Assistant'),(144,52,3,'Fri','20:00:00','09:00:00','Assistant'),(143,52,3,'Sat','20:00:00','09:00:00','Assistant'),(145,52,3,'Sun','20:00:00','09:00:00','Assistant'),(131,53,3,'Mon','20:00:00','09:00:00','Assistant'),(132,53,3,'Tue','20:00:00','09:00:00','Assistant'),(136,53,3,'Wed','09:00:00','20:00:00','Assistant'),(133,53,3,'Wed','20:00:00','09:00:00','Assistant'),(134,53,3,'Thu','09:00:00','20:00:00','Assistant'),(135,53,3,'Fri','09:00:00','20:00:00','Assistant'),(139,54,3,'Wed','20:00:00','09:00:00','Assistant'),(137,54,3,'Thu','20:00:00','09:00:00','Assistant'),(141,54,3,'Fri','09:00:00','20:00:00','Assistant'),(138,54,3,'Fri','20:00:00','09:00:00','Assistant'),(140,54,3,'Sat','09:00:00','20:00:00','Assistant'),(142,54,3,'Sun','09:00:00','20:00:00','Assistant');
/*!40000 ALTER TABLE `stationstaffschedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `train`
--

DROP TABLE IF EXISTS `train`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `train` (
  `TrainID` int NOT NULL AUTO_INCREMENT,
  `TrainNumber` varchar(20) NOT NULL,
  `TrainType` varchar(50) NOT NULL,
  `TrainStatus` enum('Normal','Maintenace') DEFAULT NULL,
  `Capacity` int NOT NULL,
  `HomeStationID` int DEFAULT NULL,
  `CurrentStationID` int DEFAULT NULL,
  PRIMARY KEY (`TrainID`),
  UNIQUE KEY `TrainNumber` (`TrainNumber`),
  KEY `HomeStationID` (`HomeStationID`),
  KEY `CurrentStationID` (`CurrentStationID`),
  CONSTRAINT `train_ibfk_1` FOREIGN KEY (`HomeStationID`) REFERENCES `station` (`StationID`),
  CONSTRAINT `train_ibfk_2` FOREIGN KEY (`CurrentStationID`) REFERENCES `station` (`StationID`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `train`
--

LOCK TABLES `train` WRITE;
/*!40000 ALTER TABLE `train` DISABLE KEYS */;
INSERT INTO `train` VALUES (1,'T101','Local','Normal',50,1,1),(2,'T102','Express','Maintenace',50,1,3),(3,'T103','Sleeper','Normal',50,1,NULL),(4,'T104','Sleeper','Normal',50,1,2),(5,'T201','Sleeper','Normal',40,2,2),(6,'T202','Express','Normal',30,2,NULL),(7,'T203','Local','Normal',20,2,1),(8,'T204','Local','Maintenace',20,2,NULL),(9,'T301','Express','Normal',30,3,2),(10,'T302','Local','Normal',20,3,2),(11,'T303','Local','Normal',20,3,NULL),(12,'T304','Local','Normal',20,3,NULL);
/*!40000 ALTER TABLE `train` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trainstaffschedule`
--

DROP TABLE IF EXISTS `trainstaffschedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trainstaffschedule` (
  `ScheduleID` int NOT NULL AUTO_INCREMENT,
  `StaffID` int NOT NULL,
  `TrainID` int NOT NULL,
  `DayOfWeek` enum('Mon','Tue','Wed','Thu','Fri','Sat','Sun') NOT NULL,
  `StartShift` time NOT NULL,
  `EndShift` time NOT NULL,
  `Position` enum('Conductor','Assistant','Technician') NOT NULL,
  PRIMARY KEY (`ScheduleID`),
  UNIQUE KEY `unique_shift_per_day` (`StaffID`,`DayOfWeek`,`StartShift`,`EndShift`),
  KEY `TrainID` (`TrainID`),
  CONSTRAINT `trainstaffschedule_ibfk_1` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`),
  CONSTRAINT `trainstaffschedule_ibfk_2` FOREIGN KEY (`TrainID`) REFERENCES `train` (`TrainID`)
) ENGINE=InnoDB AUTO_INCREMENT=280 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trainstaffschedule`
--

LOCK TABLES `trainstaffschedule` WRITE;
/*!40000 ALTER TABLE `trainstaffschedule` DISABLE KEYS */;
INSERT INTO `trainstaffschedule` VALUES (32,1,3,'Mon','20:00:00','07:00:00','Conductor'),(33,1,3,'Tue','20:00:00','07:00:00','Conductor'),(34,1,3,'Wed','20:00:00','07:00:00','Conductor'),(35,1,3,'Thu','20:00:00','07:00:00','Conductor'),(36,1,3,'Fri','20:00:00','07:00:00','Conductor'),(39,3,4,'Mon','20:00:00','07:00:00','Conductor'),(40,3,4,'Tue','20:00:00','07:00:00','Conductor'),(41,3,4,'Wed','20:00:00','07:00:00','Conductor'),(42,3,4,'Thu','20:00:00','07:00:00','Conductor'),(43,3,4,'Fri','20:00:00','07:00:00','Conductor'),(46,4,5,'Mon','20:00:00','07:00:00','Conductor'),(47,4,5,'Tue','20:00:00','07:00:00','Conductor'),(48,4,5,'Wed','20:00:00','07:00:00','Conductor'),(49,4,5,'Thu','20:00:00','07:00:00','Conductor'),(50,4,5,'Fri','20:00:00','07:00:00','Conductor'),(56,5,3,'Mon','20:00:00','07:00:00','Technician'),(57,5,3,'Tue','20:00:00','07:00:00','Technician'),(58,5,3,'Wed','20:00:00','07:00:00','Technician'),(59,5,3,'Thu','20:00:00','07:00:00','Technician'),(60,5,3,'Fri','20:00:00','07:00:00','Technician'),(63,8,4,'Mon','20:00:00','07:00:00','Technician'),(64,8,4,'Tue','20:00:00','07:00:00','Technician'),(65,8,4,'Wed','20:00:00','07:00:00','Technician'),(66,8,4,'Thu','20:00:00','07:00:00','Technician'),(67,8,4,'Fri','20:00:00','07:00:00','Technician'),(70,9,5,'Mon','20:00:00','07:00:00','Technician'),(71,9,5,'Tue','20:00:00','07:00:00','Technician'),(72,9,5,'Wed','20:00:00','07:00:00','Technician'),(73,9,5,'Thu','20:00:00','07:00:00','Technician'),(74,9,5,'Fri','20:00:00','07:00:00','Technician'),(77,10,3,'Mon','20:00:00','07:00:00','Assistant'),(78,10,3,'Tue','20:00:00','07:00:00','Assistant'),(79,10,3,'Wed','20:00:00','07:00:00','Assistant'),(80,10,3,'Thu','20:00:00','07:00:00','Assistant'),(81,10,3,'Fri','20:00:00','07:00:00','Assistant'),(84,14,4,'Mon','20:00:00','07:00:00','Assistant'),(85,14,4,'Tue','20:00:00','07:00:00','Assistant'),(86,14,4,'Wed','20:00:00','07:00:00','Assistant'),(87,14,4,'Thu','20:00:00','07:00:00','Assistant'),(88,14,4,'Fri','20:00:00','07:00:00','Assistant'),(91,15,5,'Mon','20:00:00','07:00:00','Assistant'),(92,15,5,'Tue','20:00:00','07:00:00','Assistant'),(93,15,5,'Wed','20:00:00','07:00:00','Assistant'),(94,15,5,'Thu','20:00:00','07:00:00','Assistant'),(95,15,5,'Fri','20:00:00','07:00:00','Assistant'),(98,17,1,'Mon','08:00:00','19:00:00','Conductor'),(99,17,1,'Tue','08:00:00','19:00:00','Conductor'),(100,17,1,'Wed','08:00:00','19:00:00','Conductor'),(101,17,1,'Thu','08:00:00','19:00:00','Conductor'),(102,17,1,'Fri','08:00:00','19:00:00','Conductor'),(103,17,1,'Sat','08:00:00','19:00:00','Conductor'),(104,17,1,'Sun','08:00:00','19:00:00','Conductor'),(105,18,7,'Mon','08:00:00','19:00:00','Conductor'),(106,18,7,'Tue','08:00:00','19:00:00','Conductor'),(107,18,7,'Wed','08:00:00','19:00:00','Conductor'),(108,18,7,'Thu','08:00:00','19:00:00','Conductor'),(109,18,7,'Fri','08:00:00','19:00:00','Conductor'),(110,18,7,'Sat','08:00:00','19:00:00','Conductor'),(111,18,7,'Sun','08:00:00','19:00:00','Conductor'),(112,19,8,'Mon','08:00:00','19:00:00','Conductor'),(113,19,8,'Tue','08:00:00','19:00:00','Conductor'),(114,19,8,'Wed','08:00:00','19:00:00','Conductor'),(115,19,8,'Thu','08:00:00','19:00:00','Conductor'),(116,19,8,'Fri','08:00:00','19:00:00','Conductor'),(117,19,8,'Sat','08:00:00','19:00:00','Conductor'),(118,19,8,'Sun','08:00:00','19:00:00','Conductor'),(119,21,10,'Mon','08:00:00','19:00:00','Conductor'),(120,21,10,'Tue','08:00:00','19:00:00','Conductor'),(121,21,10,'Wed','08:00:00','19:00:00','Conductor'),(122,21,10,'Thu','08:00:00','19:00:00','Conductor'),(123,21,10,'Fri','08:00:00','19:00:00','Conductor'),(124,21,10,'Sat','08:00:00','19:00:00','Conductor'),(125,21,10,'Sun','08:00:00','19:00:00','Conductor'),(126,23,11,'Mon','08:00:00','19:00:00','Conductor'),(127,23,11,'Tue','08:00:00','19:00:00','Conductor'),(128,23,11,'Wed','08:00:00','19:00:00','Conductor'),(129,23,11,'Thu','08:00:00','19:00:00','Conductor'),(130,23,11,'Fri','08:00:00','19:00:00','Conductor'),(131,23,11,'Sat','08:00:00','19:00:00','Conductor'),(132,23,11,'Sun','08:00:00','19:00:00','Conductor'),(133,25,12,'Mon','08:00:00','19:00:00','Conductor'),(134,25,12,'Tue','08:00:00','19:00:00','Conductor'),(135,25,12,'Wed','08:00:00','19:00:00','Conductor'),(136,25,12,'Thu','08:00:00','19:00:00','Conductor'),(137,25,12,'Fri','08:00:00','19:00:00','Conductor'),(138,25,12,'Sat','08:00:00','19:00:00','Conductor'),(139,25,12,'Sun','08:00:00','19:00:00','Conductor'),(140,28,1,'Mon','08:00:00','19:00:00','Technician'),(141,28,1,'Tue','08:00:00','19:00:00','Technician'),(142,28,1,'Wed','08:00:00','19:00:00','Technician'),(143,28,1,'Thu','08:00:00','19:00:00','Technician'),(144,28,1,'Fri','08:00:00','19:00:00','Technician'),(145,28,1,'Sat','08:00:00','19:00:00','Technician'),(146,28,1,'Sun','08:00:00','19:00:00','Technician'),(147,30,7,'Mon','08:00:00','19:00:00','Technician'),(148,30,7,'Tue','08:00:00','19:00:00','Technician'),(149,30,7,'Wed','08:00:00','19:00:00','Technician'),(150,30,7,'Thu','08:00:00','19:00:00','Technician'),(151,30,7,'Fri','08:00:00','19:00:00','Technician'),(152,30,7,'Sat','08:00:00','19:00:00','Technician'),(153,30,7,'Sun','08:00:00','19:00:00','Technician'),(154,32,8,'Mon','08:00:00','19:00:00','Technician'),(155,32,8,'Tue','08:00:00','19:00:00','Technician'),(156,32,8,'Wed','08:00:00','19:00:00','Technician'),(157,32,8,'Thu','08:00:00','19:00:00','Technician'),(158,32,8,'Fri','08:00:00','19:00:00','Technician'),(159,32,8,'Sat','08:00:00','19:00:00','Technician'),(160,32,8,'Sun','08:00:00','19:00:00','Technician'),(161,34,10,'Mon','08:00:00','19:00:00','Technician'),(162,34,10,'Tue','08:00:00','19:00:00','Technician'),(163,34,10,'Wed','08:00:00','19:00:00','Technician'),(164,34,10,'Thu','08:00:00','19:00:00','Technician'),(165,34,10,'Fri','08:00:00','19:00:00','Technician'),(166,34,10,'Sat','08:00:00','19:00:00','Technician'),(167,34,10,'Sun','08:00:00','19:00:00','Technician'),(168,35,11,'Mon','08:00:00','19:00:00','Technician'),(169,35,11,'Tue','08:00:00','19:00:00','Technician'),(170,35,11,'Wed','08:00:00','19:00:00','Technician'),(171,35,11,'Thu','08:00:00','19:00:00','Technician'),(172,35,11,'Fri','08:00:00','19:00:00','Technician'),(173,35,11,'Sat','08:00:00','19:00:00','Technician'),(174,35,11,'Sun','08:00:00','19:00:00','Technician'),(175,36,12,'Mon','08:00:00','19:00:00','Technician'),(176,36,12,'Tue','08:00:00','19:00:00','Technician'),(177,36,12,'Wed','08:00:00','19:00:00','Technician'),(178,36,12,'Thu','08:00:00','19:00:00','Technician'),(179,36,12,'Fri','08:00:00','19:00:00','Technician'),(180,36,12,'Sat','08:00:00','19:00:00','Technician'),(181,36,12,'Sun','08:00:00','19:00:00','Technician'),(182,38,1,'Mon','08:00:00','19:00:00','Technician'),(183,38,1,'Tue','08:00:00','19:00:00','Technician'),(184,38,1,'Wed','08:00:00','19:00:00','Technician'),(185,38,1,'Thu','08:00:00','19:00:00','Technician'),(186,38,1,'Fri','08:00:00','19:00:00','Technician'),(187,38,1,'Sat','08:00:00','19:00:00','Technician'),(188,38,1,'Sun','08:00:00','19:00:00','Technician'),(189,39,7,'Mon','08:00:00','19:00:00','Technician'),(190,39,7,'Tue','08:00:00','19:00:00','Technician'),(191,39,7,'Wed','08:00:00','19:00:00','Technician'),(192,39,7,'Thu','08:00:00','19:00:00','Technician'),(193,39,7,'Fri','08:00:00','19:00:00','Technician'),(194,39,7,'Sat','08:00:00','19:00:00','Technician'),(195,39,7,'Sun','08:00:00','19:00:00','Technician'),(196,40,8,'Mon','08:00:00','19:00:00','Technician'),(197,40,8,'Tue','08:00:00','19:00:00','Technician'),(198,40,8,'Wed','08:00:00','19:00:00','Technician'),(199,40,8,'Thu','08:00:00','19:00:00','Technician'),(200,40,8,'Fri','08:00:00','19:00:00','Technician'),(201,40,8,'Sat','08:00:00','19:00:00','Technician'),(202,40,8,'Sun','08:00:00','19:00:00','Technician'),(203,41,10,'Mon','08:00:00','19:00:00','Technician'),(204,41,10,'Tue','08:00:00','19:00:00','Technician'),(205,41,10,'Wed','08:00:00','19:00:00','Technician'),(206,41,10,'Thu','08:00:00','19:00:00','Technician'),(207,41,10,'Fri','08:00:00','19:00:00','Technician'),(208,41,10,'Sat','08:00:00','19:00:00','Technician'),(209,41,10,'Sun','08:00:00','19:00:00','Technician'),(210,43,11,'Mon','08:00:00','19:00:00','Technician'),(211,43,11,'Tue','08:00:00','19:00:00','Technician'),(212,43,11,'Wed','08:00:00','19:00:00','Technician'),(213,43,11,'Thu','08:00:00','19:00:00','Technician'),(214,43,11,'Fri','08:00:00','19:00:00','Technician'),(215,43,11,'Sat','08:00:00','19:00:00','Technician'),(216,43,11,'Sun','08:00:00','19:00:00','Technician'),(217,45,12,'Mon','08:00:00','19:00:00','Technician'),(218,45,12,'Tue','08:00:00','19:00:00','Technician'),(219,45,12,'Wed','08:00:00','19:00:00','Technician'),(220,45,12,'Thu','08:00:00','19:00:00','Technician'),(221,45,12,'Fri','08:00:00','19:00:00','Technician'),(222,45,12,'Sat','08:00:00','19:00:00','Technician'),(223,45,12,'Sun','08:00:00','19:00:00','Technician'),(224,47,2,'Mon','00:00:00','23:59:59','Conductor'),(225,47,2,'Tue','00:00:00','23:59:59','Conductor'),(226,47,2,'Wed','00:00:00','23:59:59','Conductor'),(227,47,2,'Thu','00:00:00','23:59:59','Conductor'),(228,47,2,'Fri','00:00:00','23:59:59','Conductor'),(229,47,2,'Sat','00:00:00','23:59:59','Conductor'),(231,49,6,'Mon','00:00:00','23:59:59','Conductor'),(232,49,6,'Tue','00:00:00','23:59:59','Conductor'),(233,49,6,'Wed','00:00:00','23:59:59','Conductor'),(234,49,6,'Thu','00:00:00','23:59:59','Conductor'),(235,49,6,'Fri','00:00:00','23:59:59','Conductor'),(236,49,6,'Sat','00:00:00','23:59:59','Conductor'),(238,55,9,'Mon','00:00:00','23:59:59','Conductor'),(239,55,9,'Tue','00:00:00','23:59:59','Conductor'),(240,55,9,'Wed','00:00:00','23:59:59','Conductor'),(241,55,9,'Thu','00:00:00','23:59:59','Conductor'),(242,55,9,'Fri','00:00:00','23:59:59','Conductor'),(243,55,9,'Sat','00:00:00','23:59:59','Conductor'),(245,56,2,'Mon','00:00:00','23:59:59','Technician'),(246,56,2,'Tue','00:00:00','23:59:59','Technician'),(247,56,2,'Wed','00:00:00','23:59:59','Technician'),(248,56,2,'Thu','00:00:00','23:59:59','Technician'),(249,56,2,'Fri','00:00:00','23:59:59','Technician'),(250,56,2,'Sat','00:00:00','23:59:59','Technician'),(252,57,6,'Mon','00:00:00','23:59:59','Technician'),(253,57,6,'Tue','00:00:00','23:59:59','Technician'),(254,57,6,'Wed','00:00:00','23:59:59','Technician'),(255,57,6,'Thu','00:00:00','23:59:59','Technician'),(256,57,6,'Fri','00:00:00','23:59:59','Technician'),(257,57,6,'Sat','00:00:00','23:59:59','Technician'),(259,58,9,'Mon','00:00:00','23:59:59','Technician'),(260,58,9,'Tue','00:00:00','23:59:59','Technician'),(261,58,9,'Wed','00:00:00','23:59:59','Technician'),(262,58,9,'Thu','00:00:00','23:59:59','Technician'),(263,58,9,'Fri','00:00:00','23:59:59','Technician'),(264,58,9,'Sat','00:00:00','23:59:59','Technician'),(266,59,2,'Mon','00:00:00','23:59:59','Assistant'),(267,59,2,'Tue','00:00:00','23:59:59','Assistant'),(268,59,2,'Wed','00:00:00','23:59:59','Assistant'),(269,59,2,'Thu','00:00:00','23:59:59','Assistant'),(270,59,2,'Fri','00:00:00','23:59:59','Assistant'),(271,59,2,'Sat','00:00:00','23:59:59','Assistant'),(273,60,6,'Mon','00:00:00','23:59:59','Assistant'),(274,60,6,'Tue','00:00:00','23:59:59','Assistant'),(275,60,6,'Wed','00:00:00','23:59:59','Assistant'),(276,60,6,'Thu','00:00:00','23:59:59','Assistant'),(277,60,6,'Fri','00:00:00','23:59:59','Assistant'),(278,60,6,'Sat','00:00:00','23:59:59','Assistant');
/*!40000 ALTER TABLE `trainstaffschedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `UserID` int NOT NULL AUTO_INCREMENT,
  `PhoneNumber` varchar(20) NOT NULL,
  `ContactName` varchar(20) NOT NULL,
  `AccCreated` date DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `Region` varchar(50) DEFAULT NULL,
  `PostalCode` varchar(20) DEFAULT NULL,
  `Country` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`UserID`),
  UNIQUE KEY `PhoneNumber` (`PhoneNumber`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'017586909','John Pork','2023-10-23','Misissipi',NULL,NULL,'USA'),(2,'015664757','Deryl','2026-03-31','Florida',NULL,NULL,'USA'),(3,'017263999','Linda','2019-08-10','North Carolina',NULL,NULL,'USA'),(4,'016784672','Sam Mi','2020-01-01','CA',NULL,NULL,'USA'),(5,'092989211','Terry Connors','2015-12-06','NYC',NULL,NULL,'USA');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-01  9:12:52
