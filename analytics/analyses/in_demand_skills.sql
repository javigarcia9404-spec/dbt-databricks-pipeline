WITH job_postings as (
        SELECT job_id
        FROM {{ ref('fct_job_postings') }}
        WHERE search_term = 'Data Engineer'
),

bridge as (
    SELECT * FROM {{ ref('bridge_job_skills') }}
),

skills as (
        SELECT * FROM {{ ref('dim_skill') }}
)

SELECT
    display_name,
    category,
    COUNT(DISTINCT job_id) as demand_count,
    ROUND(COUNT(DISTINCT job_id) / (SELECT COUNT(DISTINCT job_id) FROM job_postings) * 100,1) as demand_pct
FROM bridge
INNER JOIN skills using (skill_id)
INNER JOIN job_postings using (job_id)
group by display_name, category
order by demand_count desc