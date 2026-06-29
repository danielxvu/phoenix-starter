# syntax=docker/dockerfile:1
ARG ELIXIR_IMG=hexpm/elixir:1.20.1-erlang-29.0.2-debian-bookworm-20260610-slim

FROM ${ELIXIR_IMG} AS build
RUN apt-get update -y && apt-get install -y build-essential git && rm -rf /var/lib/apt/lists/*
WORKDIR /app
RUN mix local.hex --force && mix local.rebar --force
ENV MIX_ENV=prod
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
COPY config config
RUN mix deps.compile
COPY priv priv
COPY lib lib
COPY assets assets
RUN mix assets.setup
RUN mix compile
RUN mix assets.deploy
RUN mix release

FROM debian:bookworm-slim AS app
RUN apt-get update -y && apt-get install -y --no-install-recommends libstdc++6 openssl libncurses6 ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*
RUN useradd --create-home app
WORKDIR /home/app
COPY --from=build --chown=app:app /app/_build/prod/rel/elixir_service_template ./
USER app
ENV PHX_SERVER=true
EXPOSE 4647
HEALTHCHECK --interval=30s --timeout=3s --retries=3 CMD curl -fsS http://localhost:${PORT:-4647}/healthz || exit 1
CMD ["bin/elixir_service_template", "start"]
