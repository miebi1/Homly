#!/bin/bash

echo "🚀 Starting Homly - Real Estate Management Platform"
echo "=================================================="

# Check if .env files exist
if [ ! -f backend/.env ]; then
    echo "❌ Backend .env file not found. Please run setup.sh first."
    exit 1
fi

if [ ! -f frontend/.env ]; then
    echo "❌ Frontend .env file not found. Please run setup.sh first."
    exit 1
fi

# Start backend
echo "🔧 Starting backend server..."
cd backend
npm run dev &
BACKEND_PID=$!
cd ..

# Wait a bit for backend to start
sleep 3

# Start frontend
echo "🎨 Starting frontend development server..."
cd frontend
npm run dev &
FRONTEND_PID=$!
cd ..

echo ""
echo "✅ Both servers are starting..."
echo "📱 Frontend: http://localhost:3000"
echo "🔌 Backend: http://localhost:5000"
echo "📚 API Docs: http://localhost:5000/api/docs"
echo ""
echo "Press Ctrl+C to stop both servers"

# Function to cleanup on exit
cleanup() {
    echo ""
    echo "🛑 Stopping servers..."
    kill $BACKEND_PID 2>/dev/null
    kill $FRONTEND_PID 2>/dev/null
    echo "✅ Servers stopped"
    exit 0
}

# Set trap to cleanup on script exit
trap cleanup SIGINT SIGTERM

# Wait for both processes
wait
