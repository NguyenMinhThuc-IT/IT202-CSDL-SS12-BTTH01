CREATE DATABASE student_management_db;
USE student_management_db;

CREATE TABLE student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    birthday DATE NOT NULL,
    phone VARCHAR(20)
);

INSERT INTO student(name, birthday, phone)
VALUES
('Nguyen Van A', '2001-05-10', '0901234567');

DELIMITER //

CREATE TRIGGER tg_check_birthday_before_insert
BEFORE INSERT
ON student
FOR EACH ROW
BEGIN

    IF NEW.birthday >= CURRENT_DATE THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi he thong: Ngay sinh khong hop le, phai nho hon ngay hom nay!';

    END IF;

END //

DELIMITER ;

INSERT INTO student(name, birthday, phone)
VALUES
(
    'Tran Van B',
    CURRENT_DATE,
    '0911111111'
);

INSERT INTO student(name, birthday, phone)
VALUES
(
    'Le Thi C',
    '2000-01-01',
    '0922222222'
);

SELECT * FROM student;