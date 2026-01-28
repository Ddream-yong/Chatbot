import { createClient } from '@supabase/supabase-js';

// Supabase 클라이언트 생성
// 환경 변수에서 URL과 Anon Key를 가져옵니다
const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL || '';
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY || '';

if (!supabaseUrl || !supabaseAnonKey) {
  console.warn('Supabase 환경 변수가 설정되지 않았습니다. DB 기능이 작동하지 않을 수 있습니다.');
}

// 서버 사이드에서 사용할 Supabase 클라이언트
export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    persistSession: false, // 서버 사이드에서는 세션을 유지하지 않음
  },
});

// 타입 정의
export interface NewsSearch {
  id?: string;
  keyword: string;
  created_at?: string;
}

export interface NewsArticle {
  id?: string;
  search_id: string;
  title: string;
  content: string;
  link: string;
  source: string;
  date?: string;
  created_at?: string;
}
