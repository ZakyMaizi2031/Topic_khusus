# 3. SDLC Process - Software Development Lifecycle

## Deskripsi
Dokumen ini menjelaskan tahapan **Software Development Lifecycle (SDLC)** yang digunakan untuk mengembangkan **Sistem Manajemen Perpustakaan** berbasis database `library_db`.

Sistem ini digunakan untuk mengelola:
- Data anggota perpustakaan
- Data buku
- Transaksi peminjaman buku
- Detail buku yang dipinjam

Metodologi pengembangan yang digunakan adalah **Agile Scrum** dengan siklus sprint selama **2 minggu**.

---

# SDLC Overview Diagram

```mermaid
graph TD
    A[Project Initiation] -->|Plan| B[Requirements Analysis]
    B -->|Design| C[System Design]
    C -->|Develop| D[Development Sprint]
    D -->|Test| E[QA Testing]
    E -->|Review| F{Quality Check?}
    F -->|Pass| G[Deployment]
    F -->|Fail| H[Bug Fix & Retest]
    H -->|Iterate| E
    G -->|Monitor| I[Maintenance & Support]
    I -->|New Features| B
    I -->|Patches| H

    style A fill:#e1f5ff
    style B fill:#fff3e0
    style C fill:#f3e5f5
    style D fill:#e8f5e9
    style E fill:#fce4ec
    style F fill:#ffe0b2
    style G fill:#c8e6c9
    style I fill:#bbdefb
```

---

# Detailed SDLC Process with Tasks

```mermaid
graph LR
    subgraph Phase1["📋 Project Initiation"]
        A1["Kick-off Meeting"]
        A2["Stakeholder Analysis"]
        A3["Project Planning"]
        A4["Risk Identification"]
        A1 --> A2
        A2 --> A3
        A3 --> A4
    end

    subgraph Phase2["📝 Requirements Analysis"]
        B1["Identify Library Needs"]
        B2["Define User Roles"]
        B3["Create Use Cases"]
        B4["Requirements Validation"]
        B1 --> B2
        B2 --> B3
        B3 --> B4
    end

    subgraph Phase3["🎨 System Design"]
        C1["System Architecture"]
        C2["Database Schema Design"]
        C3["Interface Design"]
        C4["Data Flow Design"]
        C1 --> C2
        C2 --> C3
        C3 --> C4
    end

    subgraph Phase4["💻 Development Sprint"]
        D1["Frontend Development"]
        D2["Backend Development"]
        D3["Database Implementation"]
        D4["Code Review"]
        D1 --> D4
        D2 --> D4
        D3 --> D4
    end

    subgraph Phase5["✅ QA Testing"]
        E1["Unit Testing"]
        E2["Integration Testing"]
        E3["System Testing"]
        E4["User Acceptance Testing"]
        E1 --> E2
        E2 --> E3
        E3 --> E4
    end

    subgraph Phase6["🚀 Deployment"]
        F1["System Setup"]
        F2["Database Migration"]
        F3["Deploy Application"]
        F4["System Verification"]
        F1 --> F2
        F2 --> F3
        F3 --> F4
    end

    subgraph Phase7["🔧 Maintenance"]
        G1["System Monitoring"]
        G2["User Support"]
        G3["Bug Fixing"]
        G4["Feature Improvement"]
        G1 --> G2
        G2 --> G3
        G3 --> G4
    end

    Phase1 --> Phase2
    Phase2 --> Phase3
    Phase3 --> Phase4
    Phase4 --> Phase5
    Phase5 --> Phase6
    Phase6 --> Phase7
```

---

# Agile Scrum Cycle (2 Minggu)

```mermaid
graph TB
    subgraph Sprint["2 Week Sprint"]
        S1["Sprint Planning"]
        S2["Daily Standup"]
        S3["Development"]
        S4["Testing"]
        S5["Sprint Review"]
        S6["Sprint Retrospective"]
        
        S1 --> S2
        S2 --> S3
        S3 --> S4
        S4 --> S5
        S5 --> S6
    end
```

---

# Development Sprint Timeline

