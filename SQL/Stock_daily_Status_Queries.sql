#Find total traded volume per company

select c.company_name, Sum(f.volume) As total_Volume from fact_daily_prices f JOIN dim_company c on f.company_id = c.company_id Group by c.company_name;

#Get average closing price per company

SElect c.company_name , ROUND(AVG(f.close),2) AS avg_close
From fact_daily_prices f
join dim_company c ON f.company_id = c.company_id	
Group BY c.company_name;

#Find top 5 companies by total PnL
select c.company_name, Sum(f.close-f.open) As total_pnl 
From fact_daily_prices f  
join  dim_company c ON f.company_id = c.company_id
Group By c.company_name
order by total_pnl DESC 
LIMIT 5;


#Sector-wise total PnL (Multiple JOINs)

Select 
 s.sector_name, SUM(f.close- f.open) AS Sector_Profit
 From fact_daily_prices f 
 Join dim_Company c on f.company_id = c.company_id
 Join dim_Sector s on c.sector_id = s.sector_id
 Group By s.sector_name;
 
 
 #Highest closing price for each company
 select c.company_name , MAX(f.close) as highest_close 
 FROM  fact_daily_prices f 
 JOIN dim_COmpany c ON f.company_id = c.company_id
 Group By c.company_name;

#Days where closing price was higher than opening

SElect date, company_id, open, close  ,Case
    WHEN  close > open THEN 'Profit Day'
    ELSE 'Loss Day'
END AS day_Status
From fact_daily_prices;





