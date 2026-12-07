# 💼 AI & Data Job Market Analysis

An end-to-end analysis of **15,000 job postings** (Jan 2024 – Apr 2025) for AI and data roles, using **SQL Server**, **Python**, and **Power BI** to uncover what drives salaries, which skills employers ask for most, and where the demand is.

---

## 📌 Project Overview

The goal of this project is to answer practical questions for anyone entering or moving within the data/AI job market:

- How much do these roles pay, and what drives the difference in salary?
- Which skills are the most requested, and do they pay more?
- Which job titles, countries, and industries have the most opportunities?
- How did job postings change over time?

## 🛠️ Tools & Technologies

| Tool | Usage |
|------|-------|
| **SQL Server (T-SQL)** | Data exploration, cleaning, and analysis queries |
| **Python** (Pandas, Matplotlib, Seaborn) | Cleaning, feature engineering, and exploratory analysis in Jupyter |
| **Power BI** | Interactive dashboards (3 pages) |

## 📂 Repository Structure

```
├── Data/
│   └── required_jobs.csv        # Raw dataset (15,000 rows)
├── SQL/
│   └── required_jobs.sql        # Data exploration & analysis queries
├── Notebook/
│   └── required_jobs.ipynb      # Python cleaning & analysis
├── Dashboard/
│   ├── required_jobs.pbix       # Power BI file
│   └── required_jobs.pdf        # Dashboard export
├── Screenshots/
│   ├── Overview.png
│   ├── salary_analysis.png
│   └── skills_demand.png
└── README.md
```

## 🗂️ Dataset

The dataset contains **15,000 job postings** and **16 columns**:

| Column | Description |
|--------|-------------|
| `job_id` | Unique job identifier |
| `job_title` | Job title (20 titles, e.g. Data Analyst, ML Engineer) |
| `experience_level` | EN (Entry), MI (Mid), SE (Senior), EX (Executive) |
| `employment_type` | FT (Full-time), PT (Part-time), CT (Contract), FL (Freelance) |
| `required_skills` | Comma-separated list of required skills |
| `education_required` | Associate / Bachelor / Master / PhD |
| `years_experience` | Years of experience required |
| `posting_date` | Date the job was posted |
| `application_deadline` | Application deadline |
| `company_name` | Company name (16 companies) |
| `company_size` | S (Small), M (Medium), L (Large) |
| `company_location` | Country of the company |
| `industry` | Company industry |
| `employee_residence` | Country where the employee lives |
| `benefits_score` | Benefits score of the offer |
| `salary` | Annual salary |

## 🔄 Methodology

### 1. SQL – Data Exploration
- Row & column counts, data types
- Duplicate and NULL checks
- Unique job IDs and job titles

### 2. Python – Cleaning & Feature Engineering
- Converted `posting_date` and `application_deadline` from text to datetime
- Created new columns: `days_open` (deadline − posting date) and `posting_month`
- Replaced codes with readable labels for `experience_level`, `employment_type`, and `company_size`
- Split `required_skills` and exploded it to analyze each skill separately
- Analyzed salary by experience, employment type, education, company size, industry, country, and job title using group-bys and pivot tables

### 3. Power BI – Dashboards
Three interactive pages with slicers for company size, experience level, employment type, and industry.

## 📊 Dashboards

### 1. Overview
![Overview](Screenshots/Overview.png)

### 2. Salary Analysis
![Salary Analysis](Screenshots/salary_analysis.png)

### 3. Skills Demand
![Skills Demand](Screenshots/skills_demand.png)

## 🔑 Key Insights

### Market Overview
- **15,000** job offers across **16 companies**, with an average of **6.25 years** of required experience.
- Average salary is **115,349**, median **99,705**, ranging from **32,519** to **399,095**.
- Postings stayed fairly stable at roughly 900–985 per month, peaking in **Apr 2024 (985)** with a clear dip in **Feb 2025 (840)**.
- Jobs stay open for **43.55 days** on average.
- Job offers are spread evenly across titles (about 756–808 each); **Machine Learning Researcher** leads with 808 and **Data Analyst** has 759.

### Salary
- **Experience is the biggest driver of pay:** Executive (187,724) → Senior (122,188) → Mid (87,955) → Entry (63,133).
- **Location matters:** Switzerland (170,639), Denmark (165,652), and Norway (159,491) top the list, followed by the United States (146,833).
- **Education has almost no effect** on salary — averages stay between 113K and 117K across Associate, Bachelor, Master, and PhD.
- **Company size:** Large companies pay the most (130,322), then Medium (113,600) and Small (102,147).
- Salary growth flattens after about **10 years** of experience (~190K).
- Top-paying titles by average salary: AI Specialist (120,571), Machine Learning Engineer (118,828), and Head of AI (118,543).

### Skills
- **Python (30%)** and **SQL (23%)** are the most requested skills, with 4,450 and 3,407 mentions.
- Each job lists about **4 skills** on average, out of **24 unique skills**.
- Skills with the highest average salary: Deep Learning (117,242), Scala (117,207), and Docker (116,752).
- Python is the top skill across all 20 job titles, including Data Analyst.

## 💡 Takeaways

1. Gaining experience and targeting the right country has far more impact on pay than a higher degree.
2. Python and SQL are the safest skills to learn first — they appear in demand across every role.
3. Cloud, big data, and deep-learning skills (Docker, Scala, Deep Learning) are associated with slightly higher average salaries.

## ▶️ How to Run

1. **SQL:** Import `required_jobs.csv` into SQL Server as a database named `Required Jobs`, table `required_jobs`, then run `SQL/required_jobs.sql`.
2. **Python:** Install the requirements and open the notebook (make sure the CSV path matches `../Data/required_jobs.csv`):
   ```bash
   pip install pandas matplotlib seaborn jupyter
   jupyter notebook Notebook/required_jobs.ipynb
   ```
3. **Power BI:** Open `Dashboard/required_jobs.pbix` in Power BI Desktop.

## 👤 Author

**[Mustafa Hamdy]**
- LinkedIn: [https://www.linkedin.com/in/mustafa-hamdy-7966011b3/]
- GitHub: [https://github.com/MustafaHamdy10?tab=repositories]
