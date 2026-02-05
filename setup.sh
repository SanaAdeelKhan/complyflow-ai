#!/bin/bash

# ComplyFlow AI - Teammate 1 Setup Script
# Run this in WSL to setup your environment

echo "============================================================"
echo "ComplyFlow AI - Teammate 1 Setup"
echo "============================================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if we're in the right directory
if [ ! -f "requirements.txt" ]; then
    echo -e "${RED}Error: requirements.txt not found!${NC}"
    echo "Please run this script from the complyflow-ai directory"
    exit 1
fi

echo -e "${YELLOW}[1/6] Checking Python installation...${NC}"
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    echo -e "${GREEN}✓ Found $PYTHON_VERSION${NC}"
else
    echo -e "${RED}✗ Python 3 not found. Please install Python 3.8+${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}[2/6] Creating virtual environment...${NC}"
if [ -d "venv" ]; then
    echo -e "${YELLOW}⚠ Virtual environment already exists${NC}"
    read -p "Delete and recreate? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf venv
        python3 -m venv venv
        echo -e "${GREEN}✓ Created new virtual environment${NC}"
    else
        echo -e "${GREEN}✓ Using existing virtual environment${NC}"
    fi
else
    python3 -m venv venv
    echo -e "${GREEN}✓ Created virtual environment${NC}"
fi

echo ""
echo -e "${YELLOW}[3/6] Activating virtual environment...${NC}"
source venv/bin/activate
echo -e "${GREEN}✓ Virtual environment activated${NC}"

echo ""
echo -e "${YELLOW}[4/6] Upgrading pip...${NC}"
pip install --upgrade pip --quiet
echo -e "${GREEN}✓ Pip upgraded${NC}"

echo ""
echo -e "${YELLOW}[5/6] Installing dependencies...${NC}"
echo "This may take a few minutes..."
pip install -r requirements.txt --quiet
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ All dependencies installed${NC}"
else
    echo -e "${RED}✗ Error installing dependencies${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}[6/6] Setting up environment variables...${NC}"
if [ ! -f ".env" ]; then
    cp .env.example .env
    echo -e "${GREEN}✓ Created .env file${NC}"
    echo -e "${YELLOW}⚠ IMPORTANT: Edit .env and add your OpenAI API key!${NC}"
    echo -e "   Run: ${YELLOW}nano .env${NC}"
else
    echo -e "${GREEN}✓ .env file already exists${NC}"
fi

echo ""
echo "============================================================"
echo -e "${GREEN}✓ SETUP COMPLETE!${NC}"
echo "============================================================"
echo ""
echo "Next Steps:"
echo ""
echo "1. Add your OpenAI API key to .env:"
echo "   nano .env"
echo ""
echo "2. Start Qdrant (in a new terminal):"
echo "   docker run -p 6333:6333 -p 6334:6334 \\"
echo "     -v \$(pwd)/vector_store/qdrant_db:/qdrant/storage \\"
echo "     qdrant/qdrant"
echo ""
echo "3. Run policy ingestion:"
echo "   python services/ingestion.py"
echo ""
echo "4. Test retrieval:"
echo "   python services/retrieval.py"
echo ""
echo "============================================================"
