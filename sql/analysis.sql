-- TREND ANALYSIS
SELECT 
    stock,
    year,
    AVG(revenue) AS revenue,
    AVG(netIncome) AS income
FROM final_financials
GROUP BY stock, year
ORDER BY stock, year;

-- CASH FLOW ANALYSIS
SELECT 
    stock,
    year,
    netIncome,
    operating_cash_flow,
    operating_cash_flow - netIncome AS cash_gap
FROM master_financials;

-- CONSISTENT PERFORMERS
SELECT stock
FROM final_financials
GROUP BY stock
HAVING AVG(roe) > 0.15
AND AVG(net_profit_margin) > 0.10;