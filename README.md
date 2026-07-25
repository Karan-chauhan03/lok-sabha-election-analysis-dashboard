# 🗳️ 2024 Lok Sabha Election Analysis Dashboard

[![Python](https://img.shields.io/badge/Python-3.10+-blue?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Pandas](https://img.shields.io/badge/Pandas-1.5+-150458?style=for-the-badge&logo=pandas&logoColor=white)](https://pandas.pydata.org/)
[![GitHub](https://img.shields.io/badge/GitHub-Portfolio-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

A comprehensive, end-to-end data analytics project analyzing the **2024 Indian General (Lok Sabha) Elections**. This project leverages **Python (Pandas, NumPy, Matplotlib)** for automated data cleaning, preprocessing, and exploratory data analysis (EDA), stores and queries normalized datasets in **MySQL**, and visualizes state-to-constituency level insights through an interactive **Power BI Dashboard**.

---

## 📌 Problem Statement

The Indian General Election is the largest democratic exercise in human history, involving hundreds of millions of voters across 543 constituencies. Analyzing this monumental scale of data presents unique challenges:
* Understanding voter turnout behavior across diverse geographies and demographics.
* Investigating the growth and influence of **NOTA (None of the Above)** votes.
* Identifying competitive victory margins, seat swings, and regional party dominance.
* Presenting these complex insights in an intuitive, executive-friendly visualization dashboard.

This project addresses these needs by establishing an automated data ingestion-to-visualization pipeline to deliver structural election insights.

---

## 🎯 Objectives

1. **Automate Data Preprocessing**: Standardize and clean raw constituency-wise voter data using Python.
2. **Data Modeling**: Design a normalized database schema in MySQL to query critical metrics.
3. **Exploratory Data Analysis**: Extract statistics regarding margins of victory, turnout rates, and candidate counts.
4. **Interactive Dashboarding**: Build a multi-page Power BI dashboard enabling interactive filtering from the national level down to individual constituencies.
5. **Insights Extraction**: Identify top-performing constituencies, voter turnout drivers, and candidate seat distributions.

---

## 🔄 Project Workflow

```mermaid
graph TD
    A[Raw Election Data] -->|Python / Pandas / NumPy| B(Data Cleaning & Outlier Handling)
    B -->|Feature Engineering & Normalization| C[master_clean.csv & votes_long_clean.csv]
    C -->|Jupyter Notebook / Matplotlib| D[Exploratory Data Analysis EDA]
    C -->|Database Migration| E[MySQL Relational Storage]
    E -->|Optimized SQL Queries| F[Key Metrics & Aggregate Tables]
    C -->|Data Ingestion & Modeling| G[Power BI Desktop Dashboard]
    F -->|Validation| G
    G -->|Interactive UI / DAX Measures| H[Executive Insights & PDF Reports]
```

### 1. Data Collection
* Consolidated candidate-wise voting data and turnout metrics at the constituency level for all 543 seats in the 2024 General Elections.

### 2. Data Cleaning
* Executed in Python using Jupyter Notebooks:
  * Handled missing value columns (e.g., postal votes vs EVM votes).
  * Stripped whitespaces and resolved spelling discrepancies in states/constituencies.
  * Standardized party names and grouped independent candidates.
  * Extracted numeric data types from text formats.

### 3. Data Transformation
* Restructured wide-format voting tables into a normalized, database-ready long format (`votes_long_clean.csv`) to optimize visual loading times in Power BI.
* Calculated computed metrics like *Victory Margin*, *Turnout Percentage*, and *Vote Share*.

### 4. Exploratory Data Analysis (EDA)
* Analyzed distribution profiles of margins of victory.
* Visualized outlier constituencies with exceptionally high or low voter turnouts.

### 5. SQL Analysis
* Migrated data to MySQL.
* Wrote production-grade SQL scripts to run performance-optimized aggregate queries for executive key performance indicators.

### 6. Power BI Dashboard
* Modeled tables using a Star Schema.
* Created custom DAX (Data Analysis Expressions) measures for custom KPIs.
* Standardized aesthetic dark/light layouts with dynamic filtering capabilities.

---

## 🏢 Project Architecture & Folder Structure

The repository is structured to separate data, analysis scripts, queries, and visualization files logically:

```text
2024-Lok-Sabha-Election-Analysis/
│
├── Dashboard/                      # Power BI resources
│   ├── Dashboard.pbix              # Main Power BI Desktop file (drag & drop file here)
│   └── Dashboard.pdf               # Exported executive dashboard report (drag & drop file here)
│
├── Dataset/                        # Normalized CSV datasets
│   ├── master_clean.csv            # Constituency and candidate-level master data
│   └── votes_long_clean.csv        # Long-format candidate vote breakdowns
│
├── Images/                         # Project screenshots and visual assets
│   ├── dashboard_overview.png      # National election metrics view
│   ├── dashboard_andhra_pradesh.png # State-specific performance view
│   ├── dashboard_ghaziabad.png     # Constituency-specific granular view
│   └── dashboard_kpi_cards.png     # High-level KPI card metrics view
│
├── Notebooks/                      # Data preprocessing and exploration scripts
│   ├── Data_Cleaning.ipynb         # Python pipeline for data standardization
│   └── EDA.ipynb                   # Exploratory visualizations & analysis
│
├── SQL/                            # Relational database scripts
│   └── election_queries.sql        # Database schema definitions and analytical queries
│
├── .gitignore                      # Git exclusion file
├── CONTRIBUTING.md                 # Contribution guidelines
├── LICENSE                         # MIT License documentation
├── README.md                       # Comprehensive project documentation
└── requirements.txt                # Python environment dependencies
```

---

## 🛠️ Technology Stack

* **Language**: Python 3.10+ (Data wrangling & analysis)
* **Libraries**: Pandas, NumPy, Matplotlib, SQLAlchemy, PyMySQL, OpenPyXL
* **Database**: MySQL (Relational storage and query execution)
* **Visualization**: Power BI Desktop (Interactive dashboarding), Matplotlib (EDA plotting)
* **Environment**: Jupyter Notebook (Interactive testing)
* **Version Control**: Git & GitHub

---

## 🖥️ Features

* **Star Schema Data Model**: Fully optimized relations inside Power BI for faster dashboard cross-filtering.
* **Granular Drill-Downs**: Navigate dynamically from national-level statistics down to state-level and constituency-specific results.
* **Competitiveness Metrics**: Track close electoral contest margins and absolute majorities (e.g., margins under 5,000 votes).
* **Advanced NOTA Tracking**: Analyze NOTA votes and their potential impact on victory outcomes.

---

## 📊 Dashboard Preview

> [!NOTE]  
> Placeholders for screenshots of the dashboard interface once generated:

### National Overview Dashboard
![Dashboard Overview](Images/dashboard_overview.png)
*Provides a high-level summary of seat counts, voting turnout trends, and national-level KPIs.*

### State Performance View (Example: Andhra Pradesh)
![Andhra Pradesh Dashboard](Images/dashboard_andhra_pradesh.png)
*Drills down into state-specific seat counts, top parties, and district-wise voter turnout distributions.*

### Constituency Granular View (Example: Ghaziabad)
![Ghaziabad Constituency Dashboard](Images/dashboard_ghaziabad.png)
*Displays candidate-specific details, EVM vs Postal vote distributions, and precise margins of victory.*

### KPI Detail Cards
![KPI Cards Summary](Images/dashboard_kpi_cards.png)
*Showcases close victories, NOTA percentage trends, and maximum vote share metrics.*

---

## 📈 Key Metrics & KPIs

Once raw datasets are placed in the `Dataset/` directory, the dashboard will compute the following indicators:

| Metric | Description | Computed via SQL / DAX |
| :--- | :--- | :--- |
| **Total Constituencies** | Count of unique parliamentary seats contested | `COUNT(DISTINCT constituency)` |
| **Total Registered Voters** | Total electorate size | `SUM(total_electors)` |
| **Average Turnout %** | Mean constituency voter turnout | `AVERAGE(turnout_percentage)` |
| **Average NOTA Votes** | Average NOTA votes polled per constituency | `AVERAGE(votes)` where candidate = 'NOTA' |

---

## 📉 Visualizations Outline

The analytical workflow focuses on the following key visuals:
1. **Top 10 Constituencies by Turnout %**: Identifies highest civic participation districts.
2. **Turnout Rate by State**: Heatmap / bar distribution comparing state-wide voter enthusiasm.
3. **NOTA Share by State**: Shows regions with high percentages of electors rejecting all candidates.
4. **Party Seat Share**: Donut chart displaying the distribution of seats won by the ruling alliance vs opposition groups.

### Interactive Filters Available:
* **State Dropdown Slicer**: Filters all pages to show metrics from a selected state.
* **Constituency Search Slicer**: Dynamically updates charts to view a single constituency's candidates and vote share.

---

## 🚀 Installation & Running Guide

Follow these steps to run the project files locally:

### Prerequisites
Make sure you have Git, Python 3.10+, MySQL Server, and Power BI Desktop installed.

### 1. Python & Notebook Setup
Initialize a local virtual environment and install the required library packages:
```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/2024-Lok-Sabha-Election-Analysis.git
cd 2024-Lok-Sabha-Election-Analysis

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Launch Jupyter Notebook to view pre-processing scripts
jupyter notebook Notebooks/
```

### 2. SQL Setup
Import the clean datasets to your MySQL Server instance:
1. Open your database command line interface or tool (e.g., MySQL Workbench).
2. Open [election_queries.sql](file:///c:/Users/karan/OneDrive/Documents/DA%20project%20Dashborad/SQL/election_queries.sql).
3. Execute the schema definitions to create the database and tables.
4. Load the datasets using command-line import or the Workbench import wizard:
   ```sql
   -- Example command-line statement to load clean dataset
   LOAD DATA INFILE '/path/to/Dataset/master_clean.csv'
   INTO TABLE master_election_data
   FIELDS TERMINATED BY ','
   ENCLOSED BY '"'
   LINES TERMINATED BY '\n'
   IGNORE 1 ROWS;
   ```
5. Run analytical queries located in the query section of the SQL file.

### 3. Power BI Setup
1. Launch **Power BI Desktop**.
2. Open the workbook file: [Dashboard.pbix](file:///c:/Users/karan/OneDrive/Documents/DA%20project%20Dashborad/Dashboard/Dashboard.pbix).
3. Adjust the data source settings to point to your local CSV datasets or connect directly to your MySQL instance.
4. Click **Refresh** in the Power BI ribbon to load raw figures into the data model.

---

## 🔮 Future Improvements

* **Predictive Analysis**: Integrate machine learning models to forecast vote swing factors based on demographic indices.
* **Historical Comparison**: Incorporate 2014 and 2019 Lok Sabha datasets to visualize a decade of constituency-wise swings.
* **Map-based Visuals**: Incorporate Shapefiles (.shp) of parliamentary boundaries inside Power BI for interactive geospatial maps.

---

## 🤝 Acknowledgements

* **Election Commission of India (ECI)** for providing public access to official constituency results.
* Kaggle and public data platforms for hosting clean baseline election statistics.

---

## 📝 License

Distributed under the MIT License. See [LICENSE](LICENSE) for more information.

---

## 📬 Contact

**Project Lead**: Karan  
**Email**: professionalkaran@gmail.com 
**LinkedIn**: www.linkedin.com/in/karan-chauhan-b62005377
**Project Link**: [https://github.com/YOUR_USERNAME/2024-Lok-Sabha-Election-Analysis](https://github.com/YOUR_USERNAME/2024-Lok-Sabha-Election-Analysis)

---
<p align="center">
  Generated with ❤️ for technical portfolios, recruiters, and open-source data analytics.
</p>
