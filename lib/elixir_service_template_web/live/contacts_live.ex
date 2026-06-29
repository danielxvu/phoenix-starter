defmodule ElixirServiceTemplateWeb.ContactsLive do
  @moduledoc false
  use ElixirServiceTemplateWeb, :live_view
  alias ElixirServiceTemplate.Crm

  @impl true
  def mount(_params, _session, socket),
    do: {:ok, assign(socket, contacts: Crm.list_contacts(1))}

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <h1>Contacts (LiveView)</h1>
      <ul>
        <li :for={c <- @contacts}>{c.name}</li>
      </ul>
    </Layouts.app>
    """
  end
end
