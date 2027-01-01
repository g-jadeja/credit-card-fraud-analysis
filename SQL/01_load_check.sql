LOAD DATA LOCAL INFILE "C:/Users/cinde/Downloads/credit_card_fraud_detection_2026.csv"
INTO TABLE fraud.transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM fraud.transactions;

SELECT SUM(is_fraud) AS fraud_txns,
       ROUND(SUM(fraud_amount_lost),0) AS total_loss
FROM fraud.transactions;

SELECT * FROM fraud.transactions LIMIT 5;


