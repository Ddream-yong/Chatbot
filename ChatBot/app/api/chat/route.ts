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
    const { message, news, keyword } = await request.json();

    if (!message) {
      return NextResponse.json(
        { error: "메시지가 필요합니다." },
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

    // 뉴스 내용을 컨텍스트로 포함
    let context = "";
    if (news && Array.isArray(news) && news.length > 0) {
      const newsText = news
        .map((item: any, index: number) => {
          return `${index + 1}. ${item.title}\n   ${item.snippet}\n   출처: ${item.source}`;
        })
        .join("\n\n");
      context = `다음은 "${keyword}" 키워드로 검색된 뉴스 기사들입니다:\n\n${newsText}\n\n`;
    }

    const prompt = `${context}사용자가 다음 질문을 했습니다: "${message}"\n\n위 뉴스 기사들을 참고하여 사용자의 질문에 친절하고 정확하게 답변해주세요. 뉴스 내용을 바탕으로 답변하되, 만약 뉴스에서 답을 찾을 수 없다면 그렇게 말씀해주세요.`;

    let result;
    let response;
    let responseText;
    
    try {
      result = await model.generateContent(prompt);
      response = await result.response;
      responseText = response.text();
      
      if (!responseText || responseText.trim().length === 0) {
        throw new Error("응답이 비어있습니다.");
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
        { error: "챗봇 응답 생성에 실패했습니다.", details: genError.message || "알 수 없는 오류" },
        { status: 500 }
      );
    }

    return NextResponse.json({ response: responseText });
  } catch (error: any) {
    console.error("챗봇 오류:", error);
    return NextResponse.json(
      { error: "챗봇 응답 생성에 실패했습니다.", details: error.message },
      { status: 500 }
    );
  }
}
