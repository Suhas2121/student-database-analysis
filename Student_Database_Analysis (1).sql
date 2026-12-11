/* ============================================================
   PROJECT: Student Database Analysis (SQL)
   Objective: Create a college database and analyze student
   performance, attendance, and course enrollment.
   ============================================================ */

-- ============================================================
-- 1. DATABASE CREATION
-- ============================================================
CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;

-- ============================================================
-- 2. TABLE CREATION
-- ============================================================

DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS Marks;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    Student_ID   INT PRIMARY KEY,
    Name         VARCHAR(50) NOT NULL,
    Gender       VARCHAR(10),
    Age          INT,
    Department   VARCHAR(50),
    Year         INT,
    City         VARCHAR(50)
);

CREATE TABLE Courses (
    Course_ID    INT PRIMARY KEY,
    Course_Name  VARCHAR(100) NOT NULL,
    Faculty      VARCHAR(50),
    Credits      INT
);

CREATE TABLE Enrollments (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID    INT,
    Course_ID     INT,
    Semester      INT,
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID)
);

CREATE TABLE Marks (
    Student_ID INT,
    Course_ID  INT,
    Internal   INT,
    External   INT,
    Total      INT,
    PRIMARY KEY (Student_ID, Course_ID),
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID)
);

CREATE TABLE Attendance (
    Student_ID              INT,
    Course_ID               INT,
    Attendance_Percentage   DECIMAL(5,2),
    PRIMARY KEY (Student_ID, Course_ID),
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID)
);

-- ============================================================
-- 3. SAMPLE DATA
-- ============================================================

