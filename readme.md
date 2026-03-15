## Manufacturing Defect Analysis

**Tools:** SQL (SQLite), Microsoft Excel

**Dataset:** Predicting Manufacturing Defects — Kaggle (3240 records)

**Goal:** Analysis of factors influencing defect rates 
in manufacturing environment.

**Key Findings:**
- 84% of products have high defect status
- QualityScore strongest predictor — 8% higher in low defect products
- MaintenanceHours doubled in high defect products (12.37 vs 6.79h)
  — machines that break down generate more defects AND require more repairs
- WorkerProductivity, DeliveryDelay and DowntimePercentage 
  show no significant impact on defect rates

**Files:**
- queries.sql — SQL queries
- manufacturing_defect_analysis.xlsx — Excel dashboard
- dashboard_screenshot.png — dashboard preview