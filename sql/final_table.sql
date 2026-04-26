CREATE TABLE final_financials AS
SELECT 
    k.*,
    g.revenue_yoy_growth,
    g.income_yoy_growth
FROM financial_kpis k
LEFT JOIN financial_growth g
ON k.stock = g.stock AND k.year = g.year;