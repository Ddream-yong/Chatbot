# 빠른 시작 가이드

## 자동 실행 (권장)

PowerShell에서 실행:
```powershell
.\start.ps1
```

또는 더 간단한 버전:
```powershell
.\run.ps1
```

이 스크립트가 자동으로:
1. 의존성 설치
2. 서버 실행
3. 브라우저 자동 열기

## 수동 실행

### 1. 의존성 설치
```powershell
npm install
```

### 2. 서버 실행
```powershell
npm run dev
```

### 3. 브라우저 접속
```
http://localhost:3000
```

**참고**: API Key는 웹 화면에서 입력하거나 `.env.local` 파일에 `GEMINI_API_KEY=your_key` 추가
