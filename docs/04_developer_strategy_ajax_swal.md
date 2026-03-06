# 4. Developer Strategy - AJAX & SweetAlert Implementation

## Deskripsi
Strategi pengembangan sistem **Manajemen Perpustakaan** untuk meningkatkan **user experience** menggunakan **AJAX** dan **SweetAlert2**.

Teknologi ini digunakan agar:
- Proses CRUD data **anggota, buku, dan peminjaman** berjalan **tanpa reload halaman**
- Memberikan **feedback visual yang jelas kepada pengguna**
- Mengurangi beban server dengan request asynchronous

---

# Overview: AJAX + SweetAlert Architecture

```mermaid
graph TB
    subgraph Client["Client Side (Browser)"]
        UI["User Interface<br/>HTML / Bootstrap"]
        JS["JavaScript Logic"]
        AJAX["AJAX Requests<br/>Fetch API"]
        SWAL["SweetAlert2 Alerts"]
        CACHE["Local Storage Cache"]
    end

    subgraph Network["Network"]
        HTTP["HTTP Request"]
    end

    subgraph Server["Server Side"]
        ROUTE["Routes"]
        CTRL["Controller"]
        SERVICE["Service Logic"]
        DB["MySQL Database"]
    end

    UI --> JS
    JS --> AJAX
    AJAX --> HTTP
    HTTP --> ROUTE
    ROUTE --> CTRL
    CTRL --> SERVICE
    SERVICE --> DB
    DB --> SERVICE
    SERVICE --> CTRL
    CTRL --> HTTP
    HTTP --> AJAX
    AJAX --> SWAL
    SWAL --> UI
```

---

# AJAX Flow Diagram

```mermaid
sequenceDiagram
    participant User
    participant Browser
    participant AJAX
    participant Server
    participant Database

    User->>Browser: Klik tombol / submit form
    Browser->>AJAX: Trigger request
    AJAX->>Server: HTTP Request (JSON)
    activate Server
    Server->>Database: Query data
    Database-->>Server: Return result
    Server-->>AJAX: JSON Response
    deactivate Server
    AJAX->>Browser: Update UI
    Browser-->>User: Tampilkan hasil

    Note over AJAX,Browser: Halaman tidak reload
```

---

# SweetAlert Interaction Flow

```mermaid
graph TD
    A["User Action"] --> B{Konfirmasi?}
    B -->|Yes| C["Kirim AJAX Request"]
    B -->|Cancel| D["Show Cancel Alert"]

    C --> E{Response Success?}
    E -->|Success| F["SweetAlert Success"]
    E -->|Error| G["SweetAlert Error"]

    F --> H["Update UI"]
    G --> H
```

---

# Implementation Best Practices

```mermaid
graph LR
    subgraph BestPractice["Best Practices"]
        B1["Gunakan Fetch API"]
        B2["Validasi input sebelum request"]
        B3["Handle error response"]
        B4["Gunakan loading state"]
        B5["Gunakan SweetAlert untuk feedback"]
    end

    subgraph Pitfalls["Common Mistakes"]
        P1["Tidak ada error handling"]
        P2["Hardcoded API URL"]
        P3["Tidak validasi input"]
        P4["Tidak ada loading indicator"]
    end
```

---

# Code Examples

## Example 1: AJAX GET - Load Books

```html
<button id="btnLoadBooks" class="btn btn-primary">
    Load Books
</button>

<div id="bookList"></div>

<script>
async function loadBooks(){

    Swal.fire({
        title: 'Loading Books...',
        allowOutsideClick:false,
        didOpen:()=>{
            Swal.showLoading();
        }
    });

    try{

        const response = await fetch('/api/books');
        const data = await response.json();

        Swal.close();

        let html = "<ul class='list-group'>";

        data.forEach(book=>{
            html += `<li class="list-group-item">
                ${book.title} - ${book.author}
            </li>`;
        });

        html += "</ul>";

        document.getElementById("bookList").innerHTML = html;

        Swal.fire({
            icon:'success',
            title:'Books Loaded'
        });

    }catch(error){

        Swal.fire({
            icon:'error',
            title:'Failed',
            text:error.message
        });

    }
}
</script>
```

---

# Example 2: AJAX POST - Add Member

