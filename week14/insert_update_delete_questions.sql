-- INSERT
use company;
-- Q1. Insert a new category called 'Electronics'.
insert into categories(CategoryName, Description)
Values("Electronics", "Electronic devices");

select * from categories;

-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

select * from suppliers;

insert into suppliers Values(30, "Tech Supplies", "null", "null", "null", "null", "Germany", "null");

select * from suppliers where SupplierID = 30;
-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

select * from orders;
insert into Orders Values("10444",
(select CustomerID from customers where customers.CustomerName = "Alfreds Futterkiste"), 
1, curdate(), 3);



-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
select * from customers;
update customers
set Country = "Sweden"
where CustomerName = "Around the Horn" and CustomerID = 4;

update customers
set City = "Stockholm"
where CustomerName = "Around the Horn" and CustomerID = 4;

-- Q5. Increase the price of all products in the Dairy Products category by 100%.

update products
set Price = Price * 2
where products.CategoryID = (select CategoryID from categories where CategoryName = "Dairy Products");

select * from products;
-- DELETE

-- Q6. Delete the category 'Electronics'.
select * from categories;
delete from categories
where CategoryName = "Electronics";

set SQL_SAFE_UPDATES = 0;

-- Q7. Delete orders for CustomerID = 69.
select o.OrderID, o.OrderDate, COUNT(od.OrderDetailID) as DetailRows
from Orders o
join OrderDetails od ON od.OrderID = o.OrderID
where o.CustomerID = 69
Group by o.OrderID, o.OrderDate;

delete od from OrderDetails od
join Orders o on od.OrderID = o.OrderID
where o.customerID = 69;

delete from orders where CustomerID = 69;

delete from customers where CustomerID = 69;

select * from customers
where CustomerID = "69";