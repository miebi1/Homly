@echo off
echo 🏠 Welcome to Homly - Real Estate Management Platform Setup!
echo ==========================================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js 18+ first.
    echo    Visit: https://nodejs.org/
    pause
    exit /b 1
)

echo ✅ Node.js detected: 
node --version

REM Create necessary directories
echo.
echo 📁 Creating project structure...
if not exist "backend\uploads\properties" mkdir "backend\uploads\properties"
if not exist "backend\uploads\avatars" mkdir "backend\uploads\avatars"
if not exist "backend\uploads\kyc" mkdir "backend\uploads\kyc"
if not exist "backend\uploads\maintenance" mkdir "backend\uploads\maintenance"

REM Install dependencies
echo.
echo 📦 Installing dependencies...

echo    Installing backend dependencies...
cd backend
call npm install
cd ..

echo    Installing frontend dependencies...
cd frontend
call npm install
cd ..

REM Create environment files
echo.
echo ⚙️  Setting up environment files...

if not exist "backend\.env" (
    echo    Creating backend .env file...
    copy "backend\.env.example" "backend\.env" >nul
    echo    ⚠️  Please update backend\.env with your actual configuration
)

if not exist "frontend\.env" (
    echo    Creating frontend .env file...
    echo VITE_API_URL=http://localhost:5000/api > "frontend\.env"
)

REM Database setup
echo.
echo 🗄️  Setting up database...
echo    ⚠️  Please ensure PostgreSQL is running and create a database named 'homly'
echo    ⚠️  Update backend\.env with your database connection details
echo    ⚠️  Or use Docker: docker run -d --name homly-postgres -e POSTGRES_DB=homly -e POSTGRES_USER=homly -e POSTGRES_PASSWORD=homly123 -p 5432:5432 postgres:15

REM Run Prisma migrations
echo.
echo 🔄 Running database migrations...
cd backend
call npx prisma generate
call npx prisma db push
cd ..

REM Build applications
echo.
echo 🔨 Building applications...

echo    Building backend...
cd backend
call npm run build
cd ..

echo    Building frontend...
cd frontend
call npm run build
cd ..

echo.
echo 🎉 Setup completed successfully!
echo.
echo 📋 Next steps:
echo 1. Update backend\.env with your actual configuration ^(if needed^)
echo 2. Start the backend: cd backend ^&^& npm run dev
echo 3. Start the frontend: cd frontend ^&^& npm run dev
echo 4. Open http://localhost:3000 in your browser
echo.
echo 🚀 Or use the convenience commands:
echo    npm run dev          # Start both backend and frontend
echo    npm run backend      # Start only backend
echo    npm run frontend     # Start only frontend
echo.
echo 📚 API Documentation: http://localhost:5000/api/docs
echo 🏥 Health Check: http://localhost:5000/health
echo.
echo 🎯 Run run.bat to start both servers automatically
echo.
echo Happy coding! 🎊
pause
