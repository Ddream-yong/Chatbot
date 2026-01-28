# 간단한 실행 스크립트 - 의존성 설치 + 서버 실행 + 브라우저 자동 열기

Write-Host "=== 뉴스 검색 & AI 챗봇 프로젝트 시작 ===" -ForegroundColor Cyan
Write-Host ""

# 현재 디렉토리 확인
$currentDir = Get-Location
Write-Host "작업 디렉토리: $currentDir" -ForegroundColor Gray
Write-Host ""

# Node.js 확인
Write-Host "[0/3] Node.js 확인 중..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version 2>&1
    $npmVersion = npm --version 2>&1
    Write-Host "✓ Node.js: $nodeVersion" -ForegroundColor Green
    Write-Host "✓ npm: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js가 설치되어 있지 않습니다!" -ForegroundColor Red
    Write-Host "  https://nodejs.org/ 에서 Node.js를 설치하세요" -ForegroundColor Yellow
    Read-Host "아무 키나 누르면 종료됩니다"
    exit 1
}

Write-Host ""

# 1. 의존성 설치
Write-Host "[1/3] 의존성 설치 중..." -ForegroundColor Yellow
if (-not (Test-Path "node_modules")) {
    Write-Host "  npm install 실행 중..." -ForegroundColor Gray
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

# 포트 3000 사용 확인
Write-Host "[2/3] 포트 확인 중..." -ForegroundColor Yellow
$portInUse = $false
try {
    $connection = Test-NetConnection -ComputerName localhost -Port 3000 -WarningAction SilentlyContinue -InformationLevel Quiet
    if ($connection) {
        Write-Host "⚠ 포트 3000이 이미 사용 중입니다." -ForegroundColor Yellow
        Write-Host "  기존 서버를 종료하거나 다른 포트를 사용하세요." -ForegroundColor Yellow
        $portInUse = $true
    } else {
        Write-Host "✓ 포트 3000 사용 가능" -ForegroundColor Green
    }
} catch {
    Write-Host "✓ 포트 3000 사용 가능" -ForegroundColor Green
}

Write-Host ""

# 3. 서버 실행 및 브라우저 자동 열기
Write-Host "[3/3] 개발 서버 시작 중..." -ForegroundColor Yellow
Write-Host ""

# 브라우저 자동 열기 (8초 후 - 서버가 준비될 시간 확보)
Start-Job -ScriptBlock {
    Start-Sleep -Seconds 8
    try {
        Start-Process "http://localhost:3000"
    } catch {
        Write-Host "브라우저를 수동으로 열어주세요: http://localhost:3000" -ForegroundColor Yellow
    }
} | Out-Null

Write-Host "=" * 60 -ForegroundColor Cyan
Write-Host "서버가 시작되면 브라우저가 자동으로 열립니다!" -ForegroundColor Green
Write-Host "서버 주소: http://localhost:3000" -ForegroundColor Cyan
Write-Host "서버를 중지하려면 Ctrl+C를 누르세요" -ForegroundColor Gray
Write-Host "=" * 60 -ForegroundColor Cyan
Write-Host ""

# 서버 실행
npm run dev
