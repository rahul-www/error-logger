import sqlite3
from pathlib import Path
from platformdirs import user_data_path 

APP_DIR = user_data_path("ErrorLog") ## Parent directories
DB_PATH = APP_DIR / "errorlog.db"

def initialize_database():
    
    APP_DIR.parent.mkdir(parents = True, exist_ok = True) ## Create parent directory if it do not exist
    
    schema_path = Path(__file__).parent / "schema.sql"
    
    with sqlite3.connect(DB_PATH) as connection:
        
        connection.execute("PRAGMA foreign_keys = ON")
        schema = schema_path.read_text(encoding="utf-8")
        
        connection.executescript(schema)
        
def get_connection():
    
    connection = sqlite3.connecta(DB_PATH)
    connection.row_factory = sqlite3.Row
    connection.execute ("REAGMA foreign_keys = ON")
    
    return connection