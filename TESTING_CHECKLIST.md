# ✅ Testing Checklist - FitVerse.ai

## Pre-Launch Checklist

### Environment Setup
- [ ] Python 3.8+ installed
- [ ] pip package manager available
- [ ] All dependencies installed (`pip install -r requirements.txt`)
- [ ] Gemini API key set in `nutri ai/.env`
- [ ] Ports 8000, 8001, 8501, 8502 are free
- [ ] Scripts are executable (`chmod +x start_all.sh stop_all.sh`)

---

## Backend Testing

### Fitness Backend (Port 8000)

#### Startup
- [ ] Backend starts without errors
- [ ] Database file created (`fitness.db`)
- [ ] API docs accessible at http://localhost:8000/docs
- [ ] Health check endpoint responds

#### Authentication Endpoints
- [ ] `POST /auth/register` creates new user
- [ ] `POST /auth/register` rejects duplicate email
- [ ] `POST /auth/register` validates input
- [ ] `POST /auth/login` accepts correct credentials
- [ ] `POST /auth/login` rejects wrong password
- [ ] `POST /auth/login` rejects non-existent user
- [ ] Password is hashed in database (not plain text)

#### Profile Endpoints
- [ ] `POST /profile/{user_id}` creates profile
- [ ] `POST /profile/{user_id}` updates existing profile
- [ ] `GET /profile/{user_id}` returns profile data
- [ ] `GET /profile/{user_id}` returns 404 for non-existent user

#### Weight Endpoints
- [ ] `POST /weight/{user_id}` adds weight entry
- [ ] `POST /weight/{user_id}` validates weight value
- [ ] `POST /weight/{user_id}` sets current date automatically
- [ ] `GET /weight/{user_id}` returns all weight entries
- [ ] `GET /weight/{user_id}` returns empty array for new user
- [ ] Weight entries are sorted by date

#### Plan Endpoints
- [ ] `GET /plan/{user_id}` generates personalized plan
- [ ] Plan includes meal recommendations
- [ ] Plan includes workout suggestions

---

### NutriScan AI Backend (Port 8001)

#### Startup
- [ ] Backend starts without errors
- [ ] Gemini API key loaded from .env
- [ ] API docs accessible at http://localhost:8001/docs
- [ ] Health check endpoint responds

#### Food Analysis Endpoint
- [ ] `POST /analyze-food` works with image only
- [ ] `POST /analyze-food` works with food name only
- [ ] `POST /analyze-food` works with both image and name
- [ ] `POST /analyze-food` works with quantity parameter
- [ ] `POST /analyze-food` validates meal_time
- [ ] `POST /analyze-food` rejects invalid meal_time
- [ ] `POST /analyze-food` handles missing image gracefully
- [ ] Response includes all required fields
- [ ] Nutritional values are realistic
- [ ] Health score is between 0-100
- [ ] Benefits and concerns are arrays

#### Test Endpoint
- [ ] `GET /test` confirms Gemini API works
- [ ] `GET /test` returns success message

#### Models Endpoint
- [ ] `GET /models` lists available models
- [ ] `GET /models` includes gemini-2.5-flash

---

## Frontend Testing

### FitVerse Frontend (Port 8502)

#### Landing Page
- [ ] Page loads without errors
- [ ] Hero section displays correctly
- [ ] Feature cards render
- [ ] "Start Your Journey" button works
- [ ] Footer displays
- [ ] Navigation bar shows

#### Authentication
- [ ] Registration form displays
- [ ] Registration validates empty fields
- [ ] Registration validates email format
- [ ] Registration creates account successfully
- [ ] Registration shows error for duplicate email
- [ ] Login form displays
- [ ] Login validates credentials
- [ ] Login succeeds with correct credentials
- [ ] Login fails with wrong credentials
- [ ] "Back" button returns to landing page

#### Onboarding
- [ ] Step 1/4 displays correctly
- [ ] Step 1/4 saves data to session state
- [ ] "Next Phase" advances to step 2
- [ ] Step 2/4 displays correctly
- [ ] Height/weight inputs accept numbers
- [ ] "Previous Phase" returns to step 1
- [ ] Step 3/4 displays correctly
- [ ] Multi-select works for modalities
- [ ] Step 4/4 displays correctly
- [ ] Pregnancy mode checkbox works
- [ ] "Finalize Calibration" saves to backend
- [ ] "Finalize Calibration" navigates to dashboard
- [ ] Profile data persists in database

#### Dashboard - Overview
- [ ] Welcome message shows user name
- [ ] Current date displays
- [ ] Metric cards show values
- [ ] BMI indicator calculates correctly
- [ ] BMI color matches status
- [ ] Health stats display
- [ ] Weekly workout split shows
- [ ] Current day is highlighted
- [ ] Step chart renders
- [ ] Training load chart renders

