"use client";

import { useState, useEffect } from "react";

interface ApiKeySetupProps {
  onApiKeySet: () => void;
}

export default function ApiKeySetup({ onApiKeySet }: ApiKeySetupProps) {
  const [apiKey, setApiKey] = useState("");
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState("");
  const [isChecking, setIsChecking] = useState(true);

  // 컴포넌트 마운트 시 API Key가 이미 설정되어 있는지 확인
  useEffect(() => {
    checkApiKeyStatus();
  }, []);

  const checkApiKeyStatus = async () => {
    try {
      const response = await fetch("/api/check-api-key");
      if (response.ok) {
        const data = await response.json();
        if (data.hasApiKey) {
          onApiKeySet();
        }
      }
    } catch (error) {
      console.error("API Key 확인 오류:", error);
    } finally {
      setIsChecking(false);
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!apiKey.trim()) {
      setError("API Key를 입력해주세요.");
      return;
    }

    setIsLoading(true);
    setError("");

    try {
      const response = await fetch("/api/set-api-key", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ apiKey }),
      });

      if (!response.ok) {
        const data = await response.json();
        throw new Error(data.error || "API Key 설정에 실패했습니다.");
      }

      // 성공 시 콜백 호출
      onApiKeySet();
    } catch (error: any) {
      setError(error.message || "API Key 설정에 실패했습니다.");
    } finally {
      setIsLoading(false);
    }
  };

  if (isChecking) {
    return (
      <div className="bg-white dark:bg-gray-800 rounded-lg shadow-lg p-6">
        <p className="text-center text-gray-600 dark:text-gray-300">
          API Key 확인 중...
        </p>
      </div>
    );
  }

  return (
    <div className="bg-white dark:bg-gray-800 rounded-lg shadow-lg p-6 max-w-2xl mx-auto">
      <div className="mb-4">
        <h2 className="text-2xl font-bold mb-2 text-gray-800 dark:text-white">
          Gemini API Key 설정
        </h2>
        <p className="text-gray-600 dark:text-gray-300 text-sm mb-4">
          뉴스 요약 및 챗봇 기능을 사용하려면 Google Gemini API Key가 필요합니다.
        </p>
        <div className="bg-blue-50 dark:bg-blue-900/20 border border-blue-200 dark:border-blue-800 rounded-lg p-4 mb-4">
          <p className="text-sm text-blue-800 dark:text-blue-200">
            <strong>보안 안내:</strong> 입력하신 API Key는 서버에 안전하게 저장되며,
            GitHub나 다른 공개 저장소에 노출되지 않습니다.
          </p>
        </div>
      </div>

      <form onSubmit={handleSubmit} className="space-y-4">
        <div>
          <label
            htmlFor="apiKey"
            className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2"
          >
            Gemini API Key
          </label>
          <input
            type="password"
            id="apiKey"
            value={apiKey}
            onChange={(e) => setApiKey(e.target.value)}
            placeholder="AIzaSy..."
            className="w-full px-4 py-3 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:text-white"
            disabled={isLoading}
          />
          <p className="mt-2 text-xs text-gray-500 dark:text-gray-400">
            API Key는{" "}
            <a
              href="https://makersuite.google.com/app/apikey"
              target="_blank"
              rel="noopener noreferrer"
              className="text-blue-600 dark:text-blue-400 hover:underline"
            >
              Google AI Studio
            </a>
            에서 발급받을 수 있습니다.
          </p>
        </div>

        {error && (
          <div className="bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 rounded-lg p-3">
            <p className="text-sm text-red-800 dark:text-red-200">{error}</p>
          </div>
        )}

        <button
          type="submit"
          disabled={isLoading || !apiKey.trim()}
          className="w-full px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:bg-gray-400 disabled:cursor-not-allowed transition-colors font-medium"
        >
          {isLoading ? "설정 중..." : "API Key 저장"}
        </button>
      </form>
    </div>
  );
}
