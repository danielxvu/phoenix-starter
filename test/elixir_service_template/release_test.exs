defmodule ElixirServiceTemplate.ReleaseTest do
  use ExUnit.Case, async: true

  test "migrate/0 is defined and arity-0" do
    assert Code.ensure_loaded?(ElixirServiceTemplate.Release)
    assert function_exported?(ElixirServiceTemplate.Release, :migrate, 0)
  end
end
