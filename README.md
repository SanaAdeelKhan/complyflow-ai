# ComplyFlow AI 🚀

AI-Powered Compliance & Workflow Automation Copilot

[![Python 3.10+](https://img.shields.io/badge/python-3.10+-blue.svg)](https://www.python.org/downloads/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## 🎯 Overview

ComplyFlow AI automatically reviews business documents for compliance risks, explains issues in clear language, and triggers appropriate workflow actions (approve, flag, or escalate). Built for the **Deriv AI Talent Sprint Hackathon**.

### Features

✅ **Free AI Embeddings** - Uses HuggingFace (no API costs!)  
✅ **Semantic Policy Search** - Vector-based retrieval via Qdrant  
✅ **10 Compliance Policies** - Pre-loaded business rules  
✅ **Multi-Agent System** - Policy, Risk, and Workflow agents  
✅ **Streamlit UI** - Clean demo interface  

## 🏗️ Architecture
```
User Document → Policy Retrieval → AI Agents → Decision
                    ↓                  ↓           ↓
                 Qdrant           Multi-Agent   Approve/
                 Vector DB         Analysis     Flag/Escalate
```

## 🚀 Quick Start

### Prerequisites

- Python 3.10+
- Docker (for Qdrant)
- WSL (if on Windows)

### Installation
```bash
# Clone the repository
git clone <your-repo-url>
cd complyflow-ai

# Create virtual environment
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Setup environment
cp .env.example .env
# Edit .env if you want to use OpenAI (optional)
```

### Run Qdrant
```bash
# In a new terminal
docker run -p 6333:6333 -p 6334:6334 \
  -v $(pwd)/vector_store/qdrant_db:/qdrant/storage \
  qdrant/qdrant
```

### Ingest Policies (First Time Only)
```bash
python services/quick_ingest.py
```

### Test Retrieval
```bash
python services/retrieval.py
```

## 📁 Project Structure
```
complyflow-ai/
├── data/
│   ├── policies.txt              # 10 compliance policies
│   └── sample_docs/              # Test documents
├── services/
│   ├── ingestion.py              # Load policies to Qdrant
│   └── retrieval.py              # Semantic policy search
├── agents/                       # Multi-agent system
├── app.py                        # Streamlit UI
├── requirements.txt
├── .env.example
└── README.md
```

## 🎓 For Developers

### Using the Retrieval API
```python
from services.retrieval import retrieve_policies

# Get relevant policies for a document
document_text = "Employee expense report for $10,000..."
policies = retrieve_policies(document_text, top_k=5)

for policy in policies:
    print(f"{policy['policy_id']}: {policy['title']}")
    print(f"Relevance: {policy['score']}")
    print(f"Text: {policy['text'][:200]}...")
```

### Available Policies

- **FIN-001**: Expense Reimbursement
- **SEC-002**: Data Privacy & Protection
- **PROC-003**: Vendor Approval
- **FIN-004**: Financial Transactions
- **HR-005**: Employee Code of Conduct
- **LEGAL-006**: Document Retention
- **COMP-007**: Anti-Money Laundering
- **IT-008**: IT Acceptable Use
- **ETH-009**: Conflict of Interest
- **SAFE-010**: Workplace Safety

## 🛠️ Tech Stack

- **AI**: HuggingFace Transformers, LlamaIndex
- **Vector DB**: Qdrant
- **Agents**: AutoGen
- **UI**: Streamlit
- **Language**: Python 3.10+

## 👥 Team

- **Teammate 1**: Sana Adeel - Policy Ingestion & Retrieval
- **Teammate 2**: Ahmad Gul - AI Agents & Decision Logic
- **Teammate 3**: Muqadas - UI & Demo Integration

## 📝 License

MIT License - see LICENSE file for details

## 🙏 Acknowledgments

Built for **Deriv AI Talent Sprint Hackathon**  
Powered by HuggingFace 🤗 and Qdrant

---

**Status**: ✅ Phase 1 Complete (Policy Retrieval System)  
**Last Updated**: February 5, 2026
