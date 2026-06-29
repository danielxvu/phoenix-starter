defmodule ElixirServiceTemplateWeb.HealthControllerTest do
  use ElixirServiceTemplateWeb.ConnCase, async: true

  test "GET /healthz returns ok", %{conn: conn} do
    conn = get(conn, ~p"/healthz")
    assert json_response(conn, 200) == %{"status" => "ok"}
  end

  test "GET /healthz/ready returns ready when DB is up", %{conn: conn} do
    conn = get(conn, ~p"/healthz/ready")
    assert json_response(conn, 200) == %{"status" => "ready"}
  end
end