INSERT INTO Students VALUES
(1, 'Aarav Kumar', 'Male', 19, 'Electronics', 2, 'Mumbai'),
(2, 'Ayaan Menon', 'Male', 18, 'Computer Science', 1, 'Chennai'),
(3, 'Yash Desai', 'Male', 18, 'Commerce', 1, 'Kolkata'),
(4, 'Pranav Pillai', 'Male', 20, 'Electronics', 3, 'Kolkata'),
(5, 'Neha Mehta', 'Female', 20, 'Computer Science', 2, 'Mumbai'),
(6, 'Ishita Patel', 'Female', 21, 'Computer Science', 3, 'Mysuru'),
(7, 'Suresh Gupta', 'Male', 21, 'Commerce', 3, 'Chennai'),
(8, 'Rohan Das', 'Male', 20, 'Electronics', 3, 'Mumbai'),
(9, 'Neha Shetty', 'Female', 20, 'Mechanical', 3, 'Pune'),
(10, 'Nikhil Gupta', 'Male', 19, 'Electronics', 2, 'Mysuru'),
(11, 'Neha Naidu', 'Female', 20, 'Computer Science', 2, 'Chennai'),
(12, 'Manish Verma', 'Male', 20, 'Electronics', 3, 'Kochi'),
(13, 'Divya Bhat', 'Female', 22, 'Electronics', 4, 'Hyderabad'),
(14, 'Siddharth Naidu', 'Male', 21, 'Commerce', 3, 'Kolkata'),
(15, 'Pooja Mehta', 'Female', 21, 'Computer Science', 4, 'Mumbai'),
(16, 'Arjun Menon', 'Male', 19, 'Civil', 1, 'Kochi'),
(17, 'Anjali Kumar', 'Female', 18, 'Commerce', 1, 'Hyderabad'),
(18, 'Ishita Joshi', 'Female', 21, 'Civil', 4, 'Bengaluru'),
(19, 'Anjali Rao', 'Female', 19, 'Commerce', 1, 'Kochi'),
(20, 'Aditya Patel', 'Male', 19, 'Commerce', 2, 'Pune'),
(21, 'Priya Iyer', 'Female', 21, 'Electronics', 3, 'Bengaluru'),
(22, 'Ayaan Gupta', 'Male', 19, 'Computer Science', 1, 'Jaipur'),
(23, 'Aditya Bhat', 'Male', 20, 'Commerce', 2, 'Kochi'),
(24, 'Divya Naidu', 'Female', 20, 'Civil', 2, 'Pune'),
(25, 'Anjali Shetty', 'Female', 18, 'Electronics', 1, 'Mumbai'),
(26, 'Priya Pillai', 'Female', 19, 'Computer Science', 2, 'Mumbai'),
(27, 'Siddharth Gupta', 'Male', 19, 'Computer Science', 1, 'Jaipur'),
(28, 'Nikhil Bhat', 'Male', 19, 'Commerce', 2, 'Kochi'),
(29, 'Pooja Bhat', 'Female', 21, 'Computer Science', 4, 'Mumbai'),
(30, 'Shruti Menon', 'Female', 22, 'Computer Science', 4, 'Mumbai'),
(31, 'Suresh Reddy', 'Male', 18, 'Electronics', 1, 'Chennai'),
(32, 'Meera Menon', 'Female', 20, 'Civil', 2, 'Chennai'),
(33, 'Pranav Naidu', 'Male', 18, 'Commerce', 1, 'Bengaluru'),
(34, 'Siddharth Rao', 'Male', 22, 'Civil', 4, 'Chennai'),
(35, 'Sneha Rao', 'Female', 21, 'Civil', 4, 'Hyderabad'),
(36, 'Riya Menon', 'Female', 21, 'Electronics', 4, 'Hyderabad'),
(37, 'Rohan Pillai', 'Male', 19, 'Computer Science', 1, 'Bengaluru'),
(38, 'Anjali Kapoor', 'Female', 19, 'Commerce', 2, 'Mumbai'),
(39, 'Karan Desai', 'Male', 18, 'Civil', 1, 'Mumbai'),
(40, 'Ayaan Desai', 'Male', 18, 'Civil', 1, 'Kochi'),
(41, 'Neha Singh', 'Female', 20, 'Mechanical', 3, 'Kolkata'),
(42, 'Varun Shetty', 'Male', 20, 'Computer Science', 3, 'Mysuru'),
(43, 'Karan Naidu', 'Male', 20, 'Electronics', 2, 'Pune'),
(44, 'Siddharth Patel', 'Male', 20, 'Civil', 3, 'Jaipur'),
(45, 'Isha Kapoor', 'Female', 19, 'Computer Science', 1, 'Delhi'),
(46, 'Ishita Iyer', 'Female', 20, 'Mechanical', 2, 'Kochi'),
(47, 'Manish Singh', 'Male', 21, 'Mechanical', 3, 'Bengaluru'),
(48, 'Dev Kumar', 'Male', 18, 'Mechanical', 1, 'Delhi'),
(49, 'Kavya Shetty', 'Female', 21, 'Computer Science', 4, 'Mumbai'),
(50, 'Tarun Nair', 'Male', 20, 'Civil', 3, 'Delhi'),
(51, 'Varun Patel', 'Male', 19, 'Electronics', 1, 'Chennai'),
(52, 'Harsh Naidu', 'Male', 21, 'Electronics', 4, 'Delhi'),
(53, 'Dev Sharma', 'Male', 20, 'Civil', 2, 'Chennai'),
(54, 'Kavya Iyer', 'Female', 21, 'Civil', 4, 'Chennai'),
(55, 'Pranav Patel', 'Male', 20, 'Electronics', 3, 'Bengaluru'),
(56, 'Ananya Kumar', 'Female', 21, 'Commerce', 3, 'Pune'),
(57, 'Vikram Kumar', 'Male', 20, 'Computer Science', 2, 'Mumbai'),
(58, 'Shruti Reddy', 'Female', 21, 'Civil', 4, 'Kochi'),
(59, 'Nikhil Nair', 'Male', 21, 'Commerce', 4, 'Jaipur'),
(60, 'Harsh Menon', 'Male', 19, 'Commerce', 1, 'Pune');

INSERT INTO Courses VALUES
(101, 'Database Management Systems', 'Dr. Sharma', 4),
(102, 'Data Structures', 'Dr. Verma', 4),
(103, 'Operating Systems', 'Dr. Kapoor', 4),
(104, 'Digital Electronics', 'Dr. Rao', 3),
(105, 'Signals and Systems', 'Dr. Menon', 4),
(106, 'Thermodynamics', 'Dr. Nair', 3),
(107, 'Fluid Mechanics', 'Dr. Shetty', 4),
(108, 'Structural Analysis', 'Dr. Iyer', 4),
(109, 'Surveying', 'Dr. Bhat', 3),
(110, 'Financial Accounting', 'Dr. Desai', 3),
(111, 'Business Statistics', 'Dr. Pillai', 3),
(112, 'Engineering Mathematics', 'Dr. Naidu', 4);

