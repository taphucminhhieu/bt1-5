create database b1;
use b1;

drop database b1;

-- 1. In ra danh sách tất cả Khóa học kèm theo tên giảng viên dạy khóa đó. Đảm bảo khóa học chưa có giảng viên vẫn phải xuất hiện trong báo cáo.  
-- mối quan hệ 1-n giữa khoá học và giảng viên dùng  join để truy vấn id khoá học đó và giảng viên đó 
select 
	course.name_course,
    teacher.name_teacher
from course
left join teacher on course.id_teacher = teacher.id_teacher;

--  2.	Tìm danh sách sinh viên sinh năm 2005.
-- c1: dùng select * để truy vấn dữ liệu - cách 2 gọi trực tiếp từng cái 
select  id_student, name_student, class_student, birthday_student
from student
where year(birthday) = 2005;

--  3.	In ra bảng điểm của riêng môn "Lập trình Web" (Gồm: Tên SV, Mã SV, Điểm thi). Sắp xếp điểm từ cao xuống thấp.
select 
    student.id_student, 
    student.name_student, 
    grade.score
from student
join grade on student.id_student = grade.id_student
join subject on grade.id_subject = subject.id_subject
where subject.name_subject = 'web programming'
order by grade.score desc;

-- 4.	In ra 1 báo cáo tổng hợp toàn trung tâm gồm: Tên Sinh Viên, Tên Khóa Học, và Tên Giảng Viên phụ trách khóa đó. 
select 
    student.name_student, 
    course.name_course, 
    teacher.name_teacher
from enrollment
join student on enrollment.id_student = student.id_student
join course on enrollment.id_course = course.id_course
left join teacher on course.id_teacher = teacher.id_teacher;


