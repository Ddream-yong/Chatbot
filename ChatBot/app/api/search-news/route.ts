import { NextRequest, NextResponse } from "next/server";
import axios from "axios";
import { XMLParser } from "fast-xml-parser";
import { supabase } from "@/lib/supabase";

export interface NewsItem {
  title: string;
  link: string;
  snippet: string;
  source: string;
  date?: string;
}

export async function POST(request: NextRequest) {
  try {
    const body = await request.json().catch(() => ({}));
    const { keyword } = body;

    if (!keyword || typeof keyword !== "string" || !keyword.trim()) {
      return NextResponse.json(
        { error: "유효한 키워드가 필요합니다." },
        { status: 400 }
      );
    }

    // Google News RSS를 사용하여 뉴스 검색
    const searchUrl = `https://news.google.com/rss/search?q=${encodeURIComponent(
      keyword.trim()
    )}&hl=ko&gl=KR&ceid=KR:ko`;

    let response;
    try {
      response = await axios.get(searchUrl, {
        headers: {
          "User-Agent":
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36",
          Accept: "application/rss+xml, application/xml, text/xml",
        },
        timeout: 10000, // 10초 타임아웃
      });
    } catch (axiosError: any) {
      console.error("뉴스 RSS 요청 오류:", axiosError.message);
      return NextResponse.json(
        { 
          error: "뉴스 검색에 실패했습니다.", 
          details: "Google News RSS에 연결할 수 없습니다. 네트워크 연결을 확인해주세요." 
        },
        { status: 500 }
      );
    }

    if (!response.data) {
      return NextResponse.json(
        { error: "뉴스 데이터를 받아올 수 없습니다." },
        { status: 500 }
      );
    }

    // XML 파싱
    let jsonObj;
    try {
      const parser = new XMLParser({
        ignoreAttributes: false,
        attributeNamePrefix: "@_",
        textNodeName: "#text",
        parseAttributeValue: true,
        trimValues: true,
        ignoreDeclaration: true,
        ignorePiTags: true,
      });

      jsonObj = parser.parse(response.data);
    } catch (parseError: any) {
      console.error("XML 파싱 오류:", parseError.message);
      return NextResponse.json(
        { error: "뉴스 데이터 파싱에 실패했습니다." },
        { status: 500 }
      );
    }

    const newsItems: NewsItem[] = [];

    // RSS 구조에 따라 파싱 (다양한 구조 지원)
    let items = [];
    if (jsonObj?.rss?.channel?.item) {
      items = jsonObj.rss.channel.item;
    } else if (jsonObj?.feed?.entry) {
      items = jsonObj.feed.entry;
    }

    const itemsArray = Array.isArray(items) ? items : items ? [items] : [];

    for (let i = 0; i < Math.min(itemsArray.length, 20); i++) {
      try {
        const item = itemsArray[i];
        if (!item) continue;

        const title = (item.title?.["#text"] || item.title || "").trim();
        let link = (item.link?.["@_href"] || item.link || "").trim();
        const description = (item.description?.["#text"] || item.description || item.summary?.["#text"] || item.summary || "").trim();
        const pubDate = (item.pubDate || item.published || "").trim();
        
        // Google News 링크는 실제 뉴스 링크로 변환 필요
        if (link && link.startsWith("https://news.google.com")) {
          // description에서 실제 링크 추출 시도
          const linkMatch = description.match(/href=["']([^"']+)["']/);
          if (linkMatch && linkMatch[1]) {
            link = linkMatch[1];
          }
        }

        // source 추출
        let source = "Google News";
        if (title.includes(" - ")) {
          const parts = title.split(" - ");
          if (parts.length > 1) {
            source = parts[parts.length - 1].trim();
          }
        } else if (item.source) {
          source = (item.source["#text"] || item.source).trim();
        }

        // snippet은 description 또는 title 사용
        const snippet = description || title;

        if (title && link) {
          newsItems.push({
            title: title.replace(/&lt;.*?&gt;/g, "").replace(/<[^>]*>/g, "").replace(/&[a-z]+;/gi, ""),
            link: link.startsWith("http") ? link : `https://${link}`,
            snippet: snippet.replace(/&lt;.*?&gt;/g, "").replace(/<[^>]*>/g, "").replace(/&[a-z]+;/gi, "").substring(0, 200),
            source: source || "Google News",
            date: pubDate || undefined,
          });
        }
      } catch (itemError: any) {
        console.error(`뉴스 아이템 ${i} 파싱 오류:`, itemError.message);
        continue; // 개별 아이템 오류는 건너뛰기
      }
    }

    if (newsItems.length === 0) {
      return NextResponse.json(
        { 
          error: "검색 결과가 없습니다.", 
          news: [],
          message: "다른 키워드로 검색해보세요." 
        },
        { status: 200 }
      );
    }

    // Supabase에 데이터 저장 (비동기, 실패해도 뉴스 검색은 정상 반환)
    try {
      // 1. 검색 키워드 저장
      const { data: searchData, error: searchError } = await supabase
        .from('news_searches')
        .insert([
          {
            keyword: keyword.trim(),
          }
        ])
        .select()
        .single();

      if (searchError) {
        console.error('검색 기록 저장 오류:', searchError);
      } else if (searchData) {
        // 2. 뉴스 기사들 저장
        const articlesToInsert = newsItems.map((item) => ({
          search_id: searchData.id,
          title: item.title,
          content: item.snippet, // snippet을 content로 저장
          link: item.link,
          source: item.source,
          date: item.date ? new Date(item.date).toISOString() : null,
        }));

        const { error: articlesError } = await supabase
          .from('news_articles')
          .insert(articlesToInsert);

        if (articlesError) {
          console.error('뉴스 기사 저장 오류:', articlesError);
        } else {
          console.log(`검색 키워드 "${keyword}"와 ${newsItems.length}개의 뉴스 기사가 DB에 저장되었습니다.`);
        }
      }
    } catch (dbError: any) {
      // DB 저장 실패는 로그만 남기고 뉴스 검색 결과는 정상 반환
      console.error('DB 저장 중 오류 발생 (뉴스 검색은 정상 작동):', dbError.message);
    }

    return NextResponse.json({ news: newsItems });
  } catch (error: any) {
    console.error("뉴스 검색 오류:", error);
    return NextResponse.json(
      { 
        error: "뉴스 검색에 실패했습니다.", 
        details: error.message || "알 수 없는 오류가 발생했습니다." 
      },
      { status: 500 }
    );
  }
}
