-- ============================================================
-- Library Management System - Advanced Queries (READ-ONLY)
-- SAFE: No DROP, TRUNCATE, DELETE, or UPDATE on existing data
-- Run on existing library_db only (after schema + sample_data)
-- ============================================================

USE library_db;

-- ========== JOIN QUERIES (3+ tables) ==========

-- Q1: Loan details with Member, Book, Staff, Category
SELECT
    L.loan_id,
    P.full_name         AS member_name,
    M.membership_type,
    B.title             AS book_title,
    C.name              AS category,
    ST.full_name        AS issued_by,
    L.issue_date,
    L.due_date,
    L.return_date,
    L.status            AS loan_status,
    L.fine_amount
FROM Loan L
JOIN Member   M  ON L.member_id   = M.member_id
JOIN Person   P  ON M.person_id   = P.person_id
JOIN Book     B  ON L.book_id     = B.book_id
JOIN Category C  ON B.category_id = C.category_id
JOIN Staff    S  ON L.staff_id    = S.staff_id
JOIN Person   ST ON S.person_id   = ST.person_id
ORDER BY L.issue_date DESC;

-- Q2: Books with Author, Publisher, Category
SELECT
    B.isbn,
    B.title,
    A.full_name         AS author_name,
    BA.role             AS author_role,
    P.name              AS publisher_name,
    C.name              AS category,
    B.total_copies,
    B.available_copies
FROM Book B
JOIN Book_Author BA ON B.book_id      = BA.book_id
JOIN Author A       ON BA.author_id   = A.author_id
LEFT JOIN Publisher P ON B.publisher_id = P.publisher_id
JOIN Category C     ON B.category_id  = C.category_id
ORDER BY C.name, B.title;

-- Q3: Overdue loans with fines
SELECT
    P.full_name         AS member_name,
    B.title             AS overdue_book,
    L.due_date,
    DATEDIFF(CURDATE(), L.due_date) AS days_overdue,
    F.amount,
    F.payment_status
FROM Loan L
JOIN Member M ON L.member_id = M.member_id
JOIN Person P ON M.person_id = P.person_id
JOIN Book   B ON L.book_id   = B.book_id
JOIN Fine   F ON L.loan_id   = F.loan_id
WHERE L.status = 'Overdue';

-- ========== AGGREGATION (GROUP BY + HAVING) ==========

-- Q4: Loan and fine summary per member
SELECT
    P.full_name         AS member_name,
    M.membership_type,
    COUNT(L.loan_id)    AS total_loans,
    SUM(CASE WHEN L.status = 'Returned' THEN 1 ELSE 0 END) AS returned_count,
    SUM(CASE WHEN L.status = 'Active'   THEN 1 ELSE 0 END) AS active_loans,
    COALESCE(SUM(F.amount), 0) AS total_unpaid_fines,
    ROUND(COALESCE(AVG(F.amount), 0), 2) AS avg_unpaid_fine,
    MAX(F.amount)       AS max_fine,
    MIN(L.issue_date)   AS first_loan_date
FROM Member M
JOIN Person P ON M.person_id = P.person_id
LEFT JOIN Loan L ON M.member_id = L.member_id
LEFT JOIN Fine F ON L.loan_id = F.loan_id AND F.payment_status = 'Unpaid'
GROUP BY M.member_id, P.full_name, M.membership_type
HAVING COUNT(L.loan_id) > 0
ORDER BY total_unpaid_fines DESC;

-- Q5: Category-wise book statistics
SELECT
    C.name                      AS category,
    COUNT(DISTINCT B.book_id)   AS total_books,
    SUM(B.total_copies)         AS total_copies,
    SUM(B.available_copies)     AS available_copies,
    COUNT(L.loan_id)            AS loan_count,
    MAX(B.publish_year)         AS newest_year,
    MIN(B.publish_year)         AS oldest_year
FROM Category C
JOIN Book B ON C.category_id = B.category_id
LEFT JOIN Loan L ON B.book_id = L.book_id
GROUP BY C.category_id, C.name
HAVING COUNT(L.loan_id) > 0;

-- ========== NESTED SUBQUERIES ==========

-- Q6: Members with more loans than average (correlated)
SELECT
    P.full_name,
    M.membership_type,
    (SELECT COUNT(*) FROM Loan L WHERE L.member_id = M.member_id) AS loan_count
FROM Member M
JOIN Person P ON M.person_id = P.person_id
WHERE (
    SELECT COUNT(*) FROM Loan L WHERE L.member_id = M.member_id
) > (
    SELECT AVG(cnt) FROM (
        SELECT COUNT(*) AS cnt FROM Loan GROUP BY member_id
    ) AS avg_loans
);

-- Q7: Books never borrowed (NOT EXISTS)
SELECT B.title, B.isbn, C.name AS category
FROM Book B
JOIN Category C ON B.category_id = C.category_id
WHERE NOT EXISTS (
    SELECT 1 FROM Loan L WHERE L.book_id = B.book_id
);

-- Q8: Members with pending reservations (IN)
SELECT P.full_name, P.email, M.membership_type
FROM Person P
JOIN Member M ON P.person_id = M.person_id
WHERE M.member_id IN (
    SELECT DISTINCT member_id FROM Reservation
    WHERE status = 'Pending' AND expiry_date >= CURDATE()
);

-- Q9: Members with balance greater than ANY unpaid fine (ANY)
SELECT P.full_name, M.fine_balance, M.status
FROM Member M
JOIN Person P ON M.person_id = P.person_id
WHERE M.fine_balance > ANY (
    SELECT amount FROM Fine WHERE payment_status = 'Unpaid' AND amount > 0
);
