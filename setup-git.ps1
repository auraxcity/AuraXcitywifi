# Git Setup Script for AuraX City Wifi
# This script initializes the git repository and prepares it for pushing

Write-Host "🚀 Setting up Git repository for AuraX City Wifi..." -ForegroundColor Cyan

# Check if git is available
$gitPath = $null
$possiblePaths = @(
    "git",
    "C:\Program Files\Git\cmd\git.exe",
    "C:\Program Files (x86)\Git\cmd\git.exe",
    "$env:LOCALAPPDATA\Programs\Git\cmd\git.exe",
    "$env:ProgramFiles\Git\cmd\git.exe"
)

foreach ($path in $possiblePaths) {
    try {
        if ($path -eq "git") {
            $result = Get-Command git -ErrorAction SilentlyContinue
            if ($result) {
                $gitPath = "git"
                break
            }
        } else {
            if (Test-Path $path) {
                $gitPath = $path
                break
            }
        }
    } catch {
        continue
    }
}

if (-not $gitPath) {
    Write-Host "❌ Git is not found. Please install Git from https://git-scm.com/download/win" -ForegroundColor Red
    Write-Host "After installing Git, run this script again or manually run:" -ForegroundColor Yellow
    Write-Host "  git init" -ForegroundColor Yellow
    Write-Host "  git add ." -ForegroundColor Yellow
    Write-Host "  git commit -m 'Initial commit: AuraX City Wifi platform'" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Found Git at: $gitPath" -ForegroundColor Green

# Initialize repository
Write-Host "📦 Initializing Git repository..." -ForegroundColor Cyan
& $gitPath init

# Add all files
Write-Host "📝 Adding files to staging..." -ForegroundColor Cyan
& $gitPath add .

# Create initial commit
Write-Host "💾 Creating initial commit..." -ForegroundColor Cyan
& $gitPath commit -m "Initial commit: AuraX City Wifi - Production-ready scalable multi-tenant captive portal platform"

Write-Host "✅ Git repository initialized successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Create a repository on GitHub (if not already created)" -ForegroundColor White
Write-Host "2. Add remote: git remote add origin https://github.com/yourusername/AuraXcitywifi.git" -ForegroundColor White
Write-Host "3. Push to GitHub: git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "Or if using GitHub CLI:" -ForegroundColor Yellow
Write-Host "  gh repo create AuraXcitywifi --public --source=. --remote=origin --push" -ForegroundColor White