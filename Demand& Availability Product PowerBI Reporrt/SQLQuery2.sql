use Products;

select * from [dbo].[Prod+Env+Inventory+Dataset];

select distinct Order_Date_DD_MM_YYYY from [dbo].[Prod+Env+Inventory+Dataset]

select distinct Order_Date_DD_MM_YYYY from [dbo].[Prod+Env+Inventory+Dataset]
where Order_Date_DD_MM_YYYY is null or Order_Date_DD_MM_YYYY='';


select distinct Product_ID from [dbo].[Prod+Env+Inventory+Dataset]

--(Initially product table has 20 products id but this table has 22 productid 
--because all are maintained by different people we need to solve this issue being a data engineers

-- productid 21-->same as product id 7
-- productid 22-->same as product id 11

update [dbo].[Prod+Env+Inventory+Dataset]
set Product_ID=7 where Product_ID=21;

update [dbo].[Prod+Env+Inventory+Dataset]
set Product_ID=11 where Product_ID=22;

select distinct Product_ID from [dbo].[Prod+Env+Inventory+Dataset]
order by Product_ID;

select * into New_table FROM 
(select a.Product_ID,a.Order_Date_DD_MM_YYYY,a.Demand,a.Availability,
b.Product_Name,b.Unit_Price from [dbo].[Prod+Env+Inventory+Dataset] as a 
left join [dbo].[Products] as b on a.Product_ID=b.Product_ID) X;

