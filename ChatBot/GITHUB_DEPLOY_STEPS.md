# GitHub 업로드 및 Vercel 배포 단계별 가이드

## ✅ 배포 전 점검 완료

### 코드 검증
- ✅ 린터 오류 없음
- ✅ TypeScript 타입 오류 없음
- ✅ 모든 기능 구현 완료

### 보안 검증
- ✅ API 키가 코드에 하드코딩되지 않음
- ✅ 환경 변수로만 관리됨
- ✅ `.env.local`이 `.gitignore`에 포함됨
- ✅ 민감한 정보가 GitHub에 업로드되지 않음

### 프로젝트 구조
- ✅ `package.json`에 모든 의존성 포함
- ✅ `vercel.json` 설정 완료
- ✅ 환경 변수 예제 파일 제공

## GitHub 업로드 단계

### 1. Git 설치 (필요한 경우)

Git이 설치되어 있지 않다면:
1. [Git 공식 사이트](https://git-scm.com/download/win)에서 다운로드
2. 설치 파일 실행
3. 기본 설정으로 설치

### 2. Git 초기화 및 커밋

PowerShell에서 프로젝트 폴더로 이동:

```powershell
cd c:\ChatBot

# Git 초기화
git init

# 모든 파일 추가
git add .

# 커밋
git commit -m "Initial commit: 뉴스 검색 AI 챗봇 with Supabase"
```

### 3. GitHub 저장소 생성

1. [GitHub](https://github.com) 접속 및 로그인
2. 우측 상단 "+" → "New repository" 클릭
3. 저장소 정보 입력:
   - **Repository name**: `news-chatbot` (또는 원하는 이름)
   - **Description**: "Google 뉴스 검색 및 AI 챗봇 with Supabase"
   - **Visibility**: Public 또는 Private 선택
   - **Initialize this repository with**: 모두 체크 해제
4. "Create repository" 클릭

### 4. 원격 저장소 연결 및 푸시

GitHub에서 제공하는 명령어를 사용하거나:

```powershell
# 원격 저장소 추가 (YOUR_USERNAME을 실제 GitHub 사용자명으로 변경)
git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git

# main 브랜치로 설정
git branch -M main

# 푸시
git push -u origin main
```

**인증 필요 시:**
- Personal Access Token 사용 (GitHub Settings → Developer settings → Personal access tokens)
- 또는 GitHub Desktop 사용

## Vercel 배포 단계

### 1. Vercel 계정 생성

1. [Vercel](https://vercel.com) 접속
2. "Sign Up" 클릭
3. GitHub 계정으로 로그인

### 2. 프로젝트 가져오기

1. Vercel 대시보드에서 "Add New Project" 클릭
2. GitHub 저장소 목록에서 `news-chatbot` 선택
3. "Import" 클릭

### 3. 프로젝트 설정

Vercel이 자동으로 Next.js를 감지합니다:
- **Framework Preset**: Next.js ✅
- **Root Directory**: `./` ✅
- **Build Command**: `npm run build` ✅
- **Output Directory**: `.next` ✅

**설정 변경 불필요** - 기본값 그대로 사용

### 4. 환경 변수 설정 (중요!)

**Settings** → **Environment Variables** 클릭

#### 필수 환경 변수 추가:

**1. GEMINI_API_KEY**
- Name: `GEMINI_API_KEY`
- Value: Google Gemini API 키 (예: `AIza...`)
- Environment: ✅ Production, ✅ Preview, ✅ Development 모두 선택
- "Save" 클릭

**2. NEXT_PUBLIC_SUPABASE_URL** (Supabase 사용 시)
- Name: `NEXT_PUBLIC_SUPABASE_URL`
- Value: Supabase 프로젝트 URL (예: `https://xxxxx.supabase.co`)
- Environment: ✅ Production, ✅ Preview, ✅ Development 모두 선택
- "Save" 클릭

**3. NEXT_PUBLIC_SUPABASE_ANON_KEY** (Supabase 사용 시)
- Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- Value: Supabase anon public key
- Environment: ✅ Production, ✅ Preview, ✅ Development 모두 선택
- "Save" 클릭

### 5. 배포 실행

1. "Deploy" 버튼 클릭
2. 배포 진행 상황 확인 (약 2-3분)
3. 배포 완료 후 제공되는 URL 확인

### 6. 배포 확인

배포된 사이트에서:
1. ✅ 사이트 접속 가능
2. ✅ API Key 설정 화면 표시 (환경 변수 미설정 시)
3. ✅ 뉴스 검색 기능 테스트
4. ✅ AI 요약 기능 테스트
5. ✅ 챗봇 대화 기능 테스트

## 배포 후 관리

### 자동 배포

GitHub에 코드를 푸시하면 Vercel이 자동으로:
- 변경사항 감지
- 새로 빌드
- 배포

### 환경 변수 수정

1. Vercel 대시보드 → 프로젝트 → **Settings** → **Environment Variables**
2. 변수 수정 또는 추가
3. **Redeploy** 클릭하여 변경사항 적용

### 도메인 설정

1. Vercel 대시보드 → 프로젝트 → **Settings** → **Domains**
2. 원하는 도메인 추가
3. DNS 설정 안내에 따라 도메인 연결

## 문제 해결

### 배포 실패

1. Vercel 대시보드의 **Deployments** 탭에서 오류 로그 확인
2. 환경 변수가 올바르게 설정되었는지 확인
3. `package.json`의 의존성 확인

### 빌드 오류

- TypeScript 오류: 로컬에서 `npm run build` 실행하여 확인
- 의존성 오류: `package.json` 확인

### 런타임 오류

- 환경 변수 확인
- Vercel 로그 확인 (Deployments → 해당 배포 → Logs)

## 체크리스트

배포 전:
- [ ] Git 설치됨
- [ ] GitHub 계정 있음
- [ ] Vercel 계정 있음
- [ ] Gemini API Key 준비됨
- [ ] Supabase 프로젝트 생성됨 (선택사항)

배포 후:
- [ ] 사이트 접속 가능
- [ ] 모든 기능 정상 작동
- [ ] 환경 변수 올바르게 설정됨

## 요약

1. ✅ Git 설치
2. ✅ GitHub 저장소 생성
3. ✅ 코드 푸시
4. ✅ Vercel에 프로젝트 연결
5. ✅ 환경 변수 설정
6. ✅ 배포 완료!

배포된 사이트: `https://your-project.vercel.app`
