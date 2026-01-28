# Node.js 수동 설치 가이드

## Node.js 없이는 실행 불가능

Next.js 프로젝트는 Node.js가 **필수**입니다. Node.js 없이는 프로젝트를 실행할 수 없습니다.

## 수동 설치 방법 (가장 확실한 방법)

### 1단계: Node.js 다운로드

1. 웹 브라우저에서 다음 주소로 이동:
   ```
   https://nodejs.org/
   ```

2. **LTS 버전** 다운로드 (권장)
   - 페이지에 "LTS" 또는 "Recommended For Most Users" 표시된 버전
   - 예: "v20.11.0 LTS"
   - Windows Installer (.msi) 파일 다운로드

### 2단계: Node.js 설치

1. 다운로드한 `.msi` 파일 실행
2. 설치 마법사 따라하기:
   - "Next" 클릭
   - 사용권 계약 동의
   - 설치 경로는 기본값 유지 (C:\Program Files\nodejs\)
   - **중요**: "Add to PATH" 옵션이 체크되어 있는지 확인 (기본적으로 체크됨)
   - "Install" 클릭
   - 설치 완료까지 대기

### 3단계: PowerShell 재시작

**매우 중요**: Node.js 설치 후 반드시 PowerShell을 완전히 닫고 새로 열어야 합니다.

1. 현재 PowerShell 창 닫기
2. 새 PowerShell 창 열기
3. 프로젝트 폴더로 이동:
   ```powershell
   cd c:\ChatBot
   ```

### 4단계: 설치 확인

```powershell
node --version
npm --version
```

정상적으로 설치되었다면 버전 번호가 표시됩니다:
```
v20.11.0
10.2.4
```

### 5단계: 프로젝트 실행

```powershell
# 의존성 설치
npm install

# 개발 서버 실행
npm run dev
```

서버가 시작되면:
```
▲ Next.js 14.2.5
- Local:        http://localhost:3000
✓ Ready in 2.3s
```

이 메시지가 보이면 브라우저에서 `http://localhost:3000`으로 접속하세요.

## 문제 해결

### "node를 찾을 수 없습니다" 오류

**원인**: PowerShell을 재시작하지 않았거나 PATH에 Node.js가 추가되지 않음

**해결**:
1. PowerShell 완전히 닫기
2. 새 PowerShell 창 열기
3. 다시 `node --version` 실행

여전히 안 되면:
1. 제어판 → 시스템 → 고급 시스템 설정
2. 환경 변수 클릭
3. 시스템 변수에서 "Path" 선택 → 편집
4. `C:\Program Files\nodejs\` 경로가 있는지 확인
5. 없으면 추가
6. PowerShell 재시작

### 설치 파일을 찾을 수 없음

다운로드 폴더를 확인하거나, 브라우저 다운로드 기록에서 찾으세요.

## 요약

1. https://nodejs.org/ 접속
2. LTS 버전 다운로드 (.msi 파일)
3. 설치 파일 실행
4. 설치 마법사 따라하기
5. **PowerShell 재시작** (중요!)
6. `node --version` 확인
7. `npm install` 실행
8. `npm run dev` 실행

## 설치 후 바로 실행

```powershell
cd c:\ChatBot
npm install
npm run dev
```

브라우저에서 `http://localhost:3000` 접속하면 검색창이 표시됩니다!
