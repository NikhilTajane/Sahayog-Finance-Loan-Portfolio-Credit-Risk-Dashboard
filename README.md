# Sahayog Finance — Loan Portfolio & Credit Risk Dashboard

I built this interactive Power BI dashboard to analyze the loan portfolio and credit risk of **Sahayog Finance**, a multi-city lending portfolio. My goal was to move beyond basic totals and actually understand where defaults are happening, which borrower segments carry the heaviest repayment burden, and how portfolio performance has shifted over time.

---

## What I Wanted to Answer

While building this project, I focused on a few core lending questions:
- How is the total portfolio distributed across loan products, statuses, and cities?
- Which risk tiers, loan types, and occupation groups drive the highest default rates?
- How does a borrower's **EMI-to-income ratio** line up with actual defaults?
- Which individual loans are already showing repeated missed or problem payments?
- As monthly disbursements grew from 2022 to 2024, how did default and late-payment rates trend across cohorts?

---

## Dashboard Walkthrough

All three pages include interactive slicers on the left so you can filter every visual by **Loan Type** (`Business`, `Gold`, `Micro`, `Personal`, `Vehicle`), **City** (12 cities across India), and **Risk Tier** (`High Risk`, `Medium Risk`, `Low Risk`).

### 1. Overview
![Overview Page](images/overview.png)
A high-level snapshot of the portfolio:
- **KPIs:** Total Portfolio Value (`₹1.38bn`), Total Loans (`3K`), Total Borrowers (`3K`), and Active Loan Share (`72.21%`).
- **Loan Amount by Loan Type:** Shows how disbursed value is concentrated across products.
- **Loan Status Breakdown:** Splits loans into Active, Closed, Default, and Written-off (`2.18K` loans, or `72.21%`, are currently active).
- **Loans by City:** Compares loan volume across Ahmedabad, Bhopal, Coimbatore, Indore, Jaipur, Lucknow, Mumbai, Nagpur, Nashik, Pune, Surat, and Vijayawada.

### 2. Risk by Segment
![Risk by Segment Page](images/risk-by-segment.png)
A deeper look into where credit risk is concentrated:
- **KPIs:** Default Rate (`7.86%`) and At-Risk Loans (`1K`).
- **Default Rate by Risk Tier & Loan Type:** Checks whether the assigned risk tiers separate defaulters effectively and highlights the riskiest loan products.
- **EMI-to-Income % & Default Rate by Occupation Type:** Compares repayment stress against actual default behavior across salaried, self-employed, farmer, and daily-wage borrowers.
- **Problem Payments Watchlist:** A conditionally formatted loan-level table (`loan_id`, `borrower_id`, `loan_type`, `problem_payments`) that highlights loans with recurring payment issues in darker red.

### 3. Trends Over Time
![Trends Over Time Page](images/trends-over-time.png)
Tracks how the portfolio and credit quality evolved over time:
- **KPIs:** Running Default Rate (`7.92%`), Late/Missed Payment Rate (`2.12%`), and Overall Default Rate (`7.86%`).
- **Default Rate % by Cohort Month:** Monitors cohort performance from early 2022 through mid-2025. *(Note: recent cohorts have limited matured loans, so higher volatility there is expected.)*
- **Running Default Rate by Cohort Month:** Tracks cumulative default rate movement over time.
- **Disbursements Growth (2022–2024):** Compares monthly loan counts against total portfolio value disbursed.
- **Late/Missed Payment Rate by Due Month:** Follows monthly delinquency trends to separate early spikes from steady-state performance.

---

## Key Insights from the Data

- **Portfolio concentration:** Business loans make up by far the largest share of disbursed loan value, followed by Vehicle and Personal loans, while Gold and Micro loans account for much smaller portions of the portfolio by value.
- **Geographic spread:** Loan volume is fairly well distributed across all 12 cities, with **Vijayawada, Nashik, and Surat** at the top and **Bhopal and Indore** at the lower end.
- **Risk tier validation:** The risk tier model tracks well with actual defaults—**High Risk** loans show the highest default rate (above `10%`), **Medium Risk** sits around `8–9%`, and **Low Risk** drops to roughly `5%`.
- **Small-ticket product risk:** Among the loan types displayed on the risk chart, **Micro** and **Gold** loans carry the highest default rates (both above `8%`), ahead of Personal and Business loans.
- **Borrower stress vs. defaults:** **Farmer** and **Daily Wage** borrowers both have average EMI-to-income ratios above `100%`, signaling heavy repayment pressure. Daily Wage borrowers stand out sharply in default rate (above `15%`), while **Salaried – Government** borrowers show both the lowest EMI burden and the lowest default rate.
- **Growth & payment stability:** Monthly disbursements climbed steadily from 2022 through late 2024, while the monthly late/missed payment rate stabilized near the `~2–3%` range after early 2022 volatility.

---

## Data Model & Tools

- **Tools used:** Power BI Desktop `[Add Excel / SQL / Python here if you used them for data cleaning or querying]`
- **Core tables:**
  - `sahayog_borrowers`
  - `sahayog_loans`
  - `sahayog payments`
- **Analytical tables / queries:** Additional supporting tables built to track active loans under stress, cumulative default rates, multi-loan borrowers, EMI-to-income ratios, combined risk tiers, and cohort default outcomes.

---

## How to Run Locally

1. Clone or download this repository.
2. Open the `.pbix` file in **Power BI Desktop**.
3. Use the **Loan Type**, **City**, and **Risk Tier** slicers on any page to slice the metrics by segment.
4. *(Optional)* If you refresh the data, point Power Query to the dataset files included in this repo `[update path/instructions if you upload the dataset]`.

---

## Next Steps I Plan to Add

- Build a borrower-level **drill-through page** so clicking a row in the watchlist shows full payment history.
- Expand visuals around **multi-loan borrower exposure** to see if borrowers holding multiple active loans default at a higher rate.
- Add exact-value tooltips on rounded KPI cards (e.g., `3K` loans, `1K` at-risk loans) for quicker auditing.


