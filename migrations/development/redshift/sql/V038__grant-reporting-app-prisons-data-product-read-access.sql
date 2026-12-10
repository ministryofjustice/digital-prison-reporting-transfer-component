-- Grant access to each prisons data products schemas
GRANT USAGE ON SCHEMA nomis_published TO ROLE prisons_reader;
GRANT USAGE ON SCHEMA prison_estate_published TO ROLE prisons_reader;
GRANT USAGE ON SCHEMA prison_register_published TO ROLE prisons_reader;
GRANT USAGE ON SCHEMA support_for_additional_needs_published TO ROLE prisons_reader;

-- Grant access to read all existing tables and views within each prisons data products schemas
GRANT SELECT ON ALL TABLES IN SCHEMA nomis_published TO ROLE prisons_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA prison_estate_published TO ROLE prisons_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA prison_register_published TO ROLE prisons_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA support_for_additional_needs_published TO ROLE prisons_reader;

-- Grant access to read all future tables and views created by the dbt user (datahub_dbt_generic)
-- within each prisons data products schemas
ALTER DEFAULT PRIVILEGES FOR USER datahub_dbt_generic IN SCHEMA nomis_published
GRANT SELECT ON TABLES TO ROLE prisons_reader;

ALTER DEFAULT PRIVILEGES FOR USER datahub_dbt_generic IN SCHEMA prison_estate_published
GRANT SELECT ON TABLES TO ROLE prisons_reader;

ALTER DEFAULT PRIVILEGES FOR USER datahub_dbt_generic IN SCHEMA prison_register_published
GRANT SELECT ON TABLES TO ROLE prisons_reader;

ALTER DEFAULT PRIVILEGES FOR USER datahub_dbt_generic IN SCHEMA support_for_additional_needs_published
GRANT SELECT ON TABLES TO ROLE prisons_reader;
