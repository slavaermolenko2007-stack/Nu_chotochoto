import os
from contextlib import contextmanager
from pathlib import Path
import psycopg
from psycopg.rows import dict_row

DSN = os.getenv("DATABASE_URL", "postgresql://tester:tester@localhost:5432/tester")

@contextmanager
def get_conn():
    with psycopg.connect(DSN, row_factory=dict_row) as conn:
        yield conn

def init_db() -> None:
    schema = (Path(__file__).parent / "schema.sql").read_text(encoding="utf-8")
    with get_conn() as conn:
        
        conn.execute(schema)
   
        conn.execute("""
            DO $$ 
            BEGIN 
                IF EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'runs') THEN 
                    UPDATE runs SET status = 'failed', finished_at = now() WHERE status = 'running';
                END IF;
            END $$;
        """)