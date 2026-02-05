# ComplyFlow AI - Teammate 1 Documentation
## Policy Ingestion & Retrieval System

**Your Role:** Build the policy knowledge base and retrieval system  
**Status:** Phase 1 - Foundation Layer  
**Timeline:** Complete before Teammate 2 starts agents

---

## 📁 Project Structure

```
complyflow-ai/
├── data/
│   ├── policies.txt                    # ✅ 10 compliance policies
│   └── sample_docs/                    # ✅ Test documents
│       ├── expense_request_compliant.txt
│       ├── expense_request_violation.txt
│       └── vendor_approval_request.txt
│
├── services/
│   ├── ingestion.py                    # ✅ Loads policies into Qdrant
│   └── retrieval.py                    # ✅ Main retrieval function
│
├── vector_store/
│   └── qdrant_db/                      # Qdrant data (created automatically)
│
├── requirements.txt                    # ✅ Dependencies
├── .env.example                        # ✅ Environment variables template
└── README.md                           # This file
```

---

## 🚀 Setup Instructions (WSL)

### Step 1: Navigate to Project Directory
```bash
cd /home/claude/complyflow-ai
```

### Step 2: Create Virtual Environment
```bash
python3 -m venv venv
source venv/bin/activate
```

### Step 3: Install Dependencies
```bash
pip install --upgrade pip
pip install -r requirements.txt
```

### Step 4: Setup Environment Variables
```bash
cp .env.example .env
nano .env
```

Add your OpenAI API key:
```
OPENAI_API_KEY=sk-your-actual-key-here
```

Save and exit (Ctrl+X, Y, Enter)

### Step 5: Start Qdrant (Docker)
```bash
# Pull and run Qdrant
docker pull qdrant/qdrant
docker run -p 6333:6333 -p 6334:6334 -v $(pwd)/vector_store/qdrant_db:/qdrant/storage qdrant/qdrant
```

**Note:** Keep this terminal open. Open a new terminal for next steps.

---

## 📊 Running the System

### Step 1: Ingest Policies into Qdrant
```bash
# In new terminal (with venv activated)
cd /home/claude/complyflow-ai
source venv/bin/activate
python services/ingestion.py
```

**Expected Output:**
```
============================================================
COMPLYFLOW AI - POLICY INGESTION PIPELINE
============================================================

[1/3] Loading policies...
✓ Loaded policies from data/policies.txt
  Total characters: 15234

[2/3] Parsing policies...
✓ Parsed 10 policy documents

[3/3] Ingesting to Qdrant...
✓ Created collection 'compliance_policies'
⏳ Creating embeddings and ingesting into Qdrant...
✓ Successfully ingested 10 documents into Qdrant

============================================================
✓ INGESTION COMPLETE!
============================================================
```

### Step 2: Test Retrieval
```bash
python services/retrieval.py
```

**Expected Output:**
```
============================================================
TESTING POLICY RETRIEVAL SYSTEM
============================================================

[Test 1] Expense Reimbursement Query
------------------------------------------------------------

Found 3 relevant policies:

1. FIN-001: EXPENSE REIMBURSEMENT
   Category: Financial Compliance
   Relevance: 0.892

2. FIN-004: FINANCIAL TRANSACTION LIMITS
   Category: Financial Controls
   Relevance: 0.734

3. HR-005: EMPLOYEE CODE OF CONDUCT
   Category: Human Resources Compliance
   Relevance: 0.612
```

---

## 🔧 Key Functions for Teammate 2

### Main Retrieval Function
```python
from services.retrieval import retrieve_policies

# Get relevant policies for a document
document_text = "Employee expense report for $5,000..."
policies = retrieve_policies(document_text, top_k=5)

# Each policy in the list is a dictionary:
# {
#     'policy_id': 'FIN-001',
#     'category': 'Financial Compliance',
#     'title': 'EXPENSE REIMBURSEMENT',
#     'text': 'Full policy text...',
#     'score': 0.89
# }
```

### Usage in Agents (for Teammate 2)
```python
from services.retrieval import retrieve_policies, PolicyRetriever

# Option 1: Simple function (recommended)
def policy_agent(document_text):
    policies = retrieve_policies(document_text, top_k=5)
    return policies

# Option 2: Using PolicyRetriever class
retriever = PolicyRetriever()
policies = retriever.retrieve_policies(doc_text, top_k=5)

# Format policies for LLM prompts
formatted = retriever.format_policies_for_agent(policies)
```

---

## 📝 Deliverables Checklist

