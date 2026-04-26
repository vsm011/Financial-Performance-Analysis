CREATE TABLE master_financials AS
SELECT 
    i.stock,
    i.endDate AS date,
    EXTRACT(YEAR FROM i.endDate) AS year,

    i.totalRevenue AS revenue,
    i.grossProfit,
    i.operatingIncome,
    i.netIncome,

    b.totalAssets,
    b.totalStockholderEquity,
    (COALESCE(b.longTermDebt,0) + COALESCE(b.shortLongTermDebt,0)) AS total_debt,

    c.totalCashFromOperatingActivities AS operating_cash_flow

FROM income_statements i
JOIN balance_sheets b 
    ON i.stock = b.stock AND i.endDate = b.endDate
LEFT JOIN cash_flows c 
    ON i.stock = c.stock AND i.endDate = c.endDate

WHERE i.totalRevenue IS NOT NULL
AND b.totalStockholderEquity IS NOT NULL;