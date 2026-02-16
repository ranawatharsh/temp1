# 🏗️ FitVerse.ai - System Architecture

## System Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                        USER INTERFACE LAYER                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ┌──────────────────────────┐    ┌──────────────────────────┐  │
│  │   FitVerse Frontend      │    │  NutriScan AI Frontend   │  │
│  │   (Streamlit)            │◄───┤  (Streamlit)             │  │
│  │   Port: 8502             │    │  Port: 8501              │  │
│  │                          │    │                          │  │
│  │  Features:               │    │  Features:               │  │
│  │  • User Auth             │    │  • Food Recognition      │  │
│  │  • Dashboard             │    │  • Nutrition Analysis    │  │
│  │  • Workout Plans         │    │  • Meal History          │  │
│  │  • Weight Tracking       │    │  • Health Scoring        │  │
│  │  • Analytics             │    │                          │  │
│  │  • 🥗 NutriScan Button   │    │                          │  │
│  └────────┬─────────────────┘    └──────────┬───────────────┘  │
│           │                                  │                   │
└───────────┼──────────────────────────────────┼───────────────────┘
            │                                  │
            │ HTTP/REST                        │ HTTP/REST
            │                                  │
┌───────────┼──────────────────────────────────┼───────────────────┐
│           │        APPLICATION LAYER         │                   │
├───────────┼──────────────────────────────────┼───────────────────┤
│           ▼                                  ▼                   │
│  ┌──────────────────────────┐    ┌──────────────────────────┐  │
│  │   Fitness Backend        │    │  NutriScan AI Backend    │  │
│  │   (FastAPI)              │    │  (FastAPI)               │  │
│  │   Port: 8000             │    │  Port: 8001              │  │
│  │                          │    │                          │  │
│  │  Endpoints:              │    │  Endpoints:              │  │
│  │  • POST /auth/register   │    │  • POST /analyze-food    │  │
│  │  • POST /auth/login      │    │  • GET /test             │  │
│  │  • POST /profile/{id}    │    │  • GET /models           │  │
│  │  • POST /weight/{id}     │    │                          │  │
│  │  • GET /weight/{id}      │    │                          │  │
│  │  • GET /plan/{id}        │    │                          │  │
│  └────────┬─────────────────┘    └──────────┬───────────────┘  │
│           │                                  │                   │
└───────────┼──────────────────────────────────┼───────────────────┘
            │                                  │
            │                                  │
┌───────────┼──────────────────────────────────┼───────────────────┐
│           │         DATA LAYER               │                   │
├───────────┼──────────────────────────────────┼───────────────────┤
│           ▼                                  ▼                   │
│  ┌──────────────────────────┐    ┌──────────────────────────┐  │
│  │   SQLite Database        │    │  Google Gemini AI        │  │
│  │   (fitness.db)           │    │  (Vision API)            │  │
│  │                          │    │                          │  │
│  │  Tables:                 │    │  Model:                  │  │
│  │  • users                 │    │  • gemini-2.5-flash      │  │
│  │  • profiles              │    │                          │  │
│  │  • weights               │    │  Capabilities:           │  │
│  │                          │    │  • Image Recognition     │  │
│  │  ORM: SQLAlchemy         │    │  • Nutrition Analysis    │  │
│  └──────────────────────────┘    │  • Health Scoring        │  │
│                                   └──────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

## Data Flow Diagrams

### 1. User Registration & Authentication Flow

```
User (Browser)
    │
    │ 1. Fill registration form
    ▼
FitVerse Frontend (8502)
    │
    │ 2. POST /auth/register
    │    {name, email, password}
    ▼
Fitness Backend (8000)
    │
    │ 3. Hash password (bcrypt)
    │ 4. Create user record
    ▼
SQLite Database
    │
    │ 5. Return user_id
    ▼
Fitness Backend
    │
    │ 6. Return success + user data
    ▼
FitVerse Frontend
    │
    │ 7. Navigate to onboarding
    ▼
User sees onboarding page
```

