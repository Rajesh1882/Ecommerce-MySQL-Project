-- select all users who live in "Chennai" -- 

select user_id,name,phone,address
from users
where address like '%chennai%';

-- Select top 10 products with lowest stock --

select product_id,name,stock
from products
order by stock asc
limit 10;
	
-- Restriction & Sorting --

-- Find products priced between 799 and 4999 --

select product_id,name,price
from products
where price between 799 and 4999
order by price desc;

-- Show all orders where status = 'Delivered' --

select order_id,user_id,order_date,status
from orders
where status = 'delivered';

-- List top 5 users with most recent sign-up date --

select user_id, name,email,created_at
from users
order by created_at desc
limit 5;

-- Aggregate Functions --

-- Count how many users registered this year --

select count(*) as total_customer
from users
where year(created_at) = 2025;

-- Find maximum price of product in Electronics category. --

select max(price) as max_price
from products
where category_id = (
                      select category_id from categories where name = 'electronics'
                      );


-- Calculate average products price --

select avg(price) as avg_price
from products;

-- Subquery --

-- Find users who placed more than 5 orders (subquery with HAVING) --

select user_id, count(order_id) as total_order
from orders
group by user_id
having count(order_id) >= 5;

-- Find product(s) with price greater than average price --

select product_id,name,price 
from products
where price > ( select avg(price) from products);

-- Find users who never placed an order (NOT IN subquery) --

select user_id,name,email
from users
where user_id not in (select distinct user_id from orders);

-- Joins -- 

-- List all orders with user details (INNER JOIN) --

select o.order_id, o.order_date,o.status,u.name,u.email
from orders o 
inner join users u
on u.user_id = o.user_id;

-- Show all users and their orders (LEFT JOIN) --

select u.user_id, u.name, o.order_id, o.status
from users u
left join orders o
on u.user_id = o.user_id;

-- Display product name with its category name (EQUI JOIN) --

select p.product_id, p.name as product_name, c.name as category_name
from products p 
join categories c on p.category_id = p.category_id;

-- Stored Procedures --

-- Procedure to place a new order (insert into orders & order_items) --

DELIMITER $$

CREATE PROCEDURE PlaceNewOrder(
    IN p_user_id INT,
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE new_order_id INT;

    -- Insert into Orders
    INSERT INTO Orders(user_id, status, order_date)
    VALUES(p_user_id, 'Pending', CURRENT_TIMESTAMP);

    SET new_order_id = LAST_INSERT_ID();

    -- Insert into Order_Items
    INSERT INTO Order_Items(order_id, product_id, quantity, price)
    VALUES(new_order_id, p_product_id, p_quantity, 
           (SELECT price FROM Products WHERE product_id = p_product_id));
END $$

DELIMITER ;


-- Procedure to update stock when an order is placed --

DELIMITER $$

CREATE PROCEDURE UpdateStock(
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN
    UPDATE Products
    SET stock = stock - p_quantity
    WHERE product_id = p_product_id;
END $$

DELIMITER ;


-- Procedure to calculate total sales of a category --

DELIMITER $$

CREATE PROCEDURE TotalSalesByCategory(
    IN p_category_id INT,
    OUT total_sales DECIMAL(10,2)
)
BEGIN
    SELECT SUM(oi.quantity * oi.price) 
    INTO total_sales
    FROM Order_Items oi
    JOIN Products p ON oi.product_id = p.product_id
    WHERE p.category_id = p_category_id;
END $$

DELIMITER ;


-- Functions --

-- Function to calculate total order amount --

DELIMITER $$

CREATE FUNCTION GetOrderTotal(p_order_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT SUM(quantity * price)
    INTO total
    FROM Order_Items
    WHERE order_id = p_order_id;

    RETURN IFNULL(total, 0);
END $$

DELIMITER ;


-- Function to return user’s full details by ID --

DELIMITER $$

CREATE FUNCTION GetUserDetails(p_user_id INT)
RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
    DECLARE details VARCHAR(255);

    SELECT CONCAT(name, ' - ', email, ' - ', phone)
    INTO details
    FROM Users
    WHERE user_id = p_user_id;

    RETURN details;
END $$

DELIMITER ;

-- Function to return product availability status (In stock / Out of stock) --

DELIMITER $$

CREATE FUNCTION ProductAvailability(p_product_id INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE status VARCHAR(20);

    SELECT CASE 
             WHEN stock > 0 THEN 'In Stock'
             ELSE 'Out of Stock'
           END
    INTO status
    FROM Products
    WHERE product_id = p_product_id;

    RETURN status;
END $$

DELIMITER ;

-- Triggers --

-- Trigger to reduce stock when order_item inserted --

DELIMITER $$

CREATE TRIGGER ReduceStockAfterOrder
AFTER INSERT ON Order_Item
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
END $$

DELIMITER ;

-- Trigger to increase stock if order is cancelled. --

DELIMITER $$

CREATE TRIGGER RestoreStockOnCancel
AFTER UPDATE ON Orders
FOR EACH ROW
BEGIN
    IF NEW.status = 'Cancelled' AND OLD.status <> 'Cancelled' THEN
        UPDATE Products p
        JOIN Order_Items oi ON p.product_id = oi.product_id
        SET p.stock = p.stock + oi.quantity
        WHERE oi.order_id = NEW.order_id;
    END IF;
END $$

DELIMITER ;

-- Trigger to update order status = "Paid" when payment done. --

DELIMITER $$

CREATE TRIGGER UpdateOrderStatusOnPayment
AFTER INSERT ON Payments
FOR EACH ROW
BEGIN
    UPDATE Orders
    SET status = 'Paid'
    WHERE order_id = NEW.order_id;
END $$

DELIMITER ;	