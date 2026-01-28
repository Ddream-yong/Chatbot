# Vercel 즉시 배포 가이드

## 현재 상황
- ✅ GitHub 저장소: https://github.com/Ddream-yong/Chatbot
- ⚠️ Vercel에 여러 프로젝트가 있지만 모두 "No Production Deployment" 상태

## 해결 방법: 새 프로젝트로 재배포

### 1단계: Vercel에서 새 프로젝트 생성

1. Vercel 대시보드에서 **"Add New..."** 버튼 클릭
2. **"Import Git Repository"** 선택
3. `Ddream-yong/Chatbot` 저장소 선택
4. **"Import"** 클릭

### 2단계: 프로젝트 설정

- **Project Name**: `chatbot` (또는 원하는 이름)
- **Framework Preset**: Next.js (자동 감지됨)
- **Root Directory**: `./` (기본값 유지)
- **Build Command**: `npm run build` (자동 설정)
- **Output Directory**: `.next` (자동 설정)

**⚠️ 중요**: 설정을 변경하지 말고 기본값 사용

### 3단계: 환경 변수 설정 (필수!)

**"Environment Variables"** 섹션에서 다음 변수들을 추가:

#### 필수 환경 변수

**GEMINI_API_KEY**
- Name: `GEMINI_API_KEY`
- Value: [Google Gemini API 키 입력]
- Environment: ✅ Production, ✅ Preview, ✅ Development

#### 선택사항 (Supabase 사용 시)

**NEXT_PUBLIC_SUPABASE_URL**
- Name: `NEXT_PUBLIC_SUPABASE_URL`
- Value: [Supabase 프로젝트 URL]
- Environment: ✅ Production, ✅ Preview, ✅ Development

**NEXT_PUBLIC_SUPABASE_ANON_KEY**
- Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- Value: [Supabase anon key]
- Environment: ✅ Production, ✅ Preview, ✅ Development

**⚠️ 각 환경 변수를 추가한 후 "Save" 버튼을 반드시 클릭하세요!**

### 4단계: 배포 실행

1. 모든 환경 변수 설정 완료 후
2. **"Deploy"** 버튼 클릭
3. 배포 진행 상황 확인 (약 2-3분 소요)

### 5단계: 배포 완료 확인

배포가 완료되면:
- ✅ "Ready" 상태 표시
- 배포된 사이트 URL 제공 (예: `https://chatbot-xxxxx.vercel.app`)
- **"Visit"** 버튼으로 사이트 접속 가능

## 문제 해결

### 배포 실패 시

1. **빌드 로그 확인**
   - 프로젝트 → "Deployments" → 실패한 배포 클릭
   - "Build Logs" 탭에서 에러 확인

2. **환경 변수 확인**
   - Settings → Environment Variables
   - 모든 필수 환경 변수가 설정되었는지 확인
   - 변수 이름의 오타 확인 (대소문자 구분)

3. **일반적인 에러**
   - `GEMINI_API_KEY`가 없으면 API 호출 실패
   - 빌드 에러는 "Build Logs"에서 확인

## 완료!

배포가 완료되면 전 세계 어디서나 접속 가능한 웹사이트가 됩니다! 🎉