INSERT INTO Enrollments VALUES
(1001, 1, 104, 4),
(1002, 1, 105, 4),
(1003, 1, 112, 4),
(1004, 2, 101, 2),
(1005, 2, 102, 1),
(1006, 2, 103, 1),
(1007, 2, 112, 1),
(1008, 3, 101, 1),
(1009, 3, 110, 2),
(1010, 3, 111, 1),
(1011, 3, 112, 1),
(1012, 4, 104, 6),
(1013, 4, 105, 5),
(1014, 4, 112, 6),
(1015, 5, 101, 3),
(1016, 5, 102, 4),
(1017, 5, 103, 4),
(1018, 5, 112, 3),
(1019, 6, 101, 5),
(1020, 6, 102, 5),
(1021, 6, 103, 5),
(1022, 6, 112, 5),
(1023, 7, 101, 5),
(1024, 7, 104, 6),
(1025, 7, 110, 6),
(1026, 7, 111, 5),
(1027, 7, 112, 5),
(1028, 8, 102, 6),
(1029, 8, 104, 6),
(1030, 8, 105, 6),
(1031, 8, 112, 6),
(1032, 9, 105, 6),
(1033, 9, 106, 6),
(1034, 9, 107, 5),
(1035, 9, 112, 6),
(1036, 10, 104, 3),
(1037, 10, 105, 3),
(1038, 10, 112, 3),
(1039, 11, 101, 4),
(1040, 11, 102, 4),
(1041, 11, 103, 4),
(1042, 11, 112, 3),
(1043, 12, 101, 5),
(1044, 12, 104, 5),
(1045, 12, 105, 5),
(1046, 12, 112, 5),
(1047, 13, 104, 7),
(1048, 13, 105, 8),
(1049, 13, 112, 7),
(1050, 14, 110, 6),
(1051, 14, 111, 6),
(1052, 14, 112, 5),
(1053, 15, 101, 8),
(1054, 15, 102, 7),
(1055, 15, 103, 7),
(1056, 15, 112, 8),
(1057, 16, 108, 1),
(1058, 16, 109, 2),
(1059, 16, 112, 2),
(1060, 17, 108, 2),
(1061, 17, 110, 2),
(1062, 17, 111, 2),
(1063, 17, 112, 2),
(1064, 18, 108, 8),
(1065, 18, 109, 7),
(1066, 18, 112, 8),
(1067, 19, 104, 1),
(1068, 19, 110, 1),
(1069, 19, 111, 2),
(1070, 19, 112, 1),
(1071, 20, 101, 3),
(1072, 20, 105, 4),
(1073, 20, 110, 3),
(1074, 20, 111, 3),
(1075, 20, 112, 4),
(1076, 21, 102, 6),
(1077, 21, 104, 5),
(1078, 21, 105, 6),
(1079, 21, 112, 6),
(1080, 22, 101, 1),
(1081, 22, 102, 2),
(1082, 22, 103, 1),
(1083, 22, 112, 2),
(1084, 23, 110, 4),
(1085, 23, 111, 4),
(1086, 23, 112, 4),
(1087, 24, 103, 4),
(1088, 24, 108, 3),
(1089, 24, 109, 3),
(1090, 24, 112, 4),
(1091, 25, 104, 1),
(1092, 25, 105, 2),
(1093, 25, 112, 1),
(1094, 26, 101, 4),
(1095, 26, 102, 3),
(1096, 26, 103, 3),
(1097, 26, 112, 4),
(1098, 27, 101, 1),
(1099, 27, 102, 2),
(1100, 27, 103, 2),
(1101, 27, 112, 2),
(1102, 28, 110, 3),
(1103, 28, 111, 3),
(1104, 28, 112, 3),
(1105, 29, 101, 8),
(1106, 29, 102, 8),
(1107, 29, 103, 7),
(1108, 29, 106, 7),
(1109, 29, 112, 8),
(1110, 30, 101, 8),
(1111, 30, 102, 7),
(1112, 30, 103, 7),
(1113, 30, 112, 7),
(1114, 31, 104, 2),
(1115, 31, 105, 1),
(1116, 31, 108, 1),
(1117, 31, 112, 2),
(1118, 32, 108, 4),
(1119, 32, 109, 4),
(1120, 32, 112, 4),
(1121, 33, 110, 2),
(1122, 33, 111, 2),
(1123, 33, 112, 1),
(1124, 34, 108, 8),
(1125, 34, 109, 7),
(1126, 34, 112, 7),
(1127, 35, 108, 8),
(1128, 35, 109, 8),
(1129, 35, 112, 8),
(1130, 36, 104, 8),
(1131, 36, 105, 7),
(1132, 36, 112, 8),
(1133, 37, 101, 2),
(1134, 37, 102, 2),
(1135, 37, 103, 2),
(1136, 37, 105, 1),
(1137, 38, 110, 3),
(1138, 38, 111, 3),
(1139, 38, 112, 4),
(1140, 39, 105, 2),
(1141, 39, 108, 2),
(1142, 39, 109, 1),
(1143, 39, 112, 2),
(1144, 40, 108, 1),
(1145, 40, 109, 1),
(1146, 40, 112, 1),
(1147, 41, 106, 5),
(1148, 41, 107, 5),
(1149, 41, 108, 6),
(1150, 41, 112, 5),
(1151, 42, 101, 5),
(1152, 42, 102, 6),
(1153, 42, 103, 5),
(1154, 42, 112, 5),
(1155, 43, 104, 3),
(1156, 43, 105, 4),
(1157, 43, 112, 4),
(1158, 44, 108, 6),
(1159, 44, 109, 6),
(1160, 44, 112, 6),
(1161, 45, 101, 2),
(1162, 45, 102, 2),
(1163, 45, 103, 1),
(1164, 46, 106, 4),
(1165, 46, 107, 3),
(1166, 46, 109, 3),
(1167, 46, 112, 3),
(1168, 47, 104, 5),
(1169, 47, 106, 6),
(1170, 47, 107, 5),
(1171, 47, 110, 5),
(1172, 47, 112, 6),
(1173, 48, 106, 2),
(1174, 48, 107, 2),
(1175, 48, 109, 1),
(1176, 48, 112, 2),
(1177, 49, 101, 7),
(1178, 49, 102, 8),
(1179, 49, 103, 7),
(1180, 49, 109, 7),
(1181, 49, 112, 8),
(1182, 50, 108, 5),
(1183, 50, 109, 5),
(1184, 50, 112, 5),
(1185, 51, 104, 2),
(1186, 51, 105, 2),
(1187, 51, 112, 2),
(1188, 52, 104, 8),
(1189, 52, 105, 7),
(1190, 52, 112, 7),
(1191, 53, 108, 3),
(1192, 53, 109, 4),
(1193, 53, 112, 3),
(1194, 54, 108, 8),
(1195, 54, 109, 8),
(1196, 54, 112, 8),
(1197, 55, 104, 6),
(1198, 55, 105, 5),
(1199, 55, 112, 5),
(1200, 56, 110, 5),
(1201, 56, 111, 6),
(1202, 56, 112, 6),
(1203, 57, 101, 3),
(1204, 57, 102, 4),
(1205, 57, 103, 4),
(1206, 57, 112, 4),
(1207, 58, 108, 7),
(1208, 58, 109, 7),
(1209, 58, 112, 7),
(1210, 59, 110, 8),
(1211, 59, 111, 7),
(1212, 59, 112, 7),
(1213, 60, 110, 1),
(1214, 60, 111, 1),
(1215, 60, 112, 1);

