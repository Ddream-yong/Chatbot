"use client";

import { useState, useEffect } from "react";
import NewsSearch from "@/components/NewsSearch";
import NewsList from "@/components/NewsList";
import NewsSummary from "@/components/NewsSummary";
import Chatbot from "@/components/Chatbot";
import ApiKeySetup from "@/components/ApiKeySetup";

export interface NewsItem {
  title: string;
  link: string;
  snippet: string;
  source: string;
  date?: string;
}

export default function Home() {
  const [newsItems, setNewsItems] = useState<NewsItem[]>([]);
  const [summary, setSummary] = useState<string>("");
  const [isLoading, setIsLoading] = useState(false);
  const [searchKeyword, setSearchKeyword] = useState("");
  const [apiKeySet, setApiKeySet] = useState(false);
  const [isInitializing, setIsInitializing] = useState(true);

  const handleNewsFetched = (news: NewsItem[]) => {
    setNewsItems(news);
  };

  const handleSummaryGenerated = (summaryText: string) => {
    setSummary(summaryText);
  };

  const handleApiKeySet = () => {
    setApiKeySet(true);
    setIsInitializing(false);
  };

  // 초기화 시 API Key 확인
  useEffect(() => {
    const checkApiKey = async () => {
      try {
        const response = await fetch("/api/check-api-key");
        if (response.ok) {
          const data = await response.json();
          if (data.hasApiKey) {
            setApiKeySet(true);
          }
        }
      } catch (error) {
        console.error("API Key 확인 오류:", error);
      } finally {
        setIsInitializing(false);
      }
    };
    checkApiKey();
  }, []);

  if (isInitializing) {
    return (
      <main className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 dark:from-gray-900 dark:to-gray-800 flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600 mx-auto mb-4"></div>
          <p className="text-gray-600 dark:text-gray-300">로딩 중...</p>
        </div>
      </main>
    );
  }

  return (
    <main className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 dark:from-gray-900 dark:to-gray-800">
      <div className="container mx-auto px-4 py-8 max-w-7xl">
        <h1 className="text-4xl font-bold text-center mb-8 text-gray-800 dark:text-white">
          뉴스 검색 & AI 챗봇
        </h1>
        
        {!apiKeySet ? (
          <ApiKeySetup onApiKeySet={handleApiKeySet} />
        ) : (
          <>
            <NewsSearch 
              onNewsFetched={handleNewsFetched}
              onSummaryGenerated={handleSummaryGenerated}
              isLoading={isLoading}
              setIsLoading={setIsLoading}
              setSearchKeyword={setSearchKeyword}
            />

            {newsItems.length > 0 && (
              <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mt-8">
                <div>
                  <NewsList newsItems={newsItems} />
                  {summary && <NewsSummary summary={summary} />}
                </div>
                <div>
                  <Chatbot newsItems={newsItems} searchKeyword={searchKeyword} />
                </div>
              </div>
            )}
          </>
        )}
      </div>
    </main>
  );
}
