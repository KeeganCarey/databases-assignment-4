SELECT DISTINCT customers.LastName, customers.Email
-- dont include the ones that are duplicated
FROM customers
INNER JOIN invoices ON customers.CustomerId = invoices.CustomerId
-- link them through the customer id

WHERE customers.LastName IS NOT NULL AND customers.Email IS NOT NULL;
--  just make sure they arent null