#!/bin/bash
# ============================================
# GitHub Upload Script — Inovine Procurement
# Run this script in the project root folder
# ============================================

echo "========================================="
echo "  Inovine Procurement — GitHub Upload"
echo "========================================="
echo ""
echo "STEP 1: Create a new repo on GitHub first:"
echo "  -> Go to https://github.com/new"
echo "  -> Repo name: inovine-procurement"
echo "  -> Set to Public"
echo "  -> Do NOT add README or .gitignore (already done)"
echo "  -> Click Create Repository"
echo ""
read -p "Press ENTER once repo is created..."

echo ""
echo "STEP 2: Enter your GitHub username:"
read GITHUB_USER

echo ""
echo "Connecting to GitHub..."
git remote add origin https://github.com/$GITHUB_USER/inovine-procurement.git
git branch -M main
git push -u origin main

echo ""
echo "========================================="
echo "  DONE! Your project is now on GitHub."
echo "  URL: https://github.com/$GITHUB_USER/inovine-procurement"
echo "========================================="
