#!/bin/bash
# Local CI/CD Test Script - Run before pushing to GitHub

set -e

echo "🚀 Starting Local CI/CD Checks..."
echo "=================================="

# Backend Tests
echo ""
echo "📦 Backend Tests..."
cd backend

python -m pip install --upgrade pip > /dev/null 2>&1
pip install -r requirements.txt > /dev/null 2>&1
pip install flake8 pytest pytest-cov > /dev/null 2>&1

echo "  - Running linting (flake8)..."
flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics || true

echo "  - Creating test directory (if needed)..."
mkdir -p tests
touch tests/__init__.py

echo "  - Running tests..."
pytest tests -v --cov=. --cov-report=term-missing || true

cd ..

# Frontend Tests
echo ""
echo "🎨 Frontend Tests..."
cd frontend

echo "  - Installing dependencies..."
npm ci > /dev/null 2>&1 || npm install > /dev/null 2>&1

echo "  - Building application..."
npm run build > /dev/null 2>&1

echo "  - Running linting (ESLint)..."
npx eslint src/ --max-warnings=0 || true

cd ..

echo ""
echo "=================================="
echo "✅ Local CI/CD checks completed!"
echo ""
echo "Next steps:"
echo "1. Review any errors above"
echo "2. Fix issues if needed"
echo "3. Push to GitHub with: git push"
echo "4. GitHub Actions will run automatically"
