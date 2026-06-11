-- ============================================================
-- FILE: 02_data.sql
-- PROJECT: Library Management System - DBMS PBL
-- DESCRIPTION: Sample data (15-20 rows per table)
-- RUN ORDER: Run AFTER 01_schema.sql (BEFORE 04_views_triggers.sql)
-- ============================================================

USE library_db;

-- ============================================================
-- PERSON (30 records: 15 members + 15 staff)
-- ============================================================
INSERT INTO Person (full_name, email, phone, address, date_of_birth, gender) VALUES
('Ahmed Khan',        'ahmed.khan@email.com',      '0301-1234567', '12 Gulberg, Lahore',          '1990-03-15', 'M'),
('Sara Ali',          'sara.ali@email.com',         '0302-2345678', '45 DHA Phase 2, Karachi',     '1992-07-22', 'F'),
('Omar Farooq',       'omar.farooq@email.com',      '0303-3456789', '8 F-7, Islamabad',            '1988-11-05', 'M'),
('Ayesha Siddiqui',   'ayesha.s@email.com',         '0304-4567890', '23 Cantt, Rawalpindi',        '1995-01-30', 'F'),
('Bilal Hussain',     'bilal.h@email.com',          '0305-5678901', '67 Model Town, Lahore',       '1993-05-18', 'M'),
('Fatima Zahra',      'fatima.z@email.com',         '0306-6789012', '90 Clifton, Karachi',         '1991-09-25', 'F'),
('Usman Tariq',       'usman.t@email.com',          '0307-7890123', '3 G-9, Islamabad',            '1987-12-10', 'M'),
('Hina Malik',        'hina.m@email.com',           '0308-8901234', '56 Johar Town, Lahore',       '1994-04-08', 'F'),
('Zain Abbas',        'zain.a@email.com',           '0309-9012345', '14 PECHS, Karachi',           '1996-06-14', 'M'),
('Sana Riaz',         'sana.r@email.com',           '0310-0123456', '78 E-7, Islamabad',           '1989-08-20', 'F'),
('Kamran Sheikh',     'kamran.s@email.com',         '0311-1234568', '29 Wapda Town, Lahore',       '1985-02-28', 'M'),
('Nadia Qureshi',     'nadia.q@email.com',          '0312-2345679', '41 North Nazimabad, Karachi', '1993-10-12', 'F'),
('Tariq Mehmood',     'tariq.m@email.com',          '0313-3456780', '5 G-11, Islamabad',           '1980-07-07', 'M'),
('Amna Butt',         'amna.b@email.com',           '0314-4567891', '88 Garden Town, Lahore',      '1997-03-03', 'F'),
('Raza Haider',       'raza.h@email.com',           '0315-5678902', '32 Gulshan, Karachi',         '1991-11-19', 'M'),
('Mahnoor Iqbal',     'mahnoor.i@email.com',        '0316-6789013', '7 F-10, Islamabad',           '1998-05-27', 'F'),
('Faisal Chaudhry',   'faisal.c@email.com',         '0317-7890124', '15 Bahria Town, Lahore',      '1986-09-09', 'M'),
('Zara Nawaz',        'zara.n@email.com',           '0318-8901235', '63 Saddar, Karachi',          '1994-12-31', 'F'),
('Hamid Rehman',      'hamid.r@email.com',          '0319-9012346', '9 I-8, Islamabad',            '1983-04-16', 'M'),
('Lubna Aslam',       'lubna.a@email.com',          '0320-0123457', '51 Valencia, Lahore',         '1990-06-22', 'F'),
('Imran Siddiq',      'imran.siddiq@library.pk',    '0321-1111111', '10 Library Road, Lahore',     '1975-01-10', 'M'),
('Rubina Akhtar',     'rubina.a@library.pk',        '0322-2222222', '22 Library Road, Lahore',     '1980-03-20', 'F'),
('Naveed Anwar',      'naveed.a@library.pk',        '0323-3333333', '5 Civic Center, Karachi',     '1978-06-15', 'M'),
('Saima Yasmeen',     'saima.y@library.pk',         '0324-4444444', '18 Blue Area, Islamabad',     '1982-09-09', 'F'),
('Kashif Rana',       'kashif.r@library.pk',        '0325-5555555', '3 Mall Road, Lahore',         '1984-11-11', 'M'),
('Hira Shah',         'hira.s@library.pk',          '0326-6666666', '7 Clifton Block 2, Karachi',  '1990-02-02', 'F'),
('Adnan Malik',       'adnan.m@library.pk',         '0327-7777777', '12 Satellite Town, RWP',      '1979-08-08', 'M'),
('Farah Noor',        'farah.n@library.pk',         '0328-8888888', '9 Gulberg III, Lahore',       '1987-12-12', 'F'),
('Waqas Iqbal',       'waqas.i@library.pk',         '0329-9999999', '4 DHA Phase 5, Karachi',      '1981-04-04', 'M'),
('Samina Tariq',      'samina.t@library.pk',        '0330-0000000', '6 F-6, Islamabad',            '1983-10-10', 'F');

