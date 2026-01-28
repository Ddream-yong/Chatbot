# GitHub Upload Automation Script

Write-Host "=== GitHub Upload Automation ===" -ForegroundColor Cyan
Write-Host ""

# Check Git installation
Write-Host "[1/5] Checking Git installation..." -ForegroundColor Yellow
$gitInstalled = $false
try {
    $gitVersion = git --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  $gitVersion" -ForegroundColor Green
        $gitInstalled = $true
    }
} catch {
    $gitInstalled = $false
}

if (-not $gitInstalled) {
    Write-Host "  Git is not installed." -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Git:" -ForegroundColor Yellow
    Write-Host "  https://git-scm.com/download/win" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "After installation, run this script again." -ForegroundColor Yellow
    Read-Host "Press any key to exit"
    exit 1
}

Write-Host ""

# Check Git repository
Write-Host "[2/5] Checking Git repository..." -ForegroundColor Yellow
if (-not (Test-Path ".git")) {
    Write-Host "  Initializing Git repository..." -ForegroundColor Gray
    git init
    Write-Host "  Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "  Git repository already initialized." -ForegroundColor Green
}

Write-Host ""

# Check .gitignore
Write-Host "[3/5] Checking .gitignore..." -ForegroundColor Yellow
if (Test-Path ".gitignore") {
    Write-Host "  .gitignore file found" -ForegroundColor Green
} else {
    Write-Host "  Warning: .gitignore file not found" -ForegroundColor Yellow
}

# Check .env.local
if (Test-Path ".env.local") {
    Write-Host "  Warning: .env.local file found (will be excluded automatically)" -ForegroundColor Yellow
}

Write-Host ""

# Add files
Write-Host "[4/5] Adding files..." -ForegroundColor Yellow
git add .

$status = git status --short 2>&1
if ($status -and $status.Count -gt 0) {
    Write-Host "  Files added:" -ForegroundColor Green
    git status --short | ForEach-Object { Write-Host "    $_" -ForegroundColor Gray }
} else {
    Write-Host "  All files are already committed." -ForegroundColor Green
}

Write-Host ""

# Commit
Write-Host "[5/5] Creating commit..." -ForegroundColor Yellow
$hasChanges = git diff --cached --quiet 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "  No changes to commit." -ForegroundColor Gray
} else {
    git commit -m "Initial commit: News Search AI Chatbot with Supabase"
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Commit created successfully!" -ForegroundColor Green
    } else {
        Write-Host "  Commit failed. Check the error above." -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "=== Next Steps ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Create a repository on GitHub:" -ForegroundColor Yellow
Write-Host "   https://github.com/new" -ForegroundColor Cyan
Write-Host ""
Write-Host "2. After creating the repository, run:" -ForegroundColor Yellow
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git" -ForegroundColor Cyan
Write-Host "   git branch -M main" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host ""
Write-Host "Or use GitHub Desktop for visual upload." -ForegroundColor Gray
Write-Host ""
Read-Host "Press any key to exit"
