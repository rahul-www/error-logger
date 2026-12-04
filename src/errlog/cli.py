import typer


app = typer.Typer()

@app.callback()
def callback():
    """errlog"""
    
@app.command()
def create():
    
    typer.echo("Created the file: Errorlog.lg")

@app.command()
def add():
    
    typer.echo("Add the error to the logger")

@app.command()    
def resolve():
    typer.echo("Resolved the error")