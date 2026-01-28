import { NextRequest, NextResponse } from "next/server";
import { supabase } from "@/lib/supabase";

// 검색 기록 조회 API
export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const limit = parseInt(searchParams.get('limit') || '10', 10);
    const offset = parseInt(searchParams.get('offset') || '0', 10);

    // 최근 검색 기록 조회
    const { data: searches, error: searchError } = await supabase
      .from('news_searches')
      .select('*')
      .order('created_at', { ascending: false })
      .range(offset, offset + limit - 1);

    if (searchError) {
      console.error('검색 기록 조회 오류:', searchError);
      return NextResponse.json(
        { error: "검색 기록을 불러올 수 없습니다.", details: searchError.message },
        { status: 500 }
      );
    }

    return NextResponse.json({ searches: searches || [] });
  } catch (error: any) {
    console.error("검색 기록 조회 오류:", error);
    return NextResponse.json(
      { error: "검색 기록 조회에 실패했습니다.", details: error.message },
      { status: 500 }
    );
  }
}
