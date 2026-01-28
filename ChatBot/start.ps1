# Next.js 개발 서버 실행 스크립트

Write-Host "=== 뉴스 검색 & AI 챗봇 프로젝트 시작 ===" -ForegroundColor Cyan
Write-Host ""

# Node.js 설치 확인
Write-Host "[1/3] Node.js 설치 확인 중..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    $npmVersion = npm --version
    Write-Host "✓ Node.js 버전: $nodeVersion" -ForegroundColor Green
    Write-Host "✓ npm 버전: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js가 설치되어 있지 않거나 PATH에 등록되지 않았습니다." -ForegroundColor Red
    Write-Host ""
    Write-Host "해결 방법:" -ForegroundColor Yellow
    Write-Host "1. https://nodejs.org/ 에서 Node.js LTS 버전을 다운로드하세요"
    Write-Host "2. 설치 시 'Add to PATH' 옵션을 확인하세요"
    Write-Host "3. 설치 후 컴퓨터를 재시작하세요"
    Write-Host ""
    Read-Host "아무 키나 누르면 종료됩니다"
    exit 1
}

Write-Host ""

# node_modules 확인
Write-Host "[2/3] 의존성 확인 중..." -ForegroundColor Yellow
if (-not (Test-Path "node_modules")) {
    Write-Host "✗ node_modules 폴더가 없습니다. 의존성을 설치합니다..." -ForegroundColor Yellow
    Write-Host ""
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ 의존성 설치에 실패했습니다." -ForegroundColor Red
        Read-Host "아무 키나 누르면 종료됩니다"
        exit 1
    }
    Write-Host "✓ 의존성 설치 완료" -ForegroundColor Green
} else {
    Write-Host "✓ 의존성이 이미 설치되어 있습니다" -ForegroundColor Green
}

Write-Host ""

# 서버 실행 및 브라우저 자동 열기
Write-Host "[3/3] 개발 서버 시작 중..." -ForegroundColor Yellow
Write-Host ""
Write-Host "서버가 시작되면 브라우저가 자동으로 열립니다..." -ForegroundColor Cyan
Write-Host "서버를 중지하려면 Ctrl+C를 누르세요" -ForegroundColor Gray
Write-Host ""
Write-Host "=" * 50 -ForegroundColor Cyan
Write-Host ""

# 서버 시작 후 5초 뒤 브라우저 자동 열기
Start-Job -ScriptBlock {
    Start-Sleep -Seconds 5
    Start-Process "http://localhost:3000"
} | Out-Null

npm run dev
