# Vercel 배포 가이드

## 사전 요구사항

✅ GitHub 저장소에 코드가 업로드되어 있어야 합니다.

## Vercel 배포 단계

### 1단계: Vercel 계정 생성 및 로그인

1. 브라우저에서 https://vercel.com 접속
2. **"Sign Up"** 또는 **"Log In"** 클릭
3. **"Continue with GitHub"** 클릭하여 GitHub 계정으로 로그인
4. Vercel이 GitHub 저장소에 접근할 수 있도록 권한 승인

### 2단계: 프로젝트 가져오기

1. Vercel 대시보드에서 **"Add New Project"** 클릭
2. 저장소 목록에서 `news-chatbot` (또는 생성한 저장소 이름) 선택
3. **"Import"** 버튼 클릭

### 3단계: 프로젝트 설정

Vercel이 자동으로 Next.js 프로젝트를 감지합니다:

- **Framework Preset**: Next.js (자동 감지)
- **Root Directory**: `./` (기본값)
- **Build Command**: `npm run build` (자동 설정)
- **Output Directory**: `.next` (자동 설정)
- **Install Command**: `npm install` (자동 설정)

**설정을 변경할 필요 없이 기본값 사용**

### 4단계: 환경 변수 설정 (중요!)

**"Environment Variables"** 섹션에서 다음 변수들을 추가:

#### 필수 환경 변수

**GEMINI_API_KEY**
- Name: `GEMINI_API_KEY`
- Value: Google Gemini API 키 (실제 키 값 입력)
- Environment: 
  - ✅ Production
  - ✅ Preview
  - ✅ Development

#### 선택사항 (Supabase 사용 시)

**NEXT_PUBLIC_SUPABASE_URL**
- Name: `NEXT_PUBLIC_SUPABASE_URL`
- Value: Supabase 프로젝트 URL
- Environment: 
  - ✅ Production
  - ✅ Preview
  - ✅ Development

**NEXT_PUBLIC_SUPABASE_ANON_KEY**
- Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- Value: Supabase anon key
- Environment: 
  - ✅ Production
  - ✅ Preview
  - ✅ Development

**⚠️ 중요**: 각 환경 변수를 추가한 후 **"Save"** 버튼을 클릭해야 합니다.

### 5단계: 배포 실행

1. 모든 환경 변수 설정 완료 후
2. **"Deploy"** 버튼 클릭
3. 배포 진행 상황 확인 (약 2-3분 소요)

### 6단계: 배포 완료 확인

배포가 완료되면:
- ✅ 성공 메시지 표시
- 배포된 사이트 URL 제공 (예: `https://news-chatbot.vercel.app`)
- **"Visit"** 버튼으로 사이트 접속 가능

## 배포 후 확인 사항

1. **사이트 접속**
   - 제공된 URL로 접속하여 정상 작동 확인

2. **기능 테스트**
   - 뉴스 검색 기능
   - AI 요약 기능
   - 챗봇 대화 기능

3. **환경 변수 확인**
   - Vercel 대시보드 → Settings → Environment Variables
   - 모든 변수가 올바르게 설정되었는지 확인

## 자동 배포 설정

Vercel은 GitHub 저장소에 코드를 푸시할 때마다 자동으로 재배포합니다:

1. 로컬에서 코드 수정
2. GitHub에 푸시
3. Vercel이 자동으로 새 배포 시작

## 문제 해결

### 배포 실패 시

1. **빌드 로그 확인**
   - Vercel 대시보드 → Deployments → 실패한 배포 클릭
   - "Build Logs" 탭에서 에러 확인

2. **환경 변수 확인**
   - 모든 필수 환경 변수가 설정되었는지 확인
   - 변수 이름의 오타 확인

3. **의존성 문제**
   - `package.json`의 모든 의존성이 올바른지 확인
   - 로컬에서 `npm install` 및 `npm run build` 성공 확인

### 환경 변수 오류

- 환경 변수는 대소문자를 구분합니다
- `GEMINI_API_KEY` (정확한 이름 사용)
- 공백이나 특수문자 주의

## 커스텀 도메인 설정 (선택사항)

1. Vercel 대시보드 → 프로젝트 → Settings → Domains
2. 원하는 도메인 추가
3. DNS 설정 안내에 따라 도메인 연결

## 완료!

배포가 완료되면 전 세계 어디서나 접속 가능한 웹사이트가 됩니다! 🎉
