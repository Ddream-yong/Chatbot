# 완전 자동 실행 스크립트 - Node.js 설치부터 서버 실행까지
# C:\Chatbot에서 실행

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  뉴스 검색 & AI 챗봇 - 완전 자동 실행" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 현재 디렉토리를 C:\Chatbot으로 설정
Set-Location "C:\Chatbot"
Write-Host "작업 디렉토리: C:\Chatbot" -ForegroundColor Gray
Write-Host ""

# 1. Node.js 확인 및 설치
Write-Host "[1/4] Node.js 확인 중..." -ForegroundColor Yellow
$nodeExists = $false
$npmExists = $false

try {
    $nodeVersion = node --version 2>&1
    if ($LASTEXITCODE -eq 0 -and $nodeVersion -notmatch "error|not found|CommandNotFoundException") {
        $nodeExists = $true
        Write-Host "✓ Node.js: $nodeVersion" -ForegroundColor Green
    }
} catch {
    $nodeExists = $false
}

try {
    $npmVersion = npm --version 2>&1
    if ($LASTEXITCODE -eq 0 -and $npmVersion -notmatch "error|not found|CommandNotFoundException") {
        $npmExists = $true
        Write-Host "✓ npm: $npmVersion" -ForegroundColor Green
    }
} catch {
    $npmExists = $false
}

# Node.js가 없으면 설치 시도
if (-not $nodeExists -or -not $npmExists) {
    Write-Host "✗ Node.js가 설치되어 있지 않습니다." -ForegroundColor Red
    Write-Host ""
    Write-Host "[1-1/4] Node.js 자동 설치 시도 중..." -ForegroundColor Yellow
    
    # winget으로 설치 시도
    $wingetAvailable = $false
    try {
        $wingetCheck = winget --version 2>&1
        if ($LASTEXITCODE -eq 0) {
            $wingetAvailable = $true
            Write-Host "  winget을 사용하여 Node.js 설치 중..." -ForegroundColor Gray
            winget install OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements --silent
            Write-Host "✓ Node.js 설치 완료" -ForegroundColor Green
            Write-Host ""
            Write-Host "⚠ PowerShell을 재시작한 후 다시 실행하세요!" -ForegroundColor Yellow
            Write-Host "  또는 수동 설치: https://nodejs.org/" -ForegroundColor Cyan
            Read-Host "아무 키나 누르면 종료됩니다"
            exit 0
        }
    } catch {
        $wingetAvailable = $false
    }
    
    if (-not $wingetAvailable) {
        Write-Host "✗ 자동 설치에 실패했습니다." -ForegroundColor Red
        Write-Host ""
        Write-Host "수동 설치가 필요합니다:" -ForegroundColor Yellow
        Write-Host "1. https://nodejs.org/ 접속" -ForegroundColor Yellow
        Write-Host "2. LTS 버전 다운로드" -ForegroundColor Yellow
        Write-Host "3. 설치 시 'Add to PATH' 체크" -ForegroundColor Yellow
        Write-Host "4. 설치 후 컴퓨터 재시작" -ForegroundColor Yellow
        Read-Host "아무 키나 누르면 종료됩니다"
        exit 1
    }
}

Write-Host ""

# 2. 의존성 설치
Write-Host "[2/4] 의존성 확인 중..." -ForegroundColor Yellow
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

# 3. 포트 확인 및 정리
Write-Host "[3/4] 포트 확인 중..." -ForegroundColor Yellow
try {
    $existingProcess = Get-NetTCPConnection -LocalPort 3000 -ErrorAction SilentlyContinue | Select-Object -ExpandProperty OwningProcess -Unique
    if ($existingProcess) {
        Write-Host "⚠ 포트 3000을 사용하는 프로세스를 종료합니다..." -ForegroundColor Yellow
        Stop-Process -Id $existingProcess -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
    }
    Write-Host "✓ 포트 3000 사용 가능" -ForegroundColor Green
} catch {
    Write-Host "✓ 포트 3000 사용 가능" -ForegroundColor Green
}

Write-Host ""

# 4. 서버 실행 및 브라우저 자동 열기
Write-Host "[4/4] 개발 서버 시작 중..." -ForegroundColor Yellow
Write-Host ""

# 브라우저 자동 열기 (서버 준비 대기)
$browserJob = Start-Job -ScriptBlock {
    $maxWait = 60
    $waited = 0
    $serverReady = $false
    
    while ($waited -lt $maxWait -and -not $serverReady) {
        Start-Sleep -Seconds 2
        $waited += 2
        
        try {
            $response = Invoke-WebRequest -Uri "http://localhost:3000" -TimeoutSec 2 -UseBasicParsing -ErrorAction SilentlyContinue
            if ($response.StatusCode -eq 200) {
                $serverReady = $true
            }
        } catch {
            # 서버가 아직 준비되지 않음
        }
    }
    
    if ($serverReady) {
        Start-Process "http://localhost:3000"
        Write-Host "`n✓ 브라우저가 자동으로 열렸습니다!" -ForegroundColor Green
    } else {
        Write-Host "`n⚠ 서버 시작이 지연되고 있습니다." -ForegroundColor Yellow
        Write-Host "  브라우저를 수동으로 열어주세요: http://localhost:3000" -ForegroundColor Cyan
    }
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "서버가 시작되면 브라우저가 자동으로 열립니다!" -ForegroundColor Green
Write-Host "서버 주소: http://localhost:3000" -ForegroundColor Cyan
Write-Host "서버를 중지하려면 Ctrl+C를 누르세요" -ForegroundColor Gray
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 서버 실행
npm run dev
