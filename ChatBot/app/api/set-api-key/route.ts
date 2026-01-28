import { NextRequest, NextResponse } from "next/server";
import { cookies } from "next/headers";

export async function POST(request: NextRequest) {
  try {
    const { apiKey } = await request.json();

    if (!apiKey || typeof apiKey !== "string" || !apiKey.trim()) {
      return NextResponse.json(
        { error: "유효한 API Key를 입력해주세요." },
        { status: 400 }
      );
    }

    // API Key 유효성 검사 (간단한 형식 체크)
    if (!apiKey.startsWith("AIza")) {
      return NextResponse.json(
        { error: "올바른 Gemini API Key 형식이 아닙니다." },
        { status: 400 }
      );
    }

    // 실제로는 환경변수를 런타임에 설정할 수 없으므로,
    // 세션 쿠키나 서버 메모리에 저장하는 방식을 사용해야 합니다.
    // 하지만 더 안전한 방법은 환경변수로 설정하는 것이므로,
    // 여기서는 간단한 검증만 수행하고 사용자에게 환경변수 설정을 안내합니다.

    // 개발 환경에서는 쿠키에 저장 (프로덕션에서는 환경변수 사용 권장)
    try {
      const cookieStore = await cookies();
      cookieStore.set("gemini_api_key", apiKey.trim(), {
        httpOnly: true,
        secure: process.env.NODE_ENV === "production",
        sameSite: "strict",
        maxAge: 60 * 60 * 24 * 30, // 30일
        path: "/",
      });
    } catch (cookieError: any) {
      console.error("쿠키 설정 오류:", cookieError);
      return NextResponse.json(
        { error: "API Key 저장에 실패했습니다.", details: cookieError.message },
        { status: 500 }
      );
    }

    return NextResponse.json({ success: true, message: "API Key가 성공적으로 저장되었습니다." });
  } catch (error: any) {
    console.error("API Key 설정 오류:", error);
    return NextResponse.json(
      { error: "API Key 설정에 실패했습니다.", details: error.message },
      { status: 500 }
    );
  }
}
