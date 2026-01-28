# 스크립트 실행 가이드

## ⚠️ 중요: PowerShell 스크립트 실행 방법

PowerShell에서 스크립트를 실행할 때는 **반드시 `.\` 접두사**가 필요합니다.

## ✅ 올바른 실행 방법

### 1. 디렉토리 이동

```powershell
cd c:\Chatbot
```

### 2. 스크립트 실행 (.\ 접두사 필수!)

```powershell
# Git 사용자 정보 빠른 설정
.\quick-fix-git-user.ps1

# Git 사용자 정보 입력하여 설정
.\setup-git-user.ps1

# GitHub에 코드 푸시
.\push-to-github.ps1

# Git 설치 가이드
.\install-git.ps1
```

## ❌ 잘못된 실행 방법

```powershell
# 잘못됨 - 점 하나만 있음
.quick-fix-git-user.ps1

# 잘못됨 - 접두사 없음
quick-fix-git-user.ps1

# 잘못됨 - 확장자 없음
quick-fix-git-user
```

## 📋 전체 작업 순서

### Git 사용자 정보 설정

```powershell
cd c:\Chatbot
.\quick-fix-git-user.ps1
```

### GitHub에 코드 푸시

```powershell
cd c:\Chatbot
.\push-to-github.ps1
```

## 🔍 문제 해결

### "파일을 찾을 수 없습니다" 에러

1. **디렉토리 확인**
   ```powershell
   pwd
   cd c:\Chatbot
   ```

2. **파일 존재 확인**
   ```powershell
   Get-ChildItem *.ps1
   ```

3. **올바른 실행 방법 사용**
   ```powershell
   .\quick-fix-git-user.ps1
   ```

## 완료!

올바른 방법으로 스크립트를 실행하면 정상 작동합니다!
