use RikkeiClinicDB;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
END //

DELIMITER ;
-- phân tích lỗi
CALL AddInventory(10, -500); 
select * from  Inventory;
-- do không kiểm tra mã nguồn lên nó sẽ vẫn truyền - 500 
DROP PROCEDURE IF EXISTS AddInventory;
-- sửa lại 
 DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
if p_quantity <= 0 then  signal sqlstate '45000'
        set message_text = 'Quantity must be greater than 0';
else
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
end if;
END //

DELIMITER ;
