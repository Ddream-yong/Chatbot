"use client";

import { useState } from "react";
import { NewsItem } from "@/app/page";

interface NewsSearchProps {
  onNewsFetched: (news: NewsItem[]) => void;
  onSummaryGenerated: (summary: string) => void;
  isLoading: boolean;
  setIsLoading: (loading: boolean) => void;
  setSearchKeyword: (keyword: string) => void;
}

export default function NewsSearch({
  onNewsFetched,
  onSummaryGenerated,
  isLoading,
  setIsLoading,
  setSearchKeyword,
}: NewsSearchProps) {
  const [keyword, setKeyword] = useState("");

  const handleSearch = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!keyword.trim()) return;

    setIsLoading(true);
    setSearchKeyword(keyword);

    try {
      // 뉴스 검색
      const newsResponse = await fetch("/api/search-news", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ keyword }),
      });

      const newsData = await newsResponse.json();

      if (!newsResponse.ok) {
        const errorMessage = newsData.error || newsData.details || "뉴스 검색에 실패했습니다.";
        throw new Error(errorMessage);
      }

      onNewsFetched(newsData.news || []);

      // 뉴스 요약
      if (newsData.news && newsData.news.length > 0) {
        try {
          const summaryResponse = await fetch("/api/summarize-news", {
            method: "POST",
            headers: {
              "Content-Type": "application/json",
            },
            body: JSON.stringify({ news: newsData.news }),
          });

          const summaryData = await summaryResponse.json();

          if (summaryResponse.ok) {
            onSummaryGenerated(summaryData.summary || "");
          } else {
            // 요약 실패는 치명적이지 않으므로 경고만 표시
            console.warn("뉴스 요약 실패:", summaryData.error || summaryData.details);
            if (summaryData.error?.includes("API 키")) {
              alert("뉴스 요약을 위해 API Key가 필요합니다. API Key를 설정해주세요.");
            }
          }
        } catch (summaryError: any) {
          // 요약 오류는 치명적이지 않으므로 로그만 남김
          console.warn("뉴스 요약 오류:", summaryError.message);
        }
      }
    } catch (error: any) {
      console.error("Error:", error);
      const errorMessage = error.message || "오류가 발생했습니다. 다시 시도해주세요.";
      alert(errorMessage);
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <div className="bg-white dark:bg-gray-800 rounded-lg shadow-lg p-6">
      <form onSubmit={handleSearch} className="flex gap-4">
        <input
          type="text"
          value={keyword}
          onChange={(e) => setKeyword(e.target.value)}
          placeholder="검색할 키워드를 입력하세요..."
          className="flex-1 px-4 py-3 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:text-white"
          disabled={isLoading}
        />
        <button
          type="submit"
          disabled={isLoading}
          className="px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:bg-gray-400 disabled:cursor-not-allowed transition-colors"
        >
          {isLoading ? "검색 중..." : "검색"}
        </button>
      </form>
    </div>
  );
}