```mermaid
gantt
    title 2 Week Development Sprint
    dateFormat YYYY-MM-DD
    
    section Database
    Create Database Schema :2024-03-01, 2d
    Create Tables :2024-03-03, 2d
    Insert Sample Data :2024-03-05, 1d
    
    section Backend
    Member Module :2024-03-01, 4d
    Book Module :2024-03-05, 3d
    Loan Module :2024-03-08, 3d
    
    section Frontend
    Member Interface :2024-03-03, 3d
    Book Management UI :2024-03-06, 3d
    Loan Interface :2024-03-09, 3d
    
    section QA
    Write Test Cases :2024-03-01, 2d
    Unit Testing :2024-03-06, 3d
    System Testing :2024-03-09, 3d
```

---

# Technology Stack

```mermaid
graph LR
    subgraph Frontend
        A["HTML"]
        B["CSS"]
        C["JavaScript"]
        D["Bootstrap"]
    end

    subgraph Backend
        E["PHP"]
        F["Laravel"]
    end

    subgraph Database
        G["MySQL"]
    end

    subgraph Tools
        H["Git"]
        I["GitHub"]
        J["VS Code"]
    end

    Frontend --> Backend
    Backend --> Database
    Backend --> Tools
```

---

# Database Modules

Berdasarkan file **library_database.sql**, sistem memiliki beberapa modul utama.

## Members (Anggota)
Tabel ini menyimpan data anggota perpustakaan.

Field:
- member_id
- name
- address
- phone
- join_date

Fungsi:
- Menambahkan anggota
- Mengubah data anggota
- Menghapus anggota

---

## Books (Buku)

Tabel ini menyimpan data buku yang tersedia di perpustakaan.

Field:
- book_id
- title
- author
- publisher
- year
- stock

Fungsi:
- Menambahkan buku
- Mengedit data buku
- Mengelola stok buku

---

## Loans (Peminjaman)

Tabel ini menyimpan transaksi peminjaman buku.

Field:
- loan_id
- member_id
- loan_date
- return_date

Relasi:
- Terhubung dengan tabel **members**

---

## Loan Details (Detail Peminjaman)

Tabel ini menyimpan detail buku yang dipinjam dalam satu transaksi.

Field:
- detail_id
- loan_id
- book_id
- quantity

Relasi:
- Terhubung dengan **loans**
- Terhubung dengan **books**

---

# Phase Descriptions

## Phase 1: Project Initiation
Tujuan:
- Menentukan tujuan sistem perpustakaan
- Mengidentifikasi kebutuhan pengguna
- Menentukan ruang lingkup proyek

Deliverables:
- Project plan
- Project scope

---

## Phase 2: Requirements Analysis
Aktivitas:
- Analisis kebutuhan sistem
- Menentukan fitur sistem
- Dokumentasi kebutuhan sistem

Deliverables:
- Software Requirements Specification (SRS)

---

## Phase 3: System Design
Aktivitas:
- Mendesain database schema
- Mendesain relasi antar tabel
- Mendesain antarmuka pengguna

Deliverables:
- ER Diagram
- System Architecture

---

## Phase 4: Development
Aktivitas:
- Implementasi database
- Implementasi modul anggota
- Implementasi modul buku
- Implementasi modul peminjaman

Deliverables:
- Source code
- Database structure

---

## Phase 5: Testing
Jenis testing:
- Unit testing
- Integration testing
- System testing

Deliverables:
- Test cases
- Bug report

---

## Phase 6: Deployment
Aktivitas:
- Setup server
- Import database
- Deploy aplikasi

Deliverables:
- Deployment guide
- Release version

---

## Phase 7: Maintenance
Aktivitas:
- Perbaikan bug
- Update fitur
- Backup database
- Monitoring sistem

---

# SDLC Checklist

- [ ] Requirements documented  
- [ ] Database schema designed  
- [ ] Tables implemented  
- [ ] Application modules developed  
- [ ] Testing completed  
- [ ] Deployment completed  
- [ ] Documentation completed  
- [ ] Maintenance plan ready