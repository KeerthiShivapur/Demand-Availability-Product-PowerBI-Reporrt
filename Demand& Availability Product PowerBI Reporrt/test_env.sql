create database test_env
use test_env
select  * from [dbo].[Test+Environment+Inventory+Dataset];

select * from [dbo].[Products]

select  distinct Product_ID from [dbo].[Test+Environment+Inventory+Dataset];

select  Order_Date_DD_MM_YYYY from [dbo].[Test+Environment+Inventory+Dataset];

select  distinct Availability from [dbo].[Test+Environment+Inventory+Dataset];

select  distinct Demand from [dbo].[Test+Environment+Inventory+Dataset];

select * from [dbo].[Test+Environment+Inventory+Dataset] as a 
left join [dbo].[Products] as b on a.Product_ID=b.Product_ID;

select a.Product_ID,a.Order_Date_DD_MM_YYYY,a.Demand,a.Availability,
b.Product_Name,b.Unit_Price from [dbo].[Test+Environment+Inventory+Dataset] as a 
left join [dbo].[Products] as b on a.Product_ID=b.Product_ID;

------------------------------------------------------
select * into New_table FROM 
(select a.Product_ID,a.Order_Date_DD_MM_YYYY,a.Demand,a.Availability,
b.Product_Name,b.Unit_Price from [dbo].[Test+Environment+Inventory+Dataset] as a 
left join [dbo].[Products] as b on a.Product_ID=b.Product_ID) X;

select * from New_table;