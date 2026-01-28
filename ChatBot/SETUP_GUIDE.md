# 프로젝트 실행 가이드

## 문제 해결: ERR_CONNECTION_REFUSED

이 에러는 서버가 실행되지 않았을 때 발생합니다.

## 1단계: Node.js 설치 확인

### Node.js가 설치되어 있는지 확인

PowerShell 또는 명령 프롬프트에서 다음 명령어를 실행하세요:

```powershell
node --version
npm --version
```

### Node.js가 설치되어 있지 않은 경우

1. [Node.js 공식 웹사이트](https://nodejs.org/) 접속
2. **LTS 버전** (안정 버전) 다운로드
3. 설치 프로그램 실행
4. **중요**: 설치 시 "Add to PATH" 옵션이 체크되어 있는지 확인
5. 설치 완료 후 **컴퓨터 재시작** 또는 **터미널 재시작**

## 2단계: 프로젝트 의존성 설치

프로젝트 폴더에서 다음 명령어를 실행하세요:

```powershell
npm install
```

이 명령어는 `package.json`에 명시된 모든 패키지를 설치합니다.

## 3단계: 개발 서버 실행

의존성 설치가 완료되면 다음 명령어로 서버를 실행하세요:

```powershell
npm run dev
```

서버가 성공적으로 시작되면 다음과 같은 메시지가 표시됩니다:

```
  ▲ Next.js 14.x.x
  - Local:        http://localhost:3000
  - Ready in Xs
```

## 4단계: 브라우저에서 접속

브라우저에서 `http://localhost:3000`으로 접속하세요.

## 문제 해결

### "npm이 인식되지 않습니다" 오류

- Node.js가 제대로 설치되지 않았거나 PATH에 등록되지 않았습니다
- 해결 방법:
  1. Node.js 재설치 (PATH 옵션 확인)
  2. 컴퓨터 재시작
  3. 새로운 터미널 창 열기

### 포트 3000이 이미 사용 중입니다

다른 포트를 사용하려면:

```powershell
$env:PORT=3001; npm run dev
```

또는 `.env.local` 파일을 생성하고:

```
PORT=3001
```

### 의존성 설치 오류

다음을 시도해보세요:

```powershell
# 캐시 삭제 후 재설치
npm cache clean --force
npm install
```

## 빠른 실행 스크립트

프로젝트 루트에 `start.ps1` 파일을 생성하여 사용할 수 있습니다.
