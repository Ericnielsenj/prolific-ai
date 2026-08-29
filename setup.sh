#!/bin/bash

# Prolific AI - Automated Setup Script
# This script creates the complete project structure for Prolific AI

set -e

echo "🚀 Starting Prolific AI Setup..."
echo ""

# Create directory structure
echo "📁 Creating directory structure..."
mkdir -p backend/src/{routes,config,controllers,models,middleware,utils}
mkdir -p frontend/src/{components,pages,hooks,store,services,utils}
mkdir -p docs
mkdir -p .github/workflows

echo "✅ Directories created"
echo ""

# Backend files
echo "📝 Creating backend files..."

# Backend package.json
cat > backend/package.json << 'EOF'
{
  "name": "prolific-ai-backend",
  "version": "1.0.0",
  "description": "Backend API for Prolific AI video generation and TikTok automation",
  "main": "src/index.js",
  "scripts": {
    "start": "node src/index.js",
    "dev": "nodemon src/index.js",
    "test": "jest",
    "lint": "eslint src"
  },
  "dependencies": {
    "express": "^4.18.2",
    "dotenv": "^16.0.3",
    "jsonwebtoken": "^9.0.0",
    "bcryptjs": "^2.4.3",
    "pg": "^8.9.0",
    "axios": "^1.3.2",
    "bull": "^4.10.4",
    "redis": "^4.6.5",
    "fluent-ffmpeg": "^2.1.2",
    "multer": "^1.4.5-lts.1",
    "aws-sdk": "^2.1.0",
    "joi": "^17.9.1",
    "cors": "^2.8.5",
    "helmet": "^7.0.0",
    "morgan": "^1.10.0"
  },
  "devDependencies": {
    "nodemon": "^2.0.20",
    "jest": "^29.5.0",
    "eslint": "^8.36.0"
  }
}
EOF

# Backend .env.example
cat > backend/.env.example << 'EOF'
# Server Configuration
PORT=5000
NODE_ENV=development

# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=prolific_ai
DB_USER=postgres
DB_PASSWORD=your_password
DB_URL=postgresql://postgres:your_password@localhost:5432/prolific_ai

# JWT
JWT_SECRET=your_jwt_secret_key_change_this
JWT_EXPIRE=7d

# TikTok API
TIKTOK_CLIENT_ID=your_tiktok_client_id
TIKTOK_CLIENT_SECRET=your_tiktok_client_secret
TIKTOK_REDIRECT_URI=http://localhost:5000/api/auth/tiktok/callback

# AWS S3
AWS_REGION=us-east-1
AWS_ACCESS_KEY_ID=your_aws_key
AWS_SECRET_ACCESS_KEY=your_aws_secret
AWS_S3_BUCKET=prolific-ai-videos

# Redis
REDIS_URL=redis://localhost:6379

# OpenAI (for AI script generation)
OPENAI_API_KEY=your_openai_api_key

# ElevenLabs (for AI voice generation)
ELEVENLABS_API_KEY=your_elevenlabs_api_key

# Frontend URL
FRONTEND_URL=http://localhost:3000

# Email Configuration (for notifications)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your_email@gmail.com
SMTP_PASSWORD=your_app_password
EOF

# Backend main index.js
cat > backend/src/index.js << 'EOF'
const express = require('express');
const dotenv = require('dotenv');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');

// Load environment variables
dotenv.config();

const app = express();

// Middleware
app.use(helmet());
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:3000',
  credentials: true
}));
app.use(morgan('combined'));
app.use(express.json({ limit: '50mb' }));
app.use(express.urlencoded({ limit: '50mb', extended: true }));

// Routes (to be implemented)
app.use('/api/auth', require('./routes/auth'));
app.use('/api/videos', require('./routes/videos'));
app.use('/api/social', require('./routes/social'));
app.use('/api/schedules', require('./routes/schedules'));
app.use('/api/analytics', require('./routes/analytics'));

