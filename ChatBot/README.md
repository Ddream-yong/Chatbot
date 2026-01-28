# 뉴스 검색 & AI 챗봇

키워드를 입력하면 구글에서 관련 뉴스를 검색하고, AI가 뉴스를 요약하며, 뉴스에 대해 대화할 수 있는 챗봇입니다.

## 기능

- 🔍 키워드 기반 뉴스 검색 (상위 20개)
- 📝 AI 기반 뉴스 요약
- 💬 뉴스 기반 AI 챗봇 대화
- 💾 Supabase를 통한 검색 기록 및 뉴스 기사 DB 저장

## 기술 스택

- Next.js 14 (App Router)
- TypeScript
- Tailwind CSS
- Google Gemini API
- Supabase (데이터베이스)

## 로컬 실행 방법

### 자동 실행 (권장)

PowerShell에서:
```powershell
.\run.ps1
```

### 수동 실행

1. 의존성 설치
```powershell
npm install
```

2. 서버 실행
```powershell
npm run dev
```

3. 브라우저 접속
```
http://localhost:3000
```

## API Key 설정

### 로컬 환경

**방법 1: 웹 UI에서 입력 (권장)**
- 서버 실행 후 첫 화면에서 API Key 입력
- 입력된 API Key는 쿠키에 안전하게 저장됩니다

**방법 2: 환경 변수 파일**
`.env.local` 파일 생성:
```
GEMINI_API_KEY=your_gemini_api_key_here
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
```

### Vercel 배포

1. Vercel 대시보드 → Settings → Environment Variables
2. 다음 변수 추가:
   - `GEMINI_API_KEY`
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
3. Production, Preview, Development 환경에 각각 설정

## Supabase 설정

Supabase를 사용하여 검색 기록과 뉴스 기사를 데이터베이스에 저장합니다.

자세한 설정 방법은 `SUPABASE_SETUP.md` 파일을 참고하세요.

### 빠른 설정

1. [Supabase](https://supabase.com)에서 프로젝트 생성
2. SQL Editor에서 `supabase/migrations/001_initial_schema.sql` 실행
3. Settings → API에서 URL과 Anon Key 복사
4. `.env.local`에 환경 변수 추가

## GitHub 업로드 및 Vercel 배포

### 🚀 가장 쉬운 방법: GitHub Desktop 사용

1. **GitHub Desktop 설치**
   - https://desktop.github.com/ 다운로드 및 설치

2. **프로젝트 업로드**
   - GitHub Desktop 실행
   - "File" → "Add Local Repository"
   - `C:\ChatBot` 폴더 선택
   - "Publish repository" 클릭

3. **Vercel 배포**
   - [Vercel](https://vercel.com) 접속
   - GitHub 저장소 연결
   - 환경 변수 설정 후 배포

### 📝 Git 명령어 사용

자세한 배포 가이드는 `DEPLOYMENT_GUIDE.md` 또는 `FINAL_DEPLOYMENT.md` 파일을 참고하세요.

```powershell
git init
git add .
git commit -m "Initial commit: 뉴스 검색 AI 챗봇"
git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git
git push -u origin main
```

## API 키 발급 방법

1. [Google AI Studio](https://makersuite.google.com/app/apikey) 접속
2. "Create API Key" 클릭
3. API 키 복사

## 문제 해결

- `ERR_CONNECTION_REFUSED`: 서버가 실행되지 않음 → `npm run dev` 확인
- 포트 3000 사용 중: 다른 포트 사용 또는 기존 프로세스 종료
- API Key 오류: API Key 형식 확인 (`AIza...`로 시작해야 함)

자세한 내용은 `TROUBLESHOOTING.md` 참고
