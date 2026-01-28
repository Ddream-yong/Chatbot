# GitHub 업로드 및 배포 가이드

## 현재 상태

✅ Git 저장소가 초기화되어 있습니다.

## 다음 단계

### 1단계: GitHub 저장소 생성

1. 브라우저에서 https://github.com/new 접속
2. 저장소 이름: `news-chatbot` (또는 원하는 이름)
3. **Public** 또는 **Private** 선택
4. **"Add a README file" 체크 해제** (이미 로컬에 파일이 있음)
5. **"Create repository"** 클릭

### 2단계: 로컬 저장소와 GitHub 연결

PowerShell에서 다음 명령 실행:

```powershell
cd c:\Chatbot

# 원격 저장소 추가 (YOUR_USERNAME을 실제 GitHub 사용자명으로 변경)
git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git

# 기본 브랜치를 main으로 설정
git branch -M main

# GitHub에 푸시
git push -u origin main
```

### 3단계: Vercel 배포

1. **Vercel 접속**
   - https://vercel.com 접속
   - GitHub 계정으로 로그인

2. **프로젝트 추가**
   - "Add New Project" 클릭
   - `news-chatbot` 저장소 선택
   - "Import" 클릭

3. **환경 변수 설정**
   - Settings → Environment Variables 클릭
   - 다음 변수 추가:

   **GEMINI_API_KEY** (필수)
   - Name: `GEMINI_API_KEY`
   - Value: Google Gemini API 키
   - Environment: ✅ Production, ✅ Preview, ✅ Development

   **NEXT_PUBLIC_SUPABASE_URL** (선택사항)
   - Name: `NEXT_PUBLIC_SUPABASE_URL`
   - Value: Supabase 프로젝트 URL

   **NEXT_PUBLIC_SUPABASE_ANON_KEY** (선택사항)
   - Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - Value: Supabase anon key

4. **배포**
   - "Deploy" 버튼 클릭
   - 배포 완료까지 대기 (약 2-3분)

## 자동화 스크립트

Git 저장소 설정을 자동화하려면:

```powershell
cd c:\Chatbot
.\setup-git-repo.ps1
```

이 스크립트는:
- Git 설치 확인
- 저장소 초기화 (필요한 경우)
- 파일 추가
- 커밋 생성

## 문제 해결

### Git 명령이 인식되지 않는 경우

1. **PowerShell 재시작** (가장 중요!)
2. Git 설치 확인: `git --version`
3. 시스템 재부팅 (필요한 경우)

### GitHub 푸시 실패

- GitHub 인증 정보 확인
- Personal Access Token 사용 (필요한 경우)
- 저장소 URL 확인

## 완료!

배포가 완료되면 Vercel에서 제공하는 URL로 사이트에 접속할 수 있습니다.