#### Dashboard - Meal Plan
- [ ] Page title displays
- [ ] NutriScan info box shows
- [ ] "Launch NutriScan" button present
- [ ] All 5 meal cards render
- [ ] Meal times are correct
- [ ] Macros display for each meal
- [ ] Ingredients list shows

#### Dashboard - Training Hub
- [ ] Page title displays
- [ ] Current day's muscle group shows
- [ ] Three tabs render
- [ ] Warm-up exercises display
- [ ] Main session exercises show
- [ ] Exercise images load
- [ ] Technique instructions visible
- [ ] Cool-down exercises display

#### Dashboard - Analytics
- [ ] Page title displays
- [ ] Performance KPIs show
- [ ] Weight tracker section renders
- [ ] "Add Weight Entry" form displays
- [ ] Weight input accepts numbers
- [ ] "Add Entry" button works
- [ ] Weight chart updates after adding entry
- [ ] Body composition chart renders
- [ ] Micronutrient progress bars display

#### Dashboard - Pregnancy Mode
- [ ] Only visible if enabled in onboarding
- [ ] Trimester information displays
- [ ] Baby development tips show
- [ ] Nutrition recommendations display
- [ ] Safe exercises list

#### Sidebar Navigation
- [ ] Sidebar displays on dashboard
- [ ] FitVerse logo shows
- [ ] All navigation buttons render
- [ ] "Overview" button works
- [ ] "Today's Meal Plan" button works
- [ ] "Training Hub" button works
- [ ] "Health Analytics" button works
- [ ] "Pregnancy Mode" shows if enabled
- [ ] **"🥗 NutriScan AI" button displays**
- [ ] **NutriScan button has green styling**
- [ ] **NutriScan button has glow effect**
- [ ] "Sign Out" button works

#### NutriScan Integration ✨
- [ ] NutriScan button is in sidebar
- [ ] Button is under "Nutrition Tools" section
- [ ] Button has special green gradient
- [ ] Button stands out from other buttons
- [ ] Clicking button shows info message
- [ ] New window/tab opens (if browser allows)
- [ ] NutriScan AI loads in new window
- [ ] Both apps can run simultaneously
- [ ] Returning to FitVerse maintains state

---

### NutriScan AI Frontend (Port 8501)

#### Navigation
- [ ] "Scan Food" button works
- [ ] "History" button works
- [ ] Navigation toggles between pages

#### Scan Food Page
- [ ] Food name input displays
- [ ] Quantity input displays
- [ ] Meal time buttons render
- [ ] All 4 meal times available (Breakfast, Lunch, Dinner, Snack)
- [ ] Meal time selection shows confirmation
- [ ] Image uploader displays
- [ ] Image uploader accepts jpg, jpeg, png
- [ ] Uploaded image preview shows
- [ ] "Analyze Nutrition" button appears after meal selection
- [ ] Analysis works without image (food name only)
- [ ] Analysis works with image only
- [ ] Analysis works with both
- [ ] Loading spinner shows during analysis
- [ ] Results display after analysis

#### Results Display
- [ ] Food name shows
- [ ] Quantity displays
- [ ] Calorie metric card shows
- [ ] Protein metric card shows
- [ ] Carbs metric card shows
- [ ] Fat metric card shows
- [ ] Pie chart renders
- [ ] Pie chart has correct proportions
- [ ] Health metrics card displays
- [ ] Health score shows
- [ ] Health category shows
- [ ] Diet type shows
- [ ] Fiber and sodium display
- [ ] Recommendation card shows
- [ ] Benefits list displays
- [ ] Concerns list displays
- [ ] Results are added to history

#### History Page
- [ ] Total meals count is correct
- [ ] Total calories sum is correct
- [ ] Total quantity sum is correct
- [ ] Average per meal calculates correctly
- [ ] Meal cards display in reverse order (newest first)
- [ ] Each meal card is expandable
- [ ] Expanded card shows all details
- [ ] Metrics display correctly

---

## Integration Testing

### Frontend ↔ Backend Communication
- [ ] Registration sends data to backend
- [ ] Login receives response from backend
- [ ] Profile save sends to backend
- [ ] Weight entry sends to backend
- [ ] Weight history fetches from backend
- [ ] CORS allows cross-origin requests
- [ ] Error messages display for failed requests
- [ ] Loading states show during API calls

