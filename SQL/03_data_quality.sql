LOAD DATA LOCAL INFILE "C:/Users/cinde/Downloads/credit_card_fraud_detection_2026.csv"
INTO TABLE fraud.transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) - COUNT(DISTINCT transaction_id) AS duplicate_ids FROM transactions;
SELECT MIN(transaction_datetime), MAX(transaction_datetime) FROM transactions;
SELECT COUNT(*) AS blank_browser FROM transactions WHERE browser IS NULL OR browser = '';


