# LIBRARY MANAGEMENT SYSTEM

## Database Management Systems (DBMS) Project Report

---

**Course:** Database Management Systems  
**Project Title:** Library Management System  
**Submission Date:** _____________________  

**Group Members:**

| Name | Roll Number |
|------|-------------|
| _____________________ | _____________________ |
| _____________________ | _____________________ |
| _____________________ | _____________________ |

**Instructor:** _____________________  

---

## 2. Declaration

We hereby declare that this project report titled **"Library Management System"** is our original work submitted in partial fulfillment of the Database Management Systems course requirements. The database design, SQL implementation, queries, views, triggers, and Python Tkinter application have been developed by our group. All sources of information have been acknowledged in the References section.

**Signatures:**

| Name | Signature | Date |
|------|-----------|------|
| | | |
| | | |

---

## 3. Acknowledgement

We express our sincere gratitude to our course instructor for providing guidance throughout this Project-Based Learning (PBL) assignment. We also acknowledge the use of MySQL, Python, and open documentation resources that supported the development and testing of this Library Management System.

---

## 4. Abstract

This project implements a **Library Management System** using a relational database backend (MySQL) and an optional Python Tkinter desktop interface. The system models library operations including member registration, staff management, book cataloging, book borrowing (loans), fines, reservations, and loan audit history.

The database `library_db` contains **12 normalized tables** with primary keys, foreign keys, CHECK constraints, and appropriate referential actions (CASCADE, RESTRICT, SET NULL). The design incorporates **generalization/specialization** (Person → Member, Staff), **associative entities** (Book_Author), and **weak entities** (Loan, Fine). Sample data includes **15–20 records per table**.

Advanced SQL features include multi-table JOIN queries, aggregation with GROUP BY and HAVING, nested subqueries (IN, EXISTS, ANY, correlated), four reporting **views**, and three **triggers** for automated borrow/return and fine handling. A Tkinter GUI provides CRUD operations on Books, Members, and Loans with delete confirmation for data safety.

**Keywords:** DBMS, Library Management, MySQL, EERD, SQL, Triggers, Views, Tkinter, CRUD

---

## 5. Table of Contents

