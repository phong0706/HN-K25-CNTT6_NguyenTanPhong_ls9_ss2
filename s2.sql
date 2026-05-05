CREATE DATABASE IF NOT EXISTS ls9ss2_db;
USE ls9ss2_db;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';

CREATE INDEX idx_phone ON Patients(Phone);

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';

DELIMITER //
CREATE PROCEDURE TestInsertSpeed()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('Test Patient', '099999999', 30, 'Test Address');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

SET @start_time = MICROSECOND(NOW());
CALL TestInsertSpeed();
SET @end_time = MICROSECOND(NOW());
SELECT @end_time - @start_time AS execution_time_with_index;