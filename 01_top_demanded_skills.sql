/*
Question: What are the most in-demand skills for data engineer?
-Join job postings to inner join table similar to query 2
-Indentify the top 10 in-demand skills for data engineers
-Focus on remote job postings
-Why? Retrieves the top 10 skills with the most highest demand in the remote job market,
providing insights into the most valuable skills for data engineers seeking remote work

*/


SELECT 
    sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = 'True'
GROUP BY
    sd.skills
ORDER BY
    demand_count DESC
LIMIT 10;

/*

Here is the breakdown of the msot demanded skills for data engineers:
SQL and python are by far the most in-demand skills, with around 23,000 job postings each. Nearly double the next closest skill.  
Cloud platforms round out the top skills, with AWS leading at 13,000 postings, followed by azure at 12,000.
Apache Spark completes the top 5 with nearly 11,000 postings, highlighting the importance of big data processing skills

Key takeaways:
-SQL and Python remain the foundational skill for data engineers
-Cloud plarforms (aws, azure) are critical for modern data engineering
-Big data tools  like Spark continue to be highly valuad.
-Data pipeline tools (Airflow,Snowflake, Databricks) show growing demand
-Java and GCP reound out the top most requested skills.
────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │       233132 │
│ python     │       224102 │
│ aws        │       130205 │
│ azure      │       128822 │
│ spark      │       106904 │
│ java       │        69657 │
│ databricks │        63012 │
│ snowflake  │        60379 │
│ scala      │        57079 │
│ kafka      │        56410 │
└────────────┴──────────────┘
*/