INSERT INTO Marks VALUES
(1, 104, 9, 15, 24),
(1, 105, 28, 69, 97),
(1, 112, 23, 54, 77),
(2, 101, 15, 33, 48),
(2, 102, 18, 33, 51),
(2, 103, 20, 46, 66),
(2, 112, 18, 54, 72),
(3, 101, 24, 49, 73),
(3, 110, 13, 28, 41),
(3, 111, 13, 27, 40),
(3, 112, 4, 15, 19),
(4, 104, 24, 55, 79),
(4, 105, 20, 26, 46),
(4, 112, 17, 36, 53),
(5, 101, 22, 43, 65),
(5, 102, 21, 47, 68),
(5, 103, 25, 52, 77),
(5, 112, 22, 50, 72),
(6, 101, 23, 56, 79),
(6, 102, 21, 47, 68),
(6, 103, 28, 66, 94),
(6, 112, 22, 49, 71),
(7, 101, 18, 36, 54),
(7, 104, 13, 35, 48),
(7, 110, 10, 24, 34),
(7, 111, 6, 32, 38),
(7, 112, 22, 43, 65),
(8, 102, 28, 66, 94),
(8, 104, 30, 63, 93),
(8, 105, 26, 64, 90),
(8, 112, 30, 70, 100),
(9, 105, 27, 60, 87),
(9, 106, 19, 43, 62),
(9, 107, 26, 57, 83),
(9, 112, 30, 70, 100),
(10, 104, 18, 45, 63),
(10, 105, 25, 66, 91),
(10, 112, 29, 70, 99),
(11, 101, 21, 37, 58),
(11, 102, 6, 18, 24),
(11, 103, 4, 4, 8),
(11, 112, 20, 39, 59),
(12, 101, 16, 28, 44),
(12, 104, 5, 8, 13),
(12, 105, 20, 38, 58),
(12, 112, 21, 36, 57),
(13, 104, 23, 60, 83),
(13, 105, 15, 47, 62),
(13, 112, 14, 23, 37),
(14, 110, 20, 44, 64),
(14, 111, 15, 40, 55),
(14, 112, 30, 59, 89),
(15, 101, 23, 56, 79),
(15, 102, 11, 14, 25),
(15, 103, 5, 5, 10),
(15, 112, 5, 15, 20),
(16, 108, 7, 16, 23),
(16, 109, 30, 67, 97),
(16, 112, 21, 32, 53),
(17, 108, 30, 69, 99),
(17, 110, 21, 42, 63),
(17, 111, 28, 70, 98),
(17, 112, 30, 70, 100),
(18, 108, 7, 16, 23),
(18, 109, 0, 3, 3),
(18, 112, 1, 13, 14),
(19, 104, 9, 18, 27),
(19, 110, 13, 35, 48),
(19, 111, 18, 39, 57),
(19, 112, 11, 34, 45),
(20, 101, 30, 70, 100),
(20, 105, 11, 43, 54),
(20, 110, 18, 54, 72),
(20, 111, 28, 67, 95),
(20, 112, 25, 62, 87),
(21, 102, 7, 15, 22),
(21, 104, 13, 36, 49),
(21, 105, 16, 41, 57),
(21, 112, 17, 42, 59),
(22, 101, 16, 41, 57),
(22, 102, 8, 15, 23),
(22, 103, 12, 25, 37),
(22, 112, 12, 20, 32),
(23, 110, 23, 64, 87),
(23, 111, 17, 46, 63),
(23, 112, 23, 52, 75),
(24, 103, 13, 47, 60),
(24, 108, 17, 50, 67),
(24, 109, 15, 31, 46),
(24, 112, 21, 49, 70),
(25, 104, 16, 48, 64),
(25, 105, 9, 42, 51),
(25, 112, 28, 69, 97),
(26, 101, 24, 60, 84),
(26, 102, 25, 61, 86),
(26, 103, 30, 57, 87),
(26, 112, 26, 51, 77),
(27, 101, 25, 60, 85),
(27, 102, 22, 51, 73),
(27, 103, 21, 50, 71),
(27, 112, 18, 63, 81),
(28, 110, 11, 29, 40),
(28, 111, 25, 51, 76),
(28, 112, 13, 29, 42),
(29, 101, 22, 46, 68),
(29, 102, 15, 14, 29),
(29, 103, 15, 33, 48),
(29, 106, 25, 50, 75),
(29, 112, 25, 52, 77),
(30, 101, 16, 37, 53),
(30, 102, 8, 29, 37),
(30, 103, 11, 39, 50),
(30, 112, 19, 48, 67),
(31, 104, 11, 30, 41),
(31, 105, 20, 47, 67),
(31, 108, 17, 27, 44),
(31, 112, 8, 18, 26),
(32, 108, 24, 54, 78),
(32, 109, 23, 56, 79),
(32, 112, 12, 26, 38),
(33, 110, 22, 60, 82),
(33, 111, 14, 39, 53),
(33, 112, 12, 22, 34),
(34, 108, 13, 54, 67),
(34, 109, 14, 38, 52),
(34, 112, 18, 40, 58),
(35, 108, 14, 39, 53),
(35, 109, 16, 29, 45),
(35, 112, 17, 48, 65),
(36, 104, 18, 24, 42),
(36, 105, 11, 20, 31),
(36, 112, 10, 28, 38),
(37, 101, 16, 37, 53),
(37, 102, 7, 21, 28),
(37, 103, 7, 38, 45),
(37, 105, 14, 37, 51),
(38, 110, 22, 32, 54),
(38, 111, 17, 45, 62),
(38, 112, 18, 48, 66),
(39, 105, 25, 55, 80),
(39, 108, 16, 55, 71),
(39, 109, 27, 54, 81),
(39, 112, 26, 52, 78),
(40, 108, 16, 33, 49),
(40, 109, 14, 14, 28),
(40, 112, 19, 42, 61),
(41, 106, 22, 40, 62),
(41, 107, 18, 48, 66),
(41, 108, 18, 34, 52),
(41, 112, 7, 18, 25),
(42, 101, 13, 23, 36),
(42, 102, 9, 29, 38),
(42, 103, 11, 32, 43),
(42, 112, 11, 43, 54),
(43, 104, 16, 41, 57),
(43, 105, 24, 69, 93),
(43, 112, 21, 57, 78),
(44, 108, 17, 47, 64),
(44, 109, 14, 21, 35),
(44, 112, 8, 24, 32),
(45, 101, 14, 30, 44),
(45, 102, 2, 32, 34),
(45, 103, 7, 0, 7),
(46, 106, 7, 22, 29),
(46, 107, 11, 23, 34),
(46, 109, 24, 40, 64),
(46, 112, 15, 34, 49),
(47, 104, 26, 70, 96),
(47, 106, 19, 55, 74),
(47, 107, 19, 41, 60),
(47, 110, 21, 48, 69),
(47, 112, 19, 57, 76),
(48, 106, 14, 23, 37),
(48, 107, 12, 31, 43),
(48, 109, 16, 54, 70),
(48, 112, 13, 26, 39),
(49, 101, 24, 49, 73),
(49, 102, 27, 61, 88),
(49, 103, 23, 46, 69),
(49, 109, 12, 32, 44),
(49, 112, 17, 43, 60),
(50, 108, 15, 36, 51),
(50, 109, 19, 50, 69),
(50, 112, 18, 49, 67),
(51, 104, 13, 40, 53),
(51, 105, 19, 33, 52),
(51, 112, 8, 25, 33),
(52, 104, 26, 70, 96),
(52, 105, 24, 68, 92),
(52, 112, 26, 60, 86),
(53, 108, 12, 23, 35),
(53, 109, 10, 34, 44),
(53, 112, 16, 34, 50),
(54, 108, 7, 32, 39),
(54, 109, 17, 50, 67),
(54, 112, 13, 25, 38),
(55, 104, 25, 55, 80),
(55, 105, 15, 41, 56),
(55, 112, 22, 53, 75),
(56, 110, 16, 34, 50),
(56, 111, 16, 45, 61),
(56, 112, 24, 44, 68),
(57, 101, 26, 51, 77),
(57, 102, 14, 45, 59),
(57, 103, 14, 26, 40),
(57, 112, 4, 25, 29),
(58, 108, 7, 10, 17),
(58, 109, 5, 3, 8),
(58, 112, 6, 12, 18),
(59, 110, 25, 50, 75),
(59, 111, 16, 32, 48),
(59, 112, 5, 35, 40),
(60, 110, 23, 39, 62),
(60, 111, 24, 46, 70),
(60, 112, 19, 58, 77);

