CREATE TABLE financial_growth AS
SELECT 
    stock,
    year,
    revenue,
    netIncome,

    LAG(revenue) OVER (PARTITION BY stock ORDER BY year) AS prev_revenue,
    LAG(netIncome) OVER (PARTITION BY stock ORDER BY year) AS prev_income,

    (revenue - LAG(revenue) OVER (PARTITION BY stock ORDER BY year)) 
        / NULLIF(LAG(revenue) OVER (PARTITION BY stock ORDER BY year),0) 
        AS revenue_yoy_growth,

    (netIncome - LAG(netIncome) OVER (PARTITION BY stock ORDER BY year)) 
        / NULLIF(LAG(netIncome) OVER (PARTITION BY stock ORDER BY year),0) 
        AS income_yoy_growth

FROM master_financials;