SELECT region,
       SUM(revenue) AS revenue,
       SUM(wins) AS wins,
       SUM(opportunities) AS opportunities,
       ROUND(100.0 * SUM(wins) / NULLIF(SUM(opportunities),0),2) AS win_rate
FROM sales_performance
GROUP BY region
ORDER BY revenue DESC;
