-- =================================================================
-- Multiphase query and cleanup lambda role
-- =================================================================
CREATE ROLE multiphase_lambda;

GRANT USAGE ON SCHEMA admin TO ROLE multiphase_lambda;

GRANT SELECT, UPDATE, DELETE ON admin.multiphase_query_state TO ROLE multiphase_lambda;

GRANT ROLE multiphase_lambda TO multiphase_lambda;