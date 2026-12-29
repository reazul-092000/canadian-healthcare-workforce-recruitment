-- SQLite queries over the notebook's processed panel, one row per GEO and quarter.
-- Panel columns: REF_DATE, GEO, Wage, Vacancies, Rate, Employees, Year, Quarter, Period.
-- Missing values remain NULL; indicators are unadjusted and NAICS 62 includes social assistance.
-- Latest quarterly snapshot, excluding the Canada aggregate.
SELECT GEO, Period, Vacancies, Rate, Wage, Employees
FROM panel
WHERE GEO <> 'Canada' AND REF_DATE = (SELECT MAX(REF_DATE) FROM panel)
ORDER BY Vacancies DESC;
-- Same-quarter year-over-year change; missing or zero denominator yields NULL.
SELECT p.GEO, p.Period, p.Vacancies, q.Vacancies AS prior_year,
100.0 * (p.Vacancies - q.Vacancies) / NULLIF(q.Vacancies, 0) AS yoy_pct
FROM panel AS p LEFT JOIN panel AS q
ON p.GEO = q.GEO AND p.Year = q.Year + 1 AND p.Quarter = q.Quarter
WHERE p.GEO <> 'Canada'
ORDER BY p.GEO, p.Year, p.Quarter;
-- Persistence: share of valid quarters above the national rate in the same quarter.
SELECT p.GEO, COUNT(*) AS valid_quarters,
AVG(CASE WHEN p.Rate > c.Rate THEN 1.0 ELSE 0.0 END) AS persistence
FROM panel AS p JOIN panel AS c ON p.REF_DATE = c.REF_DATE AND c.GEO = 'Canada'
WHERE p.GEO <> 'Canada' AND p.Rate IS NOT NULL AND c.Rate IS NOT NULL
GROUP BY p.GEO ORDER BY persistence DESC;