// Health check
app.get('/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date() });
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({
    error: 'Internal Server Error',
    message: process.env.NODE_ENV === 'development' ? err.message : undefined
  });
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`✅ Server running on port ${PORT}`);
  console.log(`Environment: ${process.env.NODE_ENV}`);
});

module.exports = app;
EOF

# Backend routes
cat > backend/src/routes/auth.js << 'EOF'
const express = require('express');
const router = express.Router();

// User registration
router.post('/register', (req, res) => {
  // TODO: Implement user registration
  res.json({ message: 'Register endpoint' });
});

// User login
router.post('/login', (req, res) => {
  // TODO: Implement user login
  res.json({ message: 'Login endpoint' });
});

// TikTok OAuth callback
router.get('/tiktok/callback', (req, res) => {
  // TODO: Implement TikTok OAuth handling
  res.json({ message: 'TikTok callback endpoint' });
});

// Refresh token
router.post('/refresh-token', (req, res) => {
  // TODO: Implement token refresh
  res.json({ message: 'Refresh token endpoint' });
});

module.exports = router;
EOF

cat > backend/src/routes/videos.js << 'EOF'
const express = require('express');
const router = express.Router();

// Create video from text description
router.post('/create', (req, res) => {
  // TODO: Implement video creation
  res.json({ message: 'Create video endpoint' });
});

// Get user's videos
router.get('/', (req, res) => {
  // TODO: Implement get videos list
  res.json({ message: 'Get videos endpoint' });
});

// Get video details
router.get('/:videoId', (req, res) => {
  // TODO: Implement get video details
  res.json({ message: 'Get video details endpoint' });
});

// Delete video
router.delete('/:videoId', (req, res) => {
  // TODO: Implement delete video
  res.json({ message: 'Delete video endpoint' });
});

module.exports = router;
EOF

cat > backend/src/routes/social.js << 'EOF'
const express = require('express');
const router = express.Router();

// Post video to TikTok
router.post('/tiktok/post', (req, res) => {
  // TODO: Implement TikTok posting
  res.json({ message: 'Post to TikTok endpoint' });
});

// Get connected social accounts
router.get('/accounts', (req, res) => {
  // TODO: Implement get connected accounts
  res.json({ message: 'Get social accounts endpoint' });
});

// Disconnect social account
router.delete('/accounts/:platform', (req, res) => {
  // TODO: Implement disconnect account
  res.json({ message: 'Disconnect account endpoint' });
});

module.exports = router;
EOF

cat > backend/src/routes/schedules.js << 'EOF'
const express = require('express');
const router = express.Router();

// Create scheduled post
router.post('/create', (req, res) => {
  // TODO: Implement create schedule
  res.json({ message: 'Create schedule endpoint' });
});

// Get user's schedules
router.get('/', (req, res) => {
  // TODO: Implement get schedules
  res.json({ message: 'Get schedules endpoint' });
});

// Update schedule
router.put('/:scheduleId', (req, res) => {
  // TODO: Implement update schedule
  res.json({ message: 'Update schedule endpoint' });
});

// Delete schedule
router.delete('/:scheduleId', (req, res) => {
  // TODO: Implement delete schedule
  res.json({ message: 'Delete schedule endpoint' });
});

module.exports = router;
EOF

cat > backend/src/routes/analytics.js << 'EOF'
const express = require('express');
const router = express.Router();

// Get video analytics
router.get('/videos/:videoId', (req, res) => {
  // TODO: Implement get video analytics
  res.json({ message: 'Get video analytics endpoint' });
});

// Get overall analytics
router.get('/overview', (req, res) => {
  // TODO: Implement get overall analytics
  res.json({ message: 'Get overall analytics endpoint' });
});

module.exports = router;
EOF

# Backend config
cat > backend/src/config/database.js << 'EOF'
const { Pool } = require('pg');

const pool = new Pool({
  connectionString: process.env.DB_URL,
  ssl: process.env.NODE_ENV === 'production' ? { rejectUnauthorized: false } : false
});

