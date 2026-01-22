# Telco_Customer_Churn_Analysis
End-to-end Customer Churn Analysis using SQL for data engineering and Power BI for interactive executive dashboarding. Includes tenure segmentation and revenue risk modeling.

## Project Overview
This project provides a comprehensive analysis of customer churn within a telecommunications company. It aims to help stakeholders understand why customers leave, which segments are at the highest risk, and the financial impact of this attrition.

## Tech Stack
* **Database:** SQL Server (Data Cleaning & Extraction)
* **BI Tool:** Power BI (Data Modeling & Visualization)
* **Language:** DAX (Measures & Calculated Columns)

## SQL Features
The project began with a robust SQL cleaning phase located in `telco_customer_churn.sql`.
- Created a `Cleaned View` to handle data type casting and null values.
- Segmented tenure into ranges to identify the "initial churn" window.
- Calculated the total **Revenue Lost** specifically due to churned accounts.

## Power BI Dashboard Features
- **KPI Banner:** Real-time tracking of Total Customers, Churn Rate %, Avg Monthly Charges, and Total Revenue Lost.
- **Dynamic Formatting:** KPI cards turn **RED** when churn exceeds 25%.
- **Behavioral Analysis:** Donut charts and Column charts visualizing churn by Contract and Tenure.
- **Service Deep Dive:** A heatmap-style table identifying which service add-ons (like Tech Support) reduce churn risk.
- **Interactive Slicers:** Sidebar navigation for filtering by Contract type, Internet Service, and Payment Method.

## Key Recommendations
1. **Contract Conversion:** Incentivize Month-to-Month users to move to 1-year plans.
2. **Product Bundle:** Bundle "Tech Support" with Fiber Optic plans to reduce churn in high-tier segments.
3. **Retention Campaign:** Targeted marketing for customers in the 0-12 month tenure "Danger Zone."
4. 
![telco_customer_churn](https://github.com/user-attachments/assets/8ed8bcf2-5304-4ea8-a169-50397c56cd6d)

## How to Run
1. Execute the `telco_customer_churn.sql` script on your SQL Server.
2. Connect Power BI to the `View_Telco_Churn_Cleaned`.
3. Load the provided `.pbix` file to view the interactive dashboard.
