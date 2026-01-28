# 뉴스 검색 챗봇 서버 실행 스크립트

Write-Host "=== 뉴스 검색 AI 챗봇 서버 시작 ===" -ForegroundColor Cyan
Write-Host ""

# Node.js 경로 추가
$env:Path = "C:\Program Files\nodejs;" + $env:Path
$env:NPM_CONFIG_OFFLINE = "false"

# Node.js 확인
Write-Host "[1/3] Node.js 확인 중..." -ForegroundColor Yellow
try {
    $nodeVersion = & "C:\Program Files\nodejs\node.exe" --version
    $npmVersion = & "C:\Program Files\nodejs\npm.cmd" --version
    Write-Host "  Node.js: $nodeVersion" -ForegroundColor Green
    Write-Host "  npm: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "  Node.js를 찾을 수 없습니다." -ForegroundColor Red
    Write-Host "  Node.js를 설치해주세요: https://nodejs.org/" -ForegroundColor Yellow
    Read-Host "아무 키나 누르면 종료됩니다"
    exit 1
}

Write-Host ""

# 의존성 확인 및 설치
Write-Host "[2/3] 의존성 확인 중..." -ForegroundColor Yellow
if (-not (Test-Path "node_modules")) {
    Write-Host "  의존성을 설치합니다..." -ForegroundColor Yellow
    Write-Host "  (이 과정은 몇 분이 소요될 수 있습니다)" -ForegroundColor Gray
    Write-Host ""
    
    & "C:\Program Files\nodejs\npm.cmd" install
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host ""
        Write-Host "  의존성 설치에 실패했습니다." -ForegroundColor Red
        Write-Host "  네트워크 연결을 확인하고 다시 시도해주세요." -ForegroundColor Yellow
        Read-Host "아무 키나 누르면 종료됩니다"
        exit 1
    }
    Write-Host "  의존성 설치 완료!" -ForegroundColor Green
} else {
    Write-Host "  의존성이 이미 설치되어 있습니다." -ForegroundColor Green
}

Write-Host ""

# 서버 실행
Write-Host "[3/3] 개발 서버 시작 중..." -ForegroundColor Yellow
Write-Host ""
Write-Host "서버가 시작되면 브라우저에서 다음 주소로 접속하세요:" -ForegroundColor Cyan
Write-Host "  http://localhost:3000" -ForegroundColor Yellow
Write-Host ""
Write-Host "서버를 중지하려면 Ctrl+C를 누르세요." -ForegroundColor Gray
Write-Host ""

& "C:\Program Files\nodejs\npm.cmd" run dev
