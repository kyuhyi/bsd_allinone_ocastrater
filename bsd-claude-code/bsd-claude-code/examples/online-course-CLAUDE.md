# 온라인 강의 플랫폼 — 프로젝트 CLAUDE.md 예시

> 이 파일을 프로젝트 루트에 복사하여 수정하세요.

## 프로젝트 개요

**프로젝트명:** 바이브코딩 온라인 클래스
**스택:** Next.js 15 + Supabase + TailwindCSS + Vercel
**목적:** VOD 강의 판매 + 수강생 관리 + 자동 이메일 시퀀스

## 핵심 기능

1. 강의 랜딩페이지 (전환 최적화)
2. 결제 연동 (Toss Payments)
3. 수강생 대시보드 (진도율 관리)
4. VOD 스트리밍 (Vimeo OTT or Supabase Storage)
5. 이메일 자동화 (ConvertKit + Solapi)

## 데이터베이스 설계

```sql
-- 핵심 테이블
courses          -- 강의 목록
lessons          -- 강의별 레슨
enrollments      -- 수강 신청
progress         -- 수강 진도
payments         -- 결제 내역
leads            -- 리드 (미결제 관심자)
```

## 환경변수

```bash
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=
TOSS_CLIENT_KEY=
TOSS_SECRET_KEY=
CONVERTKIT_API_SECRET=
SOLAPI_API_KEY=
SOLAPI_API_SECRET=
VIMEO_ACCESS_TOKEN=
```

## 특이사항

- 결제 코드 수정 시 반드시 테스트 환경에서 먼저 확인
- 수강생 데이터 삭제 절대 금지 (법적 보관 의무)
- 모바일 우선 디자인 (수강생 80% 모바일)
