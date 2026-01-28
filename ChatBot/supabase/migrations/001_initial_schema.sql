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

-- RLS (Row Level Security) 활성화 (선택사항)
-- ALTER TABLE news_searches ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE news_articles ENABLE ROW LEVEL SECURITY;

-- 모든 사용자가 읽기/쓰기 가능하도록 정책 설정 (개발 환경용)
-- 프로덕션에서는 더 엄격한 정책을 설정하세요
-- CREATE POLICY "Allow all operations" ON news_searches FOR ALL USING (true) WITH CHECK (true);
-- CREATE POLICY "Allow all operations" ON news_articles FOR ALL USING (true) WITH CHECK (true);
