"use client";

import { NewsItem } from "@/app/page";

interface NewsListProps {
  newsItems: NewsItem[];
}

export default function NewsList({ newsItems }: NewsListProps) {
  return (
    <div className="bg-white dark:bg-gray-800 rounded-lg shadow-lg p-6 mb-6">
      <h2 className="text-2xl font-bold mb-4 text-gray-800 dark:text-white">
        검색된 뉴스 ({newsItems.length}개)
      </h2>
      <div className="space-y-4 max-h-96 overflow-y-auto">
        {newsItems.map((item, index) => (
          <div
            key={index}
            className="border-b border-gray-200 dark:border-gray-700 pb-4 last:border-b-0"
          >
            <a
              href={item.link}
              target="_blank"
              rel="noopener noreferrer"
              className="block hover:bg-gray-50 dark:hover:bg-gray-700 p-3 rounded-lg transition-colors"
            >
              <h3 className="font-semibold text-lg text-blue-600 dark:text-blue-400 hover:underline mb-2">
                {item.title}
              </h3>
              <p className="text-gray-600 dark:text-gray-300 text-sm mb-2">
                {item.snippet}
              </p>
              <div className="flex justify-between items-center text-xs text-gray-500 dark:text-gray-400">
                <span>{item.source}</span>
                {item.date && <span>{item.date}</span>}
              </div>
            </a>
          </div>
        ))}
      </div>
    </div>
  );
}
