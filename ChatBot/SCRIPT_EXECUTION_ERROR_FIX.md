# PowerShell 스크립트 실행 에러 해결

## 🔴 에러 원인 분석

**에러 메시지**: `'.quick-fix-git-user.ps1' 용어가 cmdlet, 함수, 스크립트 파일 또는 실행할 수 있는 프로그램 이름으로 인식되지 않습니다.`

**원인**:
1. **잘못된 실행 방법**: `.quick-fix-git-user.ps1` (앞에 `.`만 있음)
2. **올바른 실행 방법**: `.\quick-fix-git-user.ps1` (앞에 `.\` 필요)
3. **디렉토리 불일치**: 현재 디렉토리가 `C:\WChatbot`인데 파일은 `C:\Chatbot`에 있음

## ✅ 해결 방법

### 방법 1: 올바른 디렉토리로 이동 후 실행

```powershell
# 올바른 디렉토리로 이동
cd c:\Chatbot

# 올바른 실행 방법 (.\ 접두사 필요)
.\quick-fix-git-user.ps1
```

### 방법 2: 전체 경로로 실행

```powershell
# 현재 디렉토리에서 전체 경로로 실행
c:\Chatbot\quick-fix-git-user.ps1
```

### 방법 3: 다른 스크립트도 동일한 방법

```powershell
cd c:\Chatbot

# 모든 스크립트는 .\ 접두사 필요
.\setup-git-user.ps1
.\push-to-github.ps1
.\install-git.ps1
```

## 📋 PowerShell 스크립트 실행 규칙

### 올바른 실행 방법

1. **현재 디렉토리의 스크립트 실행**
   ```powershell
   .\script-name.ps1
   ```
   - `.\` 접두사 필수
   - 현재 디렉토리의 스크립트를 실행

2. **다른 디렉토리의 스크립트 실행**
   ```powershell
   c:\Chatbot\script-name.ps1
   ```
   - 전체 경로 사용

3. **상대 경로로 실행**
   ```powershell
   ..\Chatbot\script-name.ps1
   ```
   - 상대 경로 사용

### 잘못된 실행 방법

❌ `.script-name.ps1` (점 하나만 있음)
❌ `script-name.ps1` (접두사 없음)
❌ `script-name` (확장자 없음)

## 🔍 현재 디렉토리 확인

현재 디렉토리를 확인하려면:

```powershell
# 현재 디렉토리 확인
pwd
# 또는
Get-Location

# 디렉토리 변경
cd c:\Chatbot
```

## 📁 파일 위치 확인

스크립트 파일이 있는지 확인:

```powershell
# 파일 존재 확인
Test-Path "c:\Chatbot\quick-fix-git-user.ps1"

# 파일 목록 확인
Get-ChildItem c:\Chatbot\*.ps1
```

## ✅ 올바른 실행 순서

```powershell
# 1. 올바른 디렉토리로 이동
cd c:\Chatbot

# 2. 파일이 있는지 확인
Get-ChildItem *.ps1

# 3. 올바른 방법으로 실행
.\quick-fix-git-user.ps1
```

## 완료!

이제 스크립트가 정상적으로 실행됩니다!
