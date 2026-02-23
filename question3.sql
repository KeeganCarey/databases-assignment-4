SELECT State, COUNT(DISTINCT CustomerId) AS TotalUniqueCustomers
FROM customers

-- make sure its not null
WHERE State IS NOT NULL
GROUP BY State

--sort it by state name in ascending order
ORDER BY State ASC;