# 최종 배포 단계별 가이드

## 현재 상태

✅ Git 사용자 정보 설정 완료

## 다음 단계

### 1단계: GitHub에 코드 업로드 ⭐ (현재 단계)

#### 옵션 A: GitHub Desktop 사용 (가장 쉬움)

1. **GitHub Desktop 설치**
   - https://desktop.github.com/
   - 다운로드 및 설치
   - GitHub 계정 로그인

2. **프로젝트 업로드**
   - GitHub Desktop 실행
   - File → Add Local Repository
   - `C:\Chatbot` 선택
   - "Publish repository" 클릭
   - 저장소 이름: `news-chatbot`

#### 옵션 B: Git 명령어 사용

```powershell
cd c:\Chatbot
.\push-to-github.ps1
```

**⚠️ 주의**: Git이 인식되지 않으면 PowerShell을 재시작하세요.

---

### 2단계: GitHub 업로드 확인

브라우저에서 확인:
- https://github.com/YOUR_USERNAME/news-chatbot
- 파일 목록이 보이면 성공

---

### 3단계: Vercel에서 프로젝트 Import

1. **Vercel 대시보드 접속**
   - https://vercel.com
   - 로그인 상태 확인

2. **프로젝트 추가**
   - "Add New Project" 클릭
   - `news-chatbot` 저장소 선택
   - "Import" 클릭

3. **프로젝트 설정**
   - Framework: Next.js (자동 감지)
   - 기본 설정 유지

---

### 4단계: 환경 변수 설정

**Settings → Environment Variables**에서:

1. **GEMINI_API_KEY** (필수)
   ```
   Name: GEMINI_API_KEY
   Value: [Google Gemini API 키]
   Environment: ✅ Production ✅ Preview ✅ Development
   ```

2. **NEXT_PUBLIC_SUPABASE_URL** (선택사항)
   ```
   Name: NEXT_PUBLIC_SUPABASE_URL
   Value: [Supabase 프로젝트 URL]
   ```

3. **NEXT_PUBLIC_SUPABASE_ANON_KEY** (선택사항)
   ```
   Name: NEXT_PUBLIC_SUPABASE_ANON_KEY
   Value: [Supabase anon key]
   ```

**각 변수 추가 후 "Save" 클릭**

---

### 5단계: 배포 실행

1. 모든 환경 변수 저장 완료
2. **"Deploy"** 버튼 클릭
3. 배포 진행 상황 확인 (2-3분)

---

### 6단계: 배포 완료 확인

- ✅ 배포 성공 메시지
- 배포된 사이트 URL 제공
- "Visit" 버튼으로 접속 테스트

---

## 🆘 문제 해결

### GitHub 저장소가 비어있음

- GitHub Desktop으로 다시 업로드
- 또는 `push-to-github.ps1` 스크립트 실행

### Git이 인식되지 않음

- PowerShell 재시작
- 또는 GitHub Desktop 사용

### Vercel Import 실패

- GitHub 저장소에 파일이 있는지 확인
- 저장소 이름 확인 (`news-chatbot`)

---

## 📚 참고 문서

- `GITHUB_EMPTY_REPO_FIX.md` - GitHub 저장소 비어있음 해결
- `VERCEL_DEPLOYMENT.md` - Vercel 배포 상세 가이드
- `ENV_VARIABLES_GUIDE.md` - 환경 변수 설정 가이드

---

## 완료!

모든 단계를 완료하면 전 세계 어디서나 접속 가능한 웹사이트가 됩니다! 🎉
