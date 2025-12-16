# Customer Churn & Retention Analytics

A comprehensive end-to-end data analytics project analyzing customer churn patterns to identify drivers, high-risk segments, and data-backed retention strategies.

## 📊 Project Overview

This project analyzes customer behavior data from a telecom/SaaS-style business to understand why customers churn and how to prevent it. Through SQL analysis, Python-based exploratory data analysis, and business intelligence dashboards, we identify actionable insights to improve customer retention.

**Key Deliverables:**
- SQL queries for churn analysis
- Comprehensive Python EDA with visualizations
- Business insights and retention strategies
- Power BI/Tableau-ready data exports
- Professional documentation

---

## 🎯 Business Problem

Customer churn is a critical business challenge that directly impacts revenue and growth. Understanding the drivers of churn enables businesses to:

- **Identify high-risk customers** before they churn
- **Develop targeted retention strategies** for different customer segments
- **Optimize pricing and contract structures** to improve retention
- **Allocate resources effectively** to maximize retention ROI

This project addresses these challenges through data-driven analysis and actionable recommendations.

---

## 📁 Dataset Description

The dataset contains **7,000 customer records** with the following attributes:

- **customer_id**: Unique customer identifier
- **gender**: Customer gender (Male/Female)
- **tenure**: Number of months customer has been with the company
- **contract_type**: Contract type (Month-to-month, One year, Two year)
- **monthly_charges**: Monthly subscription charges
- **total_charges**: Total charges accumulated over tenure
- **payment_method**: Payment method used
- **internet_service**: Type of internet service (DSL, Fiber optic, No)
- **churn**: Churn status (Yes/No)

**Dataset Characteristics:**
- Realistic synthetic data simulating telecom/SaaS customer behavior
- Includes missing values (total_charges for new customers)
- Churn rate: ~39%
- Covers multiple dimensions: contract, payment, service type, tenure

---

## 🛠️ Tools & Technologies

- **SQL**: PostgreSQL/SQLite for data analysis and querying
- **Python**: 
  - Pandas for data manipulation
  - NumPy for numerical operations
  - Matplotlib & Seaborn for visualizations
- **Jupyter Notebook**: Interactive analysis and documentation
- **Power BI / Tableau**: Business intelligence dashboards
- **Git**: Version control

---

## 📂 Project Structure

```
Customer-Churn-Retention-Analytics/
│── data/
│   ├── raw/
│   │   └── customer_churn.csv          # Raw customer churn dataset
│   └── processed/
│       ├── churn_overview.csv          # Comprehensive churn overview
│       ├── churn_by_contract.csv       # Churn by contract type
│       ├── churn_by_tenure.csv         # Churn by tenure groups
│       └── high_risk_segments.csv      # High-risk customer segments
│── sql/
│   └── churn_analysis_queries.sql      # SQL analysis queries
│── notebooks/
│   └── churn_analysis.ipynb            # Main analysis notebook
│── dashboard/
│   └── dashboard_mockup.png            # Dashboard design reference
│── reports/
│   └── retention_insights.md           # Business insights report
│── generate_churn_data.py              # Data generation script
│── README.md                           # This file
```

---

## 🚀 How to Run the Project

### Prerequisites

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

### Step 1: Generate Dataset

```bash
python generate_churn_data.py
```

This creates `data/raw/customer_churn.csv` with 7,000 customer records.

### Step 2: Run SQL Analysis

Open `sql/churn_analysis_queries.sql` in your SQL client (PostgreSQL, SQLite, etc.) and execute the queries to analyze churn patterns.

### Step 3: Run Python Analysis

1. Start Jupyter Notebook:
```bash
jupyter notebook
```

2. Open `notebooks/churn_analysis.ipynb`

3. Run all cells to:
   - Load and clean the data
   - Perform exploratory data analysis
   - Generate visualizations
   - Export processed CSVs for BI dashboards
   - View business insights

