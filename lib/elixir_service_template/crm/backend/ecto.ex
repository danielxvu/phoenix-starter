defmodule ElixirServiceTemplate.Crm.Backend.Ecto do
  @moduledoc """
  DB-backed implementation of `Crm.Backend` using Ecto and PostgreSQL.

  `get_account/1` and `list_contacts/1` use standard Ecto queries.
  `search_contacts/1` demonstrates the raw-parameterized-SQL escape hatch:
  the ILIKE value is passed as a bound `$1` parameter — never string-interpolated
  into the SQL text — so the query is safe from injection and the plan can be cached.
  """

  @behaviour ElixirServiceTemplate.Crm.Backend

  import Ecto.Query

  alias ElixirServiceTemplate.Crm.{Account, Contact}
  alias ElixirServiceTemplate.Crm.Schemas.{AccountSchema, ContactSchema}
  alias ElixirServiceTemplate.Repo

  @impl true
  def get_account(id) do
    case Repo.get(AccountSchema, id) do
      nil -> nil
      row -> %Account{id: row.id, name: row.name, slug: row.slug}
    end
  end

  @impl true
  def list_contacts(account_id) do
    ContactSchema
    |> where(account_id: ^account_id)
    |> order_by(:name)
    |> Repo.all()
    |> Enum.map(&to_contact/1)
  end

  # Raw parameterized SQL — $1 placeholder, value passed as a bound parameter.
  @impl true
  def search_contacts(query) do
    like = "%#{query}%"

    %{rows: rows} =
      Repo.query!(
        "SELECT id, account_id, name, slug, notes FROM contacts WHERE name ILIKE $1 OR notes ILIKE $1 ORDER BY name",
        [like]
      )

    Enum.map(rows, fn [id, account_id, name, slug, notes] ->
      %Contact{id: id, account_id: account_id, name: name, slug: slug, notes: notes}
    end)
  end

  defp to_contact(row) do
    %Contact{
      id: row.id,
      account_id: row.account_id,
      name: row.name,
      slug: row.slug,
      notes: row.notes
    }
  end
end
