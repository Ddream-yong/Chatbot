"use client";

export default function GlobalError({
  error,
  reset,
}: {
  error: Error & { digest?: string };
  reset: () => void;
}) {
  return (
    <html lang="ko">
      <body>
        <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 dark:from-gray-900 dark:to-gray-800 flex items-center justify-center p-4">
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow-lg p-8 max-w-2xl w-full">
            <h1 className="text-3xl font-bold mb-4 text-red-600 dark:text-red-400">
              심각한 오류가 발생했습니다
            </h1>
            <p className="text-gray-700 dark:text-gray-300 mb-6">
              {error.message || "애플리케이션을 초기화할 수 없습니다."}
            </p>
            {error.digest && (
              <p className="text-sm text-gray-500 dark:text-gray-400 mb-6">
                오류 ID: {error.digest}
              </p>
            )}
            <div className="flex gap-4">
              <button
                onClick={reset}
                className="px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
              >
                다시 시도
              </button>
              <button
                onClick={() => window.location.reload()}
                className="px-6 py-3 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition-colors"
              >
                페이지 새로고침
              </button>
            </div>
          </div>
        </div>
      </body>
    </html>
  );
}
