SELECT
    year,
    -- Sum only if the category matches 'Burglary'
    SUM(CASE WHEN major_category = 'Burglary' THEN value ELSE 0 END) as total_burglary,
    -- Sum only if the category matches 'Robbery'
    SUM(CASE WHEN major_category = 'Robbery' THEN value ELSE 0 END) as total_robbery
FROM
    `bigquery-public-data.london_crime.crime_by_lsoa`
GROUP BY
    year
ORDER BY
    year DESC;