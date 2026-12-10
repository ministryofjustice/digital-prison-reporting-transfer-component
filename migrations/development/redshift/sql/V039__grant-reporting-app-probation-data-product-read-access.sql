-- Grant access to each prisons data products schemas
GRANT USAGE ON SCHEMA sentence_plan_published TO ROLE probation_reader;

-- Grant access to read all existing tables and views within each prisons data products schemas
GRANT SELECT ON ALL TABLES IN SCHEMA sentence_plan_published TO ROLE probation_reader;

-- Grant access to read all future tables and views created by the dbt user (datahub_dbt_generic)
-- within each prisons data products schemas
ALTER DEFAULT PRIVILEGES FOR USER datahub_dbt_generic IN SCHEMA sentence_plan_published
GRANT SELECT ON TABLES TO ROLE probation_reader;
