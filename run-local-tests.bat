@echo off
REM Local CI/CD Test Script for Windows - Run before pushing to GitHub

setlocal enabledelayedexpansion

echo 🚀 Starting Local CI/CD Checks...
echo ==================================

REM Backend Tests
echo.
echo 📦 Backend Tests...
cd backend

python -m pip install --upgrade pip >nul 2>&1
pip install -r requirements.txt >nul 2>&1
pip install flake8 pytest pytest-cov >nul 2>&1

echo   - Running linting ^(flake8^)...
flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics || true

echo   - Creating test directory ^(if needed^)...
if not exist tests mkdir tests
type nul > tests\__init__.py

echo   - Running tests...
pytest tests -v --cov=. --cov-report=term-missing || true

cd ..

REM Frontend Tests
echo.
echo 🎨 Frontend Tests...
cd frontend

echo   - Installing dependencies...
call npm ci >nul 2>&1 || call npm install >nul 2>&1

echo   - Building application...
call npm run build >nul 2>&1

echo   - Running linting ^(ESLint^)...
call npx eslint src/ --max-warnings=0 || true

cd ..

echo.
echo ==================================
echo ✅ Local CI/CD checks completed!
echo.
echo Next steps:
echo 1. Review any errors above
echo 2. Fix issues if needed
echo 3. Push to GitHub with: git push
echo 4. GitHub Actions will run automatically

endlocal
