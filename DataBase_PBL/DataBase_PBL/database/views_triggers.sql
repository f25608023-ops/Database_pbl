-- ============================================================
-- Library Management System - Views & Triggers
-- SAFE for existing data: only views/triggers (no table DROP/TRUNCATE)
-- Does NOT delete or modify existing rows in base tables
-- ============================================================

USE library_db;

-- ========== VIEWS (reporting) ==========

DROP VIEW IF EXISTS vw_active_loans;
CREATE VIEW vw_active_loans AS
SELECT
    L.loan_id,
    P.full_name                    AS member_name,
    P.email                        AS member_email,
    M.membership_type,
    B.title                        AS book_title,
    B.isbn,
    C.name                         AS category,
    L.issue_date,
    L.due_date,
    DATEDIFF(CURDATE(), L.due_date) AS days_overdue,
    L.status,
    L.fine_amount
FROM Loan L
JOIN Member   M ON L.member_id   = M.member_id
JOIN Person   P ON M.person_id   = P.person_id
JOIN Book     B ON L.book_id     = B.book_id
JOIN Category C ON B.category_id = C.category_id
WHERE L.status IN ('Active', 'Overdue');

DROP VIEW IF EXISTS vw_member_summary;
CREATE VIEW vw_member_summary AS
SELECT
    M.member_id,
    P.full_name                    AS member_name,
    P.email,
    M.membership_type,
    M.status                       AS membership_status,
    COUNT(L.loan_id)               AS total_loans_ever,
    SUM(CASE WHEN L.status = 'Active'  THEN 1 ELSE 0 END) AS active_loans,
    SUM(CASE WHEN L.status = 'Overdue' THEN 1 ELSE 0 END) AS overdue_loans,
    COALESCE(SUM(F.amount), 0)     AS total_unpaid_fines
FROM Member M
JOIN Person P ON M.person_id = P.person_id
LEFT JOIN Loan L ON M.member_id = L.member_id
LEFT JOIN Fine F ON L.loan_id = F.loan_id AND F.payment_status = 'Unpaid'
GROUP BY M.member_id, P.full_name, P.email, M.membership_type, M.status;

DROP VIEW IF EXISTS vw_book_catalog;
CREATE VIEW vw_book_catalog AS
SELECT
    B.book_id,
    B.isbn,
    B.title,
    A.full_name       AS author,
    C.name            AS category,
    PUB.name          AS publisher,
    B.total_copies,
    B.available_copies,
    CASE WHEN B.available_copies > 0 THEN 'Available' ELSE 'All Borrowed' END AS availability_status,
    B.shelf_location
FROM Book B
JOIN Book_Author BA ON B.book_id = BA.book_id AND BA.role = 'Primary Author'
JOIN Author A       ON BA.author_id = A.author_id
JOIN Category C     ON B.category_id = C.category_id
LEFT JOIN Publisher PUB ON B.publisher_id = PUB.publisher_id;

DROP VIEW IF EXISTS vw_overdue_report;
CREATE VIEW vw_overdue_report AS
SELECT
    L.loan_id,
    P.full_name                        AS member_name,
    B.title                            AS book_title,
    L.due_date,
    DATEDIFF(CURDATE(), L.due_date)    AS days_overdue,
    DATEDIFF(CURDATE(), L.due_date) * 10 AS calculated_fine,
    COALESCE(F.amount, 0)              AS recorded_fine,
    COALESCE(F.payment_status, 'No Fine') AS fine_status
FROM Loan L
JOIN Member M ON L.member_id = M.member_id
JOIN Person P ON M.person_id = P.person_id
JOIN Book   B ON L.book_id   = B.book_id
LEFT JOIN Fine F ON L.loan_id = F.loan_id
WHERE L.status = 'Overdue';

-- ========== TRIGGERS (borrow/return automation) ==========

DELIMITER //

DROP TRIGGER IF EXISTS trg_loan_insert //
CREATE TRIGGER trg_loan_insert
AFTER INSERT ON Loan
FOR EACH ROW
BEGIN
    UPDATE Book
    SET available_copies = available_copies - 1
    WHERE book_id = NEW.book_id AND available_copies > 0;

    INSERT INTO Loan_Audit (loan_id, action_type, old_status, new_status, performed_by)
    VALUES (NEW.loan_id, 'LOAN_ISSUED', NULL, NEW.status, 'SYSTEM');
END //

DROP TRIGGER IF EXISTS trg_loan_return //
CREATE TRIGGER trg_loan_return
AFTER UPDATE ON Loan
FOR EACH ROW
BEGIN
    IF NEW.status = 'Returned' AND OLD.status <> 'Returned' THEN
        UPDATE Book
        SET available_copies = available_copies + 1
        WHERE book_id = NEW.book_id AND available_copies < total_copies;

        IF NEW.return_date IS NOT NULL AND NEW.return_date > NEW.due_date THEN
            INSERT INTO Fine (loan_id, member_id, amount, issued_date, payment_status)
            VALUES (
                NEW.loan_id, NEW.member_id,
                DATEDIFF(NEW.return_date, NEW.due_date) * 10,
                NEW.return_date, 'Unpaid'
            )
            ON DUPLICATE KEY UPDATE
                amount = DATEDIFF(NEW.return_date, NEW.due_date) * 10;

            UPDATE Member
            SET fine_balance = fine_balance + (DATEDIFF(NEW.return_date, NEW.due_date) * 10)
            WHERE member_id = NEW.member_id;
        END IF;

        INSERT INTO Loan_Audit (loan_id, action_type, old_status, new_status, performed_by)
        VALUES (NEW.loan_id, 'BOOK_RETURNED', OLD.status, NEW.status, 'SYSTEM');
    END IF;

    IF NEW.status = 'Overdue' AND OLD.status <> 'Overdue' THEN
        INSERT INTO Loan_Audit (loan_id, action_type, old_status, new_status, performed_by)
        VALUES (NEW.loan_id, 'MARKED_OVERDUE', OLD.status, NEW.status, 'SYSTEM');
    END IF;
END //

DROP TRIGGER IF EXISTS trg_fine_paid //
CREATE TRIGGER trg_fine_paid
AFTER UPDATE ON Fine
FOR EACH ROW
BEGIN
    IF NEW.payment_status IN ('Paid', 'Waived') AND OLD.payment_status = 'Unpaid' THEN
        UPDATE Member
        SET fine_balance = GREATEST(0, fine_balance - OLD.amount)
        WHERE member_id = NEW.member_id;
    END IF;
END //

DELIMITER ;

-- Verify views (read-only)
SELECT 'vw_active_loans' AS view_name, COUNT(*) AS row_count FROM vw_active_loans;
SELECT 'vw_member_summary' AS view_name, COUNT(*) AS row_count FROM vw_member_summary;
