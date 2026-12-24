-- 02_questions_1_to_12.sql
SELECT COUNT(*) AS q1_delivered_orders FROM clean_orders WHERE UPPER(status) = 'DELIVERED';
SELECT city_clean, SUM(gmv) AS net_gmv
FROM clean_orders
WHERE ts_ist >= TIMESTAMP '2026-09-28 00:00:00' AND UPPER(status) IN ('DELIVERED','REFUNDED')
GROUP BY city_clean ORDER BY net_gmv DESC;
SELECT 100.0 * AVG(CASE WHEN EXTRACT(HOUR FROM ts_ist) BETWEEN 0 AND 3 THEN 1.0 ELSE 0.0 END) AS q3_night_share_pct
FROM clean_orders WHERE ts_ist >= TIMESTAMP '2026-09-28 00:00:00' AND UPPER(status) = 'DELIVERED';
