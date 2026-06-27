# Quick Setup Guide

## Prerequisites
- Node.js v20+
- MySQL 8.0+

## Step 1: Clone & Install
```bash
git clone https://github.com/sanaullahcode/inovine-procurement.git
cd inovine-procurement

cd backend && npm install
cd ../frontend && npm install
```

## Step 2: Database Setup
```bash
cd backend
cp .env.example .env
# Edit .env with your MySQL credentials

npm run migrate   # Creates all tables
npm run seed      # Loads demo data
```

## Step 3: Run
```bash
# Terminal 1 — Backend
cd backend && npm run dev

# Terminal 2 — Frontend
cd frontend && npm run dev
```

## Access
- Frontend: http://localhost:3000
- API: http://localhost:5000/api/health

## Login
| Role | Email | Password |
|------|-------|----------|
| Admin | sana@inovine.com | Admin@123 |
| Manager | manager@inovine.com | Admin@123 |
