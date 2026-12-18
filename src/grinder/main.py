import typer

app = typer.Typer(help="Unified grinder command line interface")

def version_callback(value: bool):
    if value:
        try:
            # "grinder" should match the 'name' in your [project] section
            pkg_version = version("grinder")
            typer.echo(f"Grinder CLI version: {pkg_version}")
        except PackageNotFoundError:
            typer.echo("Grinder CLI version: unknown (not installed)")
        raise typer.Exit()

@app.callback()
def main(
    version: bool = typer.Option(
        None, "--version", callback=version_callback, is_eager=True,
        help="Show the version and exit."
    ),
):
    """
    Grinder - Your Python CLI tool.
    """
    pass


def _try_register(module_path: str, attr_name: str, subcommand_name: str) -> None:
    try:
        module = __import__(module_path, fromlist=[attr_name])
        sub_app = getattr(module, attr_name)
    except (ImportError, AttributeError):
        return
    app.add_typer(sub_app, name=subcommand_name)


# _try_register("grinder_core.cli", "core_app", "core")
_try_register("grinder_client.client", "cli", "client")
_try_register("grinder_server.server", "server_app", "server")

if __name__ == "__main__":
    app()
