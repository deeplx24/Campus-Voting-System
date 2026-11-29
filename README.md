<div align="center">

# 🗳️ Digital Voting System

**A secure, role-based online voting platform built with Java Servlets, JSP, Apache Tomcat 10, and MySQL.**

[![Java](https://img.shields.io/badge/Java-17%2B-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://openjdk.org/)
[![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-6.0-FDB913?style=for-the-badge)](https://jakarta.ee/)
[![Apache Tomcat](https://img.shields.io/badge/Apache%20Tomcat-10.1-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)](https://tomcat.apache.org/)
[![MySQL](https://img.shields.io/badge/MySQL-8%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com/)

</div>

---

## ✨ Features

- 🔐 **Role-Based Access Control** — Separate authentication and dashboards for **Admins** and **Students**.
- 🏛️ **Multi-Election Management** — Create and manage multiple elections with `OPEN` / `CLOSED` statuses and position-based candidates.
- ✅ **Strict One-Vote Enforcement** — Guaranteed at the database level with a unique constraint on `(user_id, election_id)`.
- 📊 **Live & Public Results** — Dedicated `PublicResultsServlet` for viewing election standings.
- 📜 **Audit Logging** — Every critical action is recorded with a user ID and timestamp in `audit_logs`.
- 🐳 **Cloud & Container Ready** — Includes a production `Dockerfile` and environment-variable database configuration.

---

## 🛠️ Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Backend** | Java (JDK 17+), Jakarta Servlets & JSP (`jakarta.servlet`) |
| **Web Server** | Apache Tomcat 10.1 |
| **Database** | MySQL 8+ (`mysql-connector-j`) |
| **Frontend** | JSP, HTML5, CSS3 |
| **Containerization** | Docker (`tomcat:10.1-jdk17`) |

---

## 🗄️ Database Schema

Defined in [`schema.sql`](./schema.sql):

| Table | Purpose |
| :--- | :--- |
| `users` | Stores `ADMIN` and `STUDENT` accounts |
| `elections` | Election titles, descriptions, and `OPEN` / `CLOSED` status |
| `candidates` | Candidates linked to an election and position, tracking `vote_count` |
| `votes` | Vote records with `UNIQUE(user_id, election_id)` constraint |
| `audit_logs` | Timestamped log of user actions |

---

## 📁 Project Structure

```text
DigitalVotingSystem/
├── Dockerfile                  # Container build for Tomcat 10 + JDK 17
├── antigravity_run.sh          # Automated local Tomcat 10 setup, build, and run script
├── build.sh                    # Compiles Java sources and packages DigitalVotingSystem.war
├── schema.sql                  # MySQL schema and seed data
└── src/main/
    ├── java/com/voting/
    │   ├── controller/         # LoginServlet, LogoutServlet, AdminServlet, VoteServlet, PublicResultsServlet
    │   ├── dao/                # UserDAO, ElectionDAO, CandidateDAO, VoteDAO, AuditLogDAO
    │   ├── model/              # User, Election, Candidate, AuditLog
    │   └── util/DBConnection.java
    └── webapp/
        ├── WEB-INF/web.xml
        ├── css/style.css
        ├── index.jsp
        ├── election_login.jsp
        ├── admin_dashboard.jsp
        └── student_dashboard.jsp
```

---

## 🚀 Local Setup

### Prerequisites
- **Java JDK 17+** (`javac` and `jar` in `PATH`)
- **MySQL Server** running on port `3306`

### 1. Import the Database
```bash
mysql -u root -p < schema.sql
```

This creates `voting_db` and seeds default test accounts:

| Role | Username | Password |
| :--- | :--- | :--- |
| **Admin** | `admin` | `admin123` |
| **Student** | `student1` | `pass123` |
| **Student** | `student2` | `pass123` |

### 2. Configure Database Connection *(Optional)*
[`DBConnection.java`](./src/main/java/com/voting/util/DBConnection.java) reads environment variables and falls back to local defaults:

| Variable | Default |
| :--- | :--- |
| `DB_URL` | `jdbc:mysql://localhost:3306/voting_db` |
| `DB_USER` | `root` |
| `DB_PASSWORD` | `esde1234` |

### 3. Build & Run
```bash
chmod +x antigravity_run.sh
./antigravity_run.sh
```
Open **`http://localhost:8080/DigitalVotingSystem`** in your browser.

---

## ☁️ Deploying to Render (Docker)

1. Provision a hosted MySQL database (e.g., **Aiven** or **TiDB Cloud**) and import [`schema.sql`](./schema.sql).
2. Create a new **Web Service** on [Render](https://render.com/) connected to this repository with **Language: Docker**.
3. Add the following environment variables in Render:
   - `DB_URL` → `jdbc:mysql://<HOST>:<PORT>/<DB_NAME>?sslMode=REQUIRED`
   - `DB_USER` → Your database username
   - `DB_PASSWORD` → Your database password
4. Deploy — Render will build the [`Dockerfile`](./Dockerfile) and serve the app on port `8080`.

