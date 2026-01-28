# 환경 변수 설정 가이드

## Vercel 환경 변수 설정 방법

### 필수 환경 변수

#### GEMINI_API_KEY

**설정 위치**: Vercel → 프로젝트 → Settings → Environment Variables

**설정 값**:
```
Name: GEMINI_API_KEY
Value: [Google Gemini API 키]
Environment: Production, Preview, Development 모두 체크
```

**API 키 발급 방법**:
1. https://aistudio.google.com/app/apikey 접속
2. "Create API Key" 클릭
3. 생성된 키 복사
4. Vercel 환경 변수에 붙여넣기

### 선택사항 (Supabase 사용 시)

#### NEXT_PUBLIC_SUPABASE_URL

**설정 위치**: Vercel → 프로젝트 → Settings → Environment Variables

**설정 값**:
```
Name: NEXT_PUBLIC_SUPABASE_URL
Value: https://[프로젝트ID].supabase.co
Environment: Production, Preview, Development 모두 체크
```

**값 확인 방법**:
1. Supabase 프로젝트 대시보드 접속
2. Settings → API
3. "Project URL" 복사

#### NEXT_PUBLIC_SUPABASE_ANON_KEY

**설정 위치**: Vercel → 프로젝트 → Settings → Environment Variables

**설정 값**:
```
Name: NEXT_PUBLIC_SUPABASE_ANON_KEY
Value: [Supabase anon key]
Environment: Production, Preview, Development 모두 체크
```

**값 확인 방법**:
1. Supabase 프로젝트 대시보드 접속
2. Settings → API
3. "anon public" 키 복사

## ⚠️ 중요 사항

1. **변수 이름 정확히 입력**
   - 대소문자 구분
   - 공백 없음
   - 정확한 이름 사용

2. **모든 환경에 체크**
   - Production
   - Preview
   - Development

3. **각 변수 저장**
   - 변수 추가 후 반드시 "Save" 클릭
   - 저장하지 않으면 배포 시 사용 불가

4. **보안**
   - API 키는 절대 코드에 하드코딩하지 않음
   - GitHub에 업로드하지 않음
   - Vercel 환경 변수로만 관리

## 환경 변수 확인

배포 후 환경 변수가 올바르게 설정되었는지 확인:

1. Vercel 대시보드 → 프로젝트 → Settings → Environment Variables
2. 모든 변수가 목록에 표시되는지 확인
3. 각 변수의 환경 설정 확인
