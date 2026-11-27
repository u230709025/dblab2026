use company;
# 1) Shows the customer locations.

create view view_customer_locations as
select CustomerName, Country from Customers;

select * from view_customer_locations;


# 2) Total quantity ordered for each product.

create view view_product_sales as
select P.ProductName,
	SUM(OD.Quantity) as TotalQuantity
from OrderDetails OD
join Products P on OD.ProductID = P.ProductID
group by P.ProductName;

select * from view_product_sales
where TotalQuantity < 159;


# 3) Countries With the Most Customers.

create view view_customer_country_count as
select
	Country,
    COUNT(*) as TotalCustomers
from Customers
group by country
order by TotalCustomers desc;

select * from view_customer_country_count;


# 4) Orders with Shipper Information.

create view view_order_shipper as
select
	O.OrderID,
    O.OrderDate,
    C.CustomerName,
    S.ShipperName
from Orders O
join Customers C on O.CustomerId = C.CustomerId
join Shippers S on O.ShipperId = S.ShipperId;

Select ShipperName, COUNT(*) as OrderCount
from view_order_shipper
group by ShipperName
order by OrderCount desc;

select * from view_order_shipper;