-- ============================================================
-- MEMBER (15 records - persons 1 to 15)
-- ============================================================
INSERT INTO Member (person_id, membership_type, membership_start, membership_end, status, fine_balance) VALUES
(1,  'Standard',  '2023-01-10', '2024-01-10', 'Active',    0.00),
(2,  'Premium',   '2023-03-15', '2024-03-15', 'Active',    0.00),
(3,  'Student',   '2023-06-01', '2024-06-01', 'Active',    50.00),
(4,  'Standard',  '2022-11-20', '2023-11-20', 'Expired',   100.00),
(5,  'Premium',   '2023-05-05', '2024-05-05', 'Active',    0.00),
(6,  'Student',   '2023-09-01', '2024-09-01', 'Active',    0.00),
(7,  'Standard',  '2023-02-14', '2024-02-14', 'Active',    25.00),
(8,  'Premium',   '2023-07-20', '2024-07-20', 'Active',    0.00),
(9,  'Student',   '2023-08-01', '2024-08-01', 'Active',    0.00),
(10, 'Standard',  '2022-10-10', '2023-10-10', 'Expired',   75.00),
(11, 'Premium',   '2023-04-01', '2024-04-01', 'Active',    0.00),
(12, 'Student',   '2023-10-15', '2024-10-15', 'Active',    0.00),
(13, 'Standard',  '2023-01-01', '2024-01-01', 'Suspended', 200.00),
(14, 'Premium',   '2023-11-01', '2024-11-01', 'Active',    0.00),
(15, 'Student',   '2023-12-01', '2024-12-01', 'Active',    0.00);

-- ============================================================
-- STAFF (15 records - persons 16 to 30)
-- ============================================================
INSERT INTO Staff (person_id, role, salary, hire_date, department, is_active) VALUES
(16, 'Manager',    85000.00, '2018-03-01', 'Administration', 1),
(17, 'Librarian',  55000.00, '2019-07-15', 'Circulation',    1),
(18, 'Assistant',  35000.00, '2021-01-10', 'Circulation',    1),
(19, 'Admin',      45000.00, '2020-05-20', 'Administration', 1),
(20, 'Librarian',  58000.00, '2017-09-01', 'Reference',      1),
(21, 'Librarian',  52000.00, '2016-02-01', 'Reference',      1),
(22, 'Assistant',  34000.00, '2022-04-10', 'Circulation',    1),
(23, 'Librarian',  56000.00, '2015-08-20', 'Cataloging',     1),
(24, 'Admin',      48000.00, '2019-01-05', 'Administration', 1),
(25, 'Assistant',  36000.00, '2020-11-15', 'Circulation',    1),
(26, 'Librarian',  54000.00, '2018-06-01', 'Reference',      1),
(27, 'Assistant',  33000.00, '2023-03-01', 'Cataloging',     1),
(28, 'Manager',    90000.00, '2014-09-01', 'Administration', 1),
(29, 'Librarian',  57000.00, '2017-12-12', 'Circulation',    1),
(30, 'Assistant',  35500.00, '2021-07-07', 'Reference',      1);

