# Vercel 배포 빠른 시작 가이드

## 🚀 3단계로 완성하기

### 1단계: Vercel 접속 및 로그인 (2분)

1. **브라우저에서 접속**
   - https://vercel.com 접속

2. **GitHub로 로그인**
   - "Sign Up" 또는 "Log In" 클릭
   - "Continue with GitHub" 클릭
   - GitHub 계정으로 로그인
   - 권한 승인

### 2단계: 프로젝트 가져오기 (1분)

1. **프로젝트 추가**
   - 대시보드에서 "Add New Project" 클릭
   - GitHub 저장소 목록에서 `news-chatbot` 선택
   - "Import" 클릭

2. **프로젝트 설정**
   - Framework: Next.js (자동 감지됨)
   - Root Directory: `./` (기본값 유지)
   - **설정 변경 불필요 - 기본값 사용**

### 3단계: 환경 변수 설정 및 배포 (3분)

#### 환경 변수 추가

**"Environment Variables"** 섹션에서 다음을 추가:

**1. GEMINI_API_KEY (필수)**
```
Name: GEMINI_API_KEY
Value: [Google Gemini API 키 입력]
Environment: ✅ Production ✅ Preview ✅ Development
```
→ "Save" 클릭

**2. NEXT_PUBLIC_SUPABASE_URL (선택사항)**
```
Name: NEXT_PUBLIC_SUPABASE_URL
Value: [Supabase 프로젝트 URL]
Environment: ✅ Production ✅ Preview ✅ Development
```
→ "Save" 클릭

**3. NEXT_PUBLIC_SUPABASE_ANON_KEY (선택사항)**
```
Name: NEXT_PUBLIC_SUPABASE_ANON_KEY
Value: [Supabase anon key]
Environment: ✅ Production ✅ Preview ✅ Development
```
→ "Save" 클릭

#### 배포 실행

1. 모든 환경 변수 저장 완료 후
2. **"Deploy"** 버튼 클릭
3. 배포 진행 상황 확인 (2-3분 소요)

## ✅ 배포 완료!

배포가 완료되면:
- ✅ 성공 메시지 표시
- 배포된 사이트 URL 제공 (예: `https://news-chatbot.vercel.app`)
- "Visit" 버튼으로 즉시 접속 가능

## 📋 체크리스트

배포 전 확인:
- [ ] GitHub 저장소에 코드가 업로드되어 있음
- [ ] Google Gemini API 키 준비됨
- [ ] Supabase 설정 완료됨 (사용하는 경우)

배포 후 확인:
- [ ] 사이트 접속 성공
- [ ] 뉴스 검색 기능 테스트
- [ ] AI 요약 기능 테스트
- [ ] 챗봇 대화 기능 테스트

## 🆘 문제 해결

### 배포 실패 시

1. **빌드 로그 확인**
   - Deployments → 실패한 배포 → Build Logs

2. **환경 변수 확인**
   - Settings → Environment Variables
   - 변수 이름과 값 확인

3. **로컬 빌드 테스트**
   ```powershell
   cd c:\Chatbot
   npm install
   npm run build
   ```

## 📚 상세 가이드

더 자세한 내용은 `VERCEL_DEPLOYMENT.md` 파일을 참고하세요.
