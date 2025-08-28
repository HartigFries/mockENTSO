from datetime import datetime
from airflow import DAG
from airflow.providers.standard.operators.python import PythonOperator
import requests


def fetch_energy_prices():
    now_iso = datetime.now().isoformat(timespec="seconds")
    url = f"http://localhost:3000/energy_prices?mtu=eq.{now_iso}"
    print(f"Requesting: {url}")
    
    response = requests.get(url)
    if response.status_code == 200:
        print("Success:", response.text[:200])
    else:
        print("Failed:", response.status_code, response.text)
        exit(1)

with DAG(
    dag_id="fetch_energy_prices",
    start_date=datetime(2025, 8, 27),
    schedule="@hourly",
    catchup=True,
    tags=["energy"]
) as dag:

    fetch_task = PythonOperator(
        task_id="fetch_energy_prices_task",
        python_callable=fetch_energy_prices
    )