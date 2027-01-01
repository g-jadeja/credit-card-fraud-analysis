USE fraud; 
WITH flagged AS (
  SELECT *,
    (merchant_country IN ('Romania','Russia','Nigeria','China')) AS r1,
    (transaction_channel IN ('Online','Mobile App') AND HOUR(transaction_datetime) BETWEEN 0 AND 5) AS r2,
    (international_transaction = 1 AND transaction_channel = 'Online'
		AND transaction_amount > 2 * avg_transaction_amount_30d) AS r3
  FROM fraud.transactions
)
SELECT
 ROUND(100*SUM(r1 OR r2 OR r3)/COUNT(*),1) AS pct_txns_flagged,
  ROUND(100*SUM(CASE WHEN r1 OR r2 OR r3 THEN fraud_amount_lost ELSE 0 END)/SUM(fraud_amount_lost),1) AS pct_loss_caught_all,
  ROUND(100*SUM(r1)/COUNT(*),1) AS r1_pct_flagged,
  ROUND(100*SUM(CASE WHEN r1 THEN fraud_amount_lost ELSE 0 END)/SUM(fraud_amount_lost),1) AS r1_loss_caught,
  ROUND(100*SUM(r2)/COUNT(*),1) AS r2_pct_flagged,
  ROUND(100*SUM(CASE WHEN r2 THEN fraud_amount_lost ELSE 0 END)/SUM(fraud_amount_lost),1) AS r2_loss_caught,
  ROUND(100*SUM(r3)/COUNT(*),1) AS r3_pct_flagged,
  ROUND(100*SUM(CASE WHEN r3 THEN fraud_amount_lost ELSE 0 END)/SUM(fraud_amount_lost),1) AS r3_loss_caught
FROM flagged;
