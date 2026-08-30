--- 1. Phân tích Tỷ trọng Thị trường & Cơ cấu Doanh số theo Khu vực (Regional Share Matrix)
SELECT 
    platform,
    COUNT(DISTINCT game_title) AS total_titles,
    ROUND(SUM(na_sales), 2) AS na_sales_m,
    ROUND(SUM(na_sales) * 100.0 / SUM(global_sales), 2) AS na_share_pct,
    ROUND(SUM(eu_sales), 2) AS eu_sales_m,
    ROUND(SUM(eu_sales) * 100.0 / SUM(global_sales), 2) AS eu_share_pct,
    ROUND(SUM(jp_sales), 2) AS jp_sales_m,
    ROUND(SUM(jp_sales) * 100.0 / SUM(global_sales), 2) AS jp_share_pct,
    ROUND(SUM(other_sales), 2) AS other_sales_m,
    ROUND(SUM(other_sales) * 100.0 / SUM(global_sales), 2) AS other_share_pct,
    ROUND(SUM(global_sales), 2) AS total_global_sales_m
FROM fact_game_sales
GROUP BY platform;

--- 2. So sánh Trực diện Cross-Platform (Head-to-Head Performance)
WITH CrossPlatform AS (
    SELECT 
        game_title,
        genre,
        publisher,
        SUM(CASE WHEN platform = 'PS4' THEN global_sales ELSE 0 END) AS ps4_sales,
        SUM(CASE WHEN platform = 'XOne' THEN global_sales ELSE 0 END) AS xbox_sales,
        SUM(global_sales) AS total_combined_sales
    FROM fact_game_sales
    GROUP BY game_title, genre, publisher
    HAVING COUNT(DISTINCT platform) = 2
)
SELECT 
    game_title,
    genre,
    publisher,
    ROUND(ps4_sales, 2) AS ps4_sales_m,
    ROUND(xbox_sales, 2) AS xbox_sales_m,
    ROUND(total_combined_sales, 2) AS total_combined_sales_m,
    ROUND(ps4_sales / NULLIF(xbox_sales, 0), 2) AS ps4_to_xbox_ratio,
    ROUND((ps4_sales - xbox_sales) * 100.0 / total_combined_sales, 2) AS ps4_dominance_gap_pct
FROM CrossPlatform
ORDER BY total_combined_sales DESC
LIMIT 15;

--- 3. Xếp hạng Top Games theo Nền tảng (Window Functions DENSE_RANK)
WITH RankedSales AS (
    SELECT 
        platform,
        game_title,
        genre,
        publisher,
        global_sales,
        DENSE_RANK() OVER (PARTITION BY platform ORDER BY global_sales DESC) AS rank_in_platform,
        SUM(global_sales) OVER (PARTITION BY platform) AS total_platform_sales
    FROM fact_game_sales
)
SELECT 
    platform,
    rank_in_platform,
    game_title,
    genre,
    publisher,
    global_sales AS sales_m,
    ROUND(global_sales * 100.0 / total_platform_sales, 2) AS platform_revenue_contribution_pct
FROM RankedSales
WHERE rank_in_platform <= 5
ORDER BY platform, rank_in_platform;

--- 4. Phân tích Hiệu suất Nhà xuất bản (Publisher Portfolio & Concentration)
WITH PublisherStats AS (
    SELECT 
        publisher,
        COUNT(DISTINCT game_title) AS total_titles_released,
        SUM(global_sales) AS total_publisher_sales,
        MAX(global_sales) AS top_single_game_sales,
        AVG(global_sales) AS avg_sales_per_title
    FROM fact_game_sales
    WHERE publisher != 'Unknown'
    GROUP BY publisher
)
SELECT 
    publisher,
    total_titles_released,
    ROUND(total_publisher_sales, 2) AS total_sales_m,
    ROUND(avg_sales_per_title, 2) AS avg_sales_per_title_m,
    ROUND(top_single_game_sales, 2) AS top_game_sales_m,
    ROUND(top_single_game_sales * 100.0 / total_publisher_sales, 2) AS top_game_dependency_pct
FROM PublisherStats
WHERE total_titles_released >= 5
ORDER BY total_sales_m DESC
LIMIT 10;

--- WITH YearlySales AS (
    SELECT 
        release_year,
        platform,
        ROUND(SUM(global_sales), 2) AS yearly_sales
    FROM fact_game_sales
    WHERE release_year > 0
    GROUP BY release_year, platform
)
SELECT 
    release_year,
    platform,
    yearly_sales AS current_year_sales_m,
    LAG(yearly_sales, 1) OVER (PARTITION BY platform ORDER BY release_year) AS prev_year_sales_m,
    ROUND(
        (yearly_sales - LAG(yearly_sales, 1) OVER (PARTITION BY platform ORDER BY release_year)) 
        * 100.0 / NULLIF(LAG(yearly_sales, 1) OVER (PARTITION BY platform ORDER BY release_year), 0), 2
    ) AS yoy_growth_pct
FROM YearlySales
ORDER BY release_year ASC, platform;


--- 6. Phân nhóm Hiệu năng Sản phẩm (Sales Tier Segmentation / ABC Analysis)
SELECT 
    platform,
    CASE 
        WHEN global_sales >= 5.0 THEN '1. Blockbuster (>5M)'
        WHEN global_sales >= 1.0 THEN '2. Hit Game (1M-5M)'
        WHEN global_sales >= 0.1 THEN '3. Average (0.1M-1M)'
        ELSE '4. Niche / Low (<0.1M)'
    END AS sales_tier,
    COUNT(*) AS title_count,
    ROUND(SUM(global_sales), 2) AS total_sales_m,
    ROUND(AVG(global_sales), 2) AS avg_sales_m
FROM fact_game_sales
GROUP BY platform, sales_tier
ORDER BY platform, sales_tier;