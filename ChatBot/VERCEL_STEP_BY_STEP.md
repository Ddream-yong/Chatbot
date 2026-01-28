# Vercel 배포 단계별 가이드

## ✅ 1단계: Vercel 접속 및 로그인

브라우저가 자동으로 열렸습니다. 다음 단계를 진행하세요:

### 로그인하기

1. **"Sign Up"** 또는 **"Log In"** 버튼 클릭
2. **"Continue with GitHub"** 버튼 클릭
   - GitHub 계정으로 로그인
   - Vercel이 GitHub 저장소에 접근할 수 있도록 권한 승인

### 로그인 완료 확인

- Vercel 대시보드가 표시되면 1단계 완료!

---

## ✅ 2단계: 프로젝트 가져오기

### 프로젝트 추가

1. Vercel 대시보드에서 **"Add New Project"** 버튼 클릭
   - 또는 상단 메뉴의 **"Add New..."** → **"Project"** 클릭

2. **GitHub 저장소 선택**
   - 저장소 목록에서 `news-chatbot` 찾기
   - 또는 검색창에 `news-chatbot` 입력
   - 저장소 옆의 **"Import"** 버튼 클릭

### 프로젝트 설정

Vercel이 자동으로 Next.js 프로젝트를 감지합니다:

- **Framework Preset**: `Next.js` (자동 감지됨)
- **Root Directory**: `./` (기본값 - 변경 불필요)
- **Build Command**: `npm run build` (자동 설정)
- **Output Directory**: `.next` (자동 설정)
- **Install Command**: `npm install` (자동 설정)

**⚠️ 중요**: 설정을 변경할 필요 없이 기본값을 사용하세요.

### Import 클릭

- **"Import"** 또는 **"Deploy"** 버튼 클릭
- 프로젝트 가져오기 완료!

---

## 📋 다음 단계 (3단계)

프로젝트를 가져온 후:

1. **환경 변수 설정** (중요!)
   - Settings → Environment Variables
   - `GEMINI_API_KEY` 추가
   - `NEXT_PUBLIC_SUPABASE_URL` 추가 (선택사항)
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` 추가 (선택사항)

2. **배포 실행**
   - "Deploy" 버튼 클릭
   - 배포 완료 대기

자세한 내용은 `VERCEL_DEPLOYMENT.md` 참고

---

## 🆘 문제 해결

### GitHub 저장소가 보이지 않는 경우

1. GitHub 계정이 올바르게 연결되었는지 확인
2. Vercel → Settings → Git → GitHub 연결 확인
3. 저장소가 Private인 경우 권한 확인

### Import 버튼이 비활성화된 경우

1. 저장소를 선택했는지 확인
2. 저장소 이름 확인 (`news-chatbot`)
3. 페이지 새로고침 후 다시 시도
