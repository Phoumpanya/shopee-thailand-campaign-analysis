# 🛒 Shopee Thailand Campaign Analysis

## 📌 Overview
Analysis of Shopee Thailand marketing campaign performance
covering 300,000+ orders from 2022 to 2025
to answer the question "Are campaigns like 11.11 and 12.12 truly worth it?"

## 🛠️ Tools Used
- **SQL** (MySQL + DBeaver) — Data Extraction
- **Python** (Pandas, NumPy) — Advanced Analytics
- **Power BI** — Dashboard & Visualization

## Data source: public Shopee Thailand dataset on Kaggle. It is not Shopee's internal data.
## 📊 Dataset
- Orders: 300,000 rows
- Order Items: 480,481 rows
- Products: 4,880 rows
- Campaigns: 20 rows

## 🔍 Key Findings & Recommendations

### 1. Normal Day dominates total revenue at 96.84%
→ Organic traffic is the main revenue driver, campaigns are supplementary

### 2. 12.12 Sale leads all campaigns with 30.78M revenue
→ Recommend increasing marketing budget for 12.12 campaign

### 3. Home category is the best seller across all campaigns
→ Recommend prioritizing Home category products in every campaign

### 4. Product groups A, B and C all sell mostly on normal days
Group A sells 96.96% of its revenue on normal days. Groups B and C sell 96.36%.
→ Campaigns do not change which products sell. Test a smaller discount on a few Group A products before cutting discounts on the whole group.

### 5. Songkran Sale has the lowest retention rate at 10.3%
→ Recommend adding coupon or follow-up promotions after Songkran

### 6. 12.12 Sale has the highest cancellation rate at 36%
→ Recommend improving checkout experience and stock availability during 12.12

## 📈 Dashboard Preview
### Marketing Overview
![Marketing](Dashboard/Marketing_Campaign.png)

### Product & Promotion
![Product](Dashboard/Product_Promotion.png)

### Operation & Logistic
![Operation](Dashboard/Operation_Logistic.png)

Limit: Normal days cover most of the year, so their share of revenue (96.84%) also reflects how many days they run. Campaign days are few, so totals are not a per-day comparison.
