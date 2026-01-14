WITH YearlyData AS (
    -- Step 1: Calculate total crime per year
    SELECT
        year,
        SUM(value) as total_crimes
    FROM
        `bigquery-public-data.london_crime.crime_by_lsoa`
    GROUP BY
        year
)
SELECT
    year,
    total_crimes,
    -- Step 2: Look at the previous row's value
    LAG(total_crimes) OVER(ORDER BY year) as previous_year_crimes,
    -- Step 3: Calculate Percentage Change: ((New - Old) / Old) * 100
    ROUND(
        ((total_crimes - LAG(total_crimes) OVER(ORDER BY year)) /
        LAG(total_crimes) OVER(ORDER BY year)) * 100
    , 2) as percent_change
FROM
    YearlyData
ORDER BY
    year DESC;