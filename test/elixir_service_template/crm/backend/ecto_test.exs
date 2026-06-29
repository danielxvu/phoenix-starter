defmodule ElixirServiceTemplate.Crm.Backend.EctoTest do
  use ElixirServiceTemplate.DataCase, async: true
  alias ElixirServiceTemplate.Crm.Backend.Ecto, as: EctoBackend
  alias ElixirServiceTemplate.Crm.Schemas.{AccountSchema, ContactSchema}
  alias ElixirServiceTemplate.Repo

  setup do
    Repo.insert!(%AccountSchema{id: 1, name: "Acme Inc", slug: "acme"})

    Repo.insert!(%ContactSchema{
      id: 10,
      account_id: 1,
      name: "Ada Lovelace",
      slug: "ada",
      notes: "Engineering lead"
    })

    Repo.insert!(%ContactSchema{
      id: 11,
      account_id: 1,
      name: "Alan Turing",
      slug: "alan",
      notes: "Research mathematician"
    })

    :ok
  end

  defp backend, do: EctoBackend
  use CrmBackendContract

  test "search uses raw parameterized SQL" do
    assert Enum.map(EctoBackend.search_contacts("research"), & &1.slug) == ["alan"]
  end
end