INSERT INTO Attendance VALUES
(1, 104, 64.3),
(1, 105, 66.7),
(1, 112, 80.7),
(2, 101, 78.0),
(2, 102, 86.2),
(2, 103, 89.9),
(2, 112, 69.5),
(3, 101, 89.9),
(3, 110, 81.8),
(3, 111, 79.6),
(3, 112, 84.3),
(4, 104, 63.4),
(4, 105, 95.6),
(4, 112, 68.1),
(5, 101, 60.2),
(5, 102, 97.0),
(5, 103, 74.3),
(5, 112, 97.1),
(6, 101, 86.9),
(6, 102, 100),
(6, 103, 90.5),
(6, 112, 60.6),
(7, 101, 71.5),
(7, 104, 71.6),
(7, 110, 82.7),
(7, 111, 57.6),
(7, 112, 65.9),
(8, 102, 90.3),
(8, 104, 100),
(8, 105, 96.1),
(8, 112, 100),
(9, 105, 77.2),
(9, 106, 100),
(9, 107, 67.0),
(9, 112, 86.7),
(10, 104, 100),
(10, 105, 93.2),
(10, 112, 87.5),
(11, 101, 52.7),
(11, 102, 60.9),
(11, 103, 64.6),
(11, 112, 87.6),
(12, 101, 82.4),
(12, 104, 66.5),
(12, 105, 60.1),
(12, 112, 69.1),
(13, 104, 94.1),
(13, 105, 93.1),
(13, 112, 79.2),
(14, 110, 83.9),
(14, 111, 90.5),
(14, 112, 94.7),
(15, 101, 81.9),
(15, 102, 64.0),
(15, 103, 88.7),
(15, 112, 70.0),
(16, 108, 89.6),
(16, 109, 77.9),
(16, 112, 84.1),
(17, 108, 100),
(17, 110, 100),
(17, 111, 90.4),
(17, 112, 98.4),
(18, 108, 71.0),
(18, 109, 68.4),
(18, 112, 55.1),
(19, 104, 81.2),
(19, 110, 66.4),
(19, 111, 86.9),
(19, 112, 88.3),
(20, 101, 76.1),
(20, 105, 97.3),
(20, 110, 94.2),
(20, 111, 88.4),
(20, 112, 69.4),
(21, 102, 76.7),
(21, 104, 82.6),
(21, 105, 82.7),
(21, 112, 64.6),
(22, 101, 84.0),
(22, 102, 71.3),
(22, 103, 74.5),
(22, 112, 84.6),
(23, 110, 91.4),
(23, 111, 70.9),
(23, 112, 80.5),
(24, 103, 79.4),
(24, 108, 82.5),
(24, 109, 100),
(24, 112, 83.7),
(25, 104, 82.1),
(25, 105, 81.9),
(25, 112, 82.4),
(26, 101, 81.4),
(26, 102, 87.1),
(26, 103, 98.5),
(26, 112, 97.9),
(27, 101, 88.4),
(27, 102, 63.5),
(27, 103, 94.7),
(27, 112, 82.5),
(28, 110, 59.9),
(28, 111, 85.9),
(28, 112, 77.8),
(29, 101, 86.8),
(29, 102, 87.4),
(29, 103, 59.7),
(29, 106, 92.8),
(29, 112, 62.5),
(30, 101, 90.7),
(30, 102, 96.9),
(30, 103, 69.8),
(30, 112, 72.6),
(31, 104, 79.3),
(31, 105, 78.6),
(31, 108, 57.7),
(31, 112, 79.4),
(32, 108, 75.8),
(32, 109, 70.7),
(32, 112, 73.2),
(33, 110, 60.6),
(33, 111, 90.7),
(33, 112, 71.5),
(34, 108, 87.7),
(34, 109, 90.3),
(34, 112, 89.7),
(35, 108, 78.5),
(35, 109, 80.3),
(35, 112, 85.9),
(36, 104, 66.4),
(36, 105, 70.5),
(36, 112, 62.0),
(37, 101, 57.5),
(37, 102, 56.6),
(37, 103, 66.2),
(37, 105, 74.0),
(38, 110, 89.7),
(38, 111, 81.7),
(38, 112, 92.8),
(39, 105, 88.6),
(39, 108, 68.0),
(39, 109, 92.2),
(39, 112, 91.8),
(40, 108, 63.9),
(40, 109, 81.6),
(40, 112, 54.8),
(41, 106, 72.7),
(41, 107, 93.0),
(41, 108, 80.3),
(41, 112, 91.2),
(42, 101, 66.0),
(42, 102, 62.4),
(42, 103, 66.3),
(42, 112, 78.8),
(43, 104, 72.0),
(43, 105, 99.2),
(43, 112, 74.7),
(44, 108, 69.7),
(44, 109, 74.2),
(44, 112, 85.9),
(45, 101, 82.6),
(45, 102, 82.6),
(45, 103, 76.6),
(46, 106, 78.9),
(46, 107, 74.8),
(46, 109, 71.1),
(46, 112, 82.6),
(47, 104, 100),
(47, 106, 100),
(47, 107, 85.7),
(47, 110, 80.9),
(47, 112, 88.9),
(48, 106, 93.6),
(48, 107, 61.8),
(48, 109, 87.5),
(48, 112, 71.6),
(49, 101, 80.9),
(49, 102, 89.9),
(49, 103, 75.0),
(49, 109, 75.3),
(49, 112, 88.7),
(50, 108, 65.4),
(50, 109, 90.7),
(50, 112, 83.1),
(51, 104, 71.3),
(51, 105, 69.9),
(51, 112, 76.3),
(52, 104, 91.1),
(52, 105, 78.1),
(52, 112, 92.5),
(53, 108, 82.9),
(53, 109, 82.5),
(53, 112, 71.9),
(54, 108, 97.8),
(54, 109, 77.7),
(54, 112, 77.0),
(55, 104, 100),
(55, 105, 85.6),
(55, 112, 90.5),
(56, 110, 71.2),
(56, 111, 64.1),
(56, 112, 98.6),
(57, 101, 80.1),
(57, 102, 80.4),
(57, 103, 65.6),
(57, 112, 62.1),
(58, 108, 85.7),
(58, 109, 55.0),
(58, 112, 78.9),
(59, 110, 57.3),
(59, 111, 65.6),
(59, 112, 67.1),
(60, 110, 72.0),
(60, 111, 73.1),
(60, 112, 92.5);


