#!/bin/bash

# FitVerse.ai - Stop All Services Script

echo "🛑 Stopping FitVerse.ai services..."
echo "================================================"

# Function to kill process on port
kill_port() {
    if lsof -i :$1 > /dev/null 2>&1; then
        echo "Stopping service on port $1..."
        lsof -ti:$1 | xargs kill -9 2>/dev/null
        echo "   ✅ Port $1 freed"
    else
        echo "   ℹ️  No service running on port $1"
    fi
}

# Stop all services
kill_port 8000  # Fitness Backend
kill_port 8001  # NutriScan AI Backend
kill_port 8501  # NutriScan AI Frontend
kill_port 8502  # FitVerse Frontend

echo ""
echo "✅ All services stopped"
echo ""

# Clean up log files (optional)
read -p "Do you want to delete log files? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -f /tmp/fitness_backend.log
    rm -f /tmp/nutriscan_backend.log
    rm -f /tmp/nutriscan_frontend.log
    rm -f /tmp/fitverse_frontend.log
    echo "✅ Log files deleted"
fi

echo ""
echo "👋 Goodbye!"
