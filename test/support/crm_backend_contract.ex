defmodule CrmBackendContract do
  @moduledoc "Shared contract every Crm.Backend implementation must satisfy. The using test defines `backend/0` returning a seeded implementation."
  defmacro __using__(_opts) do
    quote do
      test "finds an account by id", do: assert(backend().get_account(1).slug == "acme")
      test "returns nil for a missing account", do: assert(backend().get_account(999) == nil)

      test "lists contacts in an account ordered by name",
        do: assert(Enum.map(backend().list_contacts(1), & &1.slug) == ["ada", "alan"])

      test "searches by name or notes, ordered by name" do
        assert Enum.map(backend().search_contacts("research"), & &1.slug) == ["alan"]
        assert Enum.map(backend().search_contacts("ada"), & &1.slug) == ["ada"]
      end
    end
  end
end
