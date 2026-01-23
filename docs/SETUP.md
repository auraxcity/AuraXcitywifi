# Setup Guide

## Prerequisites

Before setting up AuraX City Wifi, ensure you have the following installed:

1. **Git** - [Download Git for Windows](https://git-scm.com/download/win)
2. **Node.js** (v18 or higher) - [Download Node.js](https://nodejs.org/)
3. **Docker Desktop** - [Download Docker Desktop](https://www.docker.com/products/docker-desktop)
4. **PostgreSQL** (optional, if not using Docker) - [Download PostgreSQL](https://www.postgresql.org/download/)
5. **Redis** (optional, if not using Docker) - [Download Redis](https://redis.io/download)

## Initial Setup

### 1. Install Git (if not already installed)

Download and install Git from: https://git-scm.com/download/win

After installation, restart your terminal/PowerShell.

### 2. Initialize Git Repository

Navigate to the project directory:

```powershell
cd "$env:USERPROFILE\Desktop\AuraXcitywifi"
```

Run the setup script:

```powershell
.\setup-git.ps1
```

Or manually initialize:

```powershell
git init
git add .
git commit -m "Initial commit: AuraX City Wifi platform"
```

### 3. Create GitHub Repository

1. Go to [GitHub](https://github.com) and sign in
2. Click "New repository"
3. Name it: `AuraXcitywifi`
4. Choose public or private
5. **Don't** initialize with README (we already have one)
6. Click "Create repository"

### 4. Connect Local Repository to GitHub

```powershell
# Add remote (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/AuraXcitywifi.git

# Or if using SSH
git remote add origin git@github.com:YOUR_USERNAME/AuraXcitywifi.git

# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

### 5. Install Dependencies

```powershell
# Install root dependencies
npm install

# Install backend dependencies
cd backend
npm install
cd ..

# Install frontend dependencies
cd frontend
npm install
cd ..
```

### 6. Configure Environment Variables

1. Copy the example environment file:
   ```powershell
   # Note: .env.example might be blocked, create .env manually
   ```

2. Create `.env` file in the root directory with your configuration:
   ```env
   NODE_ENV=development
   DATABASE_URL=postgresql://postgres:postgres@localhost:5432/aurax_citywifi
   REDIS_URL=redis://localhost:6379
   JWT_SECRET=your-secret-key-here
   # ... add other variables as needed
   ```

### 7. Start Services with Docker

```powershell
# Start all services (PostgreSQL, Redis, etc.)
docker-compose up -d

# Check if services are running
docker-compose ps

# View logs
docker-compose logs -f
```

### 8. Run Database Migrations

```powershell
cd backend
npm run migrate
cd ..
```

### 9. Start Development Servers

```powershell
# Start both backend and frontend
npm run dev

# Or start them separately:
# Backend: npm run dev:backend
# Frontend: npm run dev:frontend
```

## Verification

1. **Backend API**: http://localhost:8000/health
2. **Frontend**: http://localhost:3000
3. **Database**: Check with `docker-compose ps`

## Troubleshooting

### Git not found
- Ensure Git is installed and added to PATH
- Restart terminal after installation
- Try using full path: `"C:\Program Files\Git\cmd\git.exe"`

### Port already in use
- Change ports in `docker-compose.yml` or `.env`
- Stop conflicting services

### Database connection errors
- Ensure PostgreSQL container is running: `docker-compose ps`
- Check database credentials in `.env`
- Verify network connectivity

## Next Steps

- Read [ARCHITECTURE.md](./ARCHITECTURE.md) for system design
- Check [CONTRIBUTING.md](../CONTRIBUTING.md) for development guidelines
- Set up your IDE with recommended extensions
- Configure your MikroTik router for integration