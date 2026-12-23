<img width="1527" height="812" alt="image" src="https://github.com/user-attachments/assets/a629e8a1-4acd-4f9b-9b22-a8483cf975ee" /># Retail-Sales-Profit-analysis

## Project Overview
An end-to-end retail analytics project using the Global Superstore dataset (~51,290 orders) to uncover profit leakage across product sub-categories, regions and discount tiers using **Excel**,**SQL**,**Tableau**.

![Executive Dashboard](dashboard_preview.png)

##Key Business Insights
* **overall performance:** Generative ** $12.64M** in total sales and **$1.47M** in profit (**11.62%** overall profit margin)
* **Loss-making sub-category:** **Tables** is the primary profit drain, **-$64,o83** despite generating **$757k** in revenue, **Copiers** ($258.5k) and **phones** ($216.7k) lead profitability.
* **The Discount "Aha!" Insight:** Orders with **0%–20% discounts** drive healthy positive margins, while discounts **above 20%** severely erode margins into net losses.

## Tools & Workflow
1. **Excel:** Removed duplicates/blanks, standardized numeric/date formats, and engineered `Profit Margin %` and `Shipping Days`.
2. **SQL:** Wrote 5 analytical queries (`sales_analysis.sql`) covering KPIs, top/bottom sub-categories, regional shipping averages, `CASE WHEN` discount brackets, and monthly trends.
3. **Tableau:** Built an interactive 1-page executive dashboard (`retail_sales_dashboard.twbx`) with KPI cards, profit/loss bar charts, trend lines, and discount scatter analysis.