### 2. Weight Tracking Flow

```
User logs weight
    │
    ▼
FitVerse Frontend (8502)
    │
    │ POST /weight/{user_id}
    │ {value: 75.5}
    ▼
Fitness Backend (8000)
    │
    │ Create weight entry
    │ with current date
    ▼
SQLite Database
    │
    │ Store: user_id, value, date
    ▼
Fitness Backend
    │
    │ Return success
    ▼
FitVerse Frontend
    │
    │ GET /weight/{user_id}
    ▼
Fitness Backend
    │
    │ Fetch all weight records
    ▼
SQLite Database
    │
    │ Return weight history
    ▼
FitVerse Frontend
    │
    │ Display chart with Plotly
    ▼
User sees weight progress graph
```

### 3. NutriScan AI Integration Flow

```
User clicks "🥗 NutriScan AI" button
    │
    ▼
FitVerse Frontend (8502)
    │
    │ JavaScript: window.open()
    │ Opens new tab/window
    ▼
NutriScan AI Frontend (8501)
    │
    │ User uploads food image
    │ or enters food name
    ▼
NutriScan AI Frontend
    │
    │ POST /analyze-food
    │ FormData: {
    │   meal_time: "Lunch",
    │   food_name: "Biryani",
    │   quantity_grams: 300,
    │   image: <file>
    │ }
    ▼
NutriScan AI Backend (8001)
    │
    │ 1. Validate inputs
    │ 2. Process image (if provided)
    │ 3. Build prompt
    ▼
Google Gemini AI
    │
    │ Analyze image + text
    │ Return nutrition data
    ▼
NutriScan AI Backend
    │
    │ Parse JSON response
    │ Validate structure
    │ Return formatted data
    ▼
NutriScan AI Frontend
    │
    │ Display:
    │ • Food name
    │ • Calories, macros
    │ • Health score
    │ • Recommendations
    │ • Charts (Plotly)
    ▼
User sees nutrition analysis
```

## Component Communication

### Frontend ↔ Backend Communication

```
┌─────────────────────┐
│  FitVerse Frontend  │
│    (Streamlit)      │
└──────────┬──────────┘
           │
           │ HTTP Requests
           │ (requests library)
           │
           │ • JSON payload
           │ • REST endpoints
           │
           ▼
┌─────────────────────┐
│  Fitness Backend    │
│    (FastAPI)        │
└─────────────────────┘

CORS Enabled:
• allow_origins: ["*"]
• allow_methods: ["*"]
• allow_headers: ["*"]
```

### NutriScan Integration

```
┌─────────────────────┐
│  FitVerse Sidebar   │
│                     │
│  [🥗 NutriScan AI]  │◄── Button with special styling
└──────────┬──────────┘
           │
           │ Click event
           │
           ▼
    window.open(
      'http://localhost:8501',
      '_blank'
    )
           │
           ▼
┌─────────────────────┐
│  NutriScan AI App   │
│  (New Tab/Window)   │
└─────────────────────┘
```

## Technology Stack Breakdown

### Frontend Layer
```
┌─────────────────────────────────────┐
│         Streamlit Apps              │
├─────────────────────────────────────┤
│ • Python-based web framework        │
│ • Real-time updates                 │
│ • Component-based UI                │
│ • Session state management          │
└─────────────────────────────────────┘
         │
         ├── Plotly (Charts)
         ├── Pandas (Data manipulation)
         ├── NumPy (Calculations)
         └── Requests (HTTP client)
```

### Backend Layer
```
┌─────────────────────────────────────┐
│           FastAPI                   │
├─────────────────────────────────────┤
│ • Async Python web framework        │
│ • Automatic API docs (Swagger)      │
│ • Type validation (Pydantic)        │
│ • High performance (Uvicorn)        │
└─────────────────────────────────────┘
         │
         ├── SQLAlchemy (ORM)
         ├── Passlib (Password hashing)
         ├── Python-JOSE (JWT tokens)
         └── CORS Middleware
```

