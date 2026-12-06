.PHONY: up down seed trigger test dbt-build psql reset

up:            ## build + start Postgres and Airflow (UI on http://localhost:8080)
	docker compose up -d --build

down:
	docker compose down

seed:          ## regenerate deterministic synthetic data (seed 42)
	python generator/generate_seed_data.py

trigger:       ## unpause + trigger the ingestion DAG
	docker compose exec airflow-scheduler airflow dags unpause invoice_ingestion
	docker compose exec airflow-scheduler airflow dags trigger invoice_ingestion

test:          ## unit + integration tests (integration needs `make up`)
	pytest -q tests

dbt-build:     ## run dbt from the host against the compose Postgres (port 5433)
	cd dbt_transformation && dbt build --profiles-dir .

psql:
	docker compose exec postgres psql -U recon -d recon

reset:         ## wipe all volumes (Airflow metadata + warehouse)
	docker compose down -v