-- ============================================================
-- CATEGORY (15 records)
-- ============================================================
INSERT INTO Category (name, description) VALUES
('Fiction',         'Novels and short stories of imaginative nature'),
('Non-Fiction',     'Factual books on real events and topics'),
('Science',         'Books related to natural and applied sciences'),
('Technology',      'Books on IT, computers, and engineering'),
('History',         'Books covering historical events and civilizations'),
('Biography',       'Life stories of notable individuals'),
('Self-Help',       'Personal development and motivational books'),
('Children',        'Books for young readers up to age 12'),
('Poetry',          'Poetry collections in Urdu and English'),
('Religion',        'Religious studies and spiritual texts'),
('Business',        'Management, finance, and entrepreneurship'),
('Arts',            'Fine arts, design, and architecture'),
('Law',             'Legal studies and constitutional law'),
('Medicine',        'Health sciences and medical reference'),
('Travel',          'Travel guides and geography');

-- ============================================================
-- PUBLISHER (15 records)
-- ============================================================
INSERT INTO Publisher (name, country, website, contact_email) VALUES
('Oxford University Press', 'UK',  'www.oup.com',          'info@oup.com'),
('Penguin Books',           'UK',  'www.penguin.com',      'contact@penguin.com'),
('McGraw-Hill',             'USA', 'www.mheducation.com',  'info@mhe.com'),
('HarperCollins',           'USA', 'www.harpercollins.com','info@harpercollins.com'),
('Bloomsbury',              'UK',  'www.bloomsbury.com',   'info@bloomsbury.com'),
('Sang-e-Meel Publications','PK',  'www.sangemeel.com',    'info@sangemeel.com'),
('Scholastic',              'USA', 'www.scholastic.com',     'info@scholastic.com'),
('Wiley',                   'USA', 'www.wiley.com',        'info@wiley.com'),
('Cambridge University Press','UK','www.cambridge.org',      'info@cambridge.org'),
('Pearson',                 'USA', 'www.pearson.com',        'info@pearson.com'),
('Ilmi Kitab Khana',        'PK',  'www.ilmikitab.com',    'info@ilmikitab.com'),
('Ferozsons',               'PK',  'www.ferozsons.com',    'info@ferozsons.com'),
('Simon & Schuster',        'USA', 'www.simonandschuster.com','info@simonandschuster.com'),
('Random House',            'USA', 'www.randomhouse.com',  'info@randomhouse.com'),
('Springer',                'DE',  'www.springer.com',     'info@springer.com');

-- ============================================================
-- AUTHOR (18 records)
-- ============================================================
INSERT INTO Author (full_name, nationality, birth_year, bio) VALUES
('George Orwell',       'British',      1903, 'Novelist famous for dystopian fiction'),
('J.K. Rowling',        'British',      1965, 'Author of the Harry Potter series'),
('Stephen Hawking',     'British',      1942, 'Theoretical physicist and cosmologist'),
('Yuval Noah Harari',   'Israeli',      1976, 'Historian and author of Sapiens'),
('Khaled Hosseini',     'Afghan-Amer.', 1965, 'Author of The Kite Runner'),
('Malcolm Gladwell',    'Canadian',     1963, 'Journalist and bestselling author'),
('Elif Shafak',         'Turkish',      1971, 'Award-winning novelist'),
('Robert C. Martin',    'American',     1952, 'Software engineer and author'),
('Andrew Tanenbaum',    'American',     1944, 'Computer scientist and author'),
('Wasif Ali Wasif',     'Pakistani',    1929, 'Urdu poet and philosopher'),
('Bapsi Sidhwa',        'Pakistani',    1938, 'Pakistani English novelist'),
('Agatha Christie',     'British',      1890, 'Queen of Mystery fiction'),
('Paulo Coelho',        'Brazilian',    1947, 'Author of The Alchemist'),
('Dale Carnegie',       'American',     1888, 'Self-help author and lecturer'),
('James Clear',         'American',     1986, 'Author of Atomic Habits'),
('Abraham Silberschatz','American',     1952, 'Database textbook author'),
('Allama Iqbal',        'Pakistani',    1877, 'Poet and philosopher'),
('Isaac Asimov',        'American',     1920, 'Science fiction writer');

