-- name: kpis
SELECT COUNT(*) contacts, ROUND(100.0*SUM(deposit='yes')/COUNT(*),1) conv_pct, ROUND(AVG(balance),0) avg_balance, ROUND(AVG(campaign),1) avg_calls FROM bank;
-- name: by_job
SELECT job label, COUNT(*) n, ROUND(100.0*SUM(deposit='yes')/COUNT(*),1) rate FROM bank GROUP BY 1 ORDER BY rate DESC;
-- name: by_month
SELECT month label, COUNT(*) n, ROUND(100.0*SUM(deposit='yes')/COUNT(*),1) rate FROM bank GROUP BY 1 ORDER BY CASE month WHEN 'jan' THEN 1 WHEN 'feb' THEN 2 WHEN 'mar' THEN 3 WHEN 'apr' THEN 4 WHEN 'may' THEN 5 WHEN 'jun' THEN 6 WHEN 'jul' THEN 7 WHEN 'aug' THEN 8 WHEN 'sep' THEN 9 WHEN 'oct' THEN 10 WHEN 'nov' THEN 11 ELSE 12 END;
-- name: by_contact
SELECT contact label, COUNT(*) n, ROUND(100.0*SUM(deposit='yes')/COUNT(*),1) rate FROM bank GROUP BY 1 ORDER BY rate DESC;
-- name: by_age
SELECT CASE WHEN age<30 THEN '1: Under 30' WHEN age<40 THEN '2: 30-39' WHEN age<50 THEN '3: 40-49' WHEN age<60 THEN '4: 50-59' ELSE '5: 60+' END label, COUNT(*) n, ROUND(100.0*SUM(deposit='yes')/COUNT(*),1) rate FROM bank GROUP BY 1 ORDER BY 1;
-- name: by_poutcome
SELECT poutcome label, COUNT(*) n, ROUND(100.0*SUM(deposit='yes')/COUNT(*),1) rate FROM bank GROUP BY 1 ORDER BY rate DESC;
-- name: by_balance
SELECT CASE WHEN balance<0 THEN '1: Negative' WHEN balance<500 THEN '2: 0-499' WHEN balance<2000 THEN '3: 500-1999' ELSE '4: 2000+' END label, COUNT(*) n, ROUND(100.0*SUM(deposit='yes')/COUNT(*),1) rate FROM bank GROUP BY 1 ORDER BY 1;
