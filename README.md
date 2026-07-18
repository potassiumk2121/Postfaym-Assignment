# Postfaym · Product Management Intern Assignment
**Candidate:** _Pranjay Kumar_  ·  **Submitted:** July 2026

This bundle contains BOTH parts of the assignment:

1. **Data Analytics / SQL** — 5 questions on the transactions dataset.
2. **Browser Automation Agent** — design + working Python code for
   automated multi-item returns on Amazon & Flipkart.

---

## 📁 Folder Structure

```
Postfaym-Assignment/
├── Dataset.csv
├── Dataset.xlsx
├── answers.json
├── Charts.py
├── cohort_analysis.py
├── q4_cohort_table.csv
├── q4_cohort_heatmap.png
├── README.md
├── SQL/
│   └── answers.sql
├── charts/
│   ├── histogram.png
│   ├── bell_curve.png
│   ├── box_plot.png
│   ├── q2_category_counts.png
│   ├── q3_bell_curve.png
│   ├── q3_box_plot.png
│   └── q4_cohort_heatmap.png
├── automation/
│   ├── return_agent.py
│   ├── returns.xlsx
│   └── requirements.txt
└── Report/
```

---

## ▶️ How to reproduce

### SQL / Analytics
```bash
pip install pandas matplotlib openpyxl

# Charts
python Charts.py

# Cohort Analysis
python cohort_analysis.py
```
SQL answers for all five questions are in `SQL/answers.sql`.

### Browser Automation
```bash
cd automation
pip install -r requirements.txt
playwright install chromium
python return_agent.py
```

### Browser Automation Notes
- Reads pending return requests from `returns.xlsx`
- Supports Amazon and Flipkart workflows
- Uses Playwright with a persistent browser profile
- Login requires manual OTP verification when prompted
- Updates the Excel workbook after processing each line item
- Logs execution details and supports retries

---

## Features

### SQL & Analytics
- MySQL queries for all assignment questions
- Statistical analysis using Pandas
- Histogram, Bell Curve and Box Plot generation
- Cohort Analysis with retention heatmap

### Browser Automation
- Playwright automation
- Amazon and Flipkart adapters
- Reads pending tasks from Excel
- Writes results back to Excel
- Retry mechanism using Tenacity
- Logging with Loguru
- Human-like delays
- Persistent browser sessions

---

## ✅ Answers at a glance

| # | Question | Answer |
|---|---|---|
| 1 | 7th highest IMPS debit | **₹ 9,525** |
| 2 | Txns by category | IMPS 272 · UPI 86 · NEFT 33 · RTGS 21 |
| 3 | Load-amount summary | μ ≈ 4,894 · σ ≈ 2,914 · median 4,708 · nearly symmetric (skew 0.05) |
| 4 | Cohort of active DEBIT users | Jan-2020 cohort dominates (8 users), retention 63–100 % through Jul |
| 5 | Top-10 % net-amount users | **user_id 8** with net −₹ 35,804 |

Full working, screenshots and rationale are in **Report/Assignment.pdf**.