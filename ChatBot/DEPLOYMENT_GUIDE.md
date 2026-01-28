# GitHub & Vercel 배포 가이드

## 배포 전 최종 확인

### 1. 로컬 테스트 (선택사항)

의존성을 설치하고 로컬에서 테스트하려면:

```powershell
cd c:\ChatBot
npm install
npm run build
```

빌드가 성공하면 배포 준비 완료입니다.

### 2. 환경 변수 확인

`.env.local` 파일이 있는지 확인하고, 있다면 삭제하세요 (GitHub에 업로드되지 않도록):

```powershell
# .env.local 파일 확인
Test-Path ".env.local"

# 있다면 삭제 (GitHub에 업로드 방지)
# Remove-Item ".env.local" -ErrorAction SilentlyContinue
```

**중요**: `.env.local`은 `.gitignore`에 포함되어 있어 자동으로 제외되지만, 확인하는 것이 좋습니다.

## GitHub 업로드

### 1. Git 초기화 (아직 안 했다면)

```powershell
cd c:\ChatBot
git init
```

### 2. 모든 파일 추가

```powershell
git add .
```

### 3. 커밋

```powershell
git commit -m "Initial commit: 뉴스 검색 AI 챗봇 with Supabase"
```

### 4. GitHub 저장소 생성

1. [GitHub](https://github.com) 접속
2. 우측 상단 "+" → "New repository" 클릭
3. 저장소 정보 입력:
   - **Repository name**: `news-chatbot` (또는 원하는 이름)
   - **Description**: "Google 뉴스 검색 및 AI 챗봇"
   - **Visibility**: Public 또는 Private 선택
   - **Initialize this repository with**: 체크하지 않음 (이미 파일이 있으므로)
4. "Create repository" 클릭

### 5. 원격 저장소 연결 및 푸시

```powershell
# 원격 저장소 추가 (YOUR_USERNAME을 실제 GitHub 사용자명으로 변경)
git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git

# main 브랜치로 푸시
git branch -M main
git push -u origin main
```

## Vercel 배포

### 1. Vercel 계정 생성 및 로그인

1. [Vercel](https://vercel.com) 접속
2. "Sign Up" 클릭
3. GitHub 계정으로 로그인

### 2. 프로젝트 가져오기

1. Vercel 대시보드에서 "Add New Project" 클릭
2. GitHub 저장소 목록에서 `news-chatbot` 선택
3. "Import" 클릭

### 3. 프로젝트 설정

Vercel이 자동으로 Next.js 프로젝트를 감지합니다:
- **Framework Preset**: Next.js (자동 감지)
- **Root Directory**: `./` (기본값)
- **Build Command**: `npm run build` (자동 설정)
- **Output Directory**: `.next` (자동 설정)

### 4. 환경 변수 설정 (중요!)

**Settings** → **Environment Variables**에서 다음 변수 추가:

#### 필수 환경 변수

1. **GEMINI_API_KEY**
   - Value: Google Gemini API 키
   - Environment: Production, Preview, Development 모두 선택

2. **NEXT_PUBLIC_SUPABASE_URL** (Supabase 사용 시)
   - Value: Supabase 프로젝트 URL
   - Environment: Production, Preview, Development 모두 선택

3. **NEXT_PUBLIC_SUPABASE_ANON_KEY** (Supabase 사용 시)
   - Value: Supabase anon public key
   - Environment: Production, Preview, Development 모두 선택

**각 변수마다:**
- "Add" 클릭
- Name과 Value 입력
- Environment 모두 선택 (Production, Preview, Development)
- "Save" 클릭

### 5. 배포

1. "Deploy" 클릭
2. 배포 진행 상황 확인 (약 2-3분 소요)
3. 배포 완료 후 제공되는 URL로 접속

### 6. 배포 확인

배포된 사이트에서:
1. API Key 설정 화면이 나타나면 정상
2. 환경 변수에 `GEMINI_API_KEY`가 설정되어 있으면 자동으로 사용
3. 뉴스 검색 기능 테스트
4. Supabase 환경 변수가 설정되어 있으면 DB 저장 기능 테스트

## 배포 후 확인 사항

### ✅ 정상 작동 확인

- [ ] 사이트 접속 가능
- [ ] API Key 설정 화면 표시
- [ ] 뉴스 검색 기능 작동
- [ ] AI 요약 기능 작동
- [ ] 챗봇 대화 기능 작동
- [ ] Supabase DB 저장 기능 작동 (환경 변수 설정 시)

### 🔧 문제 해결

#### 배포 실패

1. Vercel 대시보드의 **Deployments** 탭에서 오류 로그 확인
2. 환경 변수가 올바르게 설정되었는지 확인
3. `package.json`의 의존성이 올바른지 확인

#### API Key 오류

1. Vercel 환경 변수에서 `GEMINI_API_KEY` 확인
2. API Key 형식 확인 (`AIza...`로 시작)
3. Google AI Studio에서 API Key 활성화 확인

#### Supabase 연결 오류

1. Vercel 환경 변수에서 Supabase 설정 확인
2. Supabase 프로젝트가 활성화되어 있는지 확인
3. 테이블이 올바르게 생성되었는지 확인

## 자동 배포 설정

GitHub에 푸시할 때마다 자동으로 배포되도록 설정됩니다:

1. GitHub에 코드 푸시
2. Vercel이 자동으로 감지
3. 자동으로 빌드 및 배포
4. Preview URL 생성 (Pull Request 시)

## 프로덕션 도메인 설정

1. Vercel 대시보드 → 프로젝트 → **Settings** → **Domains**
2. 원하는 도메인 추가
3. DNS 설정 안내에 따라 도메인 연결

## 요약

1. ✅ GitHub에 코드 업로드
2. ✅ Vercel에 프로젝트 연결
3. ✅ 환경 변수 설정 (GEMINI_API_KEY, Supabase 설정)
4. ✅ 배포 완료!

배포된 사이트 URL: `https://your-project.vercel.app`
