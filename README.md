# FitVerse.ai - Integrated Fitness & Nutrition Platform

A comprehensive AI-powered fitness and nutrition platform that combines personalized workout plans, meal tracking, and AI-driven food analysis.

## 🎯 Project Overview

This integrated platform consists of three main components:

1. **FitVerse Frontend** - Streamlit-based fitness tracking application
2. **Fitness Backend** - FastAPI backend for user management and data persistence
3. **NutriScan AI** - AI-powered food analysis using Google Gemini Vision

## 🏗️ Architecture

```
milestone 4/
├── frontend/
│   ├── fitness.py                 # Original frontend (standalone)
│   └── fitness_integrated.py      # NEW: Integrated frontend with backend
├── backend/
│   ├── main.py                    # FastAPI application
│   ├── database.py                # Database configuration
│   ├── models.py                  # SQLAlchemy models
│   ├── schemas.py                 # Pydantic schemas
│   ├── auth.py                    # Authentication utilities
│   ├── logic.py                   # Business logic
│   ├── requirements.txt           # Backend dependencies
│   └── routers/
│       ├── auth_routes.py         # Authentication endpoints
│       ├── profile_routes.py      # User profile endpoints
│       ├── weight_routes.py       # Weight tracking endpoints
│       └── plan_routes.py         # Meal/workout plan endpoints
└── nutri ai/
    ├── app_integrated.py          # NutriScan AI Streamlit app
    ├── api.py                     # NutriScan AI FastAPI backend
    └── .env                       # Environment variables (GEMINI_API_KEY)
```

## 🚀 Getting Started

### Prerequisites

- Python 3.8+
- pip
- Virtual environment (recommended)

### Installation

#### 1. Backend Setup

```bash
cd "milestone 4/backend"

# Install dependencies
pip install -r requirements.txt

# Run the backend server
uvicorn main:app --reload --port 8000
```

The backend will be available at: `http://localhost:8000`

#### 2. NutriScan AI Backend Setup

```bash
cd "milestone 4/nutri ai"

# Create .env file with your Gemini API key
echo "GEMINI_API_KEY=your_api_key_here" > .env

# Install dependencies (if not already installed)
pip install fastapi uvicorn python-dotenv google-genai pillow python-multipart

# Run the NutriScan AI backend
uvicorn api:app --reload --port 8001
```

The NutriScan AI backend will be available at: `http://localhost:8001`

#### 3. Frontend Setup

**Option A: Integrated Frontend (Recommended)**

```bash
cd "milestone 4/frontend"

# Install dependencies
pip install streamlit pandas numpy plotly requests

# Run the integrated frontend
streamlit run fitness_integrated.py --server.port 8502
```

**Option B: NutriScan AI Standalone**

```bash
cd "milestone 4/nutri ai"

# Run NutriScan AI standalone
streamlit run app_integrated.py --server.port 8501
```

## 🎮 Usage Guide

### Running the Complete System

For the full integrated experience, you need to run **all three servers**:

1. **Terminal 1** - Fitness Backend:
   ```bash
   cd "milestone 4/backend"
   uvicorn main:app --reload --port 8000
   ```

2. **Terminal 2** - NutriScan AI Backend:
   ```bash
   cd "milestone 4/nutri ai"
   uvicorn api:app --reload --port 8001
   ```

3. **Terminal 3** - Integrated Frontend:
   ```bash
   cd "milestone 4/frontend"
   streamlit run fitness_integrated.py --server.port 8502
   ```

4. **Terminal 4** (Optional) - NutriScan AI Standalone:
   ```bash
   cd "milestone 4/nutri ai"
   streamlit run app_integrated.py --server.port 8501
   ```

### Access Points

- **FitVerse Main App**: http://localhost:8502
- **NutriScan AI Standalone**: http://localhost:8501
- **Fitness Backend API**: http://localhost:8000
- **NutriScan AI Backend API**: http://localhost:8001
- **Backend API Docs**: http://localhost:8000/docs
- **NutriScan API Docs**: http://localhost:8001/docs

## ✨ Key Features

### FitVerse Frontend
- ✅ User authentication (register/login)
- ✅ Personalized onboarding flow
- ✅ BMI calculator and health metrics
- ✅ Weekly workout plans
- ✅ Meal planning and nutrition tracking
- ✅ Progress analytics with charts
- ✅ Weight tracking with database persistence
- ✅ Pregnancy mode for maternal health
- ✅ **Integrated NutriScan AI button** in sidebar

### Fitness Backend
- ✅ User registration and authentication
- ✅ Profile management
- ✅ Weight tracking with history
- ✅ Meal and workout plan generation
- ✅ SQLite database for data persistence
- ✅ RESTful API with FastAPI
- ✅ CORS enabled for frontend integration

