#!/bin/bash
# Creates the reconciliation warehouse DB + role next to Airflow's metadata DB.
set -euo pipefail
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-SQL
  CREATE ROLE ${WAREHOUSE_USER} LOGIN PASSWORD '${WAREHOUSE_PASSWORD}';
  CREATE DATABASE ${WAREHOUSE_DB} OWNER ${WAREHOUSE_USER};
SQL