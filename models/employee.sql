-- models/employee.sql

-- Use the 'config' block to set the materialization of this model.
-- The 'table' materialization will create a persistent table in BigQuery.
{{ config(
    materialized='table'
) }}

-- This query selects all columns from the 'employees' seed.
-- The ref() function tells dbt to build a dependency on the seed.
SELECT * FROM {{ ref('employees') }}
