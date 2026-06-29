MIX = mise exec -- mix
.PHONY: setup serve test lint docker helm-lint check

setup: ; $(MIX) deps.get && $(MIX) ecto.create && $(MIX) ecto.migrate
serve: ; $(MIX) phx.server
test: ; $(MIX) test
lint: ; $(MIX) format --check-formatted && $(MIX) credo --strict
docker: ; ./bin/smoke.sh
helm-lint: ; helm lint charts/*-app
check: lint test
	@echo "core gates green (run 'make docker helm-lint' for infra gates)"
