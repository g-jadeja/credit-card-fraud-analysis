USE fraud; 
WITH flagged AS (
  SELECT *,
    (merchant_country IN ('Romania','Russia','Nigeria','China')) AS r1,
    (transaction_channel IN ('Online','Mobile App') AND HOUR(transaction_datetime) BETWEEN 0 AND 5) AS r2,
    (international_transaction = 1 AND transaction_channel = 'Online'
		AND transaction_amount > 2 * avg_transaction_amount_30d) AS r3
  FROM fraud.transactions
  WHERE transaction_datetime >= '2026-10-01'
)
SELECT
COUNT(*) AS total_txns,
  SUM(r1 OR r2 OR r3) AS flagged_txns,
  ROUND(100*SUM(r1 OR r2 OR r3)/COUNT(*),1) AS pct_flagged,
  SUM(CASE WHEN (r1 OR r2 OR r3) AND is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_caught,
  SUM(is_fraud) AS total_fraud,
  ROUND(100*SUM(CASE WHEN (r1 OR r2 OR r3) AND is_fraud = 1 THEN 1 ELSE 0 END)/SUM(r1 OR r2 OR r3),1) AS precision_pct,
  ROUND(100*SUM(CASE WHEN (r1 OR r2 OR r3) AND is_fraud = 1 THEN 1 ELSE 0 END)/SUM(is_fraud),1) AS recall_pct,
  ROUND(100*SUM(CASE WHEN r1 OR r2 OR r3 THEN fraud_amount_lost ELSE 0 END)/SUM(fraud_amount_lost),1) AS loss_caught_pct
FROM flagged;