#!/bin/bash

echo "🏠 Setting up Homly Real Estate Platform..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18+ first."
    exit 1
fi

# Check Node.js version
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Node.js version 18+ is required. Current version: $(node -v)"
    exit 1
fi

echo "✅ Node.js version: $(node -v)"

# Check if PostgreSQL is installed
if ! command -v psql &> /dev/null; then
    echo "⚠️  PostgreSQL is not installed. You can use Docker instead."
    echo "   Run: docker-compose up postgres -d"
fi

# Create necessary directories
echo "📁 Creating project directories..."
mkdir -p backend/uploads/{properties,avatars,kyc,maintenance}
mkdir -p backend/logs
mkdir -p frontend/public

# Install root dependencies
echo "📦 Installing root dependencies..."
npm install

# Install backend dependencies
echo "📦 Installing backend dependencies..."
cd backend
npm install

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "🔧 Creating backend .env file..."
    cp env.example .env
    echo "⚠️  Please edit backend/.env with your configuration"
fi

# Install frontend dependencies
echo "📦 Installing frontend dependencies..."
cd ../frontend
npm install

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "🔧 Creating frontend .env file..."
    cat > .env << EOF
VITE_API_URL=http://localhost:5000/api
VITE_STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_key_here
VITE_SOCKET_URL=http://localhost:5000
EOF
    echo "⚠️  Please edit frontend/.env with your configuration"
fi

cd ..

# Database setup
echo "🗄️  Setting up database..."
if command -v psql &> /dev/null; then
    echo "📊 Creating PostgreSQL database..."
    psql -U postgres -c "CREATE DATABASE homly;" 2>/dev/null || echo "Database 'homly' already exists or connection failed"
    psql -U postgres -c "CREATE USER homly_user WITH PASSWORD 'homly_password';" 2>/dev/null || echo "User 'homly_user' already exists"
    psql -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE homly TO homly_user;" 2>/dev/null || echo "Privileges already granted"
    
    echo "🔄 Running database migrations..."
    cd backend
    npx prisma generate
    npx prisma migrate dev --name init
    cd ..
else
    echo "⚠️  PostgreSQL not found. Using Docker for database..."
    echo "🚀 Starting PostgreSQL with Docker..."
    docker-compose up postgres -d
    sleep 10
    
    echo "🔄 Running database migrations..."
    cd backend
    npx prisma generate
    npx prisma migrate dev --name init
    cd ..
fi

# Build backend
echo "🔨 Building backend..."
cd backend
npm run build
cd ..

# Build frontend
echo "🔨 Building frontend..."
cd frontend
npm run build
cd ..

echo ""
echo "🎉 Setup completed successfully!"
echo ""
echo "📋 Next steps:"
echo "1. Edit backend/.env with your configuration"
echo "2. Edit frontend/.env with your configuration"
echo "3. Start the development servers:"
echo "   - Backend: cd backend && npm run dev"
echo "   - Frontend: cd frontend && npm run dev"
echo "   - Or both: npm run dev (from root)"
echo ""
echo "🐳 To run with Docker:"
echo "   docker-compose up --build"
echo ""
echo "🌐 Access your application:"
echo "   - Frontend: http://localhost:3000"
echo "   - Backend API: http://localhost:5000"
echo "   - API Docs: http://localhost:5000/api/docs"
echo ""
echo "Happy coding! 🚀"
