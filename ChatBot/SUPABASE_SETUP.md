# Supabase 설정 가이드

## 1. Supabase 프로젝트 생성

1. [Supabase](https://supabase.com) 접속
2. "Start your project" 클릭
3. GitHub 계정으로 로그인
4. "New Project" 클릭
5. 프로젝트 정보 입력:
   - **Name**: 프로젝트 이름 (예: news-chatbot)
   - **Database Password**: 강력한 비밀번호 설정 (저장해두세요!)
   - **Region**: 가장 가까운 리전 선택
6. "Create new project" 클릭
7. 프로젝트 생성 완료까지 대기 (약 2분)

## 2. 데이터베이스 스키마 생성

### 방법 1: SQL Editor 사용 (권장)

1. Supabase 대시보드에서 **SQL Editor** 클릭
2. "New query" 클릭
3. 다음 SQL 코드를 복사하여 붙여넣기:

```sql
-- 뉴스 검색 기록 테이블
CREATE TABLE IF NOT EXISTS news_searches (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  keyword TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 뉴스 기사 테이블
CREATE TABLE IF NOT EXISTS news_articles (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  search_id UUID NOT NULL REFERENCES news_searches(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  link TEXT NOT NULL,
  source TEXT NOT NULL,
  date TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 인덱스 생성 (검색 성능 향상)
CREATE INDEX IF NOT EXISTS idx_news_searches_keyword ON news_searches(keyword);
CREATE INDEX IF NOT EXISTS idx_news_searches_created_at ON news_searches(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_news_articles_search_id ON news_articles(search_id);
CREATE INDEX IF NOT EXISTS idx_news_articles_created_at ON news_articles(created_at DESC);
```

4. "Run" 클릭하여 실행
5. 성공 메시지 확인

### 방법 2: 마이그레이션 파일 사용

프로젝트의 `supabase/migrations/001_initial_schema.sql` 파일 내용을 Supabase SQL Editor에 복사하여 실행하세요.

## 3. API 키 확인

1. Supabase 대시보드에서 **Settings** → **API** 클릭
2. 다음 정보를 복사:
   - **Project URL**: `NEXT_PUBLIC_SUPABASE_URL`에 사용
   - **anon public key**: `NEXT_PUBLIC_SUPABASE_ANON_KEY`에 사용

## 4. 환경 변수 설정

### 로컬 환경

`.env.local` 파일 생성 (프로젝트 루트에):

```env
# Gemini API Key
GEMINI_API_KEY=your_gemini_api_key_here

# Supabase 설정
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
```

**중요**: `.env.local` 파일은 `.gitignore`에 포함되어 있어 GitHub에 업로드되지 않습니다.

### Vercel 배포

1. Vercel 대시보드 → 프로젝트 선택 → **Settings** → **Environment Variables**
2. 다음 변수 추가:
   - `NEXT_PUBLIC_SUPABASE_URL`: Supabase Project URL
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`: Supabase anon public key
3. **Environment**: Production, Preview, Development 모두 선택
4. "Save" 클릭

## 5. 패키지 설치

```powershell
cd c:\ChatBot
npm install
```

`@supabase/supabase-js` 패키지가 자동으로 설치됩니다.

## 6. 테스트

서버 실행 후 뉴스를 검색하면 자동으로 DB에 저장됩니다:

```powershell
npm run dev
```

브라우저에서 `http://localhost:3000` 접속 후 키워드로 뉴스 검색을 시도하세요.

Supabase 대시보드의 **Table Editor**에서 `news_searches`와 `news_articles` 테이블에 데이터가 저장되는지 확인할 수 있습니다.

## 데이터베이스 구조

### news_searches 테이블
- `id`: UUID (자동 생성)
- `keyword`: 검색 키워드
- `created_at`: 검색 시간

### news_articles 테이블
- `id`: UUID (자동 생성)
- `search_id`: 검색 기록 ID (외래 키)
- `title`: 뉴스 제목
- `content`: 뉴스 내용 (snippet)
- `link`: 뉴스 링크
- `source`: 뉴스 출처
- `date`: 뉴스 발행일
- `created_at`: 저장 시간

## 보안 주의사항

- ✅ `NEXT_PUBLIC_SUPABASE_ANON_KEY`는 공개되어도 안전합니다 (Row Level Security로 보호)
- ✅ 서버 사이드에서만 사용하는 경우 Service Role Key는 사용하지 마세요
- ✅ RLS 정책을 설정하여 접근 권한을 제어할 수 있습니다
- ❌ Service Role Key는 절대 클라이언트에 노출하지 마세요

## 문제 해결

### "Supabase 환경 변수가 설정되지 않았습니다" 경고

- `.env.local` 파일이 프로젝트 루트에 있는지 확인
- 환경 변수 이름이 정확한지 확인 (`NEXT_PUBLIC_` 접두사 필수)
- 서버 재시작

### DB 저장 실패

- Supabase 프로젝트가 활성화되어 있는지 확인
- 테이블이 올바르게 생성되었는지 확인
- API 키가 올바른지 확인
- Supabase 대시보드의 Logs에서 오류 확인

## 추가 기능

### 검색 기록 조회 API

```
GET /api/news-history?limit=10&offset=0
```

### 특정 검색의 뉴스 기사 조회 API

```
GET /api/news-articles?search_id={search_id}
GET /api/news-articles?keyword={keyword}
```
