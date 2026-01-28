# Vercel 수동 배포 가이드

## 현재 상황

- ✅ 프로젝트 생성됨: `new-chatbot`
- ❌ 배포되지 않음
- ⚠️ "No Production Deployment" 상태

## 수동 배포 방법

### 방법 1: Deployments 탭에서 배포

1. **Vercel 대시보드에서**
   - 왼쪽 메뉴에서 **"Deployments"** 클릭

2. **배포 옵션 확인**
   - "Redeploy" 버튼이 있으면 클릭
   - 또는 "Create Deployment" 버튼 클릭

3. **배포 설정**
   - 브랜치: `main` 선택
   - 환경: `Production` 선택
   - "Deploy" 클릭

### 방법 2: GitHub에 푸시하여 자동 배포

GitHub의 main 브랜치에 코드를 푸시하면 자동으로 배포됩니다.

#### GitHub Desktop 사용

1. **GitHub Desktop 실행**
2. **프로젝트 추가** (아직 안 했다면)
   - File → Add Local Repository
   - `C:\Chatbot` 선택
3. **GitHub에 푸시**
   - "Publish repository" 클릭
   - 또는 "Push origin" 클릭

#### Git 명령어 사용

```powershell
cd c:\Chatbot
git add .
git commit -m "Initial commit: News Search AI Chatbot"
git push origin main
```

## 환경 변수 설정 (중요!)

배포 전에 반드시 환경 변수를 설정해야 합니다.

### 설정 위치

Vercel → 프로젝트 → **Settings** → **Environment Variables**

### 필수 환경 변수

**GEMINI_API_KEY**
- Name: `GEMINI_API_KEY`
- Value: [Google Gemini API 키]
- Environment: ✅ Production ✅ Preview ✅ Development
- **"Save"** 클릭

### 선택사항 (Supabase 사용 시)

**NEXT_PUBLIC_SUPABASE_URL**
- Name: `NEXT_PUBLIC_SUPABASE_URL`
- Value: [Supabase 프로젝트 URL]

**NEXT_PUBLIC_SUPABASE_ANON_KEY**
- Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- Value: [Supabase anon key]

## 배포 진행 상황 확인

1. **Deployments 탭**에서 확인
   - 배포 진행 상황 표시
   - 빌드 로그 확인 가능

2. **완료 시**
   - ✅ 성공 메시지
   - 배포된 사이트 URL 제공
   - "Visit" 버튼으로 접속

## 문제 해결

### 배포 실패 시

1. **빌드 로그 확인**
   - Deployments → 실패한 배포 클릭
   - "Build Logs" 탭에서 에러 확인

2. **환경 변수 확인**
   - Settings → Environment Variables
   - 모든 필수 변수가 설정되었는지 확인

3. **GitHub 저장소 확인**
   - Settings → Git
   - 저장소가 올바르게 연결되었는지 확인

## 완료!

배포가 완료되면 Overview 화면에 배포 정보가 표시됩니다!
