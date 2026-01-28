# GitHub에 수동으로 푸시하는 스크립트
# 이 스크립트는 잠금 파일을 정리하고 커밋/푸시를 시도합니다

Write-Host "=== GitHub 푸시 스크립트 ===" -ForegroundColor Cyan
Write-Host ""

# PATH 업데이트
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# 잠금 파일 삭제
Write-Host "[1/5] 잠금 파일 정리 중..." -ForegroundColor Yellow
Get-ChildItem -Path ".git" -Filter "*lock" -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2
Write-Host "  완료" -ForegroundColor Green
Write-Host ""

# 모든 파일 추가
Write-Host "[2/5] 파일 추가 중..." -ForegroundColor Yellow
git add .
if ($LASTEXITCODE -eq 0) {
    Write-Host "  완료" -ForegroundColor Green
} else {
    Write-Host "  경고: 일부 파일 추가 실패 (계속 진행)" -ForegroundColor Yellow
}
Write-Host ""

# 커밋 생성
Write-Host "[3/5] 커밋 생성 중..." -ForegroundColor Yellow
git commit -m "Initial commit: News Search AI Chatbot with Supabase"
if ($LASTEXITCODE -eq 0) {
    Write-Host "  커밋 완료!" -ForegroundColor Green
} else {
    Write-Host "  커밋 실패 - 잠금 파일 문제일 수 있습니다" -ForegroundColor Red
    Write-Host "  .git 폴더의 모든 .lock 파일을 수동으로 삭제한 후 다시 시도하세요" -ForegroundColor Yellow
    Read-Host "Press any key to exit"
    exit 1
}
Write-Host ""

# 브랜치 이름 변경
Write-Host "[4/5] 브랜치를 main으로 변경 중..." -ForegroundColor Yellow
git branch -M main
Write-Host "  완료" -ForegroundColor Green
Write-Host ""

# GitHub에 푸시
Write-Host "[5/5] GitHub에 푸시 중..." -ForegroundColor Yellow
Write-Host "  GitHub 인증이 필요할 수 있습니다" -ForegroundColor Gray
git push -u origin main
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "=== 성공! ===" -ForegroundColor Green
    Write-Host "코드가 GitHub에 성공적으로 업로드되었습니다!" -ForegroundColor Green
    Write-Host "https://github.com/Ddream-yong/Chatbot 에서 확인하세요" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "=== 푸시 실패 ===" -ForegroundColor Red
    Write-Host "인증 문제일 수 있습니다. GitHub Desktop을 사용하거나" -ForegroundColor Yellow
    Write-Host "Personal Access Token을 설정해야 할 수 있습니다." -ForegroundColor Yellow
}
Write-Host ""
Read-Host "Press any key to exit"
