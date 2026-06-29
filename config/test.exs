import Config

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
if db_url = System.get_env("DATABASE_URL") do
  config :elixir_service_template, ElixirServiceTemplate.Repo,
    url: db_url,
    pool: Ecto.Adapters.SQL.Sandbox,
    pool_size: System.schedulers_online() * 2
else
  config :elixir_service_template, ElixirServiceTemplate.Repo,
    username: "postgres",
    password: "postgres",
    hostname: "localhost",
    port: 5433,
    database: "elixir_service_template_test#{System.get_env("MIX_TEST_PARTITION")}",
    pool: Ecto.Adapters.SQL.Sandbox,
    pool_size: System.schedulers_online() * 2
end

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :elixir_service_template, ElixirServiceTemplateWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4647],
  secret_key_base: "xNi7KRBvVjqeVbMzQx8Zm4+04H9bPXTtcQQD5e+V0oCG3CavprgsnpcjNQKqZeKk",
  server: false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Enable helpful, but potentially expensive runtime checks
config :phoenix_live_view,
  enable_expensive_runtime_checks: true

# Sort query params output of verified routes for robust url comparisons
config :phoenix,
  sort_verified_routes_query_params: true

config :elixir_service_template, :backend, ElixirServiceTemplate.Crm.Backend.Ecto
