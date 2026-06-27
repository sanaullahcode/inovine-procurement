<div align="center">

<img src="https://img.shields.io/badge/React-19.2.3-61DAFB?style=for-the-badge&logo=react&logoColor=black" />
<img src="https://img.shields.io/badge/Node.js-v20.17.0-339933?style=for-the-badge&logo=nodedotjs&logoColor=white" />
<img src="https://img.shields.io/badge/Express.js-4.x-000000?style=for-the-badge&logo=express&logoColor=white" />
<img src="https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white" />
<img src="https://img.shields.io/badge/Methodology-RUP-FF6B35?style=for-the-badge" />

<br/><br/>

#  Inovine's Procurement System

### A Full-Stack Enterprise Web Application

**Developed for Inovine (Pvt.) Ltd — BS Final Year Project**
**Federal Urdu University of Arts Sciences & Technology, Islamabad**
**Department of Software Engineering**

<br/>

![GitHub last commit](https://img.shields.io/github/last-commit/sanaullahcode/inovine-procurement?style=flat-square&color=blue)
![GitHub repo size](https://img.shields.io/github/repo-size/sanaullahcode/inovine-procurement?style=flat-square&color=green)
![License](https://img.shields.io/badge/license-MIT-yellow?style=flat-square)

</div>

---

##  The Problem We Solved

> *"Despite significant business growth, Inovine (Pvt.) Ltd relied entirely on Excel sheets for core procurement operations — leading to data duplication, inconsistent financial records, and a high risk of costly errors."*

This system replaces those fragmented workflows with a **single unified platform** — fast, accurate, and built for scale.

---

##  Live Features

| Module | What It Does |
|--------|-------------|
|  **Authentication** | JWT-based login with role-based access (Admin / Manager / Staff) |
|  **Quotation Engine** | Auto-numbered quotations with tax, discount, versioning & status lifecycle |
|  **Inventory Tracker** | Real-time stock levels with low-stock alerts and transaction history |
|  **Project Management** | Budget tracking with live profit/loss calculation per project |
|  **Analytics Dashboard** | 6 KPI cards, monthly revenue chart, top items pie chart |
|  **Financial Reports** | Income vs expenses vs net profit with exportable summary |
|  **Product Catalog** | Centralized item database with categories and unit pricing |

---

##  System Architecture

```
┌─────────────────────────────────────────────────────┐
│                  CLIENT (Browser)                    │
│              React.js 19 + Vite SPA                 │
│     Dashboard │ Quotations │ Inventory │ Reports     │
└────────────────────────┬────────────────────────────┘
                         │ HTTP / REST API
                         ▼
┌─────────────────────────────────────────────────────┐
│              APPLICATION LAYER                       │
│           Node.js v20 + Express.js                  │
│   Auth │ JWT Middleware │ Controllers │ Routes       │
└────────────────────────┬────────────────────────────┘
                         │ mysql2/promise Pool
                         ▼
┌─────────────────────────────────────────────────────┐
│                  DATA LAYER                          │
│                  MySQL 8.0                          │
│  users │ items │ quotations │ inventory │ projects   │
└─────────────────────────────────────────────────────┘
```

---

##  Tech Stack

| Layer | Technology | Version |
|-------|-----------|---------|
| **Frontend** | React.js | 19.2.3 |
| **Build Tool** | Vite | Latest |
| **Charts** | Recharts | Latest |
| **Routing** | React Router DOM | v6 |
| **Backend** | Node.js + Express.js | v20.17.0 |
| **Auth** | JSON Web Tokens + bcryptjs | — |
| **Database** | MySQL | 8.0 |
| **ORM/Driver** | mysql2/promise | — |
| **Security** | Helmet + CORS | — |
| **Methodology** | RUP (Rational Unified Process) | — |

---

##  Installation & Setup

### Prerequisites
- Node.js v20+
- MySQL 8.0+
- Git

### 1 — Clone the Repository

```bash
git clone https://github.com/sanaullahcode/inovine-procurement.git
cd inovine-procurement
```

### 2 — Backend Setup

```bash
cd backend
npm install
cp .env.example .env
```

Configure your `.env`:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=inovine_procurement
JWT_SECRET=your_secret_key
```

```bash
npm run migrate      # Creates all 9 database tables
npm run seed         # Loads demo data
npm start            # Runs on http://localhost:5000
```

### 3 — Frontend Setup

```bash
cd ../frontend
npm install
npm run dev          # Runs on http://localhost:3000
```

### 4 — Demo Login

| Role | Email | Password |
|------|-------|----------|
| Admin | sana@inovine.com | Admin@123 |
| Manager | manager@inovine.com | Admin@123 |
| Staff | staff@inovine.com | Admin@123 |

---

##  Database Schema (9 Tables)

```
users ──────────────────────────────────────────┐
categories ──┐                                  │
             ▼                                  │
           items ──────────┬──────────────────  │
                           ▼                    │
                       inventory            projects
                                                │
                       quotations ◄─────────────┘
                           │
                    quotation_items
                           │
                    financial_records
                    inventory_transactions
```

---

##  API Endpoints

```
POST   /api/auth/login                  → Login
GET    /api/auth/me                     → Get current user
GET    /api/dashboard/stats             → KPI data
GET    /api/quotations                  → List all quotations
POST   /api/quotations                  → Create quotation
POST   /api/quotations/:id/duplicate    → Version control
PUT    /api/quotations/:id/status       → Update status
GET    /api/inventory                   → Stock levels
POST   /api/inventory/transaction       → Stock update
GET    /api/projects                    → All projects
POST   /api/projects                    → New project
GET    /api/reports/financial-summary   → P&L report
GET    /api/reports/quotation-summary   → Quotation analytics
GET    /api/items                       → Product catalog
POST   /api/items                       → Add item
```

---

##  RUP Methodology Applied

| Phase | Activities Performed |
|-------|---------------------|
| **Inception** | Client requirements gathering, problem statement, feasibility study |
| **Elaboration** | Architecture design, DB schema, API contract, risk assessment |
| **Construction** | Iterative module development — Auth → DB → Backend → Frontend |
| **Transition** | Seed data preparation, documentation, deployment guide |

---

##  Project Team

| Role | Name |
|------|------|
| **Developer** | Sana Ullah — BS Software Engineering, FUUAST Islamabad |
| **Project Supervisor** | Dr. Nauman Qadeer — Assistant Professor, CS Dept |
| **Project Coordinator** | Mr. Khawaja Tahir — Lecturer, CS Dept |
| **Client** | Inovine (Pvt.) Ltd |
| **Exhibition** | BS Final Year Projects Exhibition — FUUAST Islamabad |

---

##  Project Structure

```
inovine-procurement/
├── backend/
│   └── src/
│       ├── config/          # DB connection pool
│       ├── controllers/     # Business logic
│       ├── middleware/       # JWT auth guard
│       ├── routes/          # Express route definitions
│       ├── database/        # Migrations & seed scripts
│       └── utils/           # Response helpers
├── frontend/
│   └── src/
│       ├── components/      # Reusable UI (Sidebar, Layout)
│       ├── context/         # AuthContext (JWT state)
│       ├── pages/           # Dashboard, Quotations, Inventory...
│       └── index.css        # Global design system
└── docs/
    ├── SRS.md               # Software Requirements Specification
    ├── SETUP.md             # Developer setup guide
    └── RUP_Documentation.md # Methodology documentation
```

---

<div align="center">

**Built with dedication by Sana Ullah**
**BS Software Engineering — FUUAST Islamabad**

 Star this repo if you found it useful

</div>
