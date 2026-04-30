#!/bin/bash

# APEX-TRADER v3.1 OPTIMIZED - Setup Script

set -e

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║       APEX-TRADER v3.1 OPTIMIZED - SETUP                    ║"
echo "║       Hybrid Intelligent Trading Bot                        ║"
echo "╚══════════════════════════════════════════════════════════════╝"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}[1/6] System Updates...${NC}"
apt update && apt upgrade -y > /dev/null 2>&1
apt install -y curl wget git python3-pip > /dev/null 2>&1
echo -e "${GREEN}✓ System updated${NC}"

echo -e "${YELLOW}[2/6] Installing Docker...${NC}"
if ! command -v docker &> /dev/null; then
    curl -fsSL https://get.docker.com | sh > /dev/null 2>&1
fi
echo -e "${GREEN}✓ Docker installed${NC}"

echo -e "${YELLOW}[3/6] Installing Docker Compose...${NC}"
if ! command -v docker-compose &> /dev/null; then
    curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
    chmod +x /usr/local/bin/docker-compose
fi
echo -e "${GREEN}✓ Docker Compose installed${NC}"

echo -e "${YELLOW}[4/6] Creating Directories...${NC}"
mkdir -p user_data/{logs,backtest,plugins,strategies}
mkdir -p logs
echo -e "${GREEN}✓ Directories created${NC}"

echo -e "${YELLOW}[5/6] Configuring Firewall...${NC}"
ufw allow 22/tcp > /dev/null 2>&1 || true
ufw allow 8080/tcp > /dev/null 2>&1 || true
echo -e "${GREEN}✓ Firewall configured${NC}"

echo -e "${YELLOW}[6/6] Verification...${NC}"
docker --version
docker-compose --version

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║              ✅ SETUP COMPLETE!                              ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "Next steps:"
echo "1. Edit .env: nano .env"
echo "2. Add your OKX & Telegram credentials"
echo "3. Start bot: docker-compose up -d"
echo "4. View logs: docker-compose logs -f"
echo ""
echo "🚀 v3.1 Features:"
echo "   ✓ Auto-phase detection"
echo "   ✓ 9-point confidence scoring"
echo "   ✓ Tiered profit taking"
echo "   ✓ Ultra-strict risk management"
echo ""
