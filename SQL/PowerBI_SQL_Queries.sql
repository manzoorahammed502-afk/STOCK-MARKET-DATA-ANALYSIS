#Files-wise record count (using given_file column)
SELECT 
    company_id,
    COUNT(*) AS total_records
FROM fact_daily_prices
GROUP BY company_id
ORDER BY total_records DESC;

#Date-wise Record Count
SELECT 
    date,
    COUNT(*) AS total_records
FROM fact_daily_prices
GROUP BY date
ORDER BY date;


#Calendar-ID-wise Record Count
SELECT 
    calendar_id,
    COUNT(*) AS total_records
FROM fact_daily_prices
GROUP BY calendar_id
ORDER BY calendar_id;

#Volume-Suspect Flag-wise Record Count
SELECT 
    is_volume_suspect,
    COUNT(*) AS total_records
FROM fact_daily_prices
GROUP BY is_volume_suspect;

#High-Volume vs Normal Days (CASE + GROUP BY)
SELECT 
    CASE 
        WHEN volume > avg_vol THEN 'Above Average Volume'
        ELSE 'Below Average Volume'
    END AS volume_category,
    COUNT(*) AS total_records
FROM fact_daily_prices
GROUP BY volume_category;

#Companies with average volume greater than overall average
SELECT 
    company_id,
    AVG(volume) AS avg_volume
FROM fact_daily_prices
GROUP BY company_id
HAVING AVG(volume) >
       (SELECT AVG(volume) FROM fact_daily_prices);
       
       #Find loss days only
SELECT *
FROM fact_daily_prices
WHERE (Close-open) < 0;

#Sector-wise average daily return
SELECT 
    s.sector_name,
    ROUND(AVG(f.close - f.open), 2) AS avg_daily_return
FROM fact_daily_prices f
JOIN dim_company c ON f.company_id = c.company_id
JOIN dim_sector s ON c.sector_id = s.sector_id
GROUP BY s.sector_name;


#Identify most volatile stock (High-Low difference)
SELECT 
    c.company_name,
    ROUND(AVG(f.high - f.low), 2) AS avg_volatility
FROM fact_daily_prices f
JOIN dim_company c ON f.company_id = c.company_id
GROUP BY c.company_name
ORDER BY avg_volatility DESC
LIMIT 1;
