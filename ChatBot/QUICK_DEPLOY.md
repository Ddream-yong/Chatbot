# 빠른 배포 가이드 (5분 완성)

## 🎯 가장 빠른 방법

### 1단계: GitHub Desktop 설치 (2분)

1. https://desktop.github.com/ 접속
2. "Download for Windows" 클릭
3. 설치 파일 실행
4. GitHub 계정으로 로그인

### 2단계: 프로젝트 업로드 (1분)

1. GitHub Desktop 실행
2. "File" → "Add Local Repository"
3. `C:\ChatBot` 폴더 선택
4. "Publish repository" 클릭
5. 저장소 이름: `news-chatbot`
6. "Publish repository" 클릭

✅ GitHub 업로드 완료!

### 3단계: Vercel 배포 (2분)

1. https://vercel.com 접속
2. GitHub 계정으로 로그인
3. "Add New Project" 클릭
4. `news-chatbot` 저장소 선택
5. "Import" 클릭

**환경 변수 설정:**
- Settings → Environment Variables
- `GEMINI_API_KEY` 추가 (필수)
- `NEXT_PUBLIC_SUPABASE_URL` 추가 (선택사항)
- `NEXT_PUBLIC_SUPABASE_ANON_KEY` 추가 (선택사항)
- "Deploy" 클릭

✅ 배포 완료!

## 🎉 완료!

배포된 사이트: `https://your-project.vercel.app`

## 문제 해결

### GitHub Desktop이 작동하지 않음
- Git을 직접 설치: https://git-scm.com/download/win
- `FINAL_DEPLOYMENT.md` 참고

### Vercel 배포 실패
- 환경 변수가 올바르게 설정되었는지 확인
- Vercel 대시보드의 Logs 확인
