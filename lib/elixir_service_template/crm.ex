defmodule ElixirServiceTemplate.Crm do
  @moduledoc "Data boundary for CRM. Delegates to the configured backend implementation."

  @backend Application.compile_env(
             :elixir_service_template,
             :backend,
             ElixirServiceTemplate.Crm.Backend.Ecto
           )

  def get_account(id), do: @backend.get_account(id)
  def list_contacts(account_id), do: @backend.list_contacts(account_id)
  def search_contacts(query), do: @backend.search_contacts(query)
end
