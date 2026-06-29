defmodule ElixirServiceTemplate.Crm.Schemas.AccountSchema do
  @moduledoc false
  use Ecto.Schema

  schema "accounts" do
    field :name, :string
    field :slug, :string
  end
end
