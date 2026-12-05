# Airflow 3.4 image with dbt installed in an isolated virtualenv so dbt's
# dependency pins never fight Airflow's constraint file.
FROM apache/airflow:3.4.0-python3.12

USER airflow
RUN python -m venv /home/airflow/dbt-venv \
 && /home/airflow/dbt-venv/bin/pip install --no-cache-dir \
      "dbt-core==1.12.8" "dbt-postgres==1.11.0"

ENV DBT_BIN=/home/airflow/dbt-venv/bin/dbt \
    PYTHONPATH=/opt/airflow/src