# Git 사용자 정보 설정 후 다음 단계

## ✅ 완료된 작업

- Git 사용자 정보 설정 완료

## 📋 다음 단계: GitHub에 코드 업로드

### 방법 1: GitHub Desktop 사용 (추천, Git 설치 불필요)

Git이 인식되지 않더라도 GitHub Desktop을 사용하면 바로 업로드할 수 있습니다.

#### 1단계: GitHub Desktop 설치

1. https://desktop.github.com/ 접속
2. "Download for Windows" 클릭
3. 설치 파일 실행 및 설치
4. GitHub 계정으로 로그인

#### 2단계: 프로젝트 업로드

1. **GitHub Desktop 실행**
2. **"File"** → **"Add Local Repository"** 클릭
3. **"Choose..."** 버튼 클릭
4. `C:\Chatbot` 폴더 선택
5. **"Add Repository"** 클릭

#### 3단계: GitHub에 푸시

1. 왼쪽 하단의 **"Publish repository"** 버튼 클릭
2. 저장소 이름: `news-chatbot` (또는 원하는 이름)
3. **"Keep this code private"** 체크 해제 (Public으로 공개하려면)
4. **"Publish repository"** 클릭

✅ **완료!** GitHub에 코드가 업로드되었습니다.

---

### 방법 2: Git 명령어 사용 (Git 설치 및 PowerShell 재시작 필요)

Git이 설치되어 있고 PowerShell을 재시작했다면:

```powershell
cd c:\Chatbot
.\push-to-github.ps1
```

또는 수동으로:

```powershell
cd c:\Chatbot

# 파일 추가
git add .

# 커밋 생성
git commit -m "Initial commit: News Search AI Chatbot with Supabase"

# GitHub 저장소 연결 (YOUR_USERNAME을 실제 사용자명으로 변경)
git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git

# 기본 브랜치를 main으로 설정
git branch -M main

# GitHub에 푸시
git push -u origin main
```

---

## 🔍 GitHub 업로드 확인

GitHub 저장소 페이지에서 확인:
- https://github.com/YOUR_USERNAME/news-chatbot
- 파일 목록이 보이면 성공
- `package.json`, `app` 폴더 등이 보이면 정상

---

## 🚀 다음 단계: Vercel 배포

GitHub에 코드가 업로드되면:

1. **Vercel 대시보드로 돌아가기**
2. **"Add New Project"** 클릭
3. `news-chatbot` 저장소 선택
4. **"Import"** 클릭
5. 이제 정상적으로 작동합니다!

---

## ⚠️ Git이 인식되지 않는 경우

### 해결 방법

1. **PowerShell 재시작**
   - 현재 PowerShell 창 닫기
   - 새 PowerShell 창 열기
   - `git --version` 명령으로 확인

2. **Git 설치 확인**
   - Git이 설치되어 있는지 확인
   - 설치되어 있다면 시스템 재부팅 시도

3. **GitHub Desktop 사용**
   - Git 설치 없이 바로 사용 가능
   - 가장 쉬운 방법

---

## 📋 체크리스트

- [ ] Git 사용자 정보 설정 완료
- [ ] GitHub에 코드 업로드 완료
- [ ] GitHub 저장소에 파일이 보임
- [ ] Vercel에서 프로젝트 Import 가능

---

## 완료 후

GitHub에 코드가 업로드되면 Vercel에서 프로젝트를 Import할 수 있습니다!
