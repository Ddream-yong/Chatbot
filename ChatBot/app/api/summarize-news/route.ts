import { NextRequest, NextResponse } from "next/server";
import { GoogleGenerativeAI } from "@google/generative-ai";
import { cookies } from "next/headers";

async function getApiKey() {
  // 환경변수에서 먼저 확인
  if (process.env.GEMINI_API_KEY) {
    return process.env.GEMINI_API_KEY;
  }
  
  // 쿠키에서 확인
  const cookieStore = await cookies();
  const apiKeyFromCookie = cookieStore.get("gemini_api_key")?.value;
  if (apiKeyFromCookie) {
    return apiKeyFromCookie;
  }
  
  return null;
}

export async function POST(request: NextRequest) {
  try {
    const { news } = await request.json();

    if (!news || !Array.isArray(news) || news.length === 0) {
      return NextResponse.json(
        { error: "뉴스 데이터가 필요합니다." },
        { status: 400 }
      );
    }

    const apiKey = await getApiKey();
    if (!apiKey) {
      return NextResponse.json(
        { error: "Gemini API 키가 설정되지 않았습니다. API Key를 먼저 설정해주세요." },
        { status: 500 }
      );
    }

    let genAI;
    let model;
    try {
      genAI = new GoogleGenerativeAI(apiKey);
      // 최신 모델 사용 시도, 없으면 fallback
      try {
        model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });
      } catch {
        model = genAI.getGenerativeModel({ model: "gemini-pro" });
      }
    } catch (genAIError: any) {
      console.error("Gemini AI 초기화 오류:", genAIError);
      return NextResponse.json(
        { error: "AI 모델 초기화에 실패했습니다.", details: genAIError.message },
        { status: 500 }
      );
    }

    // 뉴스 내용을 텍스트로 변환
    const newsText = news
      .map((item: any, index: number) => {
        return `${index + 1}. ${item.title}\n   ${item.snippet}\n   출처: ${item.source}`;
      })
      .join("\n\n");

    const prompt = `다음은 검색된 뉴스 기사들입니다. 이 뉴스들을 종합적으로 요약해주세요. 주요 내용, 핵심 포인트, 그리고 전체적인 흐름을 파악하여 간결하고 명확하게 요약해주세요.\n\n${newsText}\n\n위 뉴스들을 요약해주세요:`;

    let result;
    let response;
    let summary;
    
    try {
      result = await model.generateContent(prompt);
      response = await result.response;
      summary = response.text();
      
      if (!summary || summary.trim().length === 0) {
        throw new Error("요약 결과가 비어있습니다.");
      }
    } catch (genError: any) {
      console.error("Gemini API 호출 오류:", genError);
      
      // API 키 오류인지 확인
      if (genError.message?.includes("API_KEY") || genError.message?.includes("401") || genError.message?.includes("403")) {
        return NextResponse.json(
          { error: "API 키가 유효하지 않습니다. API Key를 확인해주세요." },
          { status: 401 }
        );
      }
      
      return NextResponse.json(
        { error: "뉴스 요약 생성에 실패했습니다.", details: genError.message || "알 수 없는 오류" },
        { status: 500 }
      );
    }

    return NextResponse.json({ summary });
  } catch (error: any) {
    console.error("뉴스 요약 오류:", error);
    return NextResponse.json(
      { error: "뉴스 요약에 실패했습니다.", details: error.message },
      { status: 500 }
    );
  }
}
