# 2. Class Diagram - Object Oriented Design

## Deskripsi
Class Diagram menunjukkan struktur sistem **Library Management System** dengan model Object-Oriented Programming. Diagram ini mencakup:

- **Model Classes** – Representasi data dari database
- **Service Classes** – Business logic layer
- **Controller Classes** – Request handling layer
- **Utility Classes** – Helper functions

Sistem ini digunakan untuk mengelola data anggota perpustakaan, buku, serta transaksi peminjaman dan pengembalian buku.

---

## Diagram Class - Mermaid

```mermaid
classDiagram
    direction TB

    %% ========== BASE CLASS ==========
    class BaseEntity {
        #int id
        #DateTime created_at
        #DateTime updated_at
        +getId() int
        +getCreatedAt() DateTime
        +getUpdatedAt() DateTime
    }

    %% ========== MODEL CLASSES ==========
    class Member {
        -int member_id
        -String name
        -String address
        -String phone
        -Date join_date
        +borrowBook()
        +viewLoans()
    }

    class Book {
        -int book_id
        -String title
        -String author
        -String publisher
        -int year
        -int stock
        +updateStock()
        +isAvailable() boolean
    }

    class Loan {
        -int loan_id
        -Member member
        -Date loan_date
        -Date return_date
        +createLoan()
        +calculateDueDate()
        +completeLoan()
    }

    class LoanDetail {
        -int detail_id
        -Loan loan
        -Book book
        -int quantity
        +addBook()
        +removeBook()
    }

    %% ========== SERVICE CLASSES ==========
    class MemberService {
        +createMember(data) Member
        +updateMember(id, data) Member
        +deleteMember(id) boolean
        +getMemberById(id) Member
        +getAllMembers() List~Member~
    }

    class BookService {
        +createBook(data) Book
        +updateBook(id, data) Book
        +deleteBook(id) boolean
        +getBookById(id) Book
        +getAllBooks() List~Book~
        +updateStock(book_id, qty) void
    }

    class LoanService {
        +createLoan(member_id) Loan
        +addBookToLoan(loan_id, book_id) LoanDetail
        +returnBook(loan_id) void
        +getLoansByMember(member_id) List~Loan~
    }

    %% ========== CONTROLLER CLASSES ==========
    class MemberController {
        +getAllMembers() Response
        +getMemberById(id) Response
        +createMember(request) Response
        +updateMember(id, request) Response
        +deleteMember(id) Response
    }

    class BookController {
        +getAllBooks() Response
        +getBookById(id) Response
        +createBook(request) Response
        +updateBook(id, request) Response
        +deleteBook(id) Response
    }

    class LoanController {
        +createLoan(member_id) Response
        +addBook(loan_id, book_id) Response
        +returnBook(loan_id) Response
        +getMemberLoans(member_id) Response
    }

    %% ========== UTILITY CLASSES ==========
    class ValidationUtil {
        +validateEmail(email) boolean
        +validatePhone(phone) boolean
        +sanitizeInput(input) String
    }

    class ResponseUtil {
        +success(data) Response
        +error(message, code) Response
    }

    class DateUtil {
        +formatDate(date) String
        +parseDate(dateStr) Date
        +daysBetween(date1, date2) int
    }

    %% ========== RELATIONSHIPS ==========
    BaseEntity <|-- Member
    BaseEntity <|-- Book
    BaseEntity <|-- Loan

    Member "1" --> "*" Loan : makes
    Loan "1" --> "*" LoanDetail : contains
    Book "1" --> "*" LoanDetail : borrowed

    MemberService --> Member : manages
    BookService --> Book : manages
    LoanService --> Loan : manages

    MemberController --> MemberService : uses
    BookController --> BookService : uses
    LoanController --> LoanService : uses

    MemberController --> ResponseUtil : uses
    BookController --> ResponseUtil : uses
    LoanController --> ResponseUtil : uses

    MemberService --> ValidationUtil : uses
```

---

## Penjelasan Class Diagram

### 1. Base Class
- **BaseEntity** merupakan abstract class yang menyediakan atribut umum seperti `id`, `created_at`, dan `updated_at`.

### 2. Model Classes (Domain Objects)
Merepresentasikan entity dari database:

- **Member** – data anggota perpustakaan
- **Book** – informasi buku
- **Loan** – transaksi peminjaman
- **LoanDetail** – detail buku dalam transaksi peminjaman

### 3. Service Classes (Business Logic)
Menangani logika bisnis dalam sistem:

- **MemberService** – mengelola data anggota
- **BookService** – mengelola buku dan stok
- **LoanService** – mengelola transaksi peminjaman

### 4. Controller Classes (API Layer)
Menangani request dari user atau client:

- **MemberController**
- **BookController**
- **LoanController**

Controller akan memanggil service untuk memproses data.

### 5. Utility Classes
Digunakan sebagai helper dalam sistem:

- **ValidationUtil** – validasi input
- **ResponseUtil** – format response API
- **DateUtil** – operasi tanggal

---

## Design Patterns Digunakan

| Pattern | Implementasi | Keuntungan |
|--------|--------------|------------|
| **Service Layer** | MemberService, BookService, LoanService | Memisahkan business logic |
| **MVC** | Model, Controller, Service | Struktur sistem lebih rapi |
| **Utility Pattern** | ValidationUtil, ResponseUtil | Reusable helper functions |

---

## Visibility & Access Modifiers

```
+ (public)    : Dapat diakses dari mana saja
# (protected) : Dapat diakses oleh class dan subclass
- (private)   : Hanya dapat diakses dalam class itu sendiri
```