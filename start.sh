#!/bin/bash

echo "======================================"
echo "  🌿 SAHAYA GROCERY ASSISTANT SETUP  "
echo "======================================"

# ---- Backend ----
echo ""
echo "📦 Starting Spring Boot Backend..."
cd backend

# Check Java
if ! command -v java &>/dev/null; then
  echo "❌ Java 17+ is required. Install it first."
  exit 1
fi

# Check Maven wrapper or mvn
if [ -f "./mvnw" ]; then
  MVN="./mvnw"
elif command -v mvn &>/dev/null; then
  MVN="mvn"
else
  echo "❌ Maven is required. Install it first."
  exit 1
fi

echo "Building backend (this may take a minute on first run)..."

# Delete stale DB so product IDs are always fresh and consistent with the frontend
if [ -f "sahaya.db" ]; then
  echo "🗑️  Removing old sahaya.db to ensure fresh product IDs..."
  rm -f sahaya.db
fi

$MVN spring-boot:run -q &
BACKEND_PID=$!
echo "✅ Backend started (PID $BACKEND_PID) on http://localhost:8080"

# Wait for backend to be ready
echo "Waiting for backend to be ready..."
for i in $(seq 1 30); do
  if curl -s http://localhost:8080/api/products > /dev/null 2>&1; then
    echo "✅ Backend is ready!"
    break
  fi
  sleep 2
done

# ---- Frontend ----
echo ""
echo "🎨 Starting React Frontend..."
cd ../frontend

if ! command -v node &>/dev/null; then
  echo "❌ Node.js 18+ is required."
  kill $BACKEND_PID
  exit 1
fi

npm install --legacy-peer-deps
npm start &
FRONTEND_PID=$!

echo ""
echo "======================================"
echo "  ✅ SAHAYA IS RUNNING!"
echo "======================================"
echo ""
echo "  🌐 Frontend:  http://localhost:3000"
echo "  🔧 Backend:   http://localhost:8080"
echo "  🗄️  Database:  ./backend/sahaya.db"
echo ""
echo "  🎙️  Say 'Hey Sahaya' to start!"
echo ""
echo "  Press Ctrl+C to stop both servers."
echo "======================================"

# Wait and cleanup
trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; echo 'Stopped.'" EXIT
wait
