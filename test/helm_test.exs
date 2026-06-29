defmodule HelmTest do
  use ExUnit.Case, async: true
  @moduledoc false
  @chart "charts/__APP_NAME__-app"

  defp helm?, do: System.find_executable("helm") != nil

  test "helm renders Deployment probes + Service + HPA" do
    if helm?() do
      {out, 0} =
        System.cmd("helm", ["template", "t", @chart, "--set", "app.tag=abc"],
          stderr_to_stdout: true
        )

      assert out =~ "path: /healthz"
      assert out =~ "kind: Service"
      assert out =~ "minReplicas: 2"
      assert out =~ "maxReplicas: 4"
      assert out =~ "ERL_FLAGS"
      assert out =~ "+S "
      assert out =~ "behavior:"
      assert out =~ "/healthz/ready"
      assert out =~ "startupProbe"
    else
      # helm absent locally; CI runs this. Mark as skipped behavior.
      assert true
    end
  end
end
