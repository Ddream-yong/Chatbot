# Git 사용자 정보 설정 스크립트

Write-Host "=== Git 사용자 정보 설정 ===" -ForegroundColor Cyan
Write-Host ""

# Check current Git user config
Write-Host "[1/3] Checking Git user configuration..." -ForegroundColor Yellow
$currentName = git config --global user.name 2>&1
$currentEmail = git config --global user.email 2>&1

if ($LASTEXITCODE -eq 0 -and $currentName -and $currentEmail) {
    Write-Host "  Current Git user name: $currentName" -ForegroundColor Green
    Write-Host "  Current Git user email: $currentEmail" -ForegroundColor Green
    Write-Host ""
    Write-Host "Git user is already configured!" -ForegroundColor Green
    Write-Host "You can proceed with commit." -ForegroundColor Cyan
    exit 0
} else {
    Write-Host "  Git user is not configured." -ForegroundColor Yellow
}

Write-Host ""

# Get user input
Write-Host "[2/3] Setting up Git user information..." -ForegroundColor Yellow
Write-Host ""

# Get user name
$userName = Read-Host "Enter your name (for Git commits)"
if ([string]::IsNullOrWhiteSpace($userName)) {
    Write-Host "  Name cannot be empty. Using default..." -ForegroundColor Yellow
    $userName = "User"
}

# Get user email
$userEmail = Read-Host "Enter your email (for Git commits)"
if ([string]::IsNullOrWhiteSpace($userEmail)) {
    Write-Host "  Email cannot be empty. Using default..." -ForegroundColor Yellow
    $userEmail = "user@example.com"
}

Write-Host ""

# Configure Git
Write-Host "[3/3] Configuring Git..." -ForegroundColor Yellow
git config --global user.name "$userName"
if ($LASTEXITCODE -eq 0) {
    Write-Host "  User name set: $userName" -ForegroundColor Green
} else {
    Write-Host "  Failed to set user name." -ForegroundColor Red
    exit 1
}

git config --global user.email "$userEmail"
if ($LASTEXITCODE -eq 0) {
    Write-Host "  User email set: $userEmail" -ForegroundColor Green
} else {
    Write-Host "  Failed to set user email." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "=== Configuration Complete ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Git user information:" -ForegroundColor Yellow
Write-Host "  Name: $userName" -ForegroundColor White
Write-Host "  Email: $userEmail" -ForegroundColor White
Write-Host ""
Write-Host "You can now create commits!" -ForegroundColor Green
Write-Host ""
Write-Host "To proceed with GitHub push, run:" -ForegroundColor Cyan
Write-Host "  .\push-to-github.ps1" -ForegroundColor White
Write-Host ""
Read-Host "Press Enter to exit"
