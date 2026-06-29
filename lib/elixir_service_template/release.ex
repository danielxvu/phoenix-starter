defmodule ElixirServiceTemplate.Release do
  @moduledoc "Release tasks (run via `bin/elixir_service_template eval`). Migrations run here, not via mix."
  @app :elixir_service_template

  def migrate do
    load_app()

    for repo <- repos() do
      {:ok, _, _} = Ecto.Migrator.with_repo(repo, &Ecto.Migrator.run(&1, :up, all: true))
    end
  end

  defp repos, do: Application.fetch_env!(@app, :ecto_repos)
  defp load_app, do: Application.load(@app)
end
