/*
================================================================
CREATE DATABASE & SCHEMAS
================================================================
Script Purpose:
    This script creates a new database named 'oayoade' after checking if it already exists.
    First, it terminates active connections if the database is active, then it is dropped and recreated.
    Additionally, the script sets up three schemas within the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Running this script will drop the entire 'oayoade' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.

How to use:
    Before running this script, make sure to update the project_dir in config.sql
    to match your environment.
*/
-- Load configuration
\i ./config.sql

-- Terminate active connections to the 'oayoade' database
-- Avoid terminating the current connection
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE datname = 'oayoade' AND pid <> pg_backend_pid(); 

-- Drop the database if it exists
DROP DATABASE IF EXISTS oayoade;

-- Recreate the database
CREATE DATABASE oayoade;

-- Connect to the newly created database
\c oayoade;

-- Create Schemas
CREATE SCHEMA bronze;
CREATE SCHEMA silver;
CREATE SCHEMA gold;
