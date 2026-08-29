# Phase 2: User Authentication - Implementation Guide

## Overview
Phase 2 implements complete user authentication with registration, login, profile management, and JWT token handling.

## Backend Components

### 1. **Middleware**
- `auth.js` - JWT verification middleware for protected routes
- `validation.js` - Input validation schemas using Joi

### 2. **Models**
- `User.js` - Database model with methods for user operations
  - `create()` - Register new user
  - `findByEmail()` - Find user by email
  - `findByUsername()` - Find user by username
  - `findById()` - Get user by ID
  - `updateProfile()` - Update user profile
  - `hashPassword()` - Hash passwords with bcryptjs
  - `verifyPassword()` - Verify password against hash

### 3. **Controllers**
- `AuthController.js` - Handles all auth operations
  - `register()` - User registration with validation
  - `login()` - User login with JWT generation
  - `refreshToken()` - Refresh access token
  - `getProfile()` - Get authenticated user's profile
  - `updateProfile()` - Update user profile

### 4. **Routes**
- Updated `auth.js` with:
  - `POST /auth/register` - Register new user
  - `POST /auth/login` - Login user
  - `POST /auth/refresh-token` - Refresh token
  - `GET /auth/profile` - Get profile (protected)
  - `PUT /auth/profile` - Update profile (protected)

### 5. **Database**
- `database/init.sql` - SQL script to initialize all tables with indexes

## Frontend Components

### 1. **State Management**
- `store/authStore.js` - Zustand store for auth state
  - User data management
  - Token storage and refresh
  - Login/Register/Logout methods
  - Profile operations

### 2. **API Service**
- `services/apiClient.js` - Axios client with interceptors
  - Automatic token injection
  - Token refresh on 401
  - Automatic logout on failed refresh

### 3. **Pages**
- `pages/Login.jsx` - Login form with beautiful UI
- `pages/Register.jsx` - Registration form with validation
- `pages/Dashboard.jsx` - Protected dashboard showing user info

### 4. **Components**
- `components/ProtectedRoute.jsx` - Route guard for authenticated pages

### 5. **App Routing**
- Updated `App.jsx` with:
  - Public routes (login, register)
  - Protected routes (dashboard)
  - Auto-refresh token on app load
  - Redirect based on auth state

## Key Features

✅ **User Registration**
- Email and username validation
- Password hashing with bcryptjs
- Duplicate prevention
- Automatic login after registration

✅ **User Login**
- Email/password authentication
- JWT token generation
- Persistent session with localStorage

✅ **Token Management**
- Access token expiration (7 days by default)
- Refresh token (30 days)
- Automatic token refresh on 401
- Secure token storage

✅ **Profile Management**
- Get user profile
- Update profile (name, avatar)
- Profile data in JWT for quick access

✅ **Security**
- Password hashing with bcryptjs
- JWT verification on every request
- Protected routes on frontend
- CORS enabled
- Helmet security headers

## Database Schema

### Users Table
- id (Primary Key)
- email (Unique)
- password_hash
- username (Unique)
- first_name
- last_name
- avatar_url
- plan (default: 'free')
- created_at
- updated_at

## Environment Variables

```env
# JWT Configuration
JWT_SECRET=your_secret_key_here
JWT_EXPIRE=7d

# Database
DB_URL=postgresql://user:password@localhost:5432/prolific_ai

# Frontend
VITE_API_URL=http://localhost:5000/api
```

## Testing the Authentication Flow

### 1. **Setup Database**
```bash
# In PostgreSQL
psql -U postgres
\c prolific_ai
\i backend/database/init.sql
```

### 2. **Start Backend**
```bash
cd backend
npm install
npm run dev
```

### 3. **Start Frontend**
```bash
cd frontend
npm install
npm run dev
```

### 4. **Test Registration**
```bash
POST http://localhost:5000/api/auth/register
{
  "email": "user@example.com",
  "username": "testuser",
  "password": "password123",
  "firstName": "John",
  "lastName": "Doe"
}
```

### 5. **Test Login**
```bash
POST http://localhost:5000/api/auth/login
{
  "email": "user@example.com",
  "password": "password123"
}
```

### 6. **Test Protected Route**
```bash
GET http://localhost:5000/api/auth/profile
Headers: Authorization: Bearer {accessToken}
```

## Next Phase

Phase 3 will implement:
- Video generation engine
- AI script generation
- FFmpeg integration
- Video processing and storage

---

## File Structure

```
backend/
├── src/
│   ├── middleware/
│   │   ├── auth.js
│   │   └── validation.js
│   ├── models/
│   │   └── User.js
│   ├── controllers/
│   │   └── AuthController.js
│   ├── routes/
│   │   └── auth.js (updated)
│   └── utils/
│       └── tokenUtils.js
├── database/
│   └── init.sql
└── src/index.js (main server)

frontend/
├── src/
│   ├── store/
│   │   └── authStore.js
│   ├── services/
│   │   └── apiClient.js
│   ├── pages/
│   │   ├── Login.jsx
│   │   ├── Register.jsx
│   │   └── Dashboard.jsx
│   ├── components/
│   │   └── ProtectedRoute.jsx
│   ├── App.jsx (updated)
│   └── main.jsx
```