-- ============================================================
-- BOOK (20 records)
-- available_copies = copies not currently on Active/Overdue loan
-- ============================================================
INSERT INTO Book (isbn, title, category_id, publisher_id, publish_year, edition, language, total_copies, available_copies, shelf_location) VALUES
('978-0451524935', '1984',                           1,  2, 1949, '1st', 'English', 5, 5, 'A-01'),
('978-0439708180', 'Harry Potter Sorcerers Stone',   1,  5, 1997, '1st', 'English', 4, 3, 'A-02'),
('978-0553380163', 'A Brief History of Time',        3,  4, 1988, '2nd', 'English', 3, 3, 'B-01'),
('978-0062316097', 'Sapiens',                        5,  4, 2011, '1st', 'English', 4, 4, 'C-01'),
('978-1594480003', 'The Kite Runner',                1,  2, 2003, '1st', 'English', 5, 4, 'A-03'),
('978-0316346627', 'Outliers',                       7,  4, 2008, '1st', 'English', 3, 2, 'D-01'),
('978-0374275631', 'The Forty Rules of Love',        1,  2, 2010, '1st', 'English', 3, 2, 'A-04'),
('978-0132350884', 'Clean Code',                     4,  3, 2008, '1st', 'English', 4, 4, 'E-01'),
('978-0132126953', 'Computer Networks',              4,  3, 2010, '5th', 'English', 6, 6, 'E-02'),
('978-9694020099', 'Dil Darya Samandar',             9,  6, 1975, '1st', 'Urdu',    2, 1, 'F-01'),
('978-0099428831', 'Ice Candy Man',                  1,  2, 1988, '1st', 'English', 2, 1, 'A-05'),
('978-0007119318', 'And Then There Were None',       1,  4, 1939, '1st', 'English', 3, 3, 'A-06'),
('978-0061122415', 'The Alchemist',                  7,  4, 1988, '1st', 'English', 5, 4, 'D-02'),
('978-0671027032', 'How to Win Friends',             7,  4, 1936, '1st', 'English', 4, 3, 'D-03'),
('978-0735211292', 'Atomic Habits',                  7,  4, 2018, '1st', 'English', 5, 4, 'D-04'),
('978-0199535521', 'Oxford English Grammar',         2,  1, 2009, '3rd', 'English', 8, 7, 'B-02'),
('978-0073523323', 'Database System Concepts',       4,  3, 2010, '6th', 'English', 5, 4, 'E-03'),
('978-1491950357', 'Fluent Python',                  4,  8, 2015, '1st', 'English', 3, 3, 'E-04'),
('978-0439136365', 'Harry Potter Chamber Secrets',   1,  5, 1998, '1st', 'English', 4, 4, 'A-07'),
('978-0439655484', 'Harry Potter Prisoner Azkaban',  1,  5, 1999, '1st', 'English', 4, 3, 'A-08');

-- ============================================================
-- BOOK_AUTHOR (20 records)
-- ============================================================
INSERT INTO Book_Author (book_id, author_id, role) VALUES
(1,  1,  'Primary Author'),
(2,  2,  'Primary Author'),
(3,  3,  'Primary Author'),
(4,  4,  'Primary Author'),
(5,  5,  'Primary Author'),
(6,  6,  'Primary Author'),
(7,  7,  'Primary Author'),
(8,  8,  'Primary Author'),
(9,  9,  'Primary Author'),
(10, 10, 'Primary Author'),
(11, 11, 'Primary Author'),
(12, 12, 'Primary Author'),
(13, 13, 'Primary Author'),
(14, 14, 'Primary Author'),
(15, 15, 'Primary Author'),
(16, 1,  'Contributing Author'),
(17, 16, 'Primary Author'),
(18, 8,  'Contributing Author'),
(19, 2,  'Primary Author'),
(20, 2,  'Primary Author');