### Step 4: Build Power BI / Tableau Dashboard

1. Load the processed CSVs from `data/processed/`:
   - `churn_overview.csv`
   - `churn_by_contract.csv`
   - `churn_by_tenure.csv`
   - `high_risk_segments.csv`

2. Create dashboard with:
   - **KPI Cards**: Total Customers, Churn Rate, Avg Tenure, Avg Monthly Charges
   - **Bar Chart**: Churn by contract type
   - **Line/Column Chart**: Churn by tenure group
   - **Donut Chart**: Churn distribution
   - **Filters**: Contract type, payment method, tenure

---

## 📈 Key Insights

### Top Churn Drivers

1. **Month-to-Month Contract** - 60-70% churn rate
2. **Low Tenure (0-6 months)** - 50-60% churn rate
3. **Payment Method (Electronic Check)** - Higher churn
4. **High Monthly Charges** - Price sensitivity
5. **Fiber Optic Service** - Expectations vs. value

### High-Risk Segments

- **Low Tenure + Month-to-Month**: 70%+ churn rate
- **Electronic Check + High Charges**: High risk
- **Month-to-Month + High Charges**: Vulnerable segment

### Retention Opportunities

- **7-12 month tenure**: Critical transition point for intervention
- **Contract conversion**: Month-to-month to annual contracts
- **Payment migration**: Electronic check to automatic payments

---

## 💡 Retention Recommendations

### Immediate Actions (0-3 months)

1. **Contract Conversion Program**: Offer 10-15% discount for annual commitment
2. **Early Tenure Engagement**: Proactive check-ins at 1, 3, 6 months
3. **Risk-Based Alerts**: Automated system for high-risk customers

### Short-term Actions (3-6 months)

1. **Payment Method Migration**: Incentivize automatic payment setup
2. **High-Value Customer Retention**: Personalized offers and loyalty programs
3. **Tenure Milestone Rewards**: Celebrate 12, 24, 36-month milestones

### Expected Impact

- Reduce overall churn rate to <20%
- Increase annual contract conversion by 30%
- Reduce 0-6 month churn by 25%
- Increase automatic payment adoption by 40%

---

## 📊 Dashboard Preview

The Power BI/Tableau dashboard includes:

- **KPI Cards**: Real-time metrics for total customers, churn rate, average tenure, and monthly charges
- **Churn Analysis**: Visual breakdowns by contract type, tenure, payment method
- **High-Risk Segments**: Identification of customers requiring immediate attention
- **Interactive Filters**: Drill down by contract type, payment method, tenure groups

See `dashboard/dashboard_mockup.png` for design reference.

---

## 📝 Analysis Workflow

1. **Data Loading**: Import customer churn dataset
2. **Data Cleaning**: Handle missing values, encode variables, create tenure buckets
3. **Exploratory Analysis**: Visualize churn patterns across dimensions
4. **Driver Analysis**: Identify key factors influencing churn
5. **Segment Identification**: Create high-risk customer segments
6. **Insights & Recommendations**: Translate findings into actionable strategies

---

## 🎓 Learning Outcomes

This project demonstrates:

- **SQL Proficiency**: Complex queries with CTEs, window functions, CASE statements
- **Python Data Analysis**: Data cleaning, EDA, statistical analysis, visualization
- **Business Acumen**: Translating data insights into actionable business strategies
- **BI Integration**: Preparing data for Power BI/Tableau dashboards
- **Professional Documentation**: Clear, business-focused reporting

---

## 📄 License

This project is created for educational and portfolio purposes.

---

## 👤 Author

Data Analyst - Customer Churn & Retention Analytics Project

---

## 🔗 Related Projects

- [E-Commerce Business Performance Analytics](../E-Commerce-Analytics/) - Revenue and sales analysis

---

**Note**: This project uses synthetic data generated for analysis purposes. In a real-world scenario, ensure proper data privacy and compliance measures are in place.

