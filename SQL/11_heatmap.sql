SELECT DAYOFWEEK(transaction_datetime) AS dow,
       HOUR(transaction_datetime) AS hr,
       COUNT(*) AS txns,
       SUM(is_fraud) AS fraud_txns,
       ROUND(100*SUM(is_fraud)/COUNT(*),2) AS fraud_rate_pct
FROM fraud.transactions
GROUP BY dow, hr
ORDER BY dow, hr;
