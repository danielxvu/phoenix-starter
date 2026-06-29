defmodule ElixirServiceTemplate.Repo do
  use Ecto.Repo,
    otp_app: :elixir_service_template,
    adapter: Ecto.Adapters.Postgres
end
