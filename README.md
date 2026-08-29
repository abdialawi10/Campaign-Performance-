# Marketing Campaign Performance Analysis

A multi-channel marketing analytics project using **Python, SQL, and business KPI analysis** to evaluate campaign efficiency and recommend budget reallocations.

## Business Question

Which marketing channels and campaigns generate the strongest returns, and where should budget be reallocated?

## Skills Demonstrated

- Marketing KPI analysis: CTR, CVR, CPC, CPA, ROAS
- SQL aggregation and ranking
- Python with pandas and matplotlib
- Budget-allocation thinking
- Translating analysis into recommendations

## Dataset

Synthetic campaign-level data across paid search, paid social, email, display, and organic social. The data is intentionally fictional so the repository can be shared publicly.

## Key Finding

Best-performing channel in the synthetic dataset: **Email** with ROAS of **23.79x**. The weakest channel is **Display** at **2.32x**. A reasonable next step would be to shift a controlled share of budget toward the strongest channel while testing creative and audience improvements in the weakest.

## Repository Structure

```text
data/     synthetic campaign dataset
sql/      business analysis queries
python/   pandas analysis script
outputs/  recruiter-friendly visualization
```

## How to Run

```bash
pip install pandas matplotlib
cd python
python analysis.py
```

## Why This Project Matters

This project mirrors the type of analysis a marketing analyst might do when evaluating campaign efficiency, explaining performance to stakeholders, and recommending where to invest the next dollar.
