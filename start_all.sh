#!/bin/bash

# FitVerse.ai - Integrated Platform Startup Script
# This script starts all required services for the integrated platform

echo "🚀 Starting FitVerse.ai Integrated Platform..."
echo "================================================"

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Function to check if a port is in use
check_port() {
    lsof -i :$1 > /dev/null 2>&1
    return $?
}

# Function to kill process on port
kill_port() {
    echo "⚠️  Port $1 is already in use. Attempting to free it..."
    lsof -ti:$1 | xargs kill -9 2>/dev/null
    sleep 1
}

# Check and free ports if needed
for port in 8000 8001 8501 8502; do
    if check_port $port; then
        kill_port $port
    fi
done

echo ""
echo "📦 Installing dependencies..."
echo "================================================"

# Install backend dependencies
cd "$SCRIPT_DIR/backend"
python3 -m pip install -q -r requirements.txt

# Install frontend dependencies
python3 -m pip install -q streamlit pandas numpy plotly requests

# Install NutriScan AI dependencies
python3 -m pip install -q fastapi uvicorn python-dotenv google-genai pillow python-multipart

echo "✅ Dependencies installed"
echo ""

# Check for Gemini API key
if [ ! -f "$SCRIPT_DIR/nutri ai/.env" ]; then
    echo "⚠️  WARNING: .env file not found in 'nutri ai' directory"
    echo "Please create a .env file with your GEMINI_API_KEY"
    echo "Example: echo 'GEMINI_API_KEY=your_key_here' > 'nutri ai/.env'"
    echo ""
fi

echo "🔧 Starting services..."
echo "================================================"

# Start Fitness Backend (Port 8000)
echo "1️⃣  Starting Fitness Backend on port 8000..."
cd "$SCRIPT_DIR/backend"
python3 -m uvicorn main:app --reload --port 8000 > /tmp/fitness_backend.log 2>&1 &
BACKEND_PID=$!
echo "   ✅ Fitness Backend started (PID: $BACKEND_PID)"

sleep 2

# Start NutriScan AI Backend (Port 8001)
echo "2️⃣  Starting NutriScan AI Backend on port 8001..."
cd "$SCRIPT_DIR/nutri ai"
python3 -m uvicorn api:app --reload --port 8001 > /tmp/nutriscan_backend.log 2>&1 &
NUTRISCAN_PID=$!
echo "   ✅ NutriScan AI Backend started (PID: $NUTRISCAN_PID)"

sleep 2

# Start NutriScan AI Frontend (Port 8501)
echo "3️⃣  Starting NutriScan AI Frontend on port 8501..."
cd "$SCRIPT_DIR/nutri ai"
python3 -m streamlit run app_integrated.py --server.port 8501 --server.headless true > /tmp/nutriscan_frontend.log 2>&1 &
NUTRISCAN_FRONTEND_PID=$!
echo "   ✅ NutriScan AI Frontend started (PID: $NUTRISCAN_FRONTEND_PID)"

sleep 2

# Start FitVerse Integrated Frontend (Port 8502)
echo "4️⃣  Starting FitVerse Integrated Frontend on port 8502..."
cd "$SCRIPT_DIR/frontend"
python3 -m streamlit run fitness_integrated.py --server.port 8502 --server.headless true > /tmp/fitverse_frontend.log 2>&1 &
FRONTEND_PID=$!
echo "   ✅ FitVerse Integrated Frontend started (PID: $FRONTEND_PID)"

sleep 3

echo ""
echo "================================================"
echo "✅ All services started successfully!"
echo "================================================"
echo ""
echo "📍 Access Points:"
echo "   🏋️  FitVerse Main App:        http://localhost:8502"
echo "   🥗 NutriScan AI Standalone:   http://localhost:8501"
echo "   🔧 Fitness Backend API:       http://localhost:8000"
echo "   🔧 NutriScan AI Backend API:  http://localhost:8001"
echo "   📚 Fitness API Docs:          http://localhost:8000/docs"
echo "   📚 NutriScan API Docs:        http://localhost:8001/docs"
echo ""
echo "📋 Process IDs:"
echo "   Fitness Backend:         $BACKEND_PID"
echo "   NutriScan AI Backend:    $NUTRISCAN_PID"
echo "   NutriScan AI Frontend:   $NUTRISCAN_FRONTEND_PID"
echo "   FitVerse Frontend:       $FRONTEND_PID"
echo ""
echo "📝 Logs:"
echo "   Fitness Backend:         /tmp/fitness_backend.log"
echo "   NutriScan AI Backend:    /tmp/nutriscan_backend.log"
echo "   NutriScan AI Frontend:   /tmp/nutriscan_frontend.log"
echo "   FitVerse Frontend:       /tmp/fitverse_frontend.log"
echo ""
echo "🛑 To stop all services, run: ./stop_all.sh"
echo "   Or press Ctrl+C and run: kill $BACKEND_PID $NUTRISCAN_PID $NUTRISCAN_FRONTEND_PID $FRONTEND_PID"
echo ""
echo "🎉 Opening FitVerse in your browser..."

# Wait a moment for services to fully start
sleep 2

# Open the main app in browser
if command -v open &> /dev/null; then
    open http://localhost:8502
elif command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:8502
else
    echo "Please open http://localhost:8502 in your browser"
fi

# Keep script running and show logs
echo ""
echo "📊 Monitoring logs (Ctrl+C to exit)..."
echo "================================================"
tail -f /tmp/fitverse_frontend.log
