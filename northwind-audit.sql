USE northwind;
-- 1.Excecutive Monthly revenue and MoM GrowthAudit
with MonthlySales as(
     select  date_format(o.OrderDate,'%Y-%m') as SalesMonth,
     count(distinct o.OrderID) as TotalOrders,
     sum(od.UnitPrice * od.Quantity * (1 - od.Discount)) as TotalRevenue
     from orders o 
     inner join order_details od
     on o.OrderID = od.OrderID
     group by date_format(o.OrderDate,'%Y-%m')
     order by SalesMonth
)
select ms.SalesMonth,ms.TotalOrders,ms.TotalRevenue,
lag(ms.TotalRevenue,1) over( 
order by ms.SalesMonth) as PriorMonthRevenue,
round(
(ms.TotalRevenue) - lag(ms.TotalRevenue,1) over( 
order by ms.SalesMonth),2) as RevenueDifference,
round(
(ms.TotalRevenue - lag(ms.TotalRevenue,1)over( order by ms.SalesMonth))/
lag(ms.TotalRevenue,1)over( order by ms.SalesMonth) *100,2) as MoMGrowthPercent
from MonthlySales ms;

-- 2.Customer Segmentation &amp; Lifetime Value (LTV) Audit

with CustomerSales as(
     select c.CustomerID,c.CompanyName,
     count(distinct o.OrderID) as TotalOrders,
     round(
     sum(od.UnitPrice * od.Quantity * (1 - od.Discount)),2) as LifeTimeValues
     from customers c
     inner join orders o 
	 on c.CustomerID = o.CustomerID
     inner join order_details od
     on o.OrderID =od.OrderID
     group by c.CustomerID,c.CompanyName
     order by TotalOrders
)
select cs.CustomerID,cs.CompanyName,cs.TotalOrders,cs.LifeTimeValues,
round(
(cs.LifeTimeValues/ cs.TotalOrders),2) as AverageOrdersales,
case
    when cs.LifeTimeValues >=10000 then 'VIP'
    when cs.LifeTimeValues >=5000 then 'Gold'
    when cs.LifeTimeValues >=1000 then 'Silver'
    when cs.LifeTimeValues < 1000 then 'Bronze'
    else 'Low Tire'
    end as CustomerTier,
    dense_rank() over(
    order by cs.LifeTimeValues desc) as CustomerRank
from CustomerSales cs
ORDER BY CustomerRank ASC;

-- 3.Supply Chain &amp; Shipping Bottleneck Audit
SELECT s.CompanyName AS ShipperName, o.ShipCountry,
	   COUNT(o.OrderID) AS TotalShippedOrders,
       ROUND(AVG(DATEDIFF(o.ShippedDate, o.OrderDate)), 2) AS AverageShippingDays,
       MAX(DATEDIFF(o.ShippedDate, o.OrderDate)) AS MaxShippingDays,
       SUM(CASE WHEN DATEDIFF(o.ShippedDate, o.OrderDate) >7 THEN 1 ELSE 0 END) AS LateShipmentsCount
FROM orders o
INNER JOIN shippers s ON o.ShipVia = s.ShipperID
WHERE o.ShippedDate IS NOT NULL
GROUP BY s.CompanyName, o.ShipCountry
ORDER BY AverageShippingDays DESC;

 -- Product Category &amp; Top-Performer Analysis
 
 with ProductSales as(
      select c.CategoryName,p.ProductName,
      round(
      SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)),2) as TotalProductRevenue,
      dense_rank() over( partition by c.CategoryName
      order by  SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) desc) as CategoryRank
      from orders o 
      inner join order_details od
	  on o.OrderID = od.OrderID
      inner join products p 
      on od.ProductID = p.ProductID
      inner join categories c 
      on p.CategoryID = c.CategoryID
	 group by c.CategoryName,p.ProductName
 )
 select ps.ProductName,ps.CategoryName,
 ps.TotalProductRevenue,ps.CategoryRank
 from ProductSales as ps
 where ps.CategoryRank <=2
 order by ps.CategoryName asc;
 
 
 -- Attrition &amp; Dead Inventory Audit
-- Unsold Products
with UnsoldProducts as(
     select DISTINCT p.ProductID,p.ProductName,p.UnitPrice
     from products p 
     left join order_details od
     on p.ProductID = od.ProductID
     where od.ProductID is null 
) 
select * from UnsoldProducts;

-- Inactive Customers
with InActiveCustomers as(
     select DISTINCT c.CustomerID,c.CompanyName,c.Country
     from customers c 
     left join orders o 
     on c.CustomerID = o.CustomerID
     where o.OrderID is null
)
select * from InActiveCustomers;
     
 
 
