# 보안 가이드

## API Key 보안

이 프로젝트는 Google Gemini API Key를 사용합니다. API Key가 GitHub나 다른 공개 저장소에 노출되지 않도록 주의하세요.

### 안전한 API Key 관리 방법

1. **환경 변수 사용 (권장)**
   - `.env.local` 파일에 API Key를 저장
   - `.env.local`은 `.gitignore`에 포함되어 있어 Git에 커밋되지 않습니다
   - Vercel 배포 시 환경 변수로 설정

2. **쿠키 저장 (개발 환경)**
   - 개발 환경에서만 사용
   - 프로덕션에서는 환경 변수 사용을 권장합니다

3. **절대 하지 말아야 할 것**
   - ❌ API Key를 코드에 직접 작성
   - ❌ API Key를 GitHub에 커밋
   - ❌ API Key를 공개 저장소에 업로드
   - ❌ API Key를 클라이언트 사이드 코드에 노출

### Git에 실수로 커밋한 경우

만약 API Key를 실수로 Git에 커밋했다면:

1. 즉시 해당 API Key를 무효화하고 새로 발급받으세요
2. Git 히스토리에서 제거하세요:
   ```bash
   git filter-branch --force --index-filter \
   "git rm --cached --ignore-unmatch .env.local" \
   --prune-empty --tag-name-filter cat -- --all
   ```
3. GitHub에 강제 푸시하세요 (주의: 팀원과 협의 후 진행)

### Vercel 배포 시

Vercel 대시보드에서 환경 변수를 설정하세요:
- Settings → Environment Variables
- `GEMINI_API_KEY` 추가
- Production, Preview, Development 환경에 각각 설정
