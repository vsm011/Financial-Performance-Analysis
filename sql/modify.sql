COPY income_statements
FROM '/tmp/incomeStatementHistory_annually.csv'
DELIMITER ','
CSV HEADER;

COPY balance_sheets
FROM '/tmp/balanceSheetHistory_annually.csv'
DELIMITER ','
CSV HEADER;

COPY cash_flows
FROM '/tmp/cashflowStatement_annually.csv'
DELIMITER ','
CSV HEADER;