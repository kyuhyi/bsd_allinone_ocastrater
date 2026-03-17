# 1인 기업 마케팅 자동화 — 프로젝트 CLAUDE.md 예시

## 프로젝트 개요

**프로젝트명:** 자동 마케팅 파이프라인
**스택:** n8n (Railway) + Google Sheets + Solapi + ConvertKit
**목적:** 리드 수집부터 결제까지 전 과정 자동화

## 자동화 파이프라인

```
[Meta 광고] → [랜딩페이지] → [리드 수집]
    → [카카오 알림톡 자동 발송]
    → [이메일 시퀀스 시작 (14일)]
    → [미결제 리드 리타겟팅]
    → [결제 완료 → 온보딩 시퀀스]
```

## n8n 워크플로 목록

| 워크플로 | 트리거 | 상태 |
|---------|--------|------|
| 리드수집_자동응대 | Facebook Lead | 활성 |
| 이메일시퀀스_14일 | 스케줄 | 활성 |
| 카카오토큰_자동갱신 | 매 50분 | 활성 |
| 콘텐츠_멀티포스팅 | RSS/Webhook | 활성 |
| 쇼츠_자동생성 | 수동/스케줄 | 테스트 |

## 환경변수

```bash
N8N_URL=https://bsd.ai.kr
SOLAPI_API_KEY=
CONVERTKIT_API_SECRET=
KAKAO_REST_API_KEY=
FACEBOOK_PAGE_ACCESS_TOKEN=
OPENAI_API_KEY=
```
