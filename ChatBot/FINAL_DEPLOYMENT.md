# 최종 배포 가이드 - 바로 시작하기

## ✅ 배포 준비 완료 상태

프로젝트는 배포 준비가 완료되었습니다:
- ✅ 코드 검증 완료
- ✅ 보안 검증 완료
- ✅ 모든 파일 준비 완료
- ✅ 문서화 완료

## 🚀 배포 방법 선택

### 방법 1: GitHub Desktop 사용 (가장 쉬움, Git 설치 불필요)

1. **GitHub Desktop 다운로드**
   - https://desktop.github.com/ 접속
   - "Download for Windows" 클릭
   - 설치 파일 실행

2. **GitHub Desktop으로 업로드**
   - GitHub Desktop 실행
   - "File" → "Add Local Repository"
   - `C:\ChatBot` 폴더 선택
   - "Publish repository" 클릭
   - 저장소 이름: `news-chatbot`
   - "Publish repository" 클릭

3. **Vercel 배포**
   - [Vercel](https://vercel.com) 접속
   - GitHub 계정으로 로그인
   - "Add New Project" → `news-chatbot` 선택
   - 환경 변수 설정 후 배포

### 방법 2: Git 명령어 사용

#### 1단계: Git 설치

1. https://git-scm.com/download/win 접속
2. 다운로드 및 설치
3. PowerShell 재시작

#### 2단계: GitHub 업로드

```powershell
cd c:\ChatBot

# Git 초기화
git init

# 파일 추가
git add .

# 커밋
git commit -m "Initial commit: 뉴스 검색 AI 챗봇 with Supabase"

# GitHub 저장소 생성 후
git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git
git branch -M main
git push -u origin main
```

#### 3단계: Vercel 배포

1. [Vercel](https://vercel.com) 접속
2. GitHub 저장소 연결
3. 환경 변수 설정
4. 배포

### 방법 3: Vercel CLI 사용

```powershell
# Vercel CLI 설치
npm install -g vercel

# 로그인
vercel login

# 배포
cd c:\ChatBot
vercel
```

## 📋 환경 변수 설정 (Vercel)

배포 시 다음 환경 변수를 설정하세요:

### 필수
- `GEMINI_API_KEY` = Google Gemini API 키

### 선택사항 (Supabase 사용 시)
- `NEXT_PUBLIC_SUPABASE_URL` = Supabase 프로젝트 URL
- `NEXT_PUBLIC_SUPABASE_ANON_KEY` = Supabase anon key

## ⚡ 빠른 배포 (GitHub Desktop)

가장 쉬운 방법:

1. **GitHub Desktop 설치**: https://desktop.github.com/
2. **로컬 저장소 추가**: `C:\ChatBot` 폴더
3. **GitHub에 푸시**: "Publish repository"
4. **Vercel 배포**: https://vercel.com → 프로젝트 연결

## 📝 체크리스트

배포 전:
- [ ] GitHub 계정 있음
- [ ] Vercel 계정 있음
- [ ] Gemini API Key 준비됨
- [ ] Supabase 프로젝트 생성됨 (선택사항)

배포 후:
- [ ] 사이트 접속 가능
- [ ] 환경 변수 올바르게 설정됨
- [ ] 모든 기능 정상 작동

## 🎯 추천 방법

**GitHub Desktop 사용**을 추천합니다:
- ✅ Git 설치 불필요
- ✅ 시각적 인터페이스
- ✅ 간단한 클릭으로 업로드
- ✅ 자동으로 Git 관리

## 다음 단계

1. GitHub Desktop 다운로드 및 설치
2. 프로젝트 폴더 추가
3. GitHub에 푸시
4. Vercel에서 배포

자세한 내용은 `GITHUB_DEPLOY_STEPS.md` 참고