pool.on('error', (err) => {
  console.error('Unexpected error on idle client', err);
});

module.exports = pool;
EOF

cat > backend/src/config/redis.js << 'EOF'
const redis = require('redis');

const client = redis.createClient({
  url: process.env.REDIS_URL || 'redis://localhost:6379'
});

client.on('error', (err) => {
  console.error('Redis Client Error', err);
});

client.connect();

module.exports = client;
EOF

# Backend Dockerfile
cat > backend/Dockerfile << 'EOF'
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 5000

CMD ["npm", "start"]
EOF

echo "✅ Backend files created"
echo ""

# Frontend files
echo "📝 Creating frontend files..."

# Frontend package.json
cat > frontend/package.json << 'EOF'
{
  "name": "prolific-ai-frontend",
  "version": "1.0.0",
  "description": "Frontend dashboard for Prolific AI video generation and TikTok automation",
  "private": true,
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "react-router-dom": "^6.9.0",
    "axios": "^1.3.2",
    "zustand": "^4.3.6",
    "react-hot-toast": "^2.4.0",
    "recharts": "^2.5.0",
    "date-fns": "^2.29.3",
    "react-icons": "^4.8.0",
    "tailwindcss": "^3.2.7"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^3.1.0",
    "vite": "^4.2.0"
  },
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview",
    "lint": "eslint src"
  }
}
EOF

# Frontend .env.example
cat > frontend/.env.example << 'EOF'
VITE_API_URL=http://localhost:5000/api
VITE_APP_NAME=Prolific AI
EOF

# Frontend main.jsx
cat > frontend/src/main.jsx << 'EOF'
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'
import './index.css'

ReactDOM.createRoot(document.getElementById('root')).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>,
)
EOF

# Frontend App.jsx
cat > frontend/src/App.jsx << 'EOF'
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom'
import { Toaster } from 'react-hot-toast'

// Pages (to be created)
const Home = () => <div className="p-8">Home Page</div>
const Dashboard = () => <div className="p-8">Dashboard</div>
const VideoCreator = () => <div className="p-8">Video Creator</div>
const Analytics = () => <div className="p-8">Analytics</div>

function App() {
  return (
    <Router>
      <Toaster position="top-right" />
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/dashboard" element={<Dashboard />} />
        <Route path="/create" element={<VideoCreator />} />
        <Route path="/analytics" element={<Analytics />} />
      </Routes>
    </Router>
  )
}

export default App
EOF

# Frontend index.css
cat > frontend/src/index.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;

body {
  margin: 0;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen',
    'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue',
    sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}
EOF

# Frontend index.html
cat > frontend/index.html << 'EOF'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/vite.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Prolific AI - AI-Powered Video Generation</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.jsx"></script>
  </body>
</html>
EOF

# Frontend vite.config.js
cat > frontend/vite.config.js << 'EOF'
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    proxy: {
      '/api': {
        target: 'http://localhost:5000',
        changeOrigin: true
      }
    }
  }
})
EOF

# Frontend tailwind.config.js
cat > frontend/tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
EOF

echo "✅ Frontend files created"
echo ""

# Configuration files
echo "📝 Creating configuration files..."

# docker-compose.yml
cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  postgres:
    image: postgres:15-alpine
    environment:
      POSTGRES_DB: prolific_ai
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data

  redis:
    image: redis:7-alpine
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data

  backend:
    build: ./backend
    ports:
      - "5000:5000"
    environment:
      - NODE_ENV=development
      - DB_URL=postgresql://postgres:postgres@postgres:5432/prolific_ai
      - REDIS_URL=redis://redis:6379
    depends_on:
      - postgres
      - redis
    volumes:
      - ./backend:/app

  frontend:
    build: ./frontend
    ports:
      - "3000:3000"
    depends_on:
      - backend
    volumes:
      - ./frontend:/app

volumes:
  postgres_data:
  redis_data:
EOF

# .gitignore
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Environment variables
.env
.env.local
.env.*.local

