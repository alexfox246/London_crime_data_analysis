SELECT
    *
FROM (
    SELECT
        borough,
        major_category,
        SUM(value) as total_crimes,
        -- Rank crimes within each borough (Partition), highest crimes get Rank 1
        RANK() OVER(PARTITION BY borough ORDER BY SUM(value) DESC) as rank
    FROM
        `bigquery-public-data.london_crime.crime_by_lsoa`
    WHERE
        year = 2016
    GROUP BY
        borough, major_category
)
WHERE
    rank <= 3 -- Only keep the top 3 for each borough
ORDER BY
    borough, rank;