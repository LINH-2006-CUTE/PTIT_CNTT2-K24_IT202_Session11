CREATE DATABASE IF NOT EXISTS SocialLab;
USE SocialLab;

DROP TABLE IF EXISTS posts;

CREATE TABLE posts_session11 (
    post_id INT PRIMARY KEY, 
    content TEXT NOT NULL,               
    author VARCHAR(100) NOT NULL,           
    likes_count INT DEFAULT 0               
);

INSERT INTO posts_session11 (content, author, likes_count) VALUES 
('Chào mừng mọi người đến với SocialLab!', 'Admin', 10),
('Hôm nay học SQL thú vị thật!', 'Linh Le', 25),
('Có ai biết cách tối ưu Procedure không?', 'Minh Anh', 5),
('Thời tiết hôm nay ở Hà Nội thật đẹp.', 'Hoang Nam', 12),
('Chia sẻ lộ trình học Back-end cho người mới.', 'Thu Thao', 50),
('Database là trái tim của mọi ứng dụng.', 'TechMaster', 30),
('Vừa hoàn thành bài tập về SQL Joins.', 'Phuong Vy', 8),
('Chúc mọi người một tuần làm việc hiệu quả!', 'Gia Bao', 15),
('Làm sao để kết nối MySQL với Python nhỉ?', 'Quoc Huy', 22),
('Deep learning đang thay đổi thế giới.', 'AI_Expert', 100),
('Cà phê sáng và code, combo hoàn hảo.', 'CoffeeLover', 18),
('Đừng quên backup dữ liệu thường xuyên nhé.', 'DBA_Team', 40),
('Dự án SocialLab bắt đầu khởi động!', 'ProjectManager', 11),
('Tìm đồng đội làm đồ án tốt nghiệp.', 'Student_99', 7),
('Một ngày làm việc bận rộn nhưng vui.', 'Le Nhat Linh', 33),
('React hay Vue, cái nào dễ học hơn?', 'Frontend_Dev', 27),
('Mẹo viết Query nhanh hơn 50%.', 'SQL_Tips', 65),
('Giao diện tối giúp bảo vệ mắt khi code đêm.', 'NightOwl', 14),
('Cơ hội việc làm cho sinh viên mới ra trường.', 'HR_Career', 90),
('Hẹn gặp lại các bạn trong bài đăng tới!', 'User_End', 3);
SELECT * FROM posts_session11;


-- Task 1 (CREATE): Viết thủ tục sp_CreatePost để thêm bài viết mới.
-- Sử dụng tham số IN cho content và author.
-- Sử dụng tham số OUT để trả về post_id của bài viết vừa tạo.
drop procedure if exists sp_CreatePost;
delimiter //
create procedure sp_CreatePost (
	in sp_post_id int,
    in sp_content varchar(100),
    in sp_author varchar(100),
    out new_post_id int
)
begin
	insert into posts_session11 (post_id, content, author) value (sp_post_id, sp_content, sp_author);
	set new_post_id = (select max(post_id) from posts_session11);
end //
delimiter ;
CALL sp_CreatePost(9999999, 'Học Stored Procedure cùng Pl', 'Linh Le', @new_id);
SELECT @new_id AS 'new_id';



-- Task 2 (READ & SEARCH): Viết thủ tục sp_SearchPost để tìm kiếm.
-- Sử dụng tham số IN là từ khóa tìm kiếm.
-- Kết quả trả về danh sách các bài viết có nội dung chứa từ khóa đó.
drop procedure if exists sp_searchpost;
delimiter //
create procedure sp_searchpost (in p_keyword varchar(100))
begin
    select * from posts_session11 
    where content like concat('%', p_keyword, '%');
end //
delimiter ;

call sp_searchpost('sociallab');


-- Task 3 (UPDATE): Viết thủ tục sp_IncreaseLike để tăng tương tác.
-- Sử dụng tham số IN cho post_id.
-- Sử dụng tham số INOUT để truyền vào số Like hiện tại và nhận lại số Like mới sau khi đã cộng thêm 1.
drop procedure if exists sp_increaselike;
delimiter //
create procedure sp_increaselike (
    in p_post_id int, 
    inout p_likes int
)
begin
    update posts_session11 
    set likes_count = likes_count + 1 
    where post_id = p_post_id;
    set p_likes = p_likes + 1;
end //
delimiter ;
set @current_likes = 10; 
call sp_increaselike(1, @current_likes);
select @current_likes as 'so_like_moi';
 


-- Task 4 (DELETE): Viết thủ tục sp_DeletePost.
-- Sử dụng tham số IN là post_id để xóa bài viết tương ứng.
drop procedure if exists sp_deletepost;
delimiter //
create procedure sp_deletepost (in p_post_id int)
begin
    delete from posts_session11 
    where post_id = p_post_id;
end //
delimiter ;

call sp_deletepost(9999999);


-- ======================================================
-- Thực hiện chuỗi thao tác sau để kiểm tra logic:

-- Tạo 2 bài viết mới và dùng biến để xem ID trả về.
call sp_createpost(1001, 'hello mọi người, đây là bài viết đầu tiên!', 'lin', @id_1);
select @id_1 as 'id_bai_1';

call sp_createpost(1002, 'hello pl, bài tập sql này rất hay', 'lin', @id_2);
select @id_2 as 'id_bai_2';


-- Tìm kiếm các bài viết có chữ "hello".
call sp_searchpost('hello');


-- Tăng Like cho bài viết vừa tạo (sử dụng biến @ để truyền và nhận giá trị từ INOUT).
set @current_likes = 0; 
call sp_increaselike(1001, @current_likes);
select @current_likes as 'so_like_moi_cua_bai_651003';


-- Xóa một bài viết bất kỳ.
call sp_deletepost(1001);


-- Xóa bỏ (Drop) tất cả các thủ tục đã tạo sau khi hoàn thành.
select * from posts_session11 where post_id = 1002;