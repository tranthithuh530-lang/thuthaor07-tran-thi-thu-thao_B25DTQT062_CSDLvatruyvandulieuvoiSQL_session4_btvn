-- bài 1

CREATE DATABASE Company_DB;
USE Company_DB;
CREATE TABLE Nhan_vien(
 Employee_id INT PRIMARY KEY AUTO_INCREMENT,
 First_name VARCHAR(50),
 Ho VARCHAR(50)
);

-- bài 2 
ALTER TABLE Nhan_vien
ADD COLUMN HireDate DATE,
ADD COLUMN Luong INT;
-- bài 3

INSERT INTO Nhan_vien(First_name, Ho, HireDate, Luong)
VALUES ('An','Nguyen','2023-05-10',15000000),
('Binh','Tran','2023-06-15',12000000),
('Chi','Le','2023-07-01',18000000)
-- bài 4

UPDATE Nhan_vien
SET Luong=4800
WHERE Employee_id=2;
UPDATE Nhan_vien
SET HireDate='2021-08-01'
WHERE First_name='David';
-- bài 5

DELETE FROM Nhan_vien
WHERE Employee_id=1;
DELETE FROM Nhan_vien
WHERE Luong<5000;
-- bài 6

SELECT * FROM Nhan_vien;
SELECT * FROM Nhan_vien
WHERE Luong>5000;
SELECT * FROM Nhan_vien
ORDER BY HireDate DESC;
SELECT * FROM Nhan_vien
WHERE Luong>5000
ORDER BY HireDate DESC;

-- bài 7 
SELECT Employee_id,
COUNT(*) AS so_luong_nhan_vien
FROM Nhan_vien
GROUP BY Employee_id;

ALTER TABLE Nhan_vien
ADD ten_bo_phan VARCHAR(100);

SELECT ten_bo_phan,
COUNT(*) AS so_luong_nhan_vien
FROM Nhan_vien
GROUP BY ten_bo_phan;

SELECT ten_bo_phan,
AVG(luong) AS Luong_tb
FROM Nhan_vien
GROUP BY ten_bo_phan;

SELECT ten_bo_phan,
AVG(Luong) AS Luong_tb
FROM Nhan_vien
GROUP BY ten_bo_phan
HAVING AVG(Luong)>5000;
