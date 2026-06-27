# Inovine's Procurement System

> A unified web platform developed for **Inovine (Pvt.) Ltd** to streamline core procurement and business operations.

## Project Overview

Inovine's Procurement System eliminates data duplication, inconsistent financial records, and risk of errors by replacing legacy Excel-based workflows with a centralized, real-time web application.

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend | React.js 19.2.3 |
| Backend | Node.js v20.17.0 + Express.js |
| Database | MySQL |
| Methodology | RUP (Rational Unified Process) |

## Core Features

- Accurate and fast quotation generation with versioning
- Project-wise profitability insights
- Centralized data management
- Real-time inventory tracking and categorization
- Financial module with completion status reports
- Graphical dashboard with exportable reports

## Team

| Role | Name |
|------|------|
| Project Supervisor | Dr. Nauman Qadeer (Assistant Professor) |
| Developer | Sana Ullah (B.S Software Engineering) |

| Project Coordinator | Mr. Khawaja Tahir (Lecturer CS DEPT) |
| Client | Inovine (Pvt.) Ltd |

## Installation & Setup

### Prerequisites
- Node.js v20+
- MySQL 8.0+
- npm or yarn

### Backend Setup
```bash
cd backend
npm install
cp .env.example .env
# Configure your MySQL credentials in .env
npm run migrate
npm run seed
npm start
```

### Frontend Setup
```bash
cd frontend
npm install
npm start
```

## Architecture

The system follows a 3-tier architecture:
- **Presentation Layer**: React.js SPA
- **Application Layer**: Node.js + Express.js REST API
- **Data Layer**: MySQL relational database

## Methodology

RUP (Rational Unified Process) was applied to provide a structured, phase-based framework with clear documentation and risk management. Combined with iterative refinement, it ensures accuracy, scalability, and controlled development.

---

*FUUAST - Department of Computer Science | BS Final Year Project Exhibition*
