--- So sánh doanh số các tựa game đa nền tảng
SELECT 
    game_title,
    SUM(CASE WHEN platform = 'PS4' THEN global_sales ELSE 0 END) AS ps4_global_sales,
    SUM(CASE WHEN platform = 'XOne' THEN global_sales ELSE 0 END) AS xbox_global_sales,
    SUM(global_sales) AS total_global_sales
FROM fact_game_sales
GROUP BY game_title
HAVING COUNT(DISTINCT platform) > 1
ORDER BY total_global_sales DESC
LIMIT 10;


--- Thị phần doanh số theo thể loại (Genre Breakdown)
SELECT 
    genre,
    ROUND(SUM(CASE WHEN platform = 'PS4' THEN global_sales ELSE 0 END), 2) AS ps4_sales_m,
    ROUND(SUM(CASE WHEN platform = 'XOne' THEN global_sales ELSE 0 END), 2) AS xbox_sales_m,
    ROUND(SUM(global_sales), 2) AS total_sales_m,
    ROUND(SUM(global_sales) * 100.0 / (SELECT SUM(global_sales) FROM fact_game_sales), 2) AS market_share_pct
FROM fact_game_sales
GROUP BY genre
ORDER BY total_sales_m DESC;


--- Top 5 Nhà phát hành có doanh số cao nhất theo khu vực
SELECT 
    publisher,
    ROUND(SUM(na_sales), 2) AS total_na_sales,
    ROUND(SUM(eu_sales), 2) AS total_eu_sales,
    ROUND(SUM(jp_sales), 2) AS total_jp_sales,
    ROUND(SUM(global_sales), 2) AS total_global_sales
FROM fact_game_sales
WHERE publisher != 'Unknown'
GROUP BY publisher
ORDER BY total_global_sales DESC
LIMIT 5;
