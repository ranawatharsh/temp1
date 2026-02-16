# 🚀 Quick Start Guide - FitVerse.ai

## Super Quick Start (Recommended)

### One-Command Launch

```bash
./start_all.sh
```

This will:
- ✅ Install all dependencies
- ✅ Start all 4 services (2 backends + 2 frontends)
- ✅ Open FitVerse in your browser automatically
- ✅ Show you all access URLs

### Stop All Services

```bash
./stop_all.sh
```

---

## Manual Start (Alternative)

If you prefer to start services individually:

### Terminal 1 - Fitness Backend
```bash
cd backend
uvicorn main:app --reload --port 8000
```

### Terminal 2 - NutriScan AI Backend
```bash
cd "nutri ai"
uvicorn api:app --reload --port 8001
```

### Terminal 3 - FitVerse Frontend
```bash
cd frontend
streamlit run fitness_integrated.py --server.port 8502
```

### Terminal 4 (Optional) - NutriScan AI Standalone
```bash
cd "nutri ai"
streamlit run app_integrated.py --server.port 8501
```

---

## 🎯 Access Your Apps

After starting, open these URLs:

| Service | URL | Description |
|---------|-----|-------------|
| **FitVerse Main** | http://localhost:8502 | Start here! Main fitness app |
| **NutriScan AI** | http://localhost:8501 | Standalone food scanner |
| Fitness API | http://localhost:8000/docs | Backend API documentation |
| NutriScan API | http://localhost:8001/docs | Food analysis API docs |

---

## ⚙️ First-Time Setup

### 1. Set up Gemini API Key

Create a `.env` file in the `nutri ai` folder:

```bash
cd "nutri ai"
echo "GEMINI_API_KEY=your_actual_api_key_here" > .env
```

Get your API key from: https://aistudio.google.com/app/apikey

### 2. Install Dependencies (if not using start_all.sh)

```bash
# Backend dependencies
cd backend
pip install -r requirements.txt

# Frontend dependencies
pip install streamlit pandas numpy plotly requests

# NutriScan AI dependencies
pip install fastapi uvicorn python-dotenv google-genai pillow python-multipart
```

---

## 🎮 How to Use

### 1. Start with FitVerse Main App (Port 8502)

1. **Create Account** - Sign up with your details
2. **Complete Onboarding** - 4-step personalized setup
3. **Explore Dashboard** - View your fitness overview
4. **Track Progress** - Log weight, view analytics
5. **Access NutriScan** - Click "🥗 NutriScan AI" in sidebar

### 2. Using NutriScan AI

From FitVerse sidebar:
- Click "🥗 NutriScan AI" button
- It opens in a new window
- Scan food, get instant nutrition data
- Track meal history

Or use standalone at http://localhost:8501

---

## 🔧 Troubleshooting

### Port Already in Use

```bash
# Kill all services and restart
./stop_all.sh
./start_all.sh
```

### Missing Gemini API Key

```bash
cd "nutri ai"
echo "GEMINI_API_KEY=your_key" > .env
```

### Backend Connection Failed

1. Check if backend is running: http://localhost:8000
2. Look at logs: `cat /tmp/fitness_backend.log`
3. Restart: `./stop_all.sh && ./start_all.sh`

### Database Issues

```bash
cd backend
rm fitness.db  # Delete old database
# Restart backend - it will create a fresh database
```

---

## 📊 Features Overview

### FitVerse Main App
- ✅ User authentication & profiles
- ✅ BMI calculator
- ✅ Weekly workout plans
- ✅ Meal planning
- ✅ Weight tracking with charts
- ✅ Progress analytics
- ✅ **Integrated NutriScan AI access**

### NutriScan AI
- ✅ AI food recognition (Gemini Vision)
- ✅ Nutritional analysis
- ✅ Health scoring
- ✅ Meal history
- ✅ Works with or without images

---

## 🎨 Navigation Flow

```
Landing Page
    ↓
Sign Up / Login
    ↓
Onboarding (4 steps)
    ↓
Dashboard
    ├── Overview
    ├── Meal Plans
    ├── Training Hub
    ├── Analytics
    ├── 🥗 NutriScan AI ← Click here!
    └── Sign Out
```

---

## 💡 Pro Tips

1. **Use NutriScan Integration**: Click the sidebar button instead of opening separately
2. **Track Daily**: Log weight regularly for better analytics
3. **Complete Onboarding**: Get personalized recommendations
4. **Check API Docs**: Visit `/docs` endpoints to explore APIs
5. **Monitor Logs**: Check `/tmp/*.log` files if something goes wrong

---

## 🆘 Need Help?

1. Check the main [README.md](README.md) for detailed documentation
2. View API docs at http://localhost:8000/docs
3. Check log files in `/tmp/` directory
4. Ensure all ports (8000, 8001, 8501, 8502) are free

---

## 🎉 You're All Set!

Run `./start_all.sh` and start your fitness journey! 💪

The app will open automatically in your browser at http://localhost:8502
