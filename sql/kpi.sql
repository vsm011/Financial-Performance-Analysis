CREATE TABLE financial_kpis AS
SELECT 
    stock,
    date,
    year,

    revenue,
    netIncome,
    totalAssets,
    totalStockholderEquity,
    total_debt,

    -- Profitability
    grossProfit / NULLIF(revenue,0) AS gross_margin,
    operatingIncome / NULLIF(revenue,0) AS operating_margin,
    netIncome / NULLIF(revenue,0) AS net_profit_margin,

    -- Returns
    netIncome / NULLIF(totalStockholderEquity,0) AS roe,
    netIncome / NULLIF(totalAssets,0) AS roa,

    -- Efficiency
    revenue / NULLIF(totalAssets,0) AS asset_turnover,
    total_debt / NULLIF(totalStockholderEquity,0) AS debt_to_equity,

    -- Cash flow strength
    operating_cash_flow / NULLIF(netIncome,0) AS cashflow_to_income

FROM master_financials;