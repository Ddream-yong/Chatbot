import { NextRequest, NextResponse } from "next/server";
import { supabase } from "@/lib/supabase";

// 특정 검색의 뉴스 기사 조회 API
export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const searchId = searchParams.get('search_id');
    const keyword = searchParams.get('keyword');

    if (!searchId && !keyword) {
      return NextResponse.json(
        { error: "search_id 또는 keyword가 필요합니다." },
        { status: 400 }
      );
    }

    let query = supabase
      .from('news_articles')
      .select('*, news_searches!inner(keyword)')
      .order('created_at', { ascending: false });

    if (searchId) {
      query = query.eq('search_id', searchId);
    } else if (keyword) {
      query = query.eq('news_searches.keyword', keyword);
    }

    const { data: articles, error: articlesError } = await query;

    if (articlesError) {
      console.error('뉴스 기사 조회 오류:', articlesError);
      return NextResponse.json(
        { error: "뉴스 기사를 불러올 수 없습니다.", details: articlesError.message },
        { status: 500 }
      );
    }

    return NextResponse.json({ articles: articles || [] });
  } catch (error: any) {
    console.error("뉴스 기사 조회 오류:", error);
    return NextResponse.json(
      { error: "뉴스 기사 조회에 실패했습니다.", details: error.message },
      { status: 500 }
    );
  }
}
