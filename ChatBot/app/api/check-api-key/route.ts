import { NextResponse } from "next/server";
import { cookies } from "next/headers";

export async function GET() {
  try {
    // 환경변수에 API Key가 설정되어 있는지 확인
    const hasEnvApiKey = !!process.env.GEMINI_API_KEY;
    
    // 쿠키에서도 확인
    let hasCookieApiKey = false;
    try {
      const cookieStore = await cookies();
      hasCookieApiKey = !!cookieStore.get("gemini_api_key")?.value;
    } catch (cookieError) {
      // 쿠키 읽기 실패는 무시 (개발 환경에서 발생할 수 있음)
      console.warn("쿠키 읽기 오류:", cookieError);
    }
    
    const hasApiKey = hasEnvApiKey || hasCookieApiKey;

    return NextResponse.json({ hasApiKey });
  } catch (error: any) {
    console.error("API Key 확인 오류:", error);
    return NextResponse.json(
      { hasApiKey: false, error: error.message },
      { status: 500 }
    );
  }
}
