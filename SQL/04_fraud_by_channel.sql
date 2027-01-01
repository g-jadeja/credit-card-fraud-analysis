LOAD DATA LOCAL INFILE "C:/Users/cinde/Downloads/credit_card_fraud_detection_2026.csv"
INTO TABLE fraud.transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SHOW COLUMNS FROM fraud.transactions;

SELECT transaction_channel,
       COUNT(*) AS txns,
       SUM(is_fraud) AS fraud_txns,
       ROUND(100*SUM(is_fraud)/COUNT(*),2) AS fraud_rate_pct,
       ROUND(SUM(fraud_amount_lost),0) AS loss
FROM fraud.transactions
GROUP BY transaction_channel
ORDER BY fraud_rate_pct DESC;




