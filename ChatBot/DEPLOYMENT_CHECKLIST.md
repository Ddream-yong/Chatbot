# 배포 체크리스트

## 배포 전 확인 사항

### ✅ 코드 준비
- [ ] 모든 파일이 프로젝트 폴더에 있음
- [ ] `.env.local` 파일이 `.gitignore`에 포함되어 있음
- [ ] API 키가 코드에 하드코딩되지 않음
- [ ] `package.json`이 올바르게 설정됨

### ✅ GitHub 업로드
- [ ] GitHub 저장소 생성됨
- [ ] 로컬 코드가 GitHub에 푸시됨
- [ ] 저장소가 Public 또는 Private로 설정됨

### ✅ Vercel 준비
- [ ] Vercel 계정 생성됨
- [ ] GitHub 계정과 연결됨
- [ ] 프로젝트를 Vercel에 가져옴

### ✅ 환경 변수 준비
- [ ] Google Gemini API 키 준비됨
- [ ] Supabase URL 및 Key 준비됨 (사용하는 경우)

## Vercel 배포 체크리스트

### 환경 변수 설정
- [ ] `GEMINI_API_KEY` 추가됨
- [ ] `NEXT_PUBLIC_SUPABASE_URL` 추가됨 (사용하는 경우)
- [ ] `NEXT_PUBLIC_SUPABASE_ANON_KEY` 추가됨 (사용하는 경우)
- [ ] 모든 환경 변수에 Production, Preview, Development 체크됨

### 배포 실행
- [ ] "Deploy" 버튼 클릭
- [ ] 배포 진행 상황 확인
- [ ] 배포 완료 대기

### 배포 후 확인
- [ ] 배포 성공 메시지 확인
- [ ] 사이트 URL 접속 테스트
- [ ] 뉴스 검색 기능 테스트
- [ ] AI 요약 기능 테스트
- [ ] 챗봇 대화 기능 테스트

## 문제 해결 체크리스트

배포 실패 시:
- [ ] 빌드 로그 확인
- [ ] 환경 변수 이름 확인
- [ ] 환경 변수 값 확인
- [ ] 로컬 빌드 테스트 (`npm run build`)

## 완료!

모든 항목을 체크하면 배포가 완료됩니다! 🚀