-- ============================================================
-- LOAN (20 records)
-- ============================================================
INSERT INTO Loan (member_id, book_id, staff_id, issue_date, due_date, return_date, status, fine_amount) VALUES
(1,  1,  1, '2024-01-05', '2024-01-19', '2024-01-18', 'Returned', 0.00),
(2,  3,  2, '2024-01-10', '2024-01-24', '2024-01-30', 'Returned', 60.00),
(3,  5,  1, '2024-01-15', '2024-01-29', NULL,         'Active',   0.00),
(4,  7,  3, '2023-12-01', '2023-12-15', NULL,         'Overdue',  140.00),
(5,  9,  2, '2024-02-01', '2024-02-15', '2024-02-14', 'Returned', 0.00),
(6,  2,  1, '2024-02-05', '2024-02-19', NULL,         'Active',   0.00),
(7,  4,  3, '2024-01-20', '2024-02-03', '2024-02-10', 'Returned', 70.00),
(8,  6,  2, '2024-02-10', '2024-02-24', NULL,         'Active',   0.00),
(9,  8,  1, '2024-02-12', '2024-02-26', '2024-02-25', 'Returned', 0.00),
(10, 10, 3, '2023-11-15', '2023-11-29', NULL,         'Overdue',  750.00),
(11, 12, 2, '2024-01-25', '2024-02-08', '2024-02-06', 'Returned', 0.00),
(12, 14, 1, '2024-02-15', '2024-03-01', NULL,         'Active',   0.00),
(13, 15, 3, '2023-10-01', '2023-10-15', NULL,         'Overdue',  200.00),
(14, 16, 2, '2024-02-20', '2024-03-06', NULL,         'Active',   0.00),
(15, 17, 1, '2024-02-22', '2024-03-08', NULL,         'Active',   0.00),
(1,  13, 2, '2024-01-28', '2024-02-11', '2024-02-11', 'Returned', 0.00),
(2,  11, 1, '2024-02-01', '2024-02-15', NULL,         'Active',   0.00),
(3,  18, 3, '2024-02-03', '2024-02-17', '2024-02-16', 'Returned', 0.00),
(5,  20, 2, '2024-02-08', '2024-02-22', NULL,         'Active',   0.00),
(6,  19, 1, '2024-02-09', '2024-02-23', '2024-02-23', 'Returned', 0.00);

-- ============================================================
-- FINE (15 records - only real fines, waived = amount 0)
-- ============================================================
INSERT INTO Fine (loan_id, member_id, amount, issued_date, paid_date, payment_status) VALUES
(2,  2,  60.00,  '2024-01-30', '2024-02-05', 'Paid'),
(4,  4,  140.00, '2024-01-05', NULL,         'Unpaid'),
(7,  7,  70.00,  '2024-02-10', '2024-02-15', 'Paid'),
(10, 10, 750.00, '2023-12-15', NULL,         'Unpaid'),
(13, 13, 200.00, '2023-10-20', NULL,         'Unpaid'),
(1,  1,  0.00,   '2024-01-18', '2024-01-18', 'Waived'),
(5,  5,  0.00,   '2024-02-14', '2024-02-14', 'Waived'),
(9,  9,  0.00,   '2024-02-25', '2024-02-25', 'Waived'),
(11, 11, 0.00,   '2024-02-06', '2024-02-06', 'Waived'),
(16, 1,  0.00,   '2024-02-11', '2024-02-11', 'Waived'),
(18, 3,  0.00,   '2024-02-16', '2024-02-16', 'Waived'),
(20, 6,  0.00,   '2024-02-23', '2024-02-23', 'Waived'),
(3,  3,  0.00,   '2024-01-15', NULL,         'Unpaid'),
(6,  6,  0.00,   '2024-02-05', NULL,         'Unpaid'),
(8,  8,  0.00,   '2024-02-10', NULL,         'Unpaid');

