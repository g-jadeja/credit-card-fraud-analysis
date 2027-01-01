SELECT merchant_category,
       COUNT(*) AS txns,
       SUM(is_fraud) AS fraud_txns,
       ROUND(100*SUM(is_fraud)/COUNT(*),2) AS fraud_rate_pct,
       ROUND(SUM(fraud_amount_lost),0) AS loss
FROM fraud.transactions
GROUP BY merchant_category
ORDER BY loss DESC;