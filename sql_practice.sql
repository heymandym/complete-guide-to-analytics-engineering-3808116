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


  select OrderDate
    ,strftime('%Y-%m-01', OrderDate) as firstofmonth
  from red_30_tech_us_sales_cleaned

  select EmpID
  ,max(julianday(OrderDate))-min(julianday(OrderDate)) as DaysBetweenFirstAndLastOrder
  from red_30_tech_us_sales_cleaned
  where Empid =900015476

  select strftime('%Y-%m-01', OrderDate) as firstofmonth
      ,sum(OrderTotal) as OrderTotalSum
  from red_30_tech_us_sales_cleaned
  group by firstofmonth

  inner join sales data with customer data  

  select *
  from red_30_tech_us_sales_cleaned as sc
  inner join red_30_tech_us_customer_info as ci
    on sc.OrderNum = ci.OrderNum
    
   select ci.OrderNum
    ,ci.CustName
    ,ci.CustomerType
    ,ci.CustState
    ,sr.State
    ,sr.Region
    ,sc.state_name
    ,sc.state_code
    ,sc.state_timezone
    from red_30_tech_us_customer_info as ci
    inner join red_30_tech_us_sales_regions as sr
    on ci.CustState = sr.State
    inner join us_state_codes as sc
    on ci.CustState = sc.state_name


with dupe_identifier as(
select *
  , row_number() over(partition by OrderNum, OrderDate, EmpID order by OrderNum) as row_num
  from red_30_tech_us_sales
  )

  select * 
  from dupe_identifier
  where row_num =1

  

  SELECT *
  from red_30_tech_us_sales
  where OrderNum in(1101902,1102922, 1105038)

  with order_product_discounts as (
  select sc.EmpID
    ,pi.ProdCategory
    ,sum(Discount) as DiscountSum
  from red_30_tech_us_sales_cleaned as sc
  left join red_30_tech_us_product_info as pi 
     on sc.OrderNum = pi.OrderNum
  group by sc.EmpID
          , pi.ProdCategory
  )

select * 
 , rank() over (partition by ProdCategory order by DiscountSum desc) as DiscountSumRank
 from order_product_discounts