-- ============================================================
-- RESERVATION (18 records)
-- ============================================================
INSERT INTO Reservation (member_id, book_id, reservation_date, expiry_date, status) VALUES
(1,  3,  '2024-01-20 10:00:00', '2024-01-27', 'Fulfilled'),
(2,  15, '2024-01-25 11:30:00', '2024-02-01', 'Pending'),
(3,  4,  '2024-02-01 09:00:00', '2024-02-08', 'Pending'),
(4,  1,  '2024-01-10 14:00:00', '2024-01-17', 'Expired'),
(5,  7,  '2024-02-05 15:30:00', '2024-02-12', 'Fulfilled'),
(6,  9,  '2024-02-08 10:45:00', '2024-02-15', 'Pending'),
(7,  13, '2024-01-30 12:00:00', '2024-02-06', 'Cancelled'),
(8,  15, '2024-02-12 16:00:00', '2024-02-19', 'Pending'),
(9,  5,  '2024-02-10 08:30:00', '2024-02-17', 'Pending'),
(10, 2,  '2023-12-01 10:00:00', '2023-12-08', 'Expired'),
(11, 17, '2024-01-28 11:00:00', '2024-02-04', 'Fulfilled'),
(12, 6,  '2024-02-14 13:00:00', '2024-02-21', 'Pending'),
(13, 8,  '2024-02-15 14:30:00', '2024-02-22', 'Cancelled'),
(14, 20, '2024-02-18 09:00:00', '2024-02-25', 'Pending'),
(15, 16, '2024-02-20 10:00:00', '2024-02-27', 'Pending'),
(1,  4,  '2024-02-21 09:30:00', '2024-02-28', 'Pending'),
(5,  13, '2024-02-22 11:00:00', '2024-02-29', 'Pending'),
(8,  2,  '2024-02-23 14:00:00', '2024-03-02', 'Pending');

-- ============================================================
-- LOAN_AUDIT (18 sample history records)
-- ============================================================
INSERT INTO Loan_Audit (loan_id, action_type, action_time, old_status, new_status, performed_by) VALUES
(1,  'LOAN_ISSUED',    '2024-01-05 09:00:00', NULL,       'Active',   'STAFF'),
(1,  'BOOK_RETURNED',  '2024-01-18 16:00:00', 'Active',   'Returned', 'STAFF'),
(2,  'LOAN_ISSUED',    '2024-01-10 10:00:00', NULL,       'Active',   'STAFF'),
(2,  'BOOK_RETURNED',  '2024-01-30 11:00:00', 'Active',   'Returned', 'STAFF'),
(3,  'LOAN_ISSUED',    '2024-01-15 09:30:00', NULL,       'Active',   'STAFF'),
(4,  'LOAN_ISSUED',    '2023-12-01 09:00:00', NULL,       'Active',   'STAFF'),
(4,  'MARKED_OVERDUE', '2023-12-16 08:00:00', 'Active',   'Overdue',  'SYSTEM'),
(5,  'LOAN_ISSUED',    '2024-02-01 10:00:00', NULL,       'Active',   'STAFF'),
(5,  'BOOK_RETURNED',  '2024-02-14 15:00:00', 'Active',   'Returned', 'STAFF'),
(6,  'LOAN_ISSUED',    '2024-02-05 09:00:00', NULL,       'Active',   'STAFF'),
(7,  'LOAN_ISSUED',    '2024-01-20 11:00:00', NULL,       'Active',   'STAFF'),
(7,  'BOOK_RETURNED',  '2024-02-10 14:00:00', 'Active',   'Returned', 'STAFF'),
(10, 'LOAN_ISSUED',    '2023-11-15 09:00:00', NULL,       'Active',   'STAFF'),
(10, 'MARKED_OVERDUE', '2023-11-30 08:00:00', 'Active',   'Overdue',  'SYSTEM'),
(13, 'LOAN_ISSUED',    '2023-10-01 09:00:00', NULL,       'Active',   'STAFF'),
(13, 'MARKED_OVERDUE', '2023-10-16 08:00:00', 'Active',   'Overdue',  'SYSTEM'),
(16, 'LOAN_ISSUED',    '2024-01-28 10:00:00', NULL,       'Active',   'STAFF'),
(16, 'BOOK_RETURNED',  '2024-02-11 12:00:00', 'Active',   'Returned', 'STAFF');
