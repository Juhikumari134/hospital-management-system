-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: hospital2
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `AppointmentID` int NOT NULL,
  `PatientID` int DEFAULT NULL,
  `DoctorID` int DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `Time` time DEFAULT NULL,
  `Reason` text,
  PRIMARY KEY (`AppointmentID`),
  KEY `DoctorID` (`DoctorID`),
  KEY `appointment_ibfk_1` (`PatientID`),
  CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`),
  CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`DoctorID`) REFERENCES `doctor` (`DoctorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (1,1,1,'2025-01-02','09:00:00','Routine Checkup'),(2,2,2,'2025-01-03','10:00:00','Skin Rash'),(3,3,3,'2025-01-04','11:30:00','Back Pain'),(4,4,4,'2025-01-05','15:00:00','Child Fever'),(5,5,5,'2025-01-06','14:00:00','Chest Pain'),(6,6,6,'2025-01-07','13:30:00','Headache'),(7,7,7,'2025-01-08','16:00:00','Pregnancy Checkup'),(8,8,8,'2025-01-09','08:30:00','Cancer Consultation'),(9,9,9,'2025-01-10','12:00:00','Hormonal Imbalance'),(10,10,10,'2025-01-11','11:00:00','MRI');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing`
--

DROP TABLE IF EXISTS `billing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing` (
  `BillingID` int NOT NULL,
  `PatientID` int DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `PaymentDate` date DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`BillingID`),
  KEY `billing_ibfk_1` (`PatientID`),
  CONSTRAINT `billing_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing`
--

LOCK TABLES `billing` WRITE;
/*!40000 ALTER TABLE `billing` DISABLE KEYS */;
INSERT INTO `billing` VALUES (1,1,12.50,'2025-01-02','Paid'),(2,2,15.00,'2025-01-03','Paid'),(3,3,17.00,'2025-01-04','Unpaid'),(4,4,10.00,'2025-01-05','Paid'),(5,5,20.00,'2025-01-06','Unpaid'),(6,6,18.00,'2025-01-07','Paid'),(7,7,22.50,'2025-01-08','Unpaid'),(8,8,30.00,'2025-01-09','Paid'),(9,9,25.00,'2025-01-10','Unpaid'),(10,10,28.50,'2025-01-11','Paid');
/*!40000 ALTER TABLE `billing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `DepartmentID` int NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`DepartmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'General Medicine','Building A, Floor 1'),(2,'Cardiology','Building B, Floor 2'),(3,'Neurology','Building C, Floor 3'),(4,'Gynecology','Building D, Floor 1'),(5,'Oncology','Building E, Floor 2'),(6,'Endocrinology','Building F, Floor 3'),(7,'Radiology','Building G, Floor 1'),(8,'Orthopedics','Building H, Floor 2'),(9,'Dermatology','Building I, Floor 3'),(10,'Pediatrics','Building J, Floor 4');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor`
--

