-- 1. Cầu trúc bằng Giỏ hàng (Tạm thời)
USE session3;
CREATE TABLE CART_ITEMS (
CartItemID INT PRIMARY KEY AUTO_INCREMENT,
UserID INT, -- ID của người mua hàng
ProductID INT, -- ID sản phẩm
nameItem VARCHAR(50) NOT NULL,
Quantity INT CHECK(Quantity > 0), -- Số lượng
AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP
);
-- Thêm sản phẩm vào giỏ hàng
INSERT INTO CART_ITEMS(UserID, ProductID, nameItem, Quantity)
VALUES (1, 1, 'Sữa', 1);

-- Mở ứng dụng lên xem bên trong có những mặt hàng gì
SELECT * FROM CART_ITEMS;

-- Update số lượng sản phầm
UPDATE CART_ITEMS 
SET Quantity = 5
WHERE nameItem = 'Sữa';

-- Xóa lốc sữa khỏi giỏ hàng
DELETE FROM CART_ITEMS
WHERE nameItem = 'Sữa'

