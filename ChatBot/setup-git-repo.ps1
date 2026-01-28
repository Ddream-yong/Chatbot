# Git Repository Setup Script

Write-Host "=== Git Repository Setup ===" -ForegroundColor Cyan
Write-Host ""

# Check Git installation
Write-Host "[1/4] Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Git is installed: $gitVersion" -ForegroundColor Green
    } else {
        Write-Host "  Git is not installed or not in PATH." -ForegroundColor Red
        Write-Host "  Please install Git and restart PowerShell." -ForegroundColor Yellow
        Write-Host "  Run: .\install-git.ps1" -ForegroundColor Cyan
        exit 1
    }
} catch {
    Write-Host "  Git is not installed or not in PATH." -ForegroundColor Red
    Write-Host "  Please install Git and restart PowerShell." -ForegroundColor Yellow
    Write-Host "  Run: .\install-git.ps1" -ForegroundColor Cyan
    exit 1
}

Write-Host ""

# Check if .git exists
Write-Host "[2/4] Checking Git repository..." -ForegroundColor Yellow
if (Test-Path ".git") {
    Write-Host "  Git repository already initialized." -ForegroundColor Green
} else {
    Write-Host "  Initializing Git repository..." -ForegroundColor Gray
    git init
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Git repository initialized successfully." -ForegroundColor Green
    } else {
        Write-Host "  Failed to initialize Git repository." -ForegroundColor Red
        exit 1
    }
}

Write-Host ""

# Add files
Write-Host "[3/4] Adding files to Git..." -ForegroundColor Yellow
git add .
if ($LASTEXITCODE -eq 0) {
    $status = git status --short
    if ($status) {
        Write-Host "  Files added successfully." -ForegroundColor Green
        git status --short | ForEach-Object { Write-Host "    $_" -ForegroundColor Gray }
    } else {
        Write-Host "  No new files to add (all files already committed)." -ForegroundColor Gray
    }
} else {
    Write-Host "  Failed to add files." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Commit
Write-Host "[4/4] Creating commit..." -ForegroundColor Yellow
$hasChanges = git diff --cached --quiet 2>&1
if ($LASTEXITCODE -ne 0) {
    git commit -m "Initial commit: News Search AI Chatbot with Supabase"
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Commit created successfully!" -ForegroundColor Green
    } else {
        Write-Host "  Failed to create commit." -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "  No changes to commit." -ForegroundColor Gray
}

Write-Host ""
Write-Host "=== Setup Complete ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Create a repository on GitHub: https://github.com/new" -ForegroundColor White
Write-Host "  2. After creating, run these commands:" -ForegroundColor White
Write-Host "     git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git" -ForegroundColor Cyan
Write-Host "     git branch -M main" -ForegroundColor Cyan
Write-Host "     git push -u origin main" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to exit"
