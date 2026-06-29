# Setting up from the template

This guide walks through the changes required to turn `elixir_service_template` into your
own service after clicking "Use this template" on GitHub.

---

## 1. Rename the OTP application

Every occurrence of `elixir_service_template` (snake_case) and
`ElixirServiceTemplate` / `ElixirServiceTemplateWeb` (PascalCase) must be replaced
with your chosen app name.

A quick way to find all occurrences:

```bash
grep -rn "elixir_service_template\|ElixirServiceTemplate" lib/ test/ config/ mix.exs
```

Key files to update:

| File | What to change |
|---|---|
| `mix.exs` | `app:`, module name, `@app` atom in `Release` |
| `lib/elixir_service_template.ex` | module name |
| `lib/elixir_service_template_web.ex` | module name |
| `lib/**/*.ex` | every `ElixirServiceTemplate` / `ElixirServiceTemplateWeb` ref |
| `test/**/*.exs` | same |
| `config/*.exs` | `:elixir_service_template` atom everywhere |
| `priv/repo/migrations/` | no rename needed — Ecto uses the app atom |
| `rel/env.sh.eex` | update the default `RELEASE_NODE` app name if you hard-coded it |
| `charts/__APP_NAME__-app/templates/deployment.yaml` | update the `initContainers` `command:` to use your renamed OTP binary and module (e.g. `bin/my_app eval "MyApp.Release.migrate()"`) |

Rename the lib directories too:

```bash
mv lib/elixir_service_template lib/<your_app>
mv lib/elixir_service_template_web lib/<your_app>_web
mv lib/elixir_service_template.ex lib/<your_app>.ex
mv lib/elixir_service_template_web.ex lib/<your_app>_web.ex
```

---

## 2. Replace Helm chart placeholders

The chart at `charts/__APP_NAME__-app/` uses three placeholder strings:

| Placeholder | Replace with |
|---|---|
| `__APP_NAME__` | your app name (DNS-1035 label: lowercase, hyphens only) |
| `__AR_HOST__` | your container registry host (e.g. `ghcr.io`, `registry.example.com`) |
| `__AR_PATH__` | the path within your registry (e.g. `myorg/myrepo`) |

After filling in the image path, also rename the chart directory itself:

```bash
mv charts/__APP_NAME__-app charts/<your-app-name>-app
```

`helm lint` emits a DNS-1035 warning about the placeholder name before you rename it —
that warning disappears once `__APP_NAME__` is replaced with a valid label.

---

## 3. Set the local dev port

The template binds to port **4647** in `config/dev.exs`:

```elixir
config :elixir_service_template, ElixirServiceTemplateWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4647],
  ...
```

Change `4647` to your preferred port. Also update `app.port` in
`charts/<your-app>-app/values.yaml` to match.

---

## 4. Configure your CI pipeline

The template ships a GitHub Actions workflow at `.github/workflows/ci.yml`. It runs
`mix test`, `mix credo --strict`, and `mix format --check-formatted` on every push.

To add Docker build + push and Helm deploy steps:

1. Add your container registry credentials as repository secrets.
2. Extend `.github/workflows/ci.yml` with a `build-and-push` job that builds the Docker
   image and pushes it to your registry.
3. Add a `deploy` job that runs `helm upgrade --install` with your values overlay.

---

## 5. Enable clustering (optional)

When you scale the Deployment to multiple replicas, Phoenix.PubSub and Presence require
all pods to be connected in an Erlang cluster. The chart supports this via
`clustering.enabled`.

Create the Erlang distribution cookie Secret before enabling:

```bash
kubectl create secret generic <your-app>-cookie \
  --from-literal=cookie=$(openssl rand -hex 32)
```

Then set in your values overlay:

```yaml
clustering:
  enabled: true
  cookieSecretName: <your-app>-cookie
```

The chart will add a headless Service (for DNS-based peer discovery) and inject
`POD_IP`, `DNS_CLUSTER_QUERY`, and `RELEASE_COOKIE` into the Deployment automatically.

The cookie is a shared RCE-capable credential — treat it with the same care as a
database password.

---

## 6. AI tooling

### Tidewave MCP

In development, Tidewave mounts an MCP endpoint at `http://localhost:4647/tidewave/mcp`.
Connect Claude Code or any MCP-compatible tool to this URL for live app introspection.

### usage_rules

`usage_rules` writes library-specific AI context to `AGENTS.md` on `mix deps.get`. Keep
`AGENTS.md` committed so your AI tools always have up-to-date context.

---

## 7. Smoke-test

After renaming:

```bash
mix setup
mix test
helm lint charts/<your-app>-app
```

All three should pass cleanly.
