#!/bin/bash
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

DOMAIN=$(echo $(basename $(pwd)) | tr '[:lower:]' '[:upper:]')
EMOJI=""
case $DOMAIN in
  LAWCLAW) EMOJI="⚖️ " ;;
  FINCLAW) EMOJI="💰 " ;;
  SPORTSCLAW) EMOJI="🏆 " ;;
esac

echo -e "${BLUE}"
echo "${EMOJI}${DOMAIN} Installation"
echo -e "${NC}"

if ! command -v node &> /dev/null; then
    echo -e "${RED}✗ Node.js not found. Please install Node.js ≥22 first.${NC}"
    exit 1
fi

NODE_VERSION=$(node -v | grep -oP 'v\K\d+')
if [ "$NODE_VERSION" -lt 22 ]; then
    echo -e "${RED}✗ Node.js version ${NODE_VERSION} found. Requires Node.js ≥22.${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Node.js $NODE_VERSION${NC}"

if ! command -v pnpm &> /dev/null; then
    echo -e "${YELLOW}pnpm not found. Installing...${NC}"
    npm install -g pnpm@latest
fi
echo -e "${GREEN}✓ pnpm $(pnpm -v)${NC}"

INSTALL_DIR="${HOME}/$(echo $DOMAIN | tr '[:upper:]' '[:lower:]')"
if [ -d "$INSTALL_DIR" ]; then
    echo -e "${YELLOW}Directory $INSTALL_DIR already exists. Using it...${NC}"
else
    REPO_URL="https://github.com/suzano-ai/$(echo $DOMAIN | tr '[:upper:]' '[:lower:]').git"
    git clone $REPO_URL "$INSTALL_DIR"
    echo -e "${GREEN}✓ Cloned to $INSTALL_DIR${NC}"
fi

cd "$INSTALL_DIR"

echo -e "\n${YELLOW}Installing dependencies...${NC}"
pnpm install
echo -e "${GREEN}✓ Dependencies installed${NC}"

echo -e "\n${YELLOW}Building packages...${NC}"
pnpm build
echo -e "${GREEN}✓ Build complete${NC}"

echo -e "\n${BLUE}📋 Available Templates:${NC}"
node apps/cli/dist/cli.js templates 2>/dev/null | tail -4 || echo "Templates available"

echo -e "\n${GREEN}✓ Installation complete!${NC}"
echo -e "\n${BLUE}Quick Start:${NC}"
CLI_NAME=$(echo $DOMAIN | tr '[:upper:]' '[:lower:]')
echo -e "  cd ${INSTALL_DIR}"
echo -e "  node apps/cli/dist/cli.js templates"
echo -e "\n${BLUE}Help:${NC}"
echo -e "  node apps/cli/dist/cli.js --help"
echo -e "\n${GREEN}Ready to build domain-specific AI agents! 🚀${NC}"
