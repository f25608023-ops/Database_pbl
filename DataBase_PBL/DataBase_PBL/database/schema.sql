-- ============================================================
-- Library Management System - Database Schema
-- FIRST-TIME SETUP ONLY (via setup_database.bat)
-- WARNING: DROP DATABASE below erases all data. Do NOT re-run
-- if you already have 15-20 rows per table loaded.
-- For existing data: use queries.sql and views_triggers.sql only.
-- ============================================================

DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db;
USE library_db;

-- ============================================================
-- TABLE 1: PERSON (Supertype - Generalization)
-- ============================================================
CREATE TABLE Person (
    person_id     INT AUTO_INCREMENT PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    phone         VARCHAR(20),
    address       VARCHAR(200),
    date_of_birth DATE,
    gender        CHAR(1) CHECK (gender IN ('M', 'F', 'O')),
    created_at    DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE 2: MEMBER (Subtype of Person)
-- ============================================================
CREATE TABLE Member (
    member_id        INT AUTO_INCREMENT PRIMARY KEY,
    person_id        INT NOT NULL UNIQUE,
    membership_type  VARCHAR(20) NOT NULL CHECK (membership_type IN ('Standard', 'Premium', 'Student')),
    membership_start DATE NOT NULL,
    membership_end   DATE NOT NULL,
    status           VARCHAR(10) NOT NULL DEFAULT 'Active' CHECK (status IN ('Active', 'Expired', 'Suspended')),
    fine_balance     DECIMAL(8,2) DEFAULT 0.00 CHECK (fine_balance >= 0),
    FOREIGN KEY (person_id) REFERENCES Person(person_id) ON DELETE CASCADE
);

-- ============================================================
-- TABLE 3: STAFF (Subtype of Person)
-- ============================================================
CREATE TABLE Staff (
    staff_id       INT AUTO_INCREMENT PRIMARY KEY,
    person_id      INT NOT NULL UNIQUE,
    role           VARCHAR(50) NOT NULL CHECK (role IN ('Librarian', 'Assistant', 'Admin', 'Manager')),
    salary         DECIMAL(10,2) NOT NULL CHECK (salary > 0),
    hire_date      DATE NOT NULL,
    department     VARCHAR(50),
    is_active      TINYINT(1) DEFAULT 1,
    FOREIGN KEY (person_id) REFERENCES Person(person_id) ON DELETE CASCADE
);

-- ============================================================
-- TABLE 4: CATEGORY
-- ============================================================
CREATE TABLE Category (
    category_id   INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(50) NOT NULL UNIQUE,
    description   VARCHAR(200)
);

-- ============================================================
-- TABLE 5: PUBLISHER
-- ============================================================
CREATE TABLE Publisher (
    publisher_id  INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL UNIQUE,
    country       VARCHAR(50),
    website       VARCHAR(100),
    contact_email VARCHAR(100)
);

-- ============================================================
-- TABLE 6: AUTHOR
-- ============================================================
CREATE TABLE Author (
    author_id     INT AUTO_INCREMENT PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    nationality   VARCHAR(50),
    birth_year    INT,
    bio           TEXT
);

-- ============================================================
-- TABLE 7: BOOK
-- ============================================================
CREATE TABLE Book (
    book_id          INT AUTO_INCREMENT PRIMARY KEY,
    isbn             VARCHAR(20) NOT NULL UNIQUE,
    title            VARCHAR(200) NOT NULL,
    category_id      INT NOT NULL,
    publisher_id     INT,
    publish_year     YEAR,
    edition          VARCHAR(20),
    language         VARCHAR(30) DEFAULT 'English',
    total_copies     INT NOT NULL DEFAULT 1 CHECK (total_copies >= 0),
    available_copies INT NOT NULL DEFAULT 1 CHECK (available_copies >= 0),
    shelf_location   VARCHAR(20),
    CHECK (available_copies <= total_copies),
    FOREIGN KEY (category_id) REFERENCES Category(category_id) ON DELETE RESTRICT,
    FOREIGN KEY (publisher_id) REFERENCES Publisher(publisher_id) ON DELETE SET NULL
);

-- ============================================================
-- TABLE 8: BOOK_AUTHOR (Associative Entity - M:N)
-- ============================================================
CREATE TABLE Book_Author (
    book_id    INT NOT NULL,
    author_id  INT NOT NULL,
    role       VARCHAR(30) DEFAULT 'Primary Author',
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Author(author_id) ON DELETE CASCADE
);

-- ============================================================
-- TABLE 9: LOAN (Weak Entity - depends on Member, Book, Staff)
-- ============================================================
CREATE TABLE Loan (
    loan_id       INT AUTO_INCREMENT PRIMARY KEY,
    member_id     INT NOT NULL,
    book_id       INT NOT NULL,
    staff_id      INT NOT NULL,
    issue_date    DATE NOT NULL,
    due_date      DATE NOT NULL,
    return_date   DATE,
    status        VARCHAR(15) NOT NULL DEFAULT 'Active'
                  CHECK (status IN ('Active', 'Returned', 'Overdue', 'Lost')),
    fine_amount   DECIMAL(8,2) DEFAULT 0.00 CHECK (fine_amount >= 0),
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE RESTRICT,
    FOREIGN KEY (book_id)   REFERENCES Book(book_id)     ON DELETE RESTRICT,
    FOREIGN KEY (staff_id)  REFERENCES Staff(staff_id)   ON DELETE RESTRICT
);

-- ============================================================
-- TABLE 10: FINE (Weak / Associative Entity)
-- ============================================================
CREATE TABLE Fine (
    fine_id          INT AUTO_INCREMENT PRIMARY KEY,
    loan_id          INT NOT NULL UNIQUE,
    member_id        INT NOT NULL,
    amount           DECIMAL(8,2) NOT NULL CHECK (amount >= 0),
    issued_date      DATE NOT NULL,
    paid_date        DATE,
    payment_status   VARCHAR(10) DEFAULT 'Unpaid'
                     CHECK (payment_status IN ('Unpaid', 'Paid', 'Waived')),
    FOREIGN KEY (loan_id)   REFERENCES Loan(loan_id)     ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE CASCADE
);

-- ============================================================
-- TABLE 11: RESERVATION
-- ============================================================
CREATE TABLE Reservation (
    reservation_id   INT AUTO_INCREMENT PRIMARY KEY,
    member_id        INT NOT NULL,
    book_id          INT NOT NULL,
    reservation_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    expiry_date      DATE NOT NULL,
    status           VARCHAR(15) DEFAULT 'Pending'
                     CHECK (status IN ('Pending', 'Fulfilled', 'Cancelled', 'Expired')),
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id)   REFERENCES Book(book_id)     ON DELETE CASCADE
);

-- ============================================================
-- TABLE 12: LOAN_AUDIT (History table for Trigger)
-- ============================================================
CREATE TABLE Loan_Audit (
    audit_id      INT AUTO_INCREMENT PRIMARY KEY,
    loan_id       INT NOT NULL,
    action_type   VARCHAR(20) NOT NULL,
    action_time   DATETIME DEFAULT CURRENT_TIMESTAMP,
    old_status    VARCHAR(15),
    new_status    VARCHAR(15),
    performed_by  VARCHAR(50) DEFAULT 'SYSTEM',
    FOREIGN KEY (loan_id) REFERENCES Loan(loan_id) ON DELETE CASCADE
);