-- ============================================================
-- 4. ANALYSIS QUERIES
-- ============================================================

-- 4.1 List all students with their department and year
SELECT Student_ID, Name, Department, Year
FROM Students
ORDER BY Department, Year;

-- 4.2 Total students per department
SELECT Department, COUNT(*) AS Total_Students
FROM Students
GROUP BY Department;

-- 4.3 Average total marks per student
SELECT s.Student_ID, s.Name, ROUND(AVG(m.Total), 2) AS Avg_Marks
FROM Students s
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY s.Student_ID, s.Name
ORDER BY Avg_Marks DESC;

-- 4.4 Top 3 performing students overall
SELECT s.Name, ROUND(AVG(m.Total), 2) AS Avg_Marks
FROM Students s
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY s.Student_ID, s.Name
ORDER BY Avg_Marks DESC
LIMIT 3;

-- 4.5 Course-wise average marks (identify difficult/easy courses)
SELECT c.Course_Name, ROUND(AVG(m.Total), 2) AS Avg_Marks,
       ROUND(AVG(m.Internal), 2) AS Avg_Internal,
       ROUND(AVG(m.External), 2) AS Avg_External
FROM Courses c
JOIN Marks m ON c.Course_ID = m.Course_ID
GROUP BY c.Course_Name
ORDER BY Avg_Marks;

