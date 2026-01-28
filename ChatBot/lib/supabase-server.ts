import { createClient } from '@supabase/supabase-js';

// 서버 사이드 전용 Supabase 클라이언트
// 환경 변수에서 URL과 Anon Key를 가져옵니다
const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL || '';
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY || '';

if (!supabaseUrl || !supabaseAnonKey) {
  console.warn('Supabase 환경 변수가 설정되지 않았습니다. DB 기능이 작동하지 않을 수 있습니다.');
}

// 서버 사이드에서 사용할 Supabase 클라이언트
// auth.persistSession을 false로 설정하여 서버에서 세션을 유지하지 않음
export const supabaseServer = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    persistSession: false,
    autoRefreshToken: false,
  },
});
