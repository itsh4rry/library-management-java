# Library Management System (Java Web)

Web-based Library Management Information System built with **Java**, **Jakarta Servlet**, **JSP**, and **MySQL**, structured with a clean **MVC + DAO** architecture.

## Key Features

- **Library Dashboard (`DashboardServlet`)** — Summary overview of book inventory, registered members, and active borrowing transactions.
- **Book Catalog Management (`BukuServlet`)** — Full CRUD for books including code, title, author, publisher, publication year, category, stock quantity, and cover imagery.
- **Member Management (`AnggotaServlet`)** — Full CRUD for library members with status tracking (`Aktif` / `Nonaktif`).
- **Borrowing & Returns (`PeminjamanServlet`)** — Record book loans, track due/return dates, and manage borrowing transactions.
- **Layered Architecture & Output Escaping** — Separates `controller`, `dao`, `model`, and `util` packages, with centralized JDBC handling (`DBConnection`) and HTML escaping (`HtmlUtil`) to mitigate XSS.

## Tech Stack

| Layer | Technology |
| --- | --- |
| Backend | Java, Jakarta Servlet, JSP |
| Database | MySQL 8+ (`mysql-connector-j`) |
| Architecture | MVC + DAO Pattern |
| Build / IDE | Apache Ant / NetBeans, Apache Tomcat 10+ |

## Getting Started

### Prerequisites

- JDK 17+
- MySQL 8+ / MariaDB
- Apache Tomcat 10+ (Jakarta Servlet compatible)
- NetBeans IDE or Apache Ant

### Local Setup

1. **Import the database schema and seed data**

   ```bash
   mysql -u root -p < setup/db_perpustakaan.sql
   ```

2. **Verify database credentials** in [`src/java/util/DBConnection.java`](src/java/util/DBConnection.java) (defaults to `localhost:3306/db_perpustakaan`, user `root`, empty password).
3. **Open in NetBeans** (or build with Ant) and deploy to **Apache Tomcat 10+**.
4. Open the application in your browser (e.g., `http://localhost:8080/perpustakaan/`).

## Project Structure

```text
├── setup/
│   └── db_perpustakaan.sql  # MySQL schema and sample records
├── src/java/
│   ├── controller/          # Jakarta Servlets (Dashboard, Buku, Anggota, Peminjaman)
│   ├── dao/                 # Data Access Objects for MySQL operations
│   ├── model/               # Domain models (Buku, Anggota, Peminjaman)
│   └── util/                # DBConnection & HtmlUtil helpers
└── web/                     # JSP pages, styles, scripts, and media assets
```