DROP TABLE IF EXISTS `doctor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor` (
  `DoctorID` int NOT NULL,
  `FirstName` varchar(100) DEFAULT NULL,
  `LastName` varchar(100) DEFAULT NULL,
  `Specialization` varchar(100) DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `DepartmentID` int DEFAULT NULL,
  PRIMARY KEY (`DoctorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor`
--

LOCK TABLES `doctor` WRITE;
/*!40000 ALTER TABLE `doctor` DISABLE KEYS */;
INSERT INTO `doctor` VALUES (1,'John','Smith','General Medicine','1234567890',1),(2,'Mark','Taylor','Dermatology','5678901234',9),(3,'Emily','Clark','Orthopedics','6789012345',8),(4,'Tom','Wilson','Pediatrics','7890123456',7),(5,'Rachel','Adams','Cardiology','8901234567',2),(6,'Chris','Lee','Neurology','9012345678',3),(7,'Sophia','Brown','Gynecology','1230984567',4),(8,'David','Johnson','Oncology','3456789012',5),(9,'Mia','Davis','Endocrinology','2345678901',6),(10,'James','Clark','Radiology','4567890123',7);
/*!40000 ALTER TABLE `doctor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medication`
--

DROP TABLE IF EXISTS `medication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medication` (
  `MedicationID` int NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Dosage` varchar(100) DEFAULT NULL,
  `StockLevel` int DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`MedicationID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medication`
--

LOCK TABLES `medication` WRITE;
/*!40000 ALTER TABLE `medication` DISABLE KEYS */;
INSERT INTO `medication` VALUES (1,'Paracetamol','500mg',100,2.50),(2,'Ibuprofen','200mg',80,5.00),(3,'Amoxicillin','250mg',60,8.50),(4,'Metformin','500mg',50,12.00),(5,'Aspirin','75mg',105,3.00),(6,'Omeprazole','20mg',90,6.50),(7,'Losartan','50mg',70,7.20),(8,'Cetirizine','10mg',130,4.00),(9,'Doxycycline','100mg',55,10.00),(10,'Simvastatin','10mg',80,5.50);
/*!40000 ALTER TABLE `medication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient`
--

DROP TABLE IF EXISTS `patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient` (
  `PatientID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(100) DEFAULT NULL,
  `LastName` varchar(100) DEFAULT NULL,
  `DOB` date DEFAULT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `Address` text,
  `Email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`PatientID`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient`
--

LOCK TABLES `patient` WRITE;
/*!40000 ALTER TABLE `patient` DISABLE KEYS */;
INSERT INTO `patient` VALUES (1,'Alex','Brown','1990-03-15','Male','9876543210','456 Maple Ave','alex.brown@example.com'),(2,'Jane','Doe','1990-07-15','Female','2345678901','456 Oak St','jane.doe@example.com'),(3,'Alice','Johnson','1975-03-25','Female','3456789012','789 Pine St','alice.j@example.com'),(4,'Bob','Brown','1985-11-10','Male','4567890123','321 Maple Ave','bob.b@example.com'),(5,'David','Clark','1988-04-22','Male','1234567890','890 Elm St','david.clark@example.com'),(6,'Emily','Taylor','1992-09-18','Female','2345678910','123 Birch St','emily.taylor@example.com'),(7,'Michael','White','1983-11-12','Male','3456789123','456 Oak St','michael.white@example.com'),(8,'Sarah','Miller','1995-11-10','Female','6677889900','123 Pine St','sarah.miller@example.com'),(9,'Saish','Rao','2002-11-10','Male','5897889900','884 Pine','saish.rao@example.com'),(10,'Anna','Smith','1991-12-25','Female','9876543200','789 Cedar St','anna.smith@example.com'),(11,'Richa','Rao','2002-07-20','Female','7846543212','893 Cedar Pt','richa.rao@example.com'),(12,'Prerna','Agarwal','2004-05-20','Female','9876852212','927 pine St','prerna.agarwal@example.com'),(17,'monica','rao','2005-06-12','Female','12369954786','425 main rd','monica.rao@example.com');
/*!40000 ALTER TABLE `patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription`
--

DROP TABLE IF EXISTS `prescription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription` (
  `PrescriptionID` int NOT NULL,
  `PatientID` int DEFAULT NULL,
  `DoctorID` int DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `TotalAmount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`PrescriptionID`),
  KEY `DoctorID` (`DoctorID`),
  KEY `prescription_ibfk_1` (`PatientID`),
  CONSTRAINT `prescription_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`),
  CONSTRAINT `prescription_ibfk_2` FOREIGN KEY (`DoctorID`) REFERENCES `doctor` (`DoctorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription`
--

LOCK TABLES `prescription` WRITE;
/*!40000 ALTER TABLE `prescription` DISABLE KEYS */;
INSERT INTO `prescription` VALUES (1,1,1,'2025-01-02',12.50),(2,2,2,'2025-01-03',15.00),(3,3,3,'2025-01-04',17.00),(4,4,4,'2025-01-05',10.00),(5,5,5,'2025-01-06',20.00),(6,6,6,'2025-01-07',18.00),(7,7,7,'2025-01-08',22.50),(8,8,8,'2025-01-09',30.00),(9,9,9,'2025-01-10',25.00),(10,10,10,'2025-01-11',28.50);
/*!40000 ALTER TABLE `prescription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescriptionitem`
--

DROP TABLE IF EXISTS `prescriptionitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescriptionitem` (
  `PrescriptionItemID` int NOT NULL AUTO_INCREMENT,
  `PrescriptionID` int DEFAULT NULL,
  `MedicationID` int DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  PRIMARY KEY (`PrescriptionItemID`),
  KEY `PrescriptionID` (`PrescriptionID`),
  KEY `MedicationID` (`MedicationID`),
  CONSTRAINT `prescriptionitem_ibfk_1` FOREIGN KEY (`PrescriptionID`) REFERENCES `prescription` (`PrescriptionID`),
  CONSTRAINT `prescriptionitem_ibfk_2` FOREIGN KEY (`MedicationID`) REFERENCES `medication` (`MedicationID`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescriptionitem`
--

LOCK TABLES `prescriptionitem` WRITE;
/*!40000 ALTER TABLE `prescriptionitem` DISABLE KEYS */;
INSERT INTO `prescriptionitem` VALUES (1,1,1,2),(2,2,2,3),(3,3,3,1),(4,4,4,2),(5,5,5,4),(6,6,6,3),(7,7,7,1),(8,8,8,2),(9,9,9,3),(10,10,10,1),(11,5,5,15),(12,8,8,20),(13,5,5,10),(14,10,10,5),(16,5,5,5),(17,5,5,10);
/*!40000 ALTER TABLE `prescriptionitem` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `UpdateStockLevel` AFTER INSERT ON `prescriptionitem` FOR EACH ROW BEGIN
    DECLARE current_stock INT;

    
    SELECT StockLevel INTO current_stock
    FROM Medication
    WHERE MedicationID = NEW.MedicationID;

    
    IF current_stock < NEW.Quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Not enough stock available for the requested quantity.';
    ELSE
        
        UPDATE Medication
        SET StockLevel = StockLevel - NEW.Quantity
        WHERE MedicationID = NEW.MedicationID;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `StaffID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(100) DEFAULT NULL,
  `LastName` varchar(100) DEFAULT NULL,
  `Role` varchar(100) DEFAULT NULL,
  `DepartmentID` int DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`StaffID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Alice','Johnson','Receptionist',1,'1112223333','alice.johnson@hospital.com'),(2,'Emma','Davis','Surgeon',2,'1234567891','emma.davis@hospital.com'),(3,'John','Brown','Pharmacist',3,'1234567892','john.brown@hospital.com'),(4,'Lily','White','Nurse',1,'1234567893','lily.white@hospital.com'),(5,'Mark','Wilson','Technician',7,'2345678901','mark.wilson@hospital.com'),(6,'Sophia','Lee','Nurse',4,'3456789012','sophia.lee@hospital.com'),(7,'Olivia','Green','Receptionist',9,'4567890123','olivia.green@hospital.com'),(8,'James','Taylor','Lab Assistant',8,'5678901234','james.taylor@hospital.com'),(9,'Mia','Clark','HR Manager',6,'6789012345','mia.clark@hospital.com'),(10,'David','Harris','Maintenance',5,'7890123456','david.harris@hospital.com'),(11,'Rachel','Green','Nurse',1,'1234567890','rachel.green@hospital.com'),(12,'Rahul','Singh','Nurse',1,'8294567890','rahul.singh@example.com'),(16,'kusuma','singh','nurse',5,'1236547896','kusuma@example.com');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-28 15:49:15