### NutriScan AI
- ✅ AI-powered food recognition using Google Gemini Vision
- ✅ Nutritional analysis (calories, protein, carbs, fat, fiber, sodium)
- ✅ Health scoring and recommendations
- ✅ Meal history tracking
- ✅ Support for food name input (image optional)
- ✅ Quantity-based nutritional calculations
- ✅ Diet type detection (Veg/Non-Veg/Vegan)

## 🔗 Integration Points

### Frontend ↔ Fitness Backend
- User registration: `POST /auth/register`
- User login: `POST /auth/login`
- Save profile: `POST /profile/{user_id}`
- Add weight: `POST /weight/{user_id}`
- Get weight history: `GET /weight/{user_id}`

### Frontend ↔ NutriScan AI
- Accessible via sidebar button "🥗 NutriScan AI"
- Opens NutriScan AI in new window/tab
- Seamless navigation between apps

### NutriScan AI Frontend ↔ Backend
- Food analysis: `POST /analyze-food`
- Supports both image upload and text-based food name input

## 📊 Database Schema

### Users Table
- id (Primary Key)
- name
- email (Unique)
- password (Hashed)

### Profiles Table
- id (Primary Key)
- user_id (Foreign Key)
- age
- height
- gender
- activity
- diet
- allergies

### Weights Table
- id (Primary Key)
- user_id (Foreign Key)
- value
- date

## 🔒 Security Notes

- Passwords are hashed using bcrypt
- CORS is currently set to allow all origins (`*`) - **restrict this in production**
- API keys should be stored in `.env` files (never commit to version control)

## 🛠️ Technology Stack

### Frontend
- **Streamlit** - Web application framework
- **Plotly** - Interactive charts and visualizations
- **Pandas** - Data manipulation
- **Requests** - HTTP client for API calls

### Backend
- **FastAPI** - Modern Python web framework
- **SQLAlchemy** - ORM for database operations
- **Pydantic** - Data validation
- **Uvicorn** - ASGI server
- **Bcrypt** - Password hashing

### AI/ML
- **Google Gemini 2.5 Flash** - Vision and language model
- **PIL (Pillow)** - Image processing

## 🎨 UI/UX Features

- Modern glassmorphism design
- Dark mode optimized
- Responsive layout
- Smooth animations and transitions
- Professional color scheme (Red/Orange gradient for FitVerse, Green for NutriScan)
- Inter font family for clean typography

## 📝 API Endpoints

### Fitness Backend (`http://localhost:8000`)

#### Authentication
- `POST /auth/register` - Register new user
- `POST /auth/login` - Login user

#### Profile
- `POST /profile/{user_id}` - Create/update user profile
- `GET /profile/{user_id}` - Get user profile

#### Weight Tracking
- `POST /weight/{user_id}` - Add weight entry
- `GET /weight/{user_id}` - Get weight history

#### Plans
- `GET /plan/{user_id}` - Get personalized meal/workout plan

### NutriScan AI Backend (`http://localhost:8001`)

- `GET /` - Health check
- `POST /analyze-food` - Analyze food image/name
  - Parameters:
    - `meal_time` (required): Breakfast/Lunch/Dinner/Snack
    - `food_name` (optional): Name of the food
    - `quantity_grams` (optional): Quantity in grams
    - `image` (optional): Food image file
- `GET /test` - Test Gemini API connection
- `GET /models` - List available Gemini models

## 🐛 Troubleshooting

### Backend won't start
- Check if port 8000 is already in use
- Verify all dependencies are installed: `pip install -r requirements.txt`
- Check database file permissions

### NutriScan AI errors
- Verify `GEMINI_API_KEY` is set in `.env` file
- Check if port 8001 is available
- Ensure you have a valid Gemini API key from Google AI Studio

### Frontend connection issues
- Ensure all backend services are running
- Check CORS settings in backend
- Verify API URLs in frontend match backend ports

### Database errors
- Delete `fitness.db` file and restart backend to recreate database
- Check SQLite installation

## 🚧 Future Enhancements

- [ ] JWT-based authentication with tokens
- [ ] Real-time notifications
- [ ] Social features (friend connections, challenges)
- [ ] Integration with fitness wearables
- [ ] Mobile app version
- [ ] Advanced meal planning with grocery lists
- [ ] Workout video library
- [ ] AI-powered form correction using computer vision
- [ ] Nutrition goals and macro tracking
- [ ] Export data to PDF reports

## 📄 License

This project is for educational purposes.

## 👥 Contributors

- Ananya Biju

## 🙏 Acknowledgments

- Google Gemini AI for food recognition
- FastAPI for the excellent web framework
- Streamlit for rapid UI development
- Plotly for beautiful visualizations

---

**Note**: This is an integrated system. For the best experience, run all components simultaneously as described in the "Running the Complete System" section.
