
## Loading environment variables and running dbt
python -c "from dotenv import load_dotenv; load_dotenv();" && dbt run