# IDE
.vscode/
.idea/
*.swp
*.swo
*~
.DS_Store

# Build output
dist/
build/
.next/

# Logs
logs/
*.log

# OS
.DS_Store
Thumbs.db

# Database
*.sql
*.db

# Videos and media
*.mp4
*.mov
*.avi
EOF

# CI/CD pipeline
cat > .github/workflows/ci.yml << 'EOF'
name: CI/CD Pipeline

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
      - name: Install backend dependencies
        run: cd backend && npm install
      - name: Lint backend
        run: cd backend && npm run lint
      - name: Install frontend dependencies
        run: cd frontend && npm install
      - name: Build frontend
        run: cd frontend && npm run build
EOF

echo "✅ Configuration files created"
echo ""

# Documentation
echo "📝 Creating documentation..."

cat > docs/API.md << 'EOF'
# Prolific AI API Documentation

## Overview
This document outlines the API endpoints for the Prolific AI backend.

## Base URL
\`\`\`
http://localhost:5000/api
\`\`\`

## Authentication
All endpoints require JWT authentication (except auth endpoints).

\`\`\`
Authorization: Bearer {token}
\`\`\`

## Endpoints

### Authentication
- \`POST /auth/register\` - Register new user
- \`POST /auth/login\` - Login user
- \`GET /auth/tiktok/callback\` - TikTok OAuth callback
- \`POST /auth/refresh-token\` - Refresh JWT token

### Videos
- \`POST /videos/create\` - Create video from description
- \`GET /videos\` - Get user's videos
- \`GET /videos/:videoId\` - Get video details
- \`DELETE /videos/:videoId\` - Delete video

### Social Media
- \`POST /social/tiktok/post\` - Post video to TikTok
- \`GET /social/accounts\` - Get connected accounts
- \`DELETE /social/accounts/:platform\` - Disconnect account

### Schedules
- \`POST /schedules/create\` - Create scheduled post
- \`GET /schedules\` - Get user's schedules
- \`PUT /schedules/:scheduleId\` - Update schedule
- \`DELETE /schedules/:scheduleId\` - Delete schedule

### Analytics
- \`GET /analytics/videos/:videoId\` - Get video analytics
- \`GET /analytics/overview\` - Get overall analytics
EOF

cat > docs/DATABASE_SCHEMA.md << 'EOF'
# Database Schema

## Tables

### users
\`\`\`sql
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  username VARCHAR(255) UNIQUE NOT NULL,
  first_name VARCHAR(255),
  last_name VARCHAR(255),
  avatar_url VARCHAR(255),
  plan VARCHAR(50) DEFAULT 'free',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
\`\`\`

### videos
\`\`\`sql
CREATE TABLE videos (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  title VARCHAR(255) NOT NULL,
  description TEXT,
  script TEXT,
  status VARCHAR(50) DEFAULT 'processing',
  duration INTEGER,
  video_url VARCHAR(255),
  thumbnail_url VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
\`\`\`

### social_accounts
\`\`\`sql
CREATE TABLE social_accounts (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  platform VARCHAR(50) NOT NULL,
  platform_user_id VARCHAR(255),
  access_token TEXT,
  refresh_token TEXT,
  token_expires_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
\`\`\`

### scheduled_posts
\`\`\`sql
CREATE TABLE scheduled_posts (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  video_id INTEGER NOT NULL REFERENCES videos(id),
  platform VARCHAR(50) NOT NULL,
  scheduled_time TIMESTAMP NOT NULL,
  status VARCHAR(50) DEFAULT 'pending',
  posted_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
\`\`\`

### analytics
\`\`\`sql
CREATE TABLE analytics (
  id SERIAL PRIMARY KEY,
  video_id INTEGER NOT NULL REFERENCES videos(id),
  platform VARCHAR(50) NOT NULL,
  views INTEGER DEFAULT 0,
  likes INTEGER DEFAULT 0,
  shares INTEGER DEFAULT 0,
  comments INTEGER DEFAULT 0,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
\`\`\`
EOF

echo "✅ Documentation created"
echo ""

# Create README
cat > README.md << 'EOF'
# Prolific AI 🎬

**AI-Powered Video Generation & TikTok Automation Platform**

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Node.js](https://img.shields.io/badge/node.js-%3E%3D18-brightgreen)
![React](https://img.shields.io/badge/react-%3E%3D18-blue)

## Overview

Prolific AI is an all-in-one platform that enables users to:
- 🎥 **Generate videos** from simple text descriptions
- 📱 **Post directly to TikTok** with one click
- ⏰ **Schedule posts** for optimal engagement
- 📊 **Track analytics** and performance metrics
- 🎨 **Customize content** with templates and styles

## Features

### Phase 1 (MVP)
- User authentication and dashboard
- Video generation from text descriptions
- Short-form video support (30-60 seconds)
- Single platform posting (TikTok)
- Basic scheduling

### Phase 2 (Enhanced)
- Multiple video types (shorts, stories, long-form)
- AI script generation from descriptions
- Template library
- Multi-platform posting
- Advanced scheduling with timing
- Basic analytics

### Phase 3 (Advanced)
- Real-time posting with complex scheduling
- Detailed analytics dashboard
- Video editing interface
- Watermarking & branding
- Batch video creation
- AI-powered recommendations

## Tech Stack

**Backend:**
- Node.js & Express
- PostgreSQL
- Redis (job queue)
- AWS S3 (video storage)

**Frontend:**
- React & React Router
- Tailwind CSS
- Zustand (state management)
- Vite (build tool)

**Video Generation:**
- FFmpeg
- OpenAI API (script generation)
- ElevenLabs API (voice generation)

## Getting Started

### Prerequisites
- Node.js 18+
- Docker & Docker Compose
- PostgreSQL 15+
- Redis 7+
- FFmpeg

### Local Development

1. **Clone the repository**
\`\`\`bash
git clone https://github.com/Ericnielsenj/prolific-ai.git
cd prolific-ai
\`\`\`

2. **Setup environment variables**
\`\`\`bash
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
\`\`\`

3. **Start with Docker Compose**
\`\`\`bash
docker-compose up -d
\`\`\`

4. **Backend runs on:** http://localhost:5000
5. **Frontend runs on:** http://localhost:3000

### Manual Setup (without Docker)

**Backend:**
\`\`\`bash
cd backend
npm install
npm run dev
\`\`\`

**Frontend:**
\`\`\`bash
cd frontend
npm install
npm run dev
\`\`\`

## Project Structure

\`\`\`
prolific-ai/
├── backend/
│   ├── src/
│   │   ├── routes/
│   │   ├── config/
│   │   ├── controllers/
│   │   ├── models/
│   │   └── index.js
│   ├── package.json
│   └── Dockerfile
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── hooks/
│   │   ├── store/
│   │   └── App.jsx
│   ├── package.json
│   └── vite.config.js
├── docs/
│   ├── API.md
│   └── DATABASE_SCHEMA.md
├── docker-compose.yml
└── README.md
\`\`\`

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (\`git checkout -b feature/amazing-feature\`)
3. Commit changes (\`git commit -m 'Add amazing feature'\`)
4. Push to branch (\`git push origin feature/amazing-feature\`)
5. Open a Pull Request

## License

This project is licensed under the MIT License

## Support

For support, email support@prolific-ai.com or open an issue on GitHub.

---

**Made with ❤️ by the Prolific AI Team**
EOF

echo "✅ README created"
echo ""
echo "=================================="
echo "✅ Setup Complete!"
echo "=================================="
echo ""
echo "Next steps:"
echo "1. cd backend && npm install"
echo "2. cd ../frontend && npm install"
echo "3. Copy .env.example to .env files and add your API keys"
echo "4. docker-compose up -d (to start services)"
echo ""
echo "Backend: http://localhost:5000"
echo "Frontend: http://localhost:3000"
echo ""
