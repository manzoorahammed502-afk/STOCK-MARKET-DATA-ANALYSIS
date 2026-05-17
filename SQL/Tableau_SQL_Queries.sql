#Companies that never made a loss

select c.Company_name from fact_daily_prices f 
Join dim_company c ON f.company_id = c.company_id
Group By c.company_name
Having SUM(f.close - f.open)>=0;

#Rank companies based on total PnL

Select c.company_name ,
	   SUM(f.close-f.open) AS total_pnl, 
       RANK() OVER (ORDER BY SUM(f.close -f.open) DESC) AS pnl_RANK
FROM fact_daily_prices f 
JOIN dim_Company c ON f.company_id = c.company_id
GROUP BY c.company_name;


#Running total of volume per company
Select 
   Company_id, 
   date,
   volume,
   sum(volume) Over (Partition By  Company_id Order By date) AS running_volume
From fact_daily_prices;

#Day-to-day price difference
Select  
   Company_id,
   date,
   close,
   close - LAG(close) OVER (
       Partition By company_id  Order By date
	)  As Price_change
From fact_daily_prices;

#Highest volume trading day per company
Select * From 
(SElect CompanY_id, 
date,
volume,
ROW_Number() Over(
   Partition BY companY_id ORDER BY volume Desc
   ) AS rn 
   FROM fact_daily_prices
) t
Where rn = 1;
use stock_market;
#Count of trading days per company
SELECT 
    c.company_name,
    COUNT(f.date) AS trading_days
FROM fact_daily_prices f
JOIN dim_company c ON f.company_id = c.company_id
GROUP BY c.company_name;

