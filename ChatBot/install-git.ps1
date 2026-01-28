# Git Installation Script for Windows

Write-Host "=== Git Installation Guide ===" -ForegroundColor Cyan
Write-Host ""

# Check if Git is already installed
Write-Host "[1/3] Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Git is already installed: $gitVersion" -ForegroundColor Green
        Write-Host ""
        Write-Host "Git is ready to use!" -ForegroundColor Green
        Write-Host "You can now run: git init" -ForegroundColor Cyan
        exit 0
    }
} catch {
    Write-Host "  Git is not installed." -ForegroundColor Yellow
}

Write-Host ""

# Installation methods
Write-Host "[2/3] Installation Methods:" -ForegroundColor Yellow
Write-Host ""
Write-Host "Method 1: Download and Install (Recommended)" -ForegroundColor Cyan
Write-Host "  1. Open browser: https://git-scm.com/download/win" -ForegroundColor White
Write-Host "  2. Download the installer" -ForegroundColor White
Write-Host "  3. Run the installer" -ForegroundColor White
Write-Host "  4. Use default settings (recommended)" -ForegroundColor White
Write-Host "  5. Restart PowerShell after installation" -ForegroundColor White
Write-Host ""

Write-Host "Method 2: Using winget (Windows Package Manager)" -ForegroundColor Cyan
Write-Host "  Run this command in PowerShell (as Administrator):" -ForegroundColor White
Write-Host "  winget install --id Git.Git -e --source winget" -ForegroundColor Yellow
Write-Host ""

Write-Host "Method 3: Using Chocolatey (if installed)" -ForegroundColor Cyan
Write-Host "  Run this command in PowerShell (as Administrator):" -ForegroundColor White
Write-Host "  choco install git" -ForegroundColor Yellow
Write-Host ""

Write-Host "[3/3] After Installation:" -ForegroundColor Yellow
Write-Host "  1. Close and reopen PowerShell" -ForegroundColor White
Write-Host "  2. Run: git --version" -ForegroundColor Yellow
Write-Host "  3. If successful, navigate to your project and run: git init" -ForegroundColor Yellow
Write-Host ""

# Try winget if available
Write-Host "Attempting automatic installation with winget..." -ForegroundColor Cyan
try {
    $wingetCheck = winget --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  winget is available. Attempting to install Git..." -ForegroundColor Yellow
        Write-Host "  Note: This may require Administrator privileges." -ForegroundColor Gray
        Write-Host ""
        Write-Host "  Run this command in PowerShell (as Administrator):" -ForegroundColor Yellow
        Write-Host "  winget install --id Git.Git -e --source winget" -ForegroundColor Cyan
    } else {
        Write-Host "  winget is not available." -ForegroundColor Gray
    }
} catch {
    Write-Host "  winget is not available." -ForegroundColor Gray
}

Write-Host ""
Write-Host "=== Next Steps ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "After installing Git:" -ForegroundColor Yellow
Write-Host "  1. Restart PowerShell" -ForegroundColor White
Write-Host "  2. cd c:\Chatbot" -ForegroundColor Cyan
Write-Host "  3. git init" -ForegroundColor Cyan
Write-Host "  4. git add ." -ForegroundColor Cyan
Write-Host "  5. git commit -m 'Initial commit'" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to exit"
