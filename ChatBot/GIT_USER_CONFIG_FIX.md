# Git 사용자 정보 설정 에러 해결

## 🔴 에러 원인

**에러 메시지**: "Author identity unknown" / "fatal: unable to auto-detect email address"

**원인**:
- Git 사용자 이름(user.name)이 설정되지 않음
- Git 사용자 이메일(user.email)이 설정되지 않음
- Git이 커밋 작성자를 자동으로 감지할 수 없음

## ✅ 해결 방법

### 방법 1: 자동 설정 스크립트 사용 (추천)

```powershell
cd c:\Chatbot
.\setup-git-user.ps1
```

스크립트가 사용자 이름과 이메일을 입력받아 자동으로 설정합니다.

### 방법 2: 수동 설정

PowerShell에서 다음 명령 실행:

```powershell
# 사용자 이름 설정
git config --global user.name "Your Name"

# 사용자 이메일 설정
git config --global user.email "your.email@example.com"
```

**예시**:
```powershell
git config --global user.name "John Doe"
git config --global user.email "john.doe@example.com"
```

### 방법 3: 기본값으로 자동 설정

`push-to-github.ps1` 스크립트를 실행하면 기본값으로 자동 설정됩니다:
- Name: "User"
- Email: "user@example.com"

나중에 원하는 값으로 변경할 수 있습니다.

## 🔍 설정 확인

설정이 올바르게 되었는지 확인:

```powershell
# 현재 설정 확인
git config --global user.name
git config --global user.email

# 모든 Git 설정 확인
git config --global --list
```

## 📋 설정 후 다음 단계

Git 사용자 정보를 설정한 후:

```powershell
cd c:\Chatbot
.\push-to-github.ps1
```

이제 커밋이 정상적으로 생성됩니다!

## ⚠️ 중요 사항

1. **--global 옵션**
   - 전역 설정: 모든 Git 저장소에 적용
   - 로컬 설정: 현재 저장소에만 적용 (--global 제거)

2. **이메일 주소**
   - GitHub 계정 이메일 사용 권장
   - 실제 이메일 주소 사용 권장

3. **사용자 이름**
   - GitHub 사용자명과 일치시키는 것이 좋음
   - 실제 이름 사용 권장

## 완료!

Git 사용자 정보를 설정하면 커밋이 정상적으로 작동합니다!