```html
<button onclick="addMember()">Add Member</button>

<script>

async function addMember(){
    const result = await Swal.fire({
        title:'Tambah Anggota',
        input:'text',
        inputLabel:'Nama Anggota',
        showCancelButton:true
    });
    if(!result.isConfirmed) return;
    try{
        const response = await fetch('/api/members',{
            method:'POST',
            headers:{
                'Content-Type':'application/json'
            },
            body:JSON.stringify({
                name:result.value
            })
        });
        const data = await response.json();
        Swal.fire(
            'Success',
            'Member berhasil ditambahkan',
            'success'
        );
    }catch(error){
        Swal.fire(
            'Error',
            error.message,
            'error'
        );
    }
}
</script>
```

---

# Example 3: AJAX PUT - Update Book Stock

```html
<button onclick="updateStock(1,10)">
    Update Stock
</button>

<script>

async function updateStock(bookId,stock){
    const confirm = await Swal.fire({
        title:'Update Stock?',
        icon:'question',
        showCancelButton:true
    });

    if(!confirm.isConfirmed) return;
    try{
        await fetch(`/api/books/${bookId}`,{
            method:'PUT',
            headers:{
                'Content-Type':'application/json'
            },
            body:JSON.stringify({
                stock:stock
            })
        });

        Swal.fire(
            'Updated',
            'Stock berhasil diperbarui',
            'success'
        );

    }catch(error){
        Swal.fire(
            'Error',
            error.message,
            'error'
        );
    }
}
</script>
```

---

# Example 4: AJAX DELETE - Delete Member

```html
<button onclick="deleteMember(3)">
    Delete
</button>

<script>

async function deleteMember(id){
    const confirm = await Swal.fire({
        title:'Delete Member?',
        text:'Data tidak bisa dikembalikan',
        icon:'warning',
        showCancelButton:true
    });

    if(!confirm.isConfirmed) return;
    try{
        await fetch(`/api/members/${id}`,{
            method:'DELETE'
        });

        Swal.fire(
            'Deleted',
            'Member berhasil dihapus',
            'success'
        );
    }catch(error){
        Swal.fire(
            'Error',
            error.message,
            'error'
        );
    }
}
</script>
```

---

# Reusable AJAX Pattern

```javascript
async function apiCall(method,url,data=null){

    try{

        Swal.fire({
            title:'Processing...',
            allowOutsideClick:false,
            didOpen:()=>Swal.showLoading()
        });

        const response = await fetch(url,{
            method:method,
            headers:{
                'Content-Type':'application/json'
            },
            body:data ? JSON.stringify(data):null
        });

        const result = await response.json();
        Swal.fire(
            'Success',
            result.message,
            'success'
        );

        return result;

    }catch(error){
        Swal.fire(
            'Error',
            error.message,
            'error'
        );
    }

}
```

---

# Security Considerations

```mermaid
graph LR
    A["Security Best Practices"] --> B["CSRF Token"]
    A --> C["Input Validation"]
    A --> D["XSS Prevention"]
    A --> E["HTTPS Only"]
    A --> F["Rate Limiting"]
```

---

# Performance Optimization

| Teknik | Deskripsi | Benefit |
|------|------|------|
| Pagination | Load data per halaman | Mengurangi beban server |
| Debounce | Delay request saat mengetik | Kurangi request berlebih |
| Cache | Simpan response sementara | Load lebih cepat |
| Lazy Loading | Load data saat dibutuhkan | UX lebih baik |

---

# Common Problems & Solutions

| Problem | Cause | Solution |
|-------|------|------|
| CORS Error | Server tidak mengizinkan request | Atur header CORS |
| Timeout | Server lambat | Set timeout |
| Duplicate Request | User klik berkali-kali | Disable button |
| Invalid Data | Input tidak valid | Validasi sebelum request |

---

# Testing Strategy

```mermaid
graph TD
    A["AJAX Testing"]
    A --> B["Unit Testing"]
    A --> C["Integration Testing"]
    B --> D["Mock API"]
    C --> E["Real API Testing"]
```

---

# Checklist AJAX + SweetAlert

- [ ] AJAX request menggunakan Fetch API
- [ ] Error handling tersedia
- [ ] SweetAlert untuk success & error
- [ ] Loading state saat request
- [ ] Input validation
- [ ] Security headers digunakan
- [ ] Performance optimization diterapkan
- [ ] API response dalam format JSON