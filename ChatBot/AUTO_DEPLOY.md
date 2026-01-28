# 자동 배포 가이드

## 자동화 스크립트 사용

### GitHub 업로드 자동화

```powershell
cd c:\ChatBot
.\deploy-to-github.ps1
```

이 스크립트는:
- ✅ Git 설치 확인
- ✅ Git 저장소 초기화
- ✅ 파일 추가
- ✅ 커밋 생성

### 수동 단계 (필요)

스크립트 실행 후 다음을 수동으로 진행해야 합니다:

1. **GitHub 저장소 생성**
   - https://github.com/new 접속
   - 저장소 이름: `news-chatbot`
   - "Create repository" 클릭

2. **원격 저장소 연결 및 푸시**
   ```powershell
   git remote add origin https://github.com/YOUR_USERNAME/news-chatbot.git
   git branch -M main
   git push -u origin main
   ```

## Vercel 배포

GitHub 업로드 후:

1. [Vercel](https://vercel.com) 접속
2. "Add New Project" 클릭
3. GitHub 저장소 선택
4. 환경 변수 설정
5. 배포 완료!

자세한 내용은 `GITHUB_DEPLOY_STEPS.md` 참고
