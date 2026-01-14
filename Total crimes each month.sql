SELECT
    month,
    SUM(value) as total_crimes
FROM
    `bigquery-public-data.london_crime.crime_by_lsoa`
GROUP BY
    month
ORDER BY
    month ASC;