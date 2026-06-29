defmodule ElixirServiceTemplateWeb.PageControllerTest do
  use ElixirServiceTemplateWeb.ConnCase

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

  test "GET / lists contacts", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Ada Lovelace"
  end
end