✅ **Task 1:** Written 10 structured policies in `data/policies.txt`
- FIN-001: Expense Reimbursement
- SEC-002: Data Privacy
- PROC-003: Vendor Approval
- FIN-004: Financial Transactions
- HR-005: Employee Conduct
- LEGAL-006: Document Retention
- COMP-007: Anti-Money Laundering
- IT-008: Technology Acceptable Use
- ETH-009: Conflict of Interest
- SAFE-010: Workplace Safety

✅ **Task 2:** Built ingestion pipeline (`services/ingestion.py`)
- Loads policies from text file
- Chunks text intelligently
- Creates embeddings using OpenAI
- Stores in Qdrant vector database
- Handles metadata (policy_id, category, title)

✅ **Task 3:** Implemented `retrieve_policies()` function (`services/retrieval.py`)
- Takes document text as input
- Returns top 5 relevant policies by default
- Includes relevance scores
- Returns structured dictionaries
- Easy to use for teammates

✅ **Task 4:** Created test suite
- 3 test scenarios in `retrieval.py`
- 3 sample documents for testing
- Validates retrieval accuracy

---

## 🧪 Testing Your Work

### Test 1: Check Policies Loaded
```bash
python -c "from services.retrieval import PolicyRetriever; r = PolicyRetriever(); print('✓ Policies loaded successfully')"
```

### Test 2: Test Retrieval with Sample Doc
```python
from services.retrieval import retrieve_policies

# Load sample document
with open('data/sample_docs/expense_request_violation.txt', 'r') as f:
    doc_text = f.read()

# Retrieve policies
policies = retrieve_policies(doc_text, top_k=3)

# Print results
for p in policies:
    print(f"{p['policy_id']}: {p['title']} (Score: {p['score']})")
```

Expected output should show FIN-001 (Expense Reimbursement) as top result.

---

## 🤝 Handoff to Teammate 2

### What You're Providing

**File:** `services/retrieval.py`  
**Main Function:** `retrieve_policies(doc_text, top_k=5)`

**Input:** Document text (string)  
**Output:** List of policy dictionaries

**Example:**
```python
policies = retrieve_policies("Employee wants to expense $10,000 trip")

# Returns:
[
    {
        'policy_id': 'FIN-001',
        'category': 'Financial Compliance',
        'title': 'EXPENSE REIMBURSEMENT',
        'text': 'All employee expense reimbursements...',
        'score': 0.923
    },
    # ... more policies
]
```

### Integration Points
1. Teammate 2 imports: `from services.retrieval import retrieve_policies`
2. Calls function in their agents
3. Uses returned policies for decision-making

---

## 🎯 Success Criteria

- [ ] Qdrant running successfully
- [ ] All 10 policies ingested
- [ ] Retrieval returns relevant policies
- [ ] Test queries show correct policies
- [ ] Function ready for Teammate 2
- [ ] Documentation complete

---

## 🐛 Troubleshooting

### Issue: Qdrant not connecting
**Solution:**
```bash
# Check if Qdrant is running
docker ps | grep qdrant

# If not running, start it
docker run -p 6333:6333 -p 6334:6334 -v $(pwd)/vector_store/qdrant_db:/qdrant/storage qdrant/qdrant
```

### Issue: OpenAI API errors
**Solution:** Check `.env` file has valid API key
```bash
cat .env | grep OPENAI_API_KEY
```

### Issue: Module import errors
**Solution:** Activate virtual environment
```bash
source venv/bin/activate
which python  # Should show path in venv
```

### Issue: No policies returned
**Solution:** Re-run ingestion
```bash
python services/ingestion.py
```

---

## 📞 Communication with Team

### Status Updates
- ✅ "Policies written and reviewed"
- ✅ "Ingestion pipeline complete"
- ✅ "Retrieval function tested and working"
- ✅ "Ready for agent integration"

### Next Steps
1. Confirm Teammate 2 can import your retrieval function
2. Help them test with sample documents
3. Stand by for any retrieval tuning needed

---

## 🎓 Key Concepts

### What is Qdrant?
Vector database that stores embeddings (numerical representations of text) for fast similarity search.

### What are Embeddings?
Numbers that represent the meaning of text. Similar texts have similar embeddings.

### How Retrieval Works?
1. Document text → embedding (numbers)
2. Search Qdrant for similar policy embeddings
3. Return top matching policies

### Why This Matters?
Your retrieval system is the "memory" of ComplyFlow AI. Good retrieval = accurate decisions.

---

**Status:** ✅ Phase 1 Complete  
**Next:** Teammate 2 builds agents using your retrieval function  
**Timeline:** Finish by Feb 5, 2026 (1 day before hackathon)

Good luck! 🚀
