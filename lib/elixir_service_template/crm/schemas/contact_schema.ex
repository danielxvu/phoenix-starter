defmodule ElixirServiceTemplate.Crm.Schemas.ContactSchema do
  @moduledoc false
  use Ecto.Schema

  schema "contacts" do
    field :account_id, :integer
    field :name, :string
    field :slug, :string
    field :notes, :string
  end
end
