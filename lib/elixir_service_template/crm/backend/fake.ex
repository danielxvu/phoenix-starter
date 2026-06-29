defmodule ElixirServiceTemplate.Crm.Backend.Fake do
  @moduledoc "In-memory Agent backend for CRM. Use in tests to avoid a running database."
  @behaviour ElixirServiceTemplate.Crm.Backend
  use Agent

  def start_link(%{accounts: accounts, contacts: contacts}) do
    Agent.start_link(fn -> %{accounts: accounts, contacts: contacts} end, name: __MODULE__)
  end

  @impl true
  def get_account(id), do: Agent.get(__MODULE__, & &1.accounts) |> Enum.find(&(&1.id == id))

  @impl true
  def list_contacts(account_id) do
    Agent.get(__MODULE__, & &1.contacts)
    |> Enum.filter(&(&1.account_id == account_id))
    |> Enum.sort_by(& &1.name)
  end

  @impl true
  def search_contacts(query) do
    q = String.downcase(query)

    Agent.get(__MODULE__, & &1.contacts)
    |> Enum.filter(fn c ->
      String.contains?(String.downcase(c.name), q) or
        String.contains?(String.downcase(c.notes), q)
    end)
    |> Enum.sort_by(& &1.name)
  end
end
