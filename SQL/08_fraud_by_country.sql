SELECT merchant_country,
       COUNT(*) AS txns,
       SUM(is_fraud) AS fraud_txns,
       ROUND(100*SUM(is_fraud)/COUNT(*),2) AS fraud_rate_pct
FROM fraud.transactions
GROUP BY merchant_country
HAVING COUNT(*) >= 500
ORDER BY fraud_rate_pct DESC;