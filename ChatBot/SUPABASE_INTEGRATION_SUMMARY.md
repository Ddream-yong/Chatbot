# Supabase 통합 완료 요약

## 구현된 기능

### 1. 데이터베이스 스키마

두 개의 테이블이 생성됩니다:

#### `news_searches` 테이블
- 검색 키워드와 검색 시간 저장
- 필드: `id`, `keyword`, `created_at`

#### `news_articles` 테이블
- 수집한 뉴스 기사 정보 저장
- 필드: `id`, `search_id`, `title`, `content`, `link`, `source`, `date`, `created_at`
- `search_id`는 `news_searches` 테이블과 외래 키 관계

### 2. 자동 저장 기능

뉴스 검색 시 자동으로 DB에 저장됩니다:
1. 검색 키워드가 `news_searches` 테이블에 저장
2. 검색된 각 뉴스 기사가 `news_articles` 테이블에 저장
3. DB 저장 실패 시에도 뉴스 검색 기능은 정상 작동 (에러 로그만 기록)

### 3. 추가 API 엔드포인트

#### 검색 기록 조회
```
GET /api/news-history?limit=10&offset=0
```
최근 검색 기록을 조회합니다.

#### 뉴스 기사 조회
```
GET /api/news-articles?search_id={search_id}
GET /api/news-articles?keyword={keyword}
```
특정 검색의 뉴스 기사들을 조회합니다.

## 생성된 파일

1. **`lib/supabase.ts`** - Supabase 클라이언트 설정
2. **`lib/supabase-server.ts`** - 서버 사이드 전용 클라이언트
3. **`supabase/migrations/001_initial_schema.sql`** - 데이터베이스 스키마 SQL
4. **`app/api/news-history/route.ts`** - 검색 기록 조회 API
5. **`app/api/news-articles/route.ts`** - 뉴스 기사 조회 API
6. **`SUPABASE_SETUP.md`** - Supabase 설정 가이드

## 수정된 파일

1. **`package.json`** - `@supabase/supabase-js` 패키지 추가
2. **`app/api/search-news/route.ts`** - DB 저장 기능 추가
3. **`.env.example`** - Supabase 환경 변수 추가
4. **`README.md`** - Supabase 관련 내용 추가

## 다음 단계

### 1. Supabase 프로젝트 생성
- [Supabase](https://supabase.com)에서 프로젝트 생성
- 자세한 방법: `SUPABASE_SETUP.md` 참고

### 2. 데이터베이스 스키마 생성
- Supabase SQL Editor에서 `supabase/migrations/001_initial_schema.sql` 실행

### 3. 환경 변수 설정
`.env.local` 파일 생성:
```env
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
```

### 4. 패키지 설치
```powershell
npm install
```

### 5. 서버 실행 및 테스트
```powershell
npm run dev
```

뉴스를 검색하면 자동으로 DB에 저장됩니다!

## 데이터 흐름

1. 사용자가 키워드 입력
2. Google News에서 뉴스 검색
3. 뉴스 데이터 반환 (사용자에게 표시)
4. **동시에 Supabase에 저장:**
   - 검색 키워드 → `news_searches` 테이블
   - 각 뉴스 기사 → `news_articles` 테이블

## 보안

- ✅ API 키는 환경 변수로 관리
- ✅ `.env.local`은 `.gitignore`에 포함되어 GitHub에 업로드되지 않음
- ✅ Supabase Anon Key는 공개되어도 안전 (RLS로 보호 가능)
- ✅ DB 저장 실패 시에도 앱은 정상 작동

## 문제 해결

### DB에 저장되지 않음
- Supabase 환경 변수가 올바르게 설정되었는지 확인
- Supabase 대시보드에서 테이블이 생성되었는지 확인
- 서버 콘솔 로그에서 오류 메시지 확인

### 패키지 설치 오류
```powershell
npm install @supabase/supabase-js
```

자세한 내용은 `SUPABASE_SETUP.md`를 참고하세요.
