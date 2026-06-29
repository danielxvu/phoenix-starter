defmodule ElixirServiceTemplate.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ElixirServiceTemplateWeb.Telemetry,
      ElixirServiceTemplate.Repo,
      {DNSCluster,
       query: Application.get_env(:elixir_service_template, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: ElixirServiceTemplate.PubSub},
      # Start a worker by calling: ElixirServiceTemplate.Worker.start_link(arg)
      # {ElixirServiceTemplate.Worker, arg},
      # Start to serve requests, typically the last entry
      ElixirServiceTemplateWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: ElixirServiceTemplate.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ElixirServiceTemplateWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
