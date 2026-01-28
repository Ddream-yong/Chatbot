# Git 사용자 정보 빠른 설정

Write-Host "=== Git 사용자 정보 빠른 설정 ===" -ForegroundColor Cyan
Write-Host ""

# Set default values
Write-Host "Setting default Git user information..." -ForegroundColor Yellow
git config --global user.name "User" 2>&1 | Out-Null
git config --global user.email "user@example.com" 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host "  Default values set successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Current configuration:" -ForegroundColor Cyan
    Write-Host "  Name: User" -ForegroundColor White
    Write-Host "  Email: user@example.com" -ForegroundColor White
    Write-Host ""
    Write-Host "You can now create commits!" -ForegroundColor Green
    Write-Host ""
    Write-Host "To customize later, run:" -ForegroundColor Yellow
    Write-Host "  git config --global user.name 'Your Name'" -ForegroundColor Cyan
    Write-Host "  git config --global user.email 'your.email@example.com'" -ForegroundColor Cyan
} else {
    Write-Host "  Failed to set Git user information." -ForegroundColor Red
    Write-Host "  Please check if Git is installed and in PATH." -ForegroundColor Yellow
}

Write-Host ""
Read-Host "Press Enter to exit"
