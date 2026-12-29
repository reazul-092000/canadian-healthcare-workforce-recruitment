# Canadian Healthcare Workforce Shortage and Recruitment Strategy

An exploratory portfolio analysis of vacancies, wages and recruitment opportunities across Canada and the ten provinces. NAICS 62 includes social assistance; it is not a count of nursing vacancies. Results are screening signals, not causal estimates or substitutes for local validation.

## Data and scope
Source: Statistics Canada Job Vacancy and Wage Survey, table 14-10-0442-01, quarterly unadjusted, released 2026-12-15.
https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410044201

The panel covers Q1 2021 to Q3 2026: 253 geography-quarter rows and four measures (vacancies, employees, vacancy rate and average offered hourly wage). Missing values remain missing and published quality flags are retained.

## Findings
In Q3 2026 Canada had 91,250 vacancies, a 3.5% vacancy rate and a $31.35 average offered hourly wage. Ontario, Quebec and British Columbia had 31,070, 23,470 and 14,670 vacancies respectively.

The opportunity score min-max normalizes latest volume (35%), latest rate (30%), persistence above the same-quarter Canada rate (20%) and same-quarter year-over-year vacancy growth (15%). Quebec, Ontario and Prince Edward Island rank first under these weights. Newfoundland and Labrador and Saskatchewan are unranked when a component is missing.

The pooled provincial wage-rate correlation is about -0.079; the within-province demeaned correlation is +0.113. The two-way fixed-effects association is about +0.198 percentage points per nominal dollar per hour, with a clustered 95% interval roughly -0.045 to +0.441. With only ten province clusters, inference is fragile and not causal.

## Forecast and validation
Holding out 2025 Q4 to 2026 Q3, the same-quarter-last-year baseline had MAE 2,057 and RMSE 3,448 vacancies on 31 common province-quarter observations. A linear trend plus seasonal dummies had MAE 3,359 and RMSE 5,541 on the same sample.

The next-four-quarter scenario repeats the latest observed same-quarter values. It is a benchmark, not a prediction interval. Larger provinces influence pooled errors, and missing observations reduce coverage.

## Recruitment interpretation
Prioritize employer discovery in high-volume Ontario and Quebec while examining smaller markets such as PEI that score highly in this framework. Compare equal-weight and rate-focused sensitivity results before reallocating resources. Verify current employer demand, licensing, compensation, language, candidate supply and costs locally.

## Files and reproduction
The notebook contains the data preparation, charts, correlations, panel regression, score, sensitivity checks, holdout tests and future baseline. Download the full English CSV ZIP for table 14-10-0442-01 from Statistics Canada, open the notebook in Colab, upload the ZIP when prompted and run cells in order.

The Excel workbook is a static analysis export, not a refreshable Power Query workbook. The four-page Power BI Desktop file uses that workbook as its source; after downloading, repoint the source path to the workbook before refreshing. The dashboard presents chronological vacancy trends, the opportunity score, wage versus vacancy rate, and the seasonal-naive scenario.

The SQL file provides SQLite examples for the latest snapshot, year-over-year change and persistence against the national vacancy rate. The panel must first be loaded into a table named panel with the columns used by the queries.

## Limitations
The industry is broader than nursing or healthcare occupations. The series are unadjusted for seasonality, and some observations are suppressed or missing; quality flags should be reviewed before use. The score is a relative screening tool, not a prediction of recruitment success. The forecast repeats the same quarter from the previous year and does not quantify uncertainty.
## Power Query workbook

Healthcare_Workforce_PowerQuery.xlsx adds the JVWS_NAICS62 query, loaded to PQ_Long_Data. It filters the official CSV to Canada and the ten provinces, NAICS 62, and 2021Q1-2026Q3, retaining source status fields. The initial load and refresh both returned 1,012 rows.

The query points to a local extracted 14100442.csv. Download the official ZIP, extract the CSV, and repoint the Source step in Power Query before refreshing on another computer. The end-date filter is fixed at 2026Q3; adjust it for later releases.

The other sheets in this workbook are static notebook exports and do not recalculate when the query refreshes. The static workbook mentioned above is Healthcare_Workforce_Analysis.xlsx; the PBIX uses that export, not the query output. Re-run the notebook to regenerate the analysis.
