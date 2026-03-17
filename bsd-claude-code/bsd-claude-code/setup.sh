#!/bin/bash
# ============================================================
# BSD 바이브코딩 Claude Code 셋업 스크립트
# 사용법: curl -sSL https://raw.githubusercontent.com/퍼널띵/bsd-claude-code/main/setup.sh | bash
# 또는: git clone https://github.com/퍼널띵/bsd-claude-code.git && cd bsd-claude-code && ./setup.sh
# ============================================================

set -euo pipefail

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

echo ""
echo -e "${PURPLE}╔══════════════════════════════════════════════╗${NC}"
echo -e "${PURPLE}║   🚀 BSD 바이브코딩 Claude Code 셋업        ║${NC}"
echo -e "${PURPLE}║   by 퍼널띵 (BSD Vibe Coding Education)      ║${NC}"
echo -e "${PURPLE}╚══════════════════════════════════════════════╝${NC}"
echo ""

# 현재 디렉토리 확인
PROJECT_DIR=$(pwd)
echo -e "${BLUE}📁 프로젝트 디렉토리: ${PROJECT_DIR}${NC}"

# BSD 레포 경로 확인 (스크립트가 레포 내에 있는 경우)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BSD_DIR=""

if [ -f "${SCRIPT_DIR}/CLAUDE.md" ] && grep -q "BSD 바이브코딩" "${SCRIPT_DIR}/CLAUDE.md" 2>/dev/null; then
  BSD_DIR="$SCRIPT_DIR"
  echo -e "${GREEN}✅ BSD 바이브코딩 레포 감지됨: ${BSD_DIR}${NC}"
else
  # 클론 필요
  echo -e "${YELLOW}📥 BSD 바이브코딩 레포를 클론합니다...${NC}"
  TEMP_DIR=$(mktemp -d)
  git clone --depth 1 https://github.com/퍼널띵/bsd-claude-code.git "$TEMP_DIR/bsd-claude-code" 2>/dev/null || {
    echo -e "${RED}❌ 클론 실패. GitHub 레포 URL을 확인하세요.${NC}"
    exit 1
  }
  BSD_DIR="$TEMP_DIR/bsd-claude-code"
  echo -e "${GREEN}✅ 클론 완료${NC}"
fi

# ============================================================
# 1. 핵심 파일 복사
# ============================================================
echo ""
echo -e "${BLUE}📋 Step 1: 핵심 파일 복사${NC}"

copy_if_not_exists() {
  local src="$1"
  local dst="$2"
  local name="$3"
  
  if [ -f "$dst" ]; then
    echo -e "  ${YELLOW}⚠️  ${name} 이미 존재합니다. 건너뜁니다.${NC}"
    read -p "     덮어쓸까요? (y/N): " overwrite
    if [ "$overwrite" = "y" ] || [ "$overwrite" = "Y" ]; then
      cp "$src" "$dst"
      echo -e "  ${GREEN}✅ ${name} 덮어쓰기 완료${NC}"
    fi
  else
    cp "$src" "$dst"
    echo -e "  ${GREEN}✅ ${name} 복사 완료${NC}"
  fi
}

copy_if_not_exists "$BSD_DIR/CLAUDE.md" "$PROJECT_DIR/CLAUDE.md" "CLAUDE.md (에이전트 두뇌)"
copy_if_not_exists "$BSD_DIR/AGENTS.md" "$PROJECT_DIR/AGENTS.md" "AGENTS.md (팀 가이드)"
copy_if_not_exists "$BSD_DIR/MEMORY.md" "$PROJECT_DIR/MEMORY.md" "MEMORY.md (자동 기억)"
copy_if_not_exists "$BSD_DIR/orchestration.md" "$PROJECT_DIR/orchestration.md" "orchestration.md (시스템 조율)"

# ============================================================
# 2. 스킬 복사
# ============================================================
echo ""
echo -e "${BLUE}📋 Step 2: 스킬 복사${NC}"

mkdir -p "$PROJECT_DIR/.claude/skills"

