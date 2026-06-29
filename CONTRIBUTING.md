# Contributing

Thanks for your interest! This repo is both a working Phoenix app and a
[GitHub template](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template).
Contributions that keep it a clean, idiomatic starting point are very welcome.

## Getting set up

Toolchain is pinned in `.tool-versions` (Elixir 1.20 / OTP 29). With
[mise](https://mise.jdx.dev) or asdf installed:

```bash
mix setup          # deps.get + ecto.create + ecto.migrate
mix phx.server     # http://localhost:4647
mix test
```

A local PostgreSQL must be reachable. `config/dev.exs` / `config/test.exs`
default to `localhost:5433` (override with `DATABASE_URL`).

## Before you open a PR

Run the gates — the CI runs the same ones:

```bash
make check         # mix format --check-formatted && mix credo --strict && mix test
make helm-lint     # helm lint charts/*-app   (if you touched the chart)
```

Conventions:

- **TDD** — write the failing test first; tests assert real behavior.
- **`mix format`** and **`mix credo --strict`** must be clean.
- Keep the example domain small and illustrative; don't grow it into a full app.
- Prefer the `Crm` context seam (`Crm.Backend` behaviour) over reaching into
  schemas/`Repo` from the web layer.

## AI-assisted development (optional)

This template is set up to work well with AI coding agents:

- **`usage_rules`** (dev dep) keeps the per-library guidance in `AGENTS.md`
  current — run `mix usage_rules.sync AGENTS.md` after bumping Phoenix/Ecto.
- **[Tidewave](https://github.com/tidewave-ai/tidewave_phoenix)** (dev dep)
  exposes a runtime MCP server at `http://localhost:4647/tidewave/mcp` so an
  agent can introspect the live app (DB, docs, code eval).
- The community **[claude-elixir-phoenix](https://github.com/oliver-kriska/claude-elixir-phoenix)**
  plugin adds Elixir/Phoenix skills + review agents:
  `/plugin marketplace add oliver-kriska/claude-elixir-phoenix` then
  `/plugin install elixir-phoenix`.

## Code of conduct

This project follows the [Contributor Covenant](CODE_OF_CONDUCT.md).
