SELECT State
FROM customers
WHERE State IS NOT NULL
GROUP BY State
-- Having keyword instead of where because its grouping
HAVING COUNT(DISTINCT CustomerId) > 10;