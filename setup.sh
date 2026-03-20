#!/bin/bash
# setup.sh
# Setup script for Flutter Project Rules
# Script thiết lập bộ tiêu chuẩn Flutter
set -e

# ─── Colors / Màu sắc ────────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Flutter Project Rules — Setup${NC}"
echo "────────────────────────────────────"

# ─── Check Flutter / Kiểm tra Flutter ────────────────────────────────────────
echo -e "${BLUE}🔍 Checking dependencies...${NC}"

if ! command -v flutter &> /dev/null; then
  echo -e "${RED}❌ Flutter not found. Please install Flutter first:${NC}"
  echo -e "   https://docs.flutter.dev/get-started/install"
  exit 1
fi
echo -e "${GREEN}✅ Flutter: $(flutter --version | head -1)${NC}"

if ! command -v dart &> /dev/null; then
  echo -e "${RED}❌ Dart not found. Please install Dart or Flutter SDK.${NC}"
  exit 1
fi
echo -e "${GREEN}✅ Dart: $(dart --version)${NC}"

echo ""

# ─── Configure Git hooks / Cấu hình Git hooks ────────────────────────────────
echo -e "${BLUE}🔧 Configuring Git hooks...${NC}"
git config core.hooksPath .githooks
echo -e "${GREEN}✅ Git hooks path set to .githooks${NC}"

# ─── Make hooks executable / Cấp quyền thực thi cho hooks ───────────────────
chmod +x .githooks/pre-commit .githooks/commit-msg
echo -e "${GREEN}✅ Hook scripts are now executable${NC}"

echo ""
echo -e "${GREEN}🎉 Setup complete!${NC}"
echo "────────────────────────────────────"
echo -e "${BLUE}📋 What was configured:${NC}"
echo -e "  🎨 ${YELLOW}pre-commit${NC}  — Dart format, flutter analyze, security scan, file length"
echo -e "  📝 ${YELLOW}commit-msg${NC}  — Conventional Commits format validation"
echo -e "  📐 ${YELLOW}analysis_options.yaml${NC} — Strict lint rules for Flutter"
echo ""
echo -e "${BLUE}💡 Usage tips:${NC}"
echo -e "  • Commit normally: ${GREEN}git commit -m 'feat: your message'${NC}"
echo -e "  • Bypass hooks (not recommended): ${YELLOW}git commit --no-verify${NC}"
echo -e "  • See all rules: ${YELLOW}cat CODING_RULES.md${NC}"
echo ""
echo -e "${BLUE}📖 Commit format:${NC} ${GREEN}type(scope)?: description${NC}"
echo -e "  Types: feat | fix | docs | style | refactor | perf | test | build | ci | chore | revert"
echo ""
