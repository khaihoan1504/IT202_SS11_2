use it202_ss11;

-- Phần A: Phân tích 
delimiter // 

create procedure AddInventory(in p_item_id int, in p_quantity int)
begin
	update Inventory
    set stock_quantity = stock_quantity + p_quantity
    where item_id = p_item_id;
end //

delimiter ;

-- Khi chạy lệnh không có check tính hợp lệ của dữ liệu làm cho sai lệch kết quả
call AddInventory(10, -500);

select * 
from Inventory 
where item_id = 10;

-- Phần B: Sửa chữa mã nguồn
drop procedure if exists AddInventory;

delimiter //

create procedure AddInventory(in p_item_id int, in p_quantity int)
begin 
	update Inventory
    set stock_quantity = stock_quantity + p_quantity
    where item_id = p_item_id 
      and p_quantity > 0;
end //

delimiter ;


