# 📊 Customer Churn Analysis & Prediction

## 📌 Project Overview

Customer churn is a major challenge for subscription-based businesses, directly impacting revenue and customer retention. This project analyzes historical customer churn data using SQL, Python, and Power BI and builds a Machine Learning model to predict customers who are at high risk of churning.

The project demonstrates an end-to-end analytics workflow, from data cleaning and business analysis to interactive visualization and predictive analytics.

---

# 📷 Power BI Dashboard

> Interactive Power BI dashboard developed to monitor customer churn, customer demographics, contract types, payment methods, revenue insights, and key churn drivers.

Where to keep screenshots:
Save all screenshots in a dedicated folder such as screenshots/ or assets/images/ and reference them in the README from there.

<p align="center">
<img src="screenshots/Dashboard.png" alt="Customer Churn Dashboard" width="100%"><img width="1285" height="722" alt="Screenshot 2026-07-15 002643" src="https://github.com/user-attachments/assets/c32f4da0-919d-4255-a141-3c960d73483a" />

</p>
---

# 🎯 Business Problem

Telecommunication companies lose significant revenue due to customer churn. Understanding why customers leave and identifying customers at risk are critical for improving retention.

### Project Objectives

* Analyze historical customer churn data.
* Identify the major factors contributing to customer churn.
* Develop an interactive Power BI dashboard for business insights.
* Build a Machine Learning model to predict customers likely to churn.
* Support proactive customer retention strategies.

---

# 🛠️ Tools & Technologies

| Tool                 | Purpose                                     |
| -------------------- | ------------------------------------------- |
| SQL                  | Data Cleaning & Business Analysis           |
| Python               | Data Processing & Exploratory Data Analysis |
| Pandas & NumPy       | Data Manipulation                           |
| Matplotlib & Seaborn | Data Visualization                          |
| Scikit-learn         | Random Forest Classification                |
| Power BI             | Interactive Dashboard & Business Reporting  |

---

# 📂 Project Workflow

```text
Raw Customer Dataset
        │
        ▼
SQL Data Cleaning & Transformation
        │
        ▼
Exploratory Data Analysis (Python)
        │
        ▼
Interactive Power BI Dashboard
        │
        ▼
Random Forest Churn Prediction
        │
        ▼
Business Recommendations
```

---

# 🗄️ SQL Analysis

Performed data cleaning and business analysis using SQL.

### Tasks Performed

* Data Cleaning
* Handling Missing Values
* Customer Segmentation
* Churn Analysis
* Revenue Analysis
* KPI Calculation
* Business Queries

---

# 🐍 Exploratory Data Analysis (Python)

Performed exploratory analysis to understand customer behavior and identify churn patterns.

### Analysis Included

* Customer Demographics
* Gender Distribution
* Senior Citizen Analysis
* Contract Type Analysis
* Payment Method Analysis
* Internet Service Analysis
* Monthly Charges Distribution
* Tenure Analysis
* Churn Distribution

---

# 📊 Power BI Dashboard

The dashboard provides an interactive overview of customer churn using multiple business KPIs and visualizations.

### Dashboard Features

* Total Customers
* Churn Rate
* Active Customers
* Churned Customers
* Monthly Revenue
* Contract-wise Churn
* Payment Method Analysis
* Internet Service Analysis
* Customer Demographics
* Tenure Analysis
* Interactive Filters & Slicers

---

# 🤖 Machine Learning

A Random Forest Classification model was developed to predict customer churn.

### Machine Learning Workflow

* Data Preprocessing
* Label Encoding
* Train-Test Split
* Random Forest Model Training
* Model Evaluation
* Feature Importance Analysis
* Customer Churn Prediction

---

# 📈 Model Performance

| Metric    |                    Value |
| --------- | -----------------------: |
| Algorithm | Random Forest Classifier |
| Accuracy  |               **79.77%** |

The model predicts whether a customer is likely to churn based on customer profile and service usage patterns.

---

# 🔍 Key Business Insights

* Customers with Month-to-Month contracts have the highest churn.
* Customers with shorter tenure are more likely to leave.
* Higher monthly charges are associated with increased churn.
* Contract type, tenure, and monthly charges are among the strongest churn indicators.
* The Machine Learning model helps identify customers at high risk before they churn.

---

# 💼 Business Impact

This solution enables telecom companies to:

* Monitor customer churn trends.
* Identify key churn drivers.
* Detect customers at high risk of churn.
* Improve customer retention strategies.
* Support data-driven business decisions.

---

# 📁 Project Structure

```text
Customer-Churn-Analysis/
│
├── SQL/
│   └── Customer_Churn_SQL.sql
│
├── Python/
│   ├── Customer_Churn_EDA.ipynb
│   └── Customer_Churn_ML.ipynb
│
├── Power BI/
│   └── Customer_Churn_Dashboard.pbix
│
├── Dataset/
│   └── customer_churn_clean.csv
│
├── Dashboard.png
│
└── README.md
```

---

# 🚀 Future Improvements

* Hyperparameter tuning for improved model performance.
* Deploy the model using Streamlit or Flask.
* Integrate real-time customer data.
* Develop a customer retention recommendation system.

---

# ⭐ Conclusion

This project demonstrates an end-to-end Customer Churn Analytics solution by integrating SQL, Python, Power BI, and Machine Learning.

SQL was used to clean and analyze historical customer data, Python was used for exploratory analysis, Power BI was used to create an interactive business dashboard, and a Random Forest Machine Learning model was developed to predict customers who are at high risk of churn.

The solution provides valuable business insights and supports proactive customer retention by enabling organizations to identify at-risk customers before they leave.
