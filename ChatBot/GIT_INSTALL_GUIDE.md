# Git 설치 가이드

## 에러 원인 분석

`git init` 명령 실행 시 다음 에러가 발생했습니다:
```
git : 'git' 용어가 cmdlet, 함수, 스크립트 파일 또는 실행할 수 있는 프로그램 이름으로 인식되지 않습니다.
CommandNotFoundException
```

### 원인
1. **Git이 설치되어 있지 않음** - 가장 가능성 높음
2. **Git이 설치되었지만 PATH 환경 변수에 포함되지 않음**
3. **PowerShell 세션이 Git 설치 전에 열려서 PATH가 업데이트되지 않음**

## 해결 방법

### 방법 1: 공식 웹사이트에서 설치 (추천)

1. **Git 다운로드**
   - 브라우저에서 https://git-scm.com/download/win 접속
   - 자동으로 Windows용 설치 파일 다운로드 시작

2. **설치 실행**
   - 다운로드한 `.exe` 파일 실행
   - 설치 마법사에서 **기본 설정 사용** (권장)
   - "Next" 버튼을 클릭하여 진행
   - 설치 완료까지 대기

3. **PowerShell 재시작**
   - 현재 PowerShell 창 닫기
   - 새 PowerShell 창 열기
   - `git --version` 명령으로 확인

### 방법 2: winget 사용 (Windows 10/11)

PowerShell을 **관리자 권한**으로 실행한 후:

```powershell
winget install --id Git.Git -e --source winget
```

설치 후 PowerShell 재시작 필요.

### 방법 3: Chocolatey 사용 (설치된 경우)

PowerShell을 **관리자 권한**으로 실행한 후:

```powershell
choco install git
```

## 설치 확인

PowerShell에서 다음 명령 실행:

```powershell
git --version
```

성공 시 Git 버전이 표시됩니다:
```
git version 2.xx.x.windows.x
```

## 설치 후 Git 사용

```powershell
# 프로젝트 폴더로 이동
cd c:\ChatBot

# Git 저장소 초기화
git init

# 파일 추가
git add .

# 커밋
git commit -m "Initial commit: 뉴스 검색 AI 챗봇"
```

## 자동 설치 스크립트

프로젝트 폴더에 `install-git.ps1` 스크립트가 있습니다:

```powershell
cd c:\ChatBot
.\install-git.ps1
```

이 스크립트는:
- Git 설치 여부 확인
- 설치 방법 안내
- winget을 통한 자동 설치 시도 (가능한 경우)

## 문제 해결

### Git 설치 후에도 명령이 인식되지 않는 경우

1. **PowerShell 재시작** (가장 중요!)
2. **시스템 재부팅** (필요한 경우)
3. **PATH 확인**:
   ```powershell
   $env:PATH -split ';' | Select-String -Pattern 'git'
   ```
   Git 경로가 표시되어야 합니다 (예: `C:\Program Files\Git\cmd`)

4. **수동으로 PATH 추가** (필요한 경우):
   - 시스템 환경 변수에 `C:\Program Files\Git\cmd` 추가

## 다음 단계

Git 설치 후:
1. `git init` 실행
2. GitHub 저장소 생성
3. 코드 업로드
4. Vercel 배포

자세한 배포 가이드는 `START_DEPLOYMENT.md` 참고
