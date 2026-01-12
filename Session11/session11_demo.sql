create database session11_demo;
use session11_demo;

DROP TABLE IF EXISTS students;
CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    major VARCHAR(50)
);

INSERT INTO students (id, full_name, age, major) VALUES 
(1, 'James Smith', 20, 'Computer Science'),
(2, 'Mary Johnson', 21, 'Data Science'),
(3, 'Robert Williams', 19, 'Information Technology'),
(4, 'Patricia Brown', 22, 'Cyber Security'),
(5, 'Jennifer Jones', 20, 'Artificial Intelligence'),
(6, 'Michael Garcia', 21, 'Computer Science'),
(7, 'Linda Miller', 19, 'Data Science'),
(8, 'Elizabeth Davis', 22, 'Information Technology'),
(9, 'Barbara Rodriguez', 20, 'Cyber Security'),
(10, 'William Martinez', 21, 'Artificial Intelligence');
SELECT * FROM students;

delimiter //
create procedure get_user_limit_100 ()
begin
	select * from students;
end //
delimiter ;
-- gọi thu tục
call get_user_limit_100();
-- xoa thu tuc
drop procedure if exists get_user_limit_100;

-- Thủ tục tính tổng 2 số nguyên
delimiter //
create procedure sumAB (in a int,  in b int,  out sum int)
begin
	-- tinh sum= a+b
    set sum = a +b;
end //
delimiter ;

call sumAB(2,4, @result);-- Khai báo tham số từ bên ngoài
SELECT @result;

-- INOUT
delimiter //
create procedure luyThua(inout a int)
begin
	set a = a*a;
end //
delimiter ;

set @num =10;
call luyThua(@num);
SELECT @num;


-- Tạo 5 thủ tục:

-- lấy danh sách người dùng theo phân trang
delimiter //
create procedure get_user_pagination ()
begin
	select * from students order by id asc limit 1 offset 2;
end //
delimiter ;
call  get_user_pagination(); 


-- thêm mới 1 người dùng
delimiter //
create procedure add_student (in n_id int, in n_full_name varchar(100), in n_age int)
begin
    insert into students(id, full_name, age) values (n_id, n_full_name, n_age);
end //
delimiter ;

call add_student (12345678, 'Le Nhat Linh', 19);
select * from students where id = 12345678;


-- chỉnh sửa thông tin người dùng theo id
DROP PROCEDURE IF EXISTS update_user_by_id;
delimiter //
create procedure update_user_by_id (
    in p_id int, 
    in p_new_name varchar(100), 
    in p_new_age int
)
begin
    update students 
    set full_name = p_new_name, 
        age = p_new_age 
    where id = p_id;
end //
delimiter ;
call update_user_by_id(999999, 'Linh Le', 20);
select * from students where id = 999999;


-- xóa 1 người dùng
DROP PROCEDURE IF EXISTS delete_student;
DELIMITER //
CREATE PROCEDURE delete_student (IN p_id INT)
BEGIN
    DELETE FROM students WHERE id = p_id;
END //
DELIMITER ;



-- tìm người dùng theo tên hoặc email (tìm kiếm tương đối)
DROP PROCEDURE IF EXISTS search_student_by_name;
DELIMITER //
CREATE PROCEDURE search_student_by_name (IN p_keyword VARCHAR(100))
BEGIN
-- CONCAT
    SELECT * FROM students 
    WHERE full_name LIKE CONCAT('%', p_keyword, '%');
END //
DELIMITER ;
CALL search_student_by_name('Linh');
