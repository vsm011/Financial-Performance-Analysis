-- Top ROE
SELECT 
    stock,
    AVG(roe) AS avg_roe,
    RANK() OVER (ORDER BY AVG(roe) DESC) AS rank_roe
FROM final_financials
GROUP BY stock
LIMIT 20;

-- Top Growth
SELECT 
    stock,
    AVG(revenue_yoy_growth) AS avg_growth,
    RANK() OVER (ORDER BY AVG(revenue_yoy_growth) DESC) AS growth_rank
FROM final_financials
WHERE revenue_yoy_growth IS NOT NULL
GROUP BY stock
LIMIT 20;

-- Top Profit Margin
SELECT 
    stock,
    AVG(net_profit_margin) AS avg_margin,
    RANK() OVER (ORDER BY AVG(net_profit_margin) DESC) AS margin_rank
FROM final_financials
GROUP BY stock
LIMIT 20;