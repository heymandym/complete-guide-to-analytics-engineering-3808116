900015476
900012972
900010875 


select EmpID
   , OrderDate
   , OrderTotal 
from red_30_tech_us_sales_cleaned
Where Empid in (900015476, 900012972, 900010875)
Order by OrderDate desc;

select EmpID
   , OrderDate
   , OrderTotal 
from red_30_tech_us_sales_cleaned
Where Empid =900012972
order by OrderDate asc;

select EmpID
    ,OrderDate
    ,OrderTotal
from red_30_tech_us_sales_cleaned
Where Empid =900010875
order by OrderDate desc;

select *
from red_30_tech_us_sales_cleaned
Where OrderType ='Retail'
  and OrderDate between '2018-08-01' and '2018-08-31'
order by OrderDate asc;
  

select EmpID, OrderType
    , sum(Quantity) as TotalQuantity
    , sum(OrderTotal) as TotalSales
    ,avg(quantity) as AverageQuantity
    ,avg(OrderTotal) as AverageSales
    ,min(OrderTotal) as MinimumSales
    ,max(OrderTotal) as MaximumSales
from red_30_tech_us_sales_cleaned
where Empid in (900015476, 900012972, 900010875)
group by EmpID, OrderType
order by TotalSales desc;

select count (*)
from red_30_tech_us_sales_cleaned

select count (distinct EmpID)
from red_30_tech_us_sales_cleaned

select count (distinct EmpID)
from red_30_tech_us_sales_associates

PRAGMA table_info(red_30_tech_us_sales_cleaned);

select cast(OrderDate as date)
from red_30_tech_us_sales_cleaned

select EmpID
  ,max(julianday(OrderDate))-min(julianday(OrderDate)) as DaysBetweenFirstAndLastOrder
  from red_30_tech_us_sales_cleaned
  where Empid =900015476

  select OrderDate
    ,strftime('%Y-%m-01', OrderDate) as firstofmonth
  from red_30_tech_us_sales_cleaned
  

  select strftime('%Y-%m-01', OrderDate) as firstofmonth
   ,  sum(OrderTotal) as OrderTotalSum
  from red_30_tech_us_sales_cleaned
  group by firstofmonths