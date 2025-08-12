--slect subqueries
SELECT 
    Title,
    Price,
    (SELECT AVG(Price) FROM Books) AS AvgBookPrice
FROM Books;

--where subqueries
SELECT Name
FROM Readers
WHERE ReaderID IN (
    SELECT ReaderID
    FROM Loan
    WHERE BookID IN (
        SELECT BookID
        FROM Books
        WHERE AuthorID = (
            SELECT AuthorID FROM Authors WHERE Name = 'J.K. Rowling'
        )
    )
);
--subqueries exists
SELECT Name
FROM Authors a
WHERE EXISTS (
    SELECT 1
    FROM Books b
    JOIN Loan l ON b.BookID = l.BookID
    WHERE b.AuthorID = a.AuthorID
);

--subqueries from
SELECT 
    r.Name,
    BorrowCount
FROM (
    SELECT ReaderID, COUNT(*) AS BorrowCount
    FROM Loan
    GROUP BY ReaderID
) AS BorrowSummary
JOIN Readers r ON BorrowSummary.ReaderID = r.ReaderID;

