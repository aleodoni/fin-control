SHELL := /bin/bash
.SHELLFLAGS := -c
# ============================================================
# Voting Makefile — desenvolvimento local apenas
# Para CI/CD use o voting-cli (cmd/cli/main/main.go)
# ============================================================

APP_NAME=voting-api
IMAGE_NAME=aleodoni/voting-api
TAG ?= $(shell git rev-parse --short HEAD)

ENV_FILE=.env

# ============================================================
# Load .env and generate DB_URL
# ============================================================
define load_env
set -a && . ./$(ENV_FILE) && set +a && \
DB_URL="postgres://$$DBUSER:$$DBPASSWORD@$$DBHOST:$$DBPORT/$$DBNAME?sslmode=$${DBSSLMODE:-disable}"
endef

# ============================================================
# APP
# ============================================================
.PHONY: dev
dev:
	cd api && air

# ============================================================
# DB
# ============================================================
.PHONY: migrate-create
migrate-create:
	@echo "→ Creating migration: $(name)"
	migrate create -ext sql -dir api/db/migrations -seq $(name)

.PHONY: generate
generate:
	cd api && sqlc generate -f db/sqlc.yaml