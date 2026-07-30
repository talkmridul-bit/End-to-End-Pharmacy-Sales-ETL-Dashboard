;with Cleaned_Global_Pharmacy_Data as (
   select distinct
      year,
      region,
      country,
      category,
      TRY_CAST(units_sold as int) as Units_Sold,
      TRY_CAST(unit_price as decimal (10,2)) as Unit_Price
  from [dbo].[global_pharmacy_sales_2020_2025_daily_dataset]
  where  TRY_CAST(units_sold as int) > 0 
    and TRY_CAST(unit_price as decimal (10,2)) > 0 
    and year is not null
    and region  is not null
    and country is not null
    and category is not null
    )
    select
      year,
      region,
      country,
      category,
      sum(Units_Sold * Unit_Price) as Total_Sales
  from Cleaned_Global_Pharmacy_Data
   group by year,region,country,category
    order by Total_Sales desc;


