-- ==========================================
-- DATABASE SISTEM PERPUSTAKAAN
-- ==========================================

CREATE DATABASE library_db;
USE library_db;

-- ==========================================
-- TABEL MEMBERS (ANGGOTA)
-- ==========================================

CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(20),
    join_date DATE
);

-- ==========================================
-- TABEL BOOKS (BUKU)
-- ==========================================

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100),
    publisher VARCHAR(100),
    year INT,
    stock INT DEFAULT 0
);

-- ==========================================
-- TABEL LOANS (PEMINJAMAN)
-- ==========================================

CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    loan_date DATE,
    return_date DATE,

    FOREIGN KEY (member_id)
    REFERENCES members(member_id)
    ON DELETE CASCADE
);

-- ==========================================
-- TABEL LOAN DETAILS (DETAIL PINJAMAN)
-- ==========================================

CREATE TABLE loan_details (
    detail_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT,
    book_id INT,
    quantity INT,

    FOREIGN KEY (loan_id)
    REFERENCES loans(loan_id)
    ON DELETE CASCADE,

    FOREIGN KEY (book_id)
    REFERENCES books(book_id)
    ON DELETE CASCADE
);

-- ==========================================
-- INSERT DATA CONTOH
-- ==========================================

INSERT INTO members (name, address, phone, join_date) VALUES
('Andi Saputra', 'Padang', '081234567890', '2024-01-10'),
('Siti Rahma', 'Bukittinggi', '082345678901', '2024-02-15'),
('Budi Santoso', 'Solok', '083456789012', '2024-03-20');

INSERT INTO books (title, author, publisher, year, stock) VALUES
('Pemrograman Python', 'Andi Setiawan', 'Informatika', 2022, 10),
('Belajar Database MySQL', 'Rudi Hartono', 'Elex Media', 2021, 7),
('Algoritma dan Struktur Data', 'Slamet Riyadi', 'Gramedia', 2020, 5);

INSERT INTO loans (member_id, loan_date, return_date) VALUES
(1, '2024-04-01', '2024-04-07'),
(2, '2024-04-03', '2024-04-10');

INSERT INTO loan_details (loan_id, book_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1);