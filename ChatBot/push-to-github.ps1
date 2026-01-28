# GitHub에 코드 푸시하는 스크립트

Write-Host "=== GitHub 코드 업로드 ===" -ForegroundColor Cyan
Write-Host ""

# Check Git installation
Write-Host "[1/5] Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Git is installed: $gitVersion" -ForegroundColor Green
    } else {
        Write-Host "  Git is not installed or not in PATH." -ForegroundColor Red
        Write-Host "  Please install Git and restart PowerShell." -ForegroundColor Yellow
        Write-Host "  Or use GitHub Desktop instead (recommended)." -ForegroundColor Cyan
        exit 1
    }
} catch {
    Write-Host "  Git is not installed or not in PATH." -ForegroundColor Red
    Write-Host "  Please install Git and restart PowerShell." -ForegroundColor Yellow
    Write-Host "  Or use GitHub Desktop instead (recommended)." -ForegroundColor Cyan
    exit 1
}

Write-Host ""

# Check if .git exists
Write-Host "[2/5] Checking Git repository..." -ForegroundColor Yellow
if (Test-Path ".git") {
    Write-Host "  Git repository found." -ForegroundColor Green
} else {
    Write-Host "  Initializing Git repository..." -ForegroundColor Gray
    git init
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  Failed to initialize Git repository." -ForegroundColor Red
        exit 1
    }
    Write-Host "  Git repository initialized." -ForegroundColor Green
}

Write-Host ""

# Add files
Write-Host "[3/5] Adding files..." -ForegroundColor Yellow
git add .
if ($LASTEXITCODE -eq 0) {
    Write-Host "  Files added successfully." -ForegroundColor Green
} else {
    Write-Host "  Failed to add files." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Check Git user configuration before commit
Write-Host "[3.5/5] Checking Git user configuration..." -ForegroundColor Yellow
$gitUserName = git config --global user.name 2>&1
$gitUserEmail = git config --global user.email 2>&1

if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($gitUserName) -or [string]::IsNullOrWhiteSpace($gitUserEmail)) {
    Write-Host "  Git user information is not configured." -ForegroundColor Yellow
    Write-Host "  Please run: .\setup-git-user.ps1" -ForegroundColor Cyan
    Write-Host "  Or configure manually:" -ForegroundColor Cyan
    Write-Host "    git config --global user.name 'Your Name'" -ForegroundColor White
    Write-Host "    git config --global user.email 'your.email@example.com'" -ForegroundColor White
    Write-Host ""
    Write-Host "Attempting to set default values..." -ForegroundColor Yellow
    git config --global user.name "User" 2>&1 | Out-Null
    git config --global user.email "user@example.com" 2>&1 | Out-Null
    Write-Host "  Default values set. You can change them later with:" -ForegroundColor Gray
    Write-Host "    git config --global user.name 'Your Name'" -ForegroundColor Gray
    Write-Host "    git config --global user.email 'your.email@example.com'" -ForegroundColor Gray
}

Write-Host ""

# Commit
Write-Host "[4/5] Creating commit..." -ForegroundColor Yellow
$hasChanges = git diff --cached --quiet 2>&1
if ($LASTEXITCODE -ne 0) {
    git commit -m "Initial commit: News Search AI Chatbot with Supabase"
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Commit created successfully!" -ForegroundColor Green
    } else {
        Write-Host "  Failed to create commit." -ForegroundColor Red
        Write-Host "  Please configure Git user information:" -ForegroundColor Yellow
        Write-Host "    .\setup-git-user.ps1" -ForegroundColor Cyan
        exit 1
    }
} else {
    Write-Host "  No changes to commit (already committed)." -ForegroundColor Gray
}

Write-Host ""

# Check remote
Write-Host "[5/5] Checking remote repository..." -ForegroundColor Yellow
$remote = git remote get-url origin 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "  Remote repository: $remote" -ForegroundColor Green
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    git branch -M main 2>&1 | Out-Null
    git push -u origin main
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Successfully pushed to GitHub!" -ForegroundColor Green
    } else {
        Write-Host "  Failed to push. Please check:" -ForegroundColor Red
        Write-Host "    1. GitHub repository exists" -ForegroundColor Yellow
        Write-Host "    2. Authentication is set up" -ForegroundColor Yellow
        Write-Host "    3. Repository URL is correct" -ForegroundColor Yellow
    }
} else {
    Write-Host "  No remote repository configured." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To add remote repository, run:" -ForegroundColor Cyan
    Write-Host "  git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git" -ForegroundColor White
    Write-Host "  git branch -M main" -ForegroundColor White
    Write-Host "  git push -u origin main" -ForegroundColor White
}

Write-Host ""
Write-Host "=== Next Steps ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "After pushing to GitHub:" -ForegroundColor Yellow
Write-Host "  1. Go to Vercel dashboard" -ForegroundColor White
Write-Host "  2. Click 'Add New Project'" -ForegroundColor White
Write-Host "  3. Select 'news-chatbot' repository" -ForegroundColor White
Write-Host "  4. Click 'Import'" -ForegroundColor White
Write-Host ""
Read-Host "Press Enter to exit"
