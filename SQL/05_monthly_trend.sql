LOAD DATA LOCAL INFILE "C:/Users/cinde/Downloads/credit_card_fraud_detection_2026.csv"
INTO TABLE fraud.transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SHOW COLUMNS FROM fraud.transactions;

SELECT SUBSTRING(transaction_datetime,1,7) AS month,
       COUNT(*) AS txns,
       SUM(is_fraud) AS fraud_txns,
       ROUND(100*SUM(is_fraud)/COUNT(*),2) AS fraud_rate_pct
FROM fraud.transactions
GROUP BY month
ORDER BY month;