-- 4.6 Pass/Fail status per student per course (assume 40% of 100 = pass)
SELECT s.Name, c.Course_Name, m.Total,
       CASE WHEN m.Total >= 40 THEN 'Pass' ELSE 'Fail' END AS Result
FROM Marks m
JOIN Students s ON m.Student_ID = s.Student_ID
JOIN Courses c ON m.Course_ID = c.Course_ID;

-- 4.7 Number of students who failed, per course
SELECT c.Course_Name, COUNT(*) AS Failed_Count
FROM Marks m
JOIN Courses c ON m.Course_ID = c.Course_ID
WHERE m.Total < 40
GROUP BY c.Course_Name;

-- 4.8 Attendance below 75% (shortage list, common academic rule)
SELECT s.Name, c.Course_Name, a.Attendance_Percentage
FROM Attendance a
JOIN Students s ON a.Student_ID = s.Student_ID
JOIN Courses c ON a.Course_ID = c.Course_ID
WHERE a.Attendance_Percentage < 75
ORDER BY a.Attendance_Percentage;

-- 4.9 Average attendance per department
SELECT s.Department, ROUND(AVG(a.Attendance_Percentage), 2) AS Avg_Attendance
FROM Students s
JOIN Attendance a ON s.Student_ID = a.Student_ID
GROUP BY s.Department;

