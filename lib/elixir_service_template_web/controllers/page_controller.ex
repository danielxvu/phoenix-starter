defmodule ElixirServiceTemplateWeb.PageController do
  @moduledoc false

  use ElixirServiceTemplateWeb, :controller

  alias ElixirServiceTemplate.Crm

  def home(conn, _params), do: render(conn, :home, contacts: Crm.list_contacts(1))
end