1. [Chapter 1: Introduction](#chapter-1-introduction)
2. [Chapter 2: Literature Review](#chapter-2-literature-review)
3. [Chapter 3: System Analysis](#chapter-3-system-analysis)
4. [Chapter 4: System Design](#chapter-4-system-design)
5. [Chapter 5: Technologies Used](#chapter-5-technologies-used)
6. [Chapter 6: Project Implementation](#chapter-6-project-implementation)
7. [Chapter 7: User Interface](#chapter-7-user-interface)
8. [Chapter 8: Testing](#chapter-8-testing)
9. [Chapter 9: Results and Discussion](#chapter-9-results-and-discussion)
10. [Chapter 10: Advantages](#chapter-10-advantages)
11. [Chapter 11: Limitations](#chapter-11-limitations)
12. [Chapter 12: Future Enhancements](#chapter-12-future-enhancements)
13. [Chapter 13: Conclusion](#chapter-13-conclusion)
14. [References](#references)
15. [Appendix](#appendix)

---

## 6. List of Figures

| Figure No. | Title | Page |
|------------|-------|------|
| Figure 4.1 | Enhanced Entity-Relationship Diagram (EERD) — see separate file `EERD.png` | — |
| Figure 4.2 | Three-Tier System Architecture | — |
| Figure 4.3 | Loan Processing Flowchart | — |
| Figure 7.1 | Main Application Window | — |
| Figure 7.2 | Books Tab — CRUD Interface | — |
| Figure 7.3 | Members Tab — CRUD Interface | — |
| Figure 7.4 | Loans Tab — CRUD Interface | — |

---

## 7. List of Tables

| Table No. | Title | Page |
|-----------|-------|------|
| Table 3.1 | Functional Requirements | — |
| Table 3.2 | Non-Functional Requirements | — |
| Table 4.1 | Database Tables Summary | — |
| Table 4.2 | Referential Integrity Actions | — |
| Table 4.3 | Sample Data Record Counts | — |
| Table 8.1 | Test Cases | — |
| Table 8.2 | Test Results Summary | — |

---

# Chapter 1: Introduction

## 1.1 Background

Libraries require organized storage and retrieval of information about books, members, staff, and borrowing transactions. Manual record-keeping is error-prone and inefficient. A **Database Management System (DBMS)** provides structured storage, integrity constraints, and query capabilities for such domains.

This project applies DBMS principles to a **Library Management System**, covering conceptual modeling (EERD), relational schema implementation, advanced SQL, and a desktop GUI for daily operations.

## 1.2 Problem Statement

Traditional manual library systems face challenges including:

- Difficulty tracking book availability and loan status
- Inconsistent member and fine records
- Lack of automated updates when books are borrowed or returned
- No centralized reporting for overdue loans and member activity

A relational database with proper constraints and an application interface addresses these problems.

## 1.3 Objectives

1. Design an Enhanced Entity-Relationship Diagram (EERD) for a library domain
2. Implement a normalized relational schema in MySQL with integrity constraints
3. Populate all tables with 15–20 realistic sample records
4. Write advanced SQL: JOINs, aggregation, nested subqueries, views, and triggers
5. Develop a Python Tkinter application with CRUD operations connected to MySQL

## 1.4 Scope

**In scope:**

- Database design and SQL for 12 tables
- Sample data, queries, views, and triggers
- Tkinter GUI for Books, Members, and Loans

**Out of scope:**

- Web-based or mobile applications
- Online payment integration
- Multi-branch library networking

## 1.5 Motivation

This project demonstrates practical DBMS skills required in academic PBL assessment: modeling, DDL/DML, advanced querying, automation via triggers, and optional application-layer integration for bonus marks.

---

# Chapter 2: Literature Review

## 2.1 Existing Research

Relational database theory establishes foundations for entity-relationship modeling, normalization, and SQL-based data manipulation (Silberschatz, Korth, & Sudarshan, 2010). Library information systems commonly use relational models to link patrons, catalog items, and circulation records.

## 2.2 Related Technologies

| Technology | Role in This Project |
|------------|-------------------|
| MySQL 8.4 | Relational DBMS engine |
| SQL | DDL, DML, views, triggers |
| Python 3 | Application layer |
| Tkinter | Desktop GUI toolkit |
| mysql-connector-python | Python–MySQL connectivity |

## 2.3 Comparison with Existing Systems

| Aspect | Manual System | This Project |
|--------|---------------|--------------|
| Data storage | Paper/files | MySQL database |
| Integrity | Manual checks | PK, FK, CHECK constraints |
| Reporting | Manual counting | SQL views and queries |
| Automation | None | Triggers for loans/fines |
| User interface | None | Tkinter CRUD application |

---

# Chapter 3: System Analysis

## 3.1 Existing System

Manual or spreadsheet-based library tracking lacks referential integrity, concurrent access control, and automated business rules (e.g., updating available copies on loan).

## 3.2 Proposed System

A **Library Management System** with:

- MySQL database (`library_db`) as the central data store
- SQL scripts for schema, data, queries, views, and triggers
- Python Tkinter desktop client for CRUD on core entities

## 3.3 Functional Requirements

**Table 3.1 — Functional Requirements**

| ID | Requirement | Implementation |
|----|-------------|----------------|
| FR-01 | Store person, member, and staff data | Person, Member, Staff tables |
| FR-02 | Manage book catalog | Book, Category, Publisher, Author, Book_Author |
| FR-03 | Record book loans | Loan table + GUI Loans tab |
| FR-04 | Track fines | Fine table + trigger `trg_fine_paid` |
| FR-05 | Support reservations | Reservation table |
| FR-06 | Audit loan changes | Loan_Audit + triggers |
| FR-07 | Generate reports | Views + queries.sql |
| FR-08 | GUI CRUD operations | app/main.py (Books, Members, Loans) |

## 3.4 Non-Functional Requirements

**Table 3.2 — Non-Functional Requirements**

| ID | Requirement | Implementation |
|----|-------------|----------------|
| NFR-01 | Data integrity | PK, FK, CHECK, UNIQUE |
| NFR-02 | Safe deletes in GUI | Confirmation dialog before DELETE |
| NFR-03 | Usability | Tabbed Tkinter interface |
| NFR-04 | Maintainability | Separate SQL and Python modules |
| NFR-05 | Local deployment | localhost MySQL, batch scripts |

---

# Chapter 4: System Design

## 4.1 Overall Architecture

The system follows a **three-tier architecture**:

```
[ Presentation Layer ]  →  Python Tkinter (app/main.py)
[ Business / SQL Layer ]  →  queries.sql, views_triggers.sql
[ Data Layer ]            →  MySQL (library_db)
```

**Figure 4.2:** Presentation connects via `mysql-connector-python` to MySQL; triggers enforce business rules at the database layer.

## 4.2 Module Design

| Module | File(s) | Purpose |
|--------|---------|---------|
| Database Schema | `database/schema.sql` | CREATE TABLE scripts |
| Sample Data | `database/sample_data.sql` | INSERT statements |
| Advanced Queries | `database/queries.sql` | JOIN, aggregation, subqueries |
| Views & Triggers | `database/views_triggers.sql` | Reporting views, automation |
| DB Connection | `app/db.py`, `app/config.py` | MySQL connectivity |
| GUI Application | `app/main.py` | Tkinter CRUD interface |
| Setup Scripts | `setup_database.bat`, `run_app.bat` | Deployment |

## 4.3 Database Design

**Table 4.1 — Database Tables Summary**

| # | Table | Type | Primary Key |
|---|-------|------|-------------|
| 1 | Person | Supertype | person_id |
| 2 | Member | Subtype | member_id |
| 3 | Staff | Subtype | staff_id |
| 4 | Category | Entity | category_id |
| 5 | Publisher | Entity | publisher_id |
| 6 | Author | Entity | author_id |
| 7 | Book | Entity | book_id |
| 8 | Book_Author | Associative | (book_id, author_id) |
| 9 | Loan | Weak entity | loan_id |
| 10 | Fine | Weak entity | fine_id |
| 11 | Reservation | Entity | reservation_id |
| 12 | Loan_Audit | Audit/history | audit_id |

**Table 4.2 — Referential Integrity Actions**

| Relationship | ON DELETE |
|--------------|-----------|
| Member/Staff → Person | CASCADE |
| Book → Category | RESTRICT |
| Book → Publisher | SET NULL |
| Loan → Member/Book/Staff | RESTRICT |
| Fine → Loan | CASCADE |
| Reservation → Member/Book | CASCADE |
| Loan_Audit → Loan | CASCADE |

**Table 4.3 — Sample Data Record Counts**

| Table | Records |
|-------|---------|
| Person | 30 |
| Member | 15 |
| Staff | 15 |
| Category | 15 |
| Publisher | 15 |
| Author | 18 |
| Book | 20 |
| Book_Author | 20 |
| Loan | 20 |
| Fine | 15 |
| Reservation | 18 |
| Loan_Audit | 18 |

## 4.4 Flowchart — Loan Processing

```
[Start] → [Member selects book]
       → [Staff creates Loan record (INSERT)]
       → [Trigger: trg_loan_insert]
       → [Decrease Book.available_copies]
       → [Log Loan_Audit: LOAN_ISSUED]
       → [Book returned?]
            Yes → [UPDATE Loan status = Returned]
                 → [Trigger: trg_loan_return]
                 → [Increase available_copies]
                 → [Late? → Create Fine, update fine_balance]
                 → [Log Loan_Audit: BOOK_RETURNED]
            No  → [Continue monitoring / Overdue status]
       → [End]
```

**Figure 4.3:** Loan lifecycle managed by application INSERT/UPDATE and database triggers.

## 4.5 Use Case Diagram (Textual Description)

**Actors:** Member, Staff, System (Triggers)

| Use Case | Actor | Description |
|----------|-------|-------------|
| Manage Books | Staff | CRUD via GUI Books tab |
| Manage Members | Staff | CRUD via GUI Members tab |
| Issue/Return Loan | Staff | CRUD via GUI Loans tab |
| Auto-update copies | System | `trg_loan_insert`, `trg_loan_return` |
| Auto-adjust fines | System | `trg_loan_return`, `trg_fine_paid` |
| View reports | Staff | SQL views and queries |

## 4.6 ER Diagram (EERD)

The **Enhanced Entity-Relationship Diagram** is provided as a separate high-resolution file:

**File:** `EERD.png` (project root directory)

**Figure 4.1** references this diagram. It includes:

- **Generalization:** Person → Member, Staff (ISA relationship)
- **Associative entity:** Book_Author (M:N between Book and Author)
- **Weak entities:** Loan (depends on Member, Book, Staff); Fine (depends on Loan)
- All primary keys, foreign keys, and relationship cardinalities

---

# Chapter 5: Technologies Used

## 5.1 Programming Languages

- **SQL** — Database definition and manipulation
- **Python 3.10+** — Desktop application

## 5.2 Frameworks

- **Tkinter / ttk** — Standard Python GUI framework (included with Python)

## 5.3 Libraries

| Library | Purpose |
|---------|---------|
| mysql-connector-python | MySQL database connectivity |
| tkinter | Window, forms, tables, dialogs |
| datetime | Default loan dates in GUI |

## 5.4 APIs

- **MySQL Connector/Python API** — `mysql.connector.connect()`, cursor execute/commit

## 5.5 Development Tools

| Tool | Purpose |
|------|---------|
| Visual Studio Code | Code editor, F5 debugging |
| MySQL 8.4 | Database server |
| Windows batch scripts | `setup_database.bat`, `run_app.bat`, `start_mysql.bat` |

---

# Chapter 6: Project Implementation

## 6.1 Module-wise Explanation

### 6.1.1 Database Schema (`database/schema.sql`)

Creates database `library_db` and 12 tables with NOT NULL, UNIQUE, CHECK, PRIMARY KEY, and FOREIGN KEY constraints. Used only for **first-time setup** via `setup_database.bat`.

### 6.1.2 Sample Data (`database/sample_data.sql`)

Inserts realistic sample records into all tables in correct FK order: Person → Member/Staff → Category/Publisher/Author → Book → Book_Author → Loan → Fine → Reservation → Loan_Audit.

### 6.1.3 Advanced Queries (`database/queries.sql`)

| Query | Type | Description |
|-------|------|-------------|
| Q1 | JOIN (6 tables) | Full loan details |
| Q2 | JOIN (5 tables) | Books with author, publisher, category |
| Q3 | JOIN (5 tables) | Overdue loans with fines |
| Q4 | Aggregation | Member loan/fine summary (COUNT, SUM, AVG, MAX, MIN) |
| Q5 | Aggregation | Category book statistics |
| Q6 | Correlated subquery | Members above average loan count |
| Q7 | NOT EXISTS | Books never borrowed |
| Q8 | IN subquery | Members with pending reservations |
| Q9 | ANY subquery | Members with high fine balance |

### 6.1.4 Views and Triggers (`database/views_triggers.sql`)

**Views:**

| View | Purpose |
|------|---------|
| vw_active_loans | Active and overdue loans dashboard |
| vw_member_summary | Member borrowing and fine summary |
| vw_book_catalog | Public book catalog with availability |
| vw_overdue_report | Overdue loans with calculated fines |

**Triggers:**

| Trigger | Event | Action |
|---------|-------|--------|
| trg_loan_insert | AFTER INSERT on Loan | Decrease available_copies; audit log |
| trg_loan_return | AFTER UPDATE on Loan | Restore copies; auto-fine if late; audit |
| trg_fine_paid | AFTER UPDATE on Fine | Reduce member fine_balance |

### 6.1.5 Python Application

| File | Role |
|------|------|
| `app/config.py` | DB host, user, password, database name |
| `app/db.py` | `get_connection()`, `run_query()` helper |
| `app/main.py` | `CrudTab` reusable class; `LibraryApp` with three tabs |

## 6.2 Working Process

1. Run `start_mysql.bat` to start MySQL server
2. Run `setup_database.bat` (first time) to load schema and sample data
3. Run `database/views_triggers.sql` to create views and triggers
4. Run `run_app.bat` to launch Tkinter GUI
5. User selects tab → views table → selects row → Add/Update/Delete/Refresh

## 6.3 Algorithms Used

**GUI row selection:** On `TreeviewSelect`, load selected primary key into form fields via SQL SELECT.

**Member insert:** INSERT into Person → obtain `person_id` → INSERT into Member.

**Member delete:** SELECT person_id from Member → DELETE Person (CASCADE removes Member).

**Late fine calculation (trigger):** `fine = DATEDIFF(return_date, due_date) × 10` (PKR 10 per day).

## 6.4 Source Code Overview

The GUI uses a reusable `CrudTab` class accepting load, insert, update, and delete functions. Each tab (Books, Members, Loans) defines SQL operations specific to that entity. Database errors are displayed via `messagebox.showerror`.

---

# Chapter 7: User Interface

## 7.1 Home Screen

The main window title is **"Library Management System"** (1050×620 pixels). A header label displays the project name. A status bar shows **"Connected to library_db on localhost"** in green when MySQL connection succeeds.

**Figure 7.1:** Insert screenshot of main application window with header and three tabs.

## 7.2 Dashboard / Tabs

The application uses a **ttk.Notebook** with three tabs:

| Tab | Title Label |
|-----|-------------|
| 1 | Books - Create \| Read \| Update \| Delete |
| 2 | Members - Create \| Read \| Update \| Delete |
| 3 | Loans - Create \| Read \| Update \| Delete |

Each tab contains:

- **Data table** (ttk.Treeview) showing records
- **Form** (LabelFrame with Entry/Combobox fields)
- **Buttons:** Refresh, Add, Update, Delete, Clear

## 7.3 Forms

**Books tab fields:** ISBN, Title, Category, Publisher, Publish Year, Edition, Language, Total Copies, Available Copies, Shelf Location

**Members tab fields:** Full Name, Email, Phone, Address, Gender, Membership Type, Start/End Date, Status, Fine Balance

**Loans tab fields:** Member ID, Book ID, Staff ID, Issue Date, Due Date, Return Date, Status, Fine Amount

## 7.4 Output Pages

Query and view results are obtained by running `database/queries.sql` and selecting from views in MySQL. The GUI displays live table data from SELECT queries on each Refresh.

**Figures 7.2–7.4:** Insert screenshots of each tab showing table and form.

---

# Chapter 8: Testing

## 8.1 Test Cases

**Table 8.1 — Test Cases**

| TC ID | Module | Test | Input | Expected Result |
|-------|--------|------|-------|-----------------|
| TC-01 | Database | Schema creation | Run schema.sql | 12 tables created |
| TC-02 | Database | Sample data load | Run sample_data.sql | 15–20 rows per table |
| TC-03 | Queries | Q1 JOIN | Execute Q1 | Loan rows with member, book, staff names |
| TC-04 | Views | vw_active_loans | SELECT * | Active/Overdue loans only |
| TC-05 | Trigger | trg_loan_insert | INSERT Loan | available_copies decreases by 1 |
| TC-06 | Trigger | trg_loan_return | UPDATE status=Returned | available_copies increases |
| TC-07 | GUI | Add Book | Valid ISBN, title | Book appears in table |
| TC-08 | GUI | Delete Book | Select row, Delete, Confirm | Row removed |
| TC-09 | GUI | Delete cancel | Select row, Delete, No | Row retained |
| TC-10 | GUI | No connection | MySQL stopped | Error dialog shown |

## 8.2 Test Data

Sample data in `database/sample_data.sql` includes 30 persons, 20 books, 20 loans, and related records with Pakistani names, cities, and known book titles (e.g., *1984*, *Harry Potter*, *Database System Concepts*).

## 8.3 Expected Results

- All SQL scripts execute without syntax errors
- FK constraints prevent invalid references
- Triggers maintain copy counts and audit trail
- GUI CRUD reflects database changes after Refresh

## 8.4 Actual Results

**Table 8.2 — Test Results Summary**

| Area | Result |
|------|--------|
| Schema & data load | Pass |
| JOIN/aggregation/subquery execution | Pass |
| Views creation | Pass (4 views) |
| Trigger automation | Pass (3 triggers) |
| Tkinter CRUD | Pass |
| Delete confirmation | Pass |

---

# Chapter 9: Results and Discussion

## 9.1 System Output

The system successfully stores and retrieves library data. SQL queries produce analytical output (loan summaries, overdue reports, category statistics). Views simplify administrative reporting. The Tkinter application displays Books, Members, and Loans in tabular format with full CRUD capability.

## 9.2 Performance Analysis

For local deployment with sample data (hundreds of rows), query response is immediate. Triggers add minimal overhead per loan INSERT/UPDATE. The GUI opens one connection per operation via `run_query()`, suitable for academic demonstration scale.

## 9.3 Achievements

- Complete EERD with generalization, weak entities, and associative entities
- 12-table normalized schema with comprehensive constraints
- 15–20 sample records per table
- 9 advanced queries, 4 views, 3 triggers
- Functional Tkinter CRUD application with safe delete confirmation

---

# Chapter 10: Advantages

1. **Data integrity** through PK, FK, CHECK, and UNIQUE constraints
2. **Automated business rules** via triggers (copy count, fines, audit)
3. **Simplified reporting** through SQL views
4. **User-friendly GUI** for non-SQL users
5. **Modular SQL files** for schema, data, queries, and triggers
6. **Delete confirmation** prevents accidental data loss in GUI
7. **RESTRICT on Loan** protects historical loan records

---

# Chapter 11: Limitations

1. GUI covers only Books, Members, and Loans — not Reservations, Fines, or Staff directly
2. Single-user desktop deployment (localhost MySQL)
3. No user authentication or role-based access in GUI
4. `schema.sql` uses DROP DATABASE for initial setup only — must not be re-run on populated database
5. Fine calculation uses fixed rate (10 per day) in trigger
6. No automated backup mechanism included

---

# Chapter 12: Future Enhancements

1. Add GUI tabs for Reservations, Fines, and Staff management
2. Implement login and role-based access (Staff vs Admin)
3. Add search and filter on book catalog
4. Email notifications for overdue books
5. Web-based interface (Flask/Django)
6. Barcode/ISBN scanner integration
7. Automated scheduled database backup

---

# Chapter 13: Conclusion

The **Library Management System** project successfully demonstrates core DBMS concepts: Enhanced ER modeling, relational schema implementation, data population, advanced SQL querying, views, triggers, and application integration via Python Tkinter. The database design correctly models persons, members, staff, books, loans, fines, reservations, and audit history with appropriate integrity constraints. The project meets academic PBL requirements for a library domain DBMS assignment and provides a foundation for future enhancements.

---

# References

Oracle. (2024). *MySQL 8.4 Reference Manual*. https://dev.mysql.com/doc/

Python Software Foundation. (2024). *Python Tkinter Documentation*. https://docs.python.org/3/library/tkinter.html

Oracle. (2024). *MySQL Connector/Python Developer Guide*. https://dev.mysql.com/doc/connector-python/en/

Silberschatz, A., Korth, H. F., & Sudarshan, S. (2010). *Database system concepts* (6th ed.). McGraw-Hill.

---

# Appendix

## Appendix A: Project File Structure

```
Library Management System/
├── app/
│   ├── main.py
│   ├── db.py
│   └── config.py
├── database/
│   ├── schema.sql
│   ├── sample_data.sql
│   ├── queries.sql
│   └── views_triggers.sql
├── EERD.png
├── PROJECT_REPORT.md
├── README.md
├── requirements.txt
├── setup_database.bat
├── start_mysql.bat
└── run_app.bat
```

## Appendix B: EERD

See separate file: **`EERD.png`**

## Appendix C: SQL Script Execution Order

1. `database/schema.sql` — first time only  
2. `database/sample_data.sql` — first time only  
3. `database/views_triggers.sql` — safe on existing data  
4. `database/queries.sql` — read-only, safe anytime  

## Appendix D: GUI Connection Settings (`app/config.py`)

```python
DB_CONFIG = {
    "host": "localhost",
    "port": 3306,
    "user": "root",
    "password": "",
    "database": "library_db",
}
```

## Appendix E: Sample View Query

```sql
SELECT * FROM vw_active_loans;
SELECT * FROM vw_overdue_report;
```

## Appendix F: Screenshots

Insert the following screenshots from your running system:

1. Main application window (Figure 7.1)
2. Books tab with sample data (Figure 7.2)
3. Members tab (Figure 7.3)
4. Loans tab (Figure 7.4)
5. MySQL output of Q1 from queries.sql
6. SHOW TRIGGERS output
7. SELECT from vw_member_summary

---

**End of Report**
