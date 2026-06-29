defmodule ElixirServiceTemplate.Crm.Backend do
  @moduledoc """
  Behaviour defining the contract for CRM data access.

  Swap implementations via `config :elixir_service_template, :backend, MyModule`.
  Ships with `Ecto` (PostgreSQL) and `Fake` (in-memory, for tests).
  """

  alias ElixirServiceTemplate.Crm.{Account, Contact}

  @callback get_account(id :: integer()) :: Account.t() | nil
  @callback list_contacts(account_id :: integer()) :: [Contact.t()]
  @callback search_contacts(query :: String.t()) :: [Contact.t()]
end
