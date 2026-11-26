# SaaS Product Usage, Engagement & Retention Analytics

An end-to-end Product Analytics project focused on understanding user behavior, measuring product engagement, analyzing feature adoption, and identifying opportunities to improve user retention and subscription performance.

## Business Problem

A SaaS platform wants to understand how users interact with its product, which features drive engagement, where users drop off, and how subscription performance can be improved.

This project addresses six key questions:

- How actively are users engaging with the product?
- Which features have the highest and lowest adoption?
- Where do users experience the greatest funnel drop-off?
- How does user activity vary across signup cohorts?
- Which subscription plans contribute most to revenue?
- How many users are active, at risk, or inactive?

## Analysis & Key Findings

### 1. Product Usage & Engagement

- Analyzed 3,000 users and 96,769 product events.
- Calculated DAU, WAU, MAU, and average events per user.
- Examined engagement across different event types and product features.

**Key Metrics**

| Metric | Result |
|---|---:|
| Total Users | 3,000 |
| Total Events | 96,769 |
| DAU | 627 |
| WAU | 1,773 |
| MAU | 2,517 |
| Average Events per User | 32.26 |

### 2. Feature Adoption Analysis

- Compared adoption across eight product features.
- Analyzed feature usage and unique adopting users.
- Identified high- and low-adoption features.

**Key Findings:**
- Overall feature adoption: **99.7%**.
- Highest adoption: Reports and Team Collaboration at **82.67%**.
- Lowest adoption: AI Assistant at **57.27%**.

### 3. Funnel Analysis

- Analyzed user progression from login to report export.
- Calculated stage-to-stage conversion and drop-off rates.
- Identified the largest conversion barrier.

**Funnel Results**

| Stage | Users | Conversion |
|---|---:|---:|
| Login | 2,985 | 100% |
| Feature View | 1,792 | 60.03% |
| Feature Used | 540 | 30.13% |
| Report Export | 239 | 44.26% |

**Key Insight:** The largest drop-off occurs between Feature View and Feature Used, with a **69.87% drop-off rate**.

### 4. Cohort & Retention Analysis

- Grouped users by signup month.
- Analyzed monthly activity across cohorts.
- Developed a cohort activity and retention matrix.

**Key Findings:**
- Total cohort users: **3,000**.
- Users active in signup month: **2,442**.
- Overall Month 0 activity: **81.40%**.

### 5. Revenue & Subscription Analysis

- Analyzed successful and failed payments.
- Compared revenue across Basic, Pro, and Enterprise plans.
- Calculated paying users and average revenue per paying user.

**Key Metrics**

| Metric | Result |
|---|---:|
| Total Revenue | 448,726 |
| Paying Users | 1,913 |
| Successful Payments | 10,154 |
| Failed Payments | 548 |
| ARPU | 234.57 |

**Key Insight:** Pro generated the highest revenue contribution, while Basic had the highest number of paying users.

### 6. Churn & Inactivity Analysis

- Classified users based on their latest product activity.
- Identified active, at-risk, and inactive users.
- Analyzed recorded subscription cancellations.

**User Activity Results**

| Activity Status | Users | Percentage |
|---|---:|---:|
| Active | 1,870 | 62.33% |
| At Risk | 653 | 21.77% |
| Inactive | 477 | 15.90% |

**Subscription Cancellation Share:** 15.17%.

## Business Recommendations

- Improve onboarding to reduce feature-view-to-feature-use drop-off.
- Investigate low AI Assistant adoption.
- Develop targeted re-engagement campaigns for at-risk users.
- Improve payment recovery processes.
- Explore Basic-to-Pro upgrade opportunities.
- Monitor cohort activity and subscription cancellations.

## Project Outcome

Built an end-to-end Product Analytics workflow combining SQL-based analysis, Python exploratory data analysis, and interactive Power BI dashboards to transform product usage data into actionable business insights.

## Technical Stack

**Data Analysis:** Python | Pandas | NumPy

**SQL & Database:** SQL Server | SSMS

**Visualization:** Matplotlib | Seaborn | Power BI

**Analytics Methods:** Product KPI Analysis | Funnel Analysis | Cohort Analysis | Retention Analysis | Revenue Analysis | Subscription Analysis | Churn & Inactivity Analysis

**Development:** Jupyter Notebook | VS Code | Git | GitHub

---

**Project Category:** Product Analytics  
**Domain:** SaaS / Software as a Service  
**Project Level:** Advanced  
**Data Type:** Synthetic SaaS Dataset