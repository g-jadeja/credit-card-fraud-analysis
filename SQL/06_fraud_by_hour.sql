LOAD DATA LOCAL INFILE "C:/Users/cinde/Downloads/credit_card_fraud_detection_2026.csv"
INTO TABLE fraud.transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT CAST(SUBSTRING(transaction_datetime,12,2) AS UNSIGNED) AS hour_of_day,
       COUNT(*) AS txns,
       ROUND(100*SUM(is_fraud)/COUNT(*),2) AS fraud_rate_pct
FROM fraud.transactions
GROUP BY hour_of_day
ORDER BY hour_of_day;




