SELECT
    borough,
    SUM(value) as total_crimes
FROM
    `bigquery-public-data.london_crime.crime_by_lsoa`
WHERE
    year = 2016
GROUP BY
    borough
ORDER BY
    total_crimes DESC
LIMIT 10;