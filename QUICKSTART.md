# Quick Start Guide

## 🚀 Get Started in 5 Minutes

### Step 1: Install Git (if needed)
Download from: https://git-scm.com/download/win

### Step 2: Initialize Git Repository
```powershell
cd "$env:USERPROFILE\Desktop\AuraXcitywifi"
.\setup-git.ps1
```

### Step 3: Create GitHub Repository & Push
```powershell
# After creating repo on GitHub:
git remote add origin https://github.com/YOUR_USERNAME/AuraXcitywifi.git
git branch -M main
git push -u origin main
```

### Step 4: Install Dependencies
```powershell
npm install
cd backend && npm install && cd ..
cd frontend && npm install && cd ..
```

### Step 5: Start Development
```powershell
# Start Docker services
docker-compose up -d

# Start development servers
npm run dev
```

## 📁 Project Structure

```
AuraXcitywifi/
├── backend/          # Node.js/Express API
├── frontend/         # Next.js frontend
├── admin/            # Admin dashboard
├── portal/           # Captive portal pages
├── gateway/          # Payment gateway service
├── advertising/      # Advertising platform
├── integration/      # MikroTik integration
├── shared/           # Shared utilities
├── infrastructure/   # Docker, K8s configs
└── docs/             # Documentation
```

## 🔗 Important Links

- **Setup Guide**: [docs/SETUP.md](docs/SETUP.md)
- **Architecture**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- **Deployment**: [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md)

## 🎯 Next Steps

1. Configure environment variables (see `.env.example`)
2. Set up MikroTik router integration
3. Configure payment gateway (Stripe/PayPal)
4. Set up advertising platform
5. Deploy to production

## 💡 Features

✅ Multi-tenant architecture  
✅ MikroTik hotspot integration  
✅ Payment gateway  
✅ Advertising platform  
✅ SaaS-ready  
✅ Production-ready