import typer
from pathlib import Path
from .db import init_db, get_connection, DB_PATH


app = typer.Typer()

@app.callback()
def callback():
    """errlog"""

@app.command()    
def resolve():
    typer.echo("Resolved the error")