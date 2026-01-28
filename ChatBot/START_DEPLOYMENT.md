# 🚀 배포 시작하기

## 현재 상태

✅ **배포 준비 완료!**
- 코드 검증 완료
- 보안 검증 완료
- 모든 파일 준비 완료

## ⚡ 가장 쉬운 배포 방법 (Git 설치 불필요)

### 방법 1: GitHub Desktop 사용 (추천)

#### 1단계: GitHub Desktop 설치

1. 브라우저에서 https://desktop.github.com/ 접속
2. "Download for Windows" 클릭
3. 다운로드한 파일 실행
4. 설치 마법사 따라하기
5. GitHub 계정으로 로그인

#### 2단계: 프로젝트 업로드

1. GitHub Desktop 실행
2. 상단 메뉴에서 **"File"** → **"Add Local Repository"** 클릭
3. **"Choose..."** 버튼 클릭
4. `C:\ChatBot` 폴더 선택
5. **"Add Repository"** 클릭
6. 왼쪽 하단의 **"Publish repository"** 버튼 클릭
7. 저장소 이름: `news-chatbot` (또는 원하는 이름)
8. **"Publish repository"** 클릭

✅ **GitHub 업로드 완료!**

#### 3단계: Vercel 배포

1. 브라우저에서 https://vercel.com 접속
2. GitHub 계정으로 로그인
3. **"Add New Project"** 클릭
4. 저장소 목록에서 `news-chatbot` 선택
5. **"Import"** 클릭

**환경 변수 설정:**
1. **"Settings"** → **"Environment Variables"** 클릭
2. 다음 변수 추가:

   **GEMINI_API_KEY** (필수)
   - Name: `GEMINI_API_KEY`
   - Value: Google Gemini API 키
   - Environment: ✅ Production, ✅ Preview, ✅ Development
   - **"Save"** 클릭

   **NEXT_PUBLIC_SUPABASE_URL** (선택사항)
   - Name: `NEXT_PUBLIC_SUPABASE_URL`
   - Value: Supabase 프로젝트 URL
   - Environment: ✅ Production, ✅ Preview, ✅ Development
   - **"Save"** 클릭

   **NEXT_PUBLIC_SUPABASE_ANON_KEY** (선택사항)
   - Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - Value: Supabase anon key
   - Environment: ✅ Production, ✅ Preview, ✅ Development
   - **"Save"** 클릭

3. **"Deploy"** 버튼 클릭
4. 배포 완료까지 대기 (약 2-3분)

✅ **배포 완료!**

배포된 사이트 URL이 표시됩니다: `https://your-project.vercel.app`

## 📋 배포 체크리스트

### GitHub 업로드 전
- [x] 코드 검증 완료
- [x] 보안 검증 완료
- [x] `.gitignore` 확인 완료
- [ ] GitHub Desktop 설치 (또는 Git 설치)

### Vercel 배포 전
- [ ] GitHub에 코드 업로드 완료
- [ ] Vercel 계정 생성
- [ ] Gemini API Key 준비
- [ ] Supabase 프로젝트 생성 (선택사항)

### 배포 후 확인
- [ ] 사이트 접속 가능
- [ ] 환경 변수 올바르게 설정됨
- [ ] 뉴스 검색 기능 테스트
- [ ] AI 요약 기능 테스트
- [ ] 챗봇 대화 기능 테스트

## 🎯 다음 단계

1. **GitHub Desktop 다운로드**: https://desktop.github.com/
2. **프로젝트 업로드**: 위의 2단계 참고
3. **Vercel 배포**: 위의 3단계 참고

## 💡 팁

- GitHub Desktop은 Git을 자동으로 설치합니다
- Vercel은 GitHub 저장소 변경 시 자동으로 재배포합니다
- 환경 변수는 나중에 수정할 수 있습니다

## 문제 해결

자세한 내용은 `DEPLOYMENT_GUIDE.md` 또는 `FINAL_DEPLOYMENT.md` 참고
