# 1. Entity Relationship Diagram (ERD) Database

## Deskripsi
Database **Library Management System** dirancang untuk mengelola:

- **Member Management** – Data anggota perpustakaan
- **Book Management** – Informasi buku yang tersedia
- **Loan Management** – Transaksi peminjaman buku
- **Loan Details** – Detail buku yang dipinjam dalam setiap transaksi

Sistem ini memungkinkan perpustakaan untuk mencatat anggota, mengelola stok buku, serta memproses transaksi peminjaman dan pengembalian buku secara terstruktur.

---

## Diagram ERD - Mermaid

```mermaid
erDiagram
    MEMBERS ||--o{ LOANS : makes
    LOANS ||--o{ LOAN_DETAILS : contains
    BOOKS ||--o{ LOAN_DETAILS : borrowed

    MEMBERS {
        int member_id PK
        string name
        string address
        string phone
        date join_date
    }

    BOOKS {
        int book_id PK
        string title
        string author
        string publisher
        int year
        int stock
    }

    LOANS {
        int loan_id PK
        int member_id FK
        date loan_date
        date return_date
    }

    LOAN_DETAILS {
        int detail_id PK
        int loan_id FK
        int book_id FK
        int quantity
    }
```

---

## Penjelasan Relasi Database

### 1. Members → Loans
- Satu anggota dapat melakukan banyak transaksi peminjaman.
- Setiap transaksi peminjaman hanya dimiliki oleh satu anggota.

### 2. Loans → Loan Details
- Satu transaksi peminjaman dapat berisi beberapa buku.
- Setiap detail peminjaman menyimpan informasi buku yang dipinjam.

### 3. Books → Loan Details
- Satu buku dapat dipinjam dalam banyak transaksi peminjaman.

---

## Tabel Utama & Fungsi

| Tabel | Fungsi | Primary Key |
|------|--------|-------------|
| `members` | Menyimpan data anggota perpustakaan | member_id |
| `books` | Menyimpan data buku yang tersedia | book_id |
| `loans` | Menyimpan transaksi peminjaman buku | loan_id |
| `loan_details` | Menyimpan detail buku dalam transaksi | detail_id |

---

## Kardinalitas Relasi

```
1:N = One to Many (1 ke banyak)

Members (1) ──→ (N) Loans
Loans (1) ──→ (N) Loan_Details
Books (1) ──→ (N) Loan_Details
```

---

## Constraints & Rules

### Business Rules
1. Setiap anggota dapat melakukan banyak transaksi peminjaman.
2. Setiap transaksi peminjaman harus terkait dengan satu anggota.
3. Setiap detail peminjaman harus memiliki buku yang valid.
4. Jumlah buku yang dipinjam tidak boleh melebihi stok yang tersedia.
5. Tanggal pengembalian harus lebih besar atau sama dengan tanggal peminjaman.

### Data Integrity
- Foreign Key digunakan untuk menjaga relasi antar tabel.
- Primary Key memastikan setiap data bersifat unik.
- Constraint menjaga konsistensi antara tabel `members`, `books`, `loans`, dan `loan_details`.