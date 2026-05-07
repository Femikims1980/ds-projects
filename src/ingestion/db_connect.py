"""
PostgreSQL connection helper.
Copy config/.env.template to config/.env and fill in your credentials.
"""

import os
import psycopg2
from sqlalchemy import create_engine
from dotenv import load_dotenv

load_dotenv("config/.env")

def get_connection():
    """Returns a psycopg2 connection."""
    return psycopg2.connect(
        host=os.getenv("DB_HOST"),
        port=os.getenv("DB_PORT"),
        dbname=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD")
    )

def get_engine():
    """Returns a SQLAlchemy engine for pandas read_sql / to_sql."""
    url = (
        f"postgresql+psycopg2://{os.getenv('DB_USER')}:{os.getenv('DB_PASSWORD')}"
        f"@{os.getenv('DB_HOST')}:{os.getenv('DB_PORT')}/{os.getenv('DB_NAME')}"
    )
    return create_engine(url)
