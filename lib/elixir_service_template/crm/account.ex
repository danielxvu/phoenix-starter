defmodule ElixirServiceTemplate.Crm.Account do
  @moduledoc false
  @enforce_keys [:id, :name, :slug]
  defstruct [:id, :name, :slug]
  @type t :: %__MODULE__{id: integer(), name: String.t(), slug: String.t()}
end
