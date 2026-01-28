# GitHub 저장소 비어있음 에러 해결 방법

## 🔴 에러 원인

**에러 메시지**: "The provided GitHub repository does not contain the requested branch or commit reference. Please ensure the repository is not empty."

**원인**:
1. GitHub 저장소가 비어있음 (코드가 푸시되지 않음)
2. 기본 브랜치(main/master)가 없음
3. 저장소에 파일이 없음

## ✅ 해결 방법

### 방법 1: GitHub Desktop 사용 (가장 쉬움, 추천)

Git 설치 없이 바로 해결할 수 있습니다.

#### 1단계: GitHub Desktop 설치

1. https://desktop.github.com/ 접속
2. "Download for Windows" 클릭
3. 설치 파일 실행 및 설치
4. GitHub 계정으로 로그인

#### 2단계: 프로젝트 추가 및 업로드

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

✅ **완료!** 이제 GitHub 저장소에 코드가 업로드되었습니다.

#### 4단계: Vercel에서 다시 시도

1. Vercel 대시보드로 돌아가기
2. **"Add New Project"** 클릭
3. `news-chatbot` 저장소 선택
4. 이제 정상적으로 Import 가능합니다!

---

### 방법 2: Git 명령어 사용

Git이 설치되어 있다면 PowerShell에서:

#### 1단계: Git 저장소 확인 및 초기화

```powershell
cd c:\Chatbot

# Git 저장소 초기화 (이미 되어있다면 생략)
git init

# 파일 추가
git add .

# 커밋 생성
git commit -m "Initial commit: News Search AI Chatbot"
```

#### 2단계: GitHub 저장소 연결

```powershell
# 원격 저장소 추가 (YOUR_USERNAME을 실제 사용자명으로 변경)
git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git

# 기본 브랜치를 main으로 설정
git branch -M main

# GitHub에 푸시
git push -u origin main
```

#### 3단계: Vercel에서 다시 시도

1. Vercel 대시보드로 돌아가기
2. **"Add New Project"** 클릭
3. `news-chatbot` 저장소 선택
4. 이제 정상적으로 Import 가능합니다!

---

## 🔍 문제 확인 방법

### GitHub 저장소가 비어있는지 확인

1. 브라우저에서 GitHub 저장소 접속
   - `https://github.com/YOUR_USERNAME/news-chatbot`
2. 저장소 페이지 확인
   - 파일 목록이 보이면 정상
   - "This repository is empty" 메시지가 보이면 비어있음

### 로컬 Git 상태 확인

PowerShell에서 (Git 설치 후):

```powershell
cd c:\Chatbot
git status
git log --oneline
git remote -v
```

---

## 📋 체크리스트

GitHub 저장소에 코드가 업로드되었는지 확인:

- [ ] GitHub 저장소 페이지에 파일 목록이 보임
- [ ] `package.json` 파일이 보임
- [ ] `app` 폴더가 보임
- [ ] README.md 파일이 보임

---

## ⚠️ 중요 사항

1. **GitHub 저장소는 반드시 파일이 있어야 함**
   - 빈 저장소는 Vercel에서 Import 불가
   - 최소한 하나의 파일과 커밋이 필요

2. **기본 브랜치가 있어야 함**
   - `main` 또는 `master` 브랜치 필요
   - 첫 커밋이 있어야 브랜치 생성됨

3. **.gitignore 확인**
   - `.env.local` 같은 민감한 파일은 제외됨
   - 이는 정상이며 문제 없음

---

## 🚀 빠른 해결 (GitHub Desktop)

가장 빠른 해결 방법:

1. GitHub Desktop 설치 (2분)
2. 로컬 저장소 추가 (1분)
3. Publish repository 클릭 (1분)
4. Vercel에서 다시 Import 시도

**총 소요 시간: 약 5분**

---

## 완료 후

GitHub에 코드가 업로드되면:

1. Vercel에서 저장소를 다시 Import 시도
2. 이제 정상적으로 작동합니다!
3. 환경 변수 설정 후 배포 진행
