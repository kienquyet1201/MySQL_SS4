CREATE DATABASE university_exam;
USE university_exam;

CREATE TABLE student(
	stuId INT PRIMARY KEY AUTO_INCREMENT,
	stuName VARCHAR(50) NOT NULL,
	stuBirth DATE,
	stuEmail VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE teacher(
	teaId INT PRIMARY KEY AUTO_INCREMENT,
	teaName VARCHAR(50) NOT NULL,
	teaEmail VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course(
	couId INT PRIMARY KEY AUTO_INCREMENT,
	couName VARCHAR(50) NOT NULL,
    couDes TEXT,
    couLes INT CHECK(couLes > 0),
    idTea INT,
    FOREIGN KEY(idTea) REFERENCES teacher(teaId)
);

CREATE TABLE Enrollment(
	stuId INT,
    couId INT,
    enroll_date DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (stuId, couId), 
    FOREIGN KEY (stuId) REFERENCES student(stuId),
    FOREIGN KEY (couId) REFERENCES Course(couId)
);

CREATE TABLE Score(
	stuId INT,
    couId INT,
    final_exam DECIMAL(2,0) CHECK (final_exam BETWEEN 0 AND 10),
    midterm_exam DECIMAL(2,0) CHECK (midterm_exam BETWEEN 0 AND 10),
    PRIMARY KEY (stuId, couId), 
    FOREIGN KEY (stuId) REFERENCES student(stuId),
    FOREIGN KEY (couId) REFERENCES Course(couId)
);