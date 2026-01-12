-- Biến và câu lệnh điều kiện 
-- tính chỉ số BMI và xét các trường hợp của BMI

delimiter //
create procedure calBMI (w double, h double, OUT rs varchar(50))
begin
	declare bmi double default 0;
    set bmi = w/(h*h); -- tính BMI 
    if bmi < 18.5 then
		set rs = 'gầy';
	elseif bmi < 24.5 then
		set rs= 'binh thuong';
	else set bmi = 'beo';
    end if;
    
    
    set rs = case when bmi < 18.5 then 'gay' when bmi < 24.5 then'binh thuong' else 'beo' end;
end //
delimiter ;
call calBMI (70, 1.7, @rs);
select @rs;