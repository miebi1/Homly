@echo off
echo 🚀 Starting Homly - Real Estate Management Platform
echo ==================================================

REM Check if .env files exist
if not exist "backend\.env" (
    echo ❌ Backend .env file not found. Please run setup.bat first.
    pause
    exit /b 1
)

if not exist "frontend\.env" (
    echo ❌ Frontend .env file not found. Please run setup.bat first.
    pause
    exit /b 1
)

echo 🔧 Starting backend server...
start "Backend Server" cmd /k "cd backend && npm run dev"

REM Wait a bit for backend to start
timeout /t 3 /nobreak >nul

echo 🎨 Starting frontend development server...
start "Frontend Server" cmd /k "cd frontend && npm run dev"

echo.
echo ✅ Both servers are starting...
echo 📱 Frontend: http://localhost:3000
echo 🔌 Backend: http://localhost:5000
echo 📚 API Docs: http://localhost:5000/api/docs
echo.
echo 🎯 Open http://localhost:3000 in your browser to view the demo
echo.
pause
