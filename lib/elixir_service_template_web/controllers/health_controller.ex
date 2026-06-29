defmodule ElixirServiceTemplateWeb.HealthController do
  @moduledoc false
  use ElixirServiceTemplateWeb, :controller

  def show(conn, _params) do
    json(conn, %{status: "ok"})
  end

  def ready(conn, _params) do
    case ElixirServiceTemplate.Repo.query("SELECT 1") do
      {:ok, _} ->
        json(conn, %{status: "ready"})

      {:error, _} ->
        conn
        |> put_status(:service_unavailable)
        |> json(%{status: "unavailable"})
    end
  end
end