### NutriScan Integration
- [ ] Button click triggers window.open
- [ ] New window opens at correct URL (http://localhost:8501)
- [ ] Both apps maintain separate sessions
- [ ] Closing NutriScan doesn't affect FitVerse
- [ ] Can switch between windows freely

### Data Persistence
- [ ] User data persists after page refresh
- [ ] Weight entries persist after page refresh
- [ ] Profile data persists after page refresh
- [ ] Login session maintains (until logout)
- [ ] Database file grows with new data

---

## Cross-Browser Testing

### Chrome
- [ ] All features work
- [ ] Styling renders correctly
- [ ] Charts display properly
- [ ] Pop-ups work

### Firefox
- [ ] All features work
- [ ] Styling renders correctly
- [ ] Charts display properly
- [ ] Pop-ups work

### Safari
- [ ] All features work
- [ ] Styling renders correctly
- [ ] Charts display properly
- [ ] Pop-ups work

### Edge
- [ ] All features work
- [ ] Styling renders correctly
- [ ] Charts display properly
- [ ] Pop-ups work

---

## Performance Testing

### Load Times
- [ ] Landing page loads < 2 seconds
- [ ] Dashboard loads < 3 seconds
- [ ] Charts render < 1 second
- [ ] API responses < 500ms (local)
- [ ] NutriScan analysis < 10 seconds

### Resource Usage
- [ ] CPU usage reasonable during idle
- [ ] Memory usage stable over time
- [ ] No memory leaks detected
- [ ] Database file size reasonable

---

## Security Testing

### Authentication
- [ ] Passwords are hashed in database
- [ ] Cannot access dashboard without login
- [ ] Cannot access other users' data
- [ ] SQL injection attempts fail
- [ ] XSS attempts are sanitized

### API Security
- [ ] CORS is configured correctly
- [ ] API keys not exposed in frontend
- [ ] Environment variables not committed
- [ ] Error messages don't leak sensitive info

---

## Error Handling Testing

### Network Errors
- [ ] Backend offline shows error message
- [ ] Timeout shows appropriate message
- [ ] Connection refused handled gracefully
- [ ] User can retry failed requests

### Validation Errors
- [ ] Empty fields show validation message
- [ ] Invalid email format rejected
- [ ] Negative weight values rejected
- [ ] Invalid meal time rejected
- [ ] File type validation works

### User Errors
- [ ] Wrong password shows clear message
- [ ] Duplicate email shows clear message
- [ ] Non-existent user shows clear message
- [ ] Invalid input shows helpful message

---

## Accessibility Testing

### Keyboard Navigation
- [ ] Tab key navigates through elements
- [ ] Enter key submits forms
- [ ] Escape key closes modals
- [ ] All interactive elements focusable

### Screen Reader
- [ ] Images have alt text
- [ ] Buttons have descriptive labels
- [ ] Form inputs have labels
- [ ] Error messages are announced

### Color Contrast
- [ ] Text readable on backgrounds
- [ ] Buttons have sufficient contrast
- [ ] Links are distinguishable
- [ ] Charts have accessible colors

---

## Documentation Testing

### README.md
- [ ] All links work
- [ ] Code examples are correct
- [ ] Installation steps work
- [ ] API documentation accurate

### QUICKSTART.md
- [ ] Quick start commands work
- [ ] URLs are correct
- [ ] Instructions are clear

### ARCHITECTURE.md
- [ ] Diagrams are accurate
- [ ] Data flows are correct
- [ ] Technology stack is up-to-date

---

## Deployment Testing

### Startup Scripts
- [ ] `start_all.sh` runs without errors
- [ ] All services start successfully
- [ ] Browser opens automatically
- [ ] URLs are displayed correctly
- [ ] PIDs are shown
- [ ] Logs are created

### Shutdown Scripts
- [ ] `stop_all.sh` stops all services
- [ ] Ports are freed
- [ ] Processes are killed
- [ ] Optional log cleanup works

---

## Final Checklist

### Before Release
- [ ] All tests passing
- [ ] No console errors
- [ ] No console warnings (or acceptable)
- [ ] Documentation complete
- [ ] README updated
- [ ] CHANGELOG updated
- [ ] Version number set
- [ ] Git repository clean
- [ ] .env.example created
- [ ] Sensitive data removed

### User Acceptance
- [ ] Feature complete
- [ ] UI polished
- [ ] Performance acceptable
- [ ] No critical bugs
- [ ] User feedback positive

---

## Bug Tracking Template

When you find a bug, document it:

```markdown
### Bug #[NUMBER]

**Title:** [Short description]

**Severity:** Critical / High / Medium / Low

**Steps to Reproduce:**
1. [Step 1]
2. [Step 2]
3. [Step 3]

**Expected Behavior:**
[What should happen]

**Actual Behavior:**
[What actually happens]

**Screenshots:**
[If applicable]

**Environment:**
- OS: [e.g., macOS 14.0]
- Browser: [e.g., Chrome 120]
- Python: [e.g., 3.11]

**Logs:**
```
[Relevant log output]
```

**Status:** Open / In Progress / Fixed / Closed
```

---

## Test Results Summary

After completing all tests, fill this out:

```
Total Tests: ___
Passed: ___
Failed: ___
Skipped: ___

Pass Rate: ___%

Critical Issues: ___
High Priority Issues: ___
Medium Priority Issues: ___
Low Priority Issues: ___

Ready for Production: YES / NO

Notes:
[Any additional comments]
```

---

**Use this checklist to ensure FitVerse.ai is fully tested and production-ready!** ✅
