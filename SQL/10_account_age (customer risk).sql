SELECT CASE WHEN account_age_days <= 90 THEN '0-90 days'
            WHEN account_age_days <= 365 THEN '91-365 days'
            ELSE 'Over 1 year' END AS account_age_band,
       COUNT(*) AS txns,
       ROUND(100*SUM(is_fraud)/COUNT(*),2) AS fraud_rate_pct
FROM fraud.transactions
GROUP BY account_age_band
ORDER BY fraud_rate_pct DESC;