if [ -d "$BSD_DIR/skills" ]; then
  for skill_dir in "$BSD_DIR/skills"/*/; do
    if [ -d "$skill_dir" ]; then
      skill_name=$(basename "$skill_dir")
      mkdir -p "$PROJECT_DIR/.claude/skills/$skill_name"
      cp -r "$skill_dir"* "$PROJECT_DIR/.claude/skills/$skill_name/" 2>/dev/null || true
      echo -e "  ${GREEN}✅ 스킬: ${skill_name}${NC}"
    fi
  done
fi

# ============================================================
# 3. 에이전트 복사
# ============================================================
echo ""
echo -e "${BLUE}📋 Step 3: 에이전트 복사${NC}"

mkdir -p "$PROJECT_DIR/.claude/agents"

if [ -d "$BSD_DIR/agents" ]; then
  for agent_file in "$BSD_DIR/agents"/*.md; do
    if [ -f "$agent_file" ]; then
      cp "$agent_file" "$PROJECT_DIR/.claude/agents/"
      echo -e "  ${GREEN}✅ 에이전트: $(basename "$agent_file" .md)${NC}"
    fi
  done
fi

# ============================================================
# 4. 명령어 복사
# ============================================================
echo ""
echo -e "${BLUE}📋 Step 4: 명령어 복사${NC}"

mkdir -p "$PROJECT_DIR/.claude/commands"

if [ -d "$BSD_DIR/commands" ]; then
  for cmd_file in "$BSD_DIR/commands"/*.md; do
    if [ -f "$cmd_file" ]; then
      cp "$cmd_file" "$PROJECT_DIR/.claude/commands/"
      echo -e "  ${GREEN}✅ 명령어: /$(basename "$cmd_file" .md)${NC}"
    fi
  done
fi

# ============================================================
# 5. 훅 설정
# ============================================================
echo ""
echo -e "${BLUE}📋 Step 5: 훅 설정${NC}"

mkdir -p "$PROJECT_DIR/.claude"

if [ -f "$BSD_DIR/hooks/hooks.json" ]; then
  if [ -f "$PROJECT_DIR/.claude/settings.json" ]; then
    echo -e "  ${YELLOW}⚠️  settings.json이 이미 존재합니다.${NC}"
    echo -e "  ${YELLOW}     hooks/hooks.json을 수동으로 병합하세요.${NC}"
    cp "$BSD_DIR/hooks/hooks.json" "$PROJECT_DIR/.claude/hooks.json"
  else
    cp "$BSD_DIR/hooks/hooks.json" "$PROJECT_DIR/.claude/settings.json"
    echo -e "  ${GREEN}✅ 훅 설정 완료${NC}"
  fi
fi

# ============================================================
# 6. docs 폴더 생성
# ============================================================
echo ""
echo -e "${BLUE}📋 Step 6: docs 폴더 생성${NC}"

mkdir -p "$PROJECT_DIR/docs"
mkdir -p "$PROJECT_DIR/n8n"

if [ -d "$BSD_DIR/docs" ]; then
  cp -r "$BSD_DIR/docs"/* "$PROJECT_DIR/docs/" 2>/dev/null || true
fi
echo -e "  ${GREEN}✅ docs/ 폴더 준비 완료${NC}"
echo -e "  ${GREEN}✅ n8n/ 폴더 준비 완료 (워크플로 백업용)${NC}"

# ============================================================
# 7. .gitignore 업데이트
# ============================================================
echo ""
echo -e "${BLUE}📋 Step 7: .gitignore 확인${NC}"

GITIGNORE_ENTRIES=(
  ".env"
  ".env.local"
  ".env.*.local"
  "node_modules/"
  "MEMORY.md"
)

if [ ! -f "$PROJECT_DIR/.gitignore" ]; then
  touch "$PROJECT_DIR/.gitignore"
fi

for entry in "${GITIGNORE_ENTRIES[@]}"; do
  if ! grep -qF "$entry" "$PROJECT_DIR/.gitignore" 2>/dev/null; then
    echo "$entry" >> "$PROJECT_DIR/.gitignore"
    echo -e "  ${GREEN}+ ${entry}${NC}"
  fi
done
echo -e "  ${GREEN}✅ .gitignore 업데이트 완료${NC}"

# ============================================================
# 완료!
# ============================================================
echo ""
echo -e "${PURPLE}╔══════════════════════════════════════════════╗${NC}"
echo -e "${PURPLE}║   ✅ BSD 바이브코딩 셋업 완료!               ║${NC}"
echo -e "${PURPLE}╚══════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}설치된 항목:${NC}"
echo -e "  📄 CLAUDE.md      - 에이전트 두뇌 (프로젝트 운영 매뉴얼)"
echo -e "  📄 AGENTS.md      - 에이전트 팀 가이드"
echo -e "  📄 MEMORY.md      - 자동 기억 장치"
echo -e "  📄 orchestration  - 시스템 제어 및 조율"
echo -e "  🎯 10개 스킬      - n8n, 랜딩, 퍼널, 쇼츠 등"
echo -e "  🤖 5개 에이전트   - planner, reviewer, builder 등"
echo -e "  ⌨️  9개 명령어    - /plan, /n8n, /landing 등"
echo -e "  🪝 3개 훅         - 보안, tmux, console.log"
echo ""
echo -e "${BLUE}다음 단계:${NC}"
echo -e "  1. CLAUDE.md를 프로젝트에 맞게 수정하세요"
echo -e "  2. Claude Code를 실행하세요: ${GREEN}claude${NC}"
echo -e "  3. 명령어를 사용해보세요: ${GREEN}/plan \"기능 설명\"${NC}"
echo ""
echo -e "${PURPLE}Happy VibeCoding! 🎸${NC}"

# 임시 디렉토리 정리
if [ -n "${TEMP_DIR:-}" ] && [ -d "${TEMP_DIR:-}" ]; then
  rm -rf "$TEMP_DIR"
fi
