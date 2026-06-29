defmodule DocsTest do
  @moduledoc false
  use ExUnit.Case, async: true

  test "README covers the key sections" do
    r = File.read!("README.md")
    assert r =~ "Why Ecto"
    assert r =~ "Context seam"
    assert r =~ "Release migrations"
  end

  test "SETUP.md documents renaming + placeholders" do
    i = File.read!("SETUP.md")
    assert i =~ "__APP_NAME__"
    assert i =~ "elixir_service_template"
  end
end