-- 4.10 Correlation check: attendance vs marks (per student per course)
SELECT s.Name, c.Course_Name, a.Attendance_Percentage, m.Total
FROM Attendance a
JOIN Marks m ON a.Student_ID = m.Student_ID AND a.Course_ID = m.Course_ID
JOIN Students s ON a.Student_ID = s.Student_ID
JOIN Courses c ON a.Course_ID = c.Course_ID
ORDER BY a.Attendance_Percentage DESC;

-- 4.11 Number of students enrolled per course
SELECT c.Course_Name, COUNT(e.Student_ID) AS Total_Enrolled
FROM Courses c
LEFT JOIN Enrollments e ON c.Course_ID = e.Course_ID
GROUP BY c.Course_Name
ORDER BY Total_Enrolled DESC;

-- 4.12 Students enrolled in more than 1 course
SELECT s.Name, COUNT(e.Course_ID) AS Courses_Taken
FROM Students s
JOIN Enrollments e ON s.Student_ID = e.Student_ID
GROUP BY s.Name
HAVING COUNT(e.Course_ID) > 1;

-- 4.13 Semester-wise enrollment count
SELECT Semester, COUNT(*) AS Total_Enrollments
FROM Enrollments
GROUP BY Semester
ORDER BY Semester;

-- 4.14 Gender-wise performance comparison
SELECT s.Gender, ROUND(AVG(m.Total), 2) AS Avg_Marks
FROM Students s
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY s.Gender;

-- 4.15 City-wise student distribution
SELECT City, COUNT(*) AS Student_Count
FROM Students
GROUP BY City
ORDER BY Student_Count DESC;

-- 4.16 Rank students within their department by average marks
SELECT s.Department, s.Name, ROUND(AVG(m.Total), 2) AS Avg_Marks,
       RANK() OVER (PARTITION BY s.Department ORDER BY AVG(m.Total) DESC) AS Dept_Rank
FROM Students s
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY s.Department, s.Name;

-- 4.17 Faculty-wise average student performance
SELECT c.Faculty, ROUND(AVG(m.Total), 2) AS Avg_Marks
FROM Courses c
JOIN Marks m ON c.Course_ID = m.Course_ID
GROUP BY c.Faculty
ORDER BY Avg_Marks DESC;

-- 4.18 Students with high attendance but low marks (at-risk despite discipline)
SELECT s.Name, c.Course_Name, a.Attendance_Percentage, m.Total
FROM Attendance a
JOIN Marks m ON a.Student_ID = m.Student_ID AND a.Course_ID = m.Course_ID
JOIN Students s ON a.Student_ID = s.Student_ID
JOIN Courses c ON a.Course_ID = c.Course_ID
WHERE a.Attendance_Percentage >= 80 AND m.Total < 50;
