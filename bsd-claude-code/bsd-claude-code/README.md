# 🎸 BSD 바이브코딩 Claude Code 셋업

> **비전공자도 AI로 당일 결과물을 만드는 '바이브코딩' 전용 Claude Code 에이전트 시스템**

by [퍼널띵](https://youtube.com/@퍼널띵) | BSD 바이브코딩 교육센터

---

## 한 줄 설치

```bash
git clone https://github.com/YOUR_USERNAME/bsd-claude-code.git
cd bsd-claude-code && ./setup.sh
```

새 프로젝트에서 셋업할 때:

```bash
cd 내프로젝트
/path/to/bsd-claude-code/setup.sh
```

---

## 이게 뭔가요?

Claude Code에서 프로젝트를 시작할 때마다 매번 같은 설명을 반복하고 계시다면, 이 레포가 해답입니다.

**5가지 핵심 파일**이 Claude Code를 당신만의 전문 개발 팀으로 만들어 줍니다:

| 파일 | 비유 | 역할 |
|------|------|------|
| `CLAUDE.md` | 🧠 셰프의 뇌 | 프로젝트 규칙, 기술 스택, 코딩 컨벤션 |
| `AGENTS.md` | 👥 요리사 팀 | 에이전트 팀 구성, 자동 위임 규칙 |
| `MEMORY.md` | 📓 맛 일지 | 세션 간 기억 유지, 패턴 자동 학습 |
| `orchestration.md` | 👨‍🍳 총괄 셰프 | 에이전트 간 조율, 권한 관리 |
| `skills/*.md` | 📖 레시피북 | 전문 스킬 모듈 (필요할 때만 로드) |

---

## 포함된 스킬 (10개)

| 스킬 | 설명 | 자동 트리거 |
|------|------|-------------|
| 🔄 **n8n 자동화** | n8n 워크플로 설계/구현 | "n8n", "워크플로" 언급 시 |
| 🎯 **랜딩페이지** | 전환율 높은 LP 제작 | "랜딩", "LP" 언급 시 |
| 📊 **퍼널 마케팅** | 리드→전환 퍼널 설계 | "퍼널", "전환" 언급 시 |
| 🎬 **유튜브 쇼츠** | AI 쇼츠 자동 생성 | "쇼츠", "숏폼" 언급 시 |
| 💬 **카카오 연동** | 알림톡/Solapi 연동 | "카카오", "알림톡" 언급 시 |
| 🗄️ **Supabase** | DB/Auth/RLS 패턴 | "DB", "인증" 언급 시 |
| ⚡ **Next.js** | App Router 바이브코딩 | "페이지", "컴포넌트" 언급 시 |
| 📱 **콘텐츠 변환** | 원소스 멀티플랫폼 | "원소스", "멀티" 언급 시 |
| 📧 **이메일 자동화** | 시퀀스/뉴스레터 | "이메일", "시퀀스" 언급 시 |
| 🔌 **MCP 설정** | MCP 서버 구성 가이드 | "MCP" 언급 시 |

---

## 포함된 에이전트 (5개)

| 에이전트 | 역할 | 모델 |
|----------|------|------|
| `planner` | 기능 구현 계획 수립 | opus |
| `code-reviewer` | 코드 품질 리뷰 | sonnet |
| `landing-builder` | 랜딩페이지 구현 | opus |
| `n8n-architect` | n8n 워크플로 설계 | opus |
| `debug-resolver` | 빌드/런타임 에러 해결 | sonnet |

---

## 슬래시 명령어 (9개)

| 명령어 | 설명 |
|--------|------|
| `/plan` | 기능 구현 계획 수립 |
| `/build` | 빌드 에러 자동 수정 |
| `/review` | 코드 리뷰 실행 |
| `/n8n` | n8n 워크플로 생성/수정 |
| `/landing` | 랜딩페이지 생성 |
| `/funnel` | 퍼널 구조 설계 |
| `/shorts` | 유튜브 쇼츠 파이프라인 |
| `/deploy` | 배포 체크리스트 실행 |
| `/learn` | 패턴 학습 → MEMORY.md 기록 |

---

## 자동 보안 훅 (3개)

| 훅 | 설명 |
|----|------|
| 🔒 시크릿 감지 | 코드에 API 키 하드코딩 시 자동 차단 |
| 🖥️ tmux 권장 | 개발 서버 실행 시 tmux 사용 안내 |
| ⚠️ console.log | 프로덕션 코드에 console.log 경고 |

---

## 기술 스택

이 셋업은 다음 기술 스택에 최적화되어 있습니다:

- **프론트엔드:** Next.js 15 (App Router), React, TailwindCSS
- **백엔드/DB:** Supabase (Auth + DB + Storage + RLS)
- **배포:** Vercel, Railway
- **자동화:** n8n, Zapier, Make
- **메시징:** Solapi (SMS/카카오톡), Gmail, ConvertKit
- **AI:** OpenAI, ElevenLabs, D-ID, Replicate, Suno
- **MCP:** Context7, Figma, Slack, Notion, Google Drive

---

## 커스터마이징

설치 후 프로젝트에 맞게 수정하세요:

1. **CLAUDE.md** → 프로젝트명, 기술 스택, 환경변수 수정
2. **AGENTS.md** → 필요 없는 에이전트 제거, 새 에이전트 추가
3. **skills/** → 필요한 스킬만 유지, 새 스킬 추가

---

## 영감을 준 프로젝트

- [everything-claude-code](https://github.com/affaan-m/everything-claude-code) - 81K+ stars, Claude Code 플러그인 시스템의 표준
- [클로드코드 셋팅 영상](https://youtu.be/CYEPaefPXwg)

---

## 라이선스

MIT License - 자유롭게 사용, 수정, 배포하세요.

---

**Happy VibeCoding! 🎸 코딩 몰라도 됩니다. AI가 다 해줍니다.**