### Data Layer
```
┌─────────────────────────────────────┐
│         SQLite Database             │
├─────────────────────────────────────┤
│ • Lightweight, file-based           │
│ • No separate server needed         │
│ • ACID compliant                    │
│ • Perfect for development           │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│       Google Gemini AI              │
├─────────────────────────────────────┤
│ • Vision + Language model           │
│ • Image understanding               │
│ • Structured output (JSON)          │
│ • Fast inference                    │
└─────────────────────────────────────┘
```

## Security Architecture

```
┌─────────────────────────────────────┐
│         Security Layers             │
├─────────────────────────────────────┤
│                                     │
│  1. Password Hashing                │
│     • bcrypt algorithm              │
│     • Salt rounds: 12               │
│     • Never store plain text        │
│                                     │
│  2. CORS Protection                 │
│     • Configured origins            │
│     • Credential handling           │
│     • Method restrictions           │
│                                     │
│  3. API Key Security                │
│     • Environment variables         │
│     • .env files (gitignored)       │
│     • Never hardcoded               │
│                                     │
│  4. Input Validation                │
│     • Pydantic schemas              │
│     • Type checking                 │
│     • Sanitization                  │
│                                     │
└─────────────────────────────────────┘
```

## Deployment Architecture (Future)

```
┌─────────────────────────────────────────────────────────┐
│                    Production Setup                      │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  Frontend (Streamlit Cloud / Heroku)                    │
│      ↓                                                   │
│  Load Balancer (Nginx)                                  │
│      ↓                                                   │
│  Backend (AWS EC2 / Google Cloud Run)                   │
│      ↓                                                   │
│  Database (PostgreSQL / Cloud SQL)                      │
│                                                          │
│  + Redis (Caching)                                      │
│  + CDN (Static assets)                                  │
│  + SSL/TLS (HTTPS)                                      │
│  + JWT Authentication                                   │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

## Port Allocation

| Service | Port | Protocol | Purpose |
|---------|------|----------|---------|
| Fitness Backend | 8000 | HTTP | REST API for user management |
| NutriScan Backend | 8001 | HTTP | REST API for food analysis |
| NutriScan Frontend | 8501 | HTTP | Standalone food scanner UI |
| FitVerse Frontend | 8502 | HTTP | Main fitness app UI |

## File Structure

```
milestone 4/
│
├── frontend/
│   ├── fitness.py                    # Original standalone app
│   └── fitness_integrated.py         # ✨ NEW: Integrated with backend
│
├── backend/
│   ├── main.py                       # FastAPI app with CORS
│   ├── database.py                   # SQLAlchemy setup
│   ├── models.py                     # Database models
│   ├── schemas.py                    # Pydantic schemas
│   ├── auth.py                       # Auth utilities
│   ├── logic.py                      # Business logic
│   ├── requirements.txt              # Backend dependencies
│   ├── fitness.db                    # SQLite database (auto-generated)
│   └── routers/
│       ├── auth_routes.py            # /auth endpoints
│       ├── profile_routes.py         # /profile endpoints
│       ├── weight_routes.py          # /weight endpoints
│       └── plan_routes.py            # /plan endpoints
│
├── nutri ai/
│   ├── app_integrated.py             # Streamlit frontend
│   ├── api.py                        # FastAPI backend with CORS
│   ├── .env                          # GEMINI_API_KEY
│   └── venv/                         # Virtual environment
│
├── start_all.sh                      # ✨ Launch all services
├── stop_all.sh                       # ✨ Stop all services
├── requirements.txt                  # ✨ All dependencies
├── README.md                         # ✨ Full documentation
├── QUICKSTART.md                     # ✨ Quick start guide
└── ARCHITECTURE.md                   # ✨ This file
```

---

**Legend:**
- ✨ = Newly created/enhanced files
- → = Data flow direction
- ◄─ = Bidirectional communication
