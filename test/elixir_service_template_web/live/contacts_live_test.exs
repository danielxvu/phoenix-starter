defmodule ElixirServiceTemplateWeb.ContactsLiveTest do
  use ElixirServiceTemplateWeb.ConnCase
  import Phoenix.LiveViewTest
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

    :ok
  end

  test "mounts and lists contacts", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/live")
    assert html =~ "Ada Lovelace"
  end
end
