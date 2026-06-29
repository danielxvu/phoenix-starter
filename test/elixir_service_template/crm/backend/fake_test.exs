defmodule ElixirServiceTemplate.Crm.Backend.FakeTest do
  use ExUnit.Case, async: false
  alias ElixirServiceTemplate.Crm.{Account, Contact}
  alias ElixirServiceTemplate.Crm.Backend.Fake

  setup do
    start_supervised!(
      {Fake,
       %{
         accounts: [%Account{id: 1, name: "Acme Inc", slug: "acme"}],
         contacts: [
           %Contact{
             id: 10,
             account_id: 1,
             name: "Ada Lovelace",
             slug: "ada",
             notes: "Engineering lead"
           },
           %Contact{
             id: 11,
             account_id: 1,
             name: "Alan Turing",
             slug: "alan",
             notes: "Research mathematician"
           }
         ]
       }}
    )

    :ok
  end

  defp backend, do: Fake
  use CrmBackendContract
end
