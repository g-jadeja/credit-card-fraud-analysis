SELECT fraud_type,
       COUNT(*) AS txns,
       ROUND(SUM(fraud_amount_lost),0) AS loss
FROM fraud.transactions
WHERE is_fraud = 1
GROUP BY fraud_type
ORDER BY loss DESC;