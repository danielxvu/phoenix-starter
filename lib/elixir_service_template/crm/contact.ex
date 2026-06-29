defmodule ElixirServiceTemplate.Crm.Contact do
  @moduledoc false
  @enforce_keys [:id, :account_id, :name, :slug, :notes]
  defstruct [:id, :account_id, :name, :slug, :notes]

  @type t :: %__MODULE__{
          id: integer(),
          account_id: integer(),
          name: String.t(),
          slug: String.t(),
          notes: String.t()
        }
end
