# ADR 0001: Why Ecto and the Context Seam

**Status:** Accepted

---

## Context

The template needs a data access strategy and a way to swap implementations in tests
without a running database.

Choices evaluated:

- Raw `Postgrex` — direct driver, no ORM or query DSL.
- `Ash` — high-level resource framework with declarative APIs.
- Ecto with a plain context (no behaviour boundary) — idiomatic but couples callers to
  the Ecto implementation.
- Ecto behind a `@behaviour` seam — the chosen approach.

---

## Decision

Use **Ecto** as the data layer and expose the domain through a **`Crm.Backend`
behaviour**, so the implementation can be swapped via config.

The `Crm` context module reads the configured backend at compile time:

```elixir
@backend Application.compile_env(:elixir_service_template, :backend,
            ElixirServiceTemplate.Crm.Backend.Ecto)
```

Three implementations ship:

- `Crm.Backend.Ecto` — PostgreSQL via Ecto (default).
- `Crm.Backend.Fake` — in-memory `Agent` for tests.
- _(extensible)_ — swap with an HTTP or gRPC client for a service-to-service call.

A shared `CrmBackendContract` module in `test/support/` asserts the same invariants
against every implementation, keeping them honest.

---

## Consequences

**Positive**

- Tests run without a database (`Fake` backend; `async: false` because the `Agent` is
  named).
- The Ecto implementation can use `Repo.query!/2` for raw parameterized SQL when queries
  outgrow the DSL — no leakage into callers.
- A new backend (e.g. an external search service) only needs to implement three callbacks
  and pass the contract tests.

**Negative / trade-offs**

- Compile-time config means you cannot swap the backend at runtime without recompiling.
  For a service where the backing store is known at deploy time this is acceptable.
- The `@behaviour` adds a layer of indirection; for very simple CRUD services it may be
  overkill.

---

## Alternatives Considered

### Raw `Postgrex`

Gives full control over wire-protocol details but requires hand-rolling connection
pooling, query building, and result mapping. Ecto already wraps Postgrex; using it
directly adds complexity with no benefit for a standard relational service.

### `Ash`

Ash is a powerful framework for resource-centric APIs. It is a better fit when you need
its higher-level abstractions (policies, calculations, aggregates). For a lightweight
service template it introduces a large dependency surface and a steeper learning curve
without clear return.

### Plain context without a behaviour

`Crm` could simply call `Repo` directly with no `@behaviour` indirection. This is
fine for a single-implementation service. The seam was added here because the template
explicitly demonstrates swappability — the Fake backend and the contract test are the
teaching artefacts, not incidental complexity.
