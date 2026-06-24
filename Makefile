.PHONY: setup serve build lint lint-check

setup:
	uv sync
	npm install

serve:
	uv run mkdocs serve

build:
	uv run mkdocs build

lint:
	uv run mkdocs build --strict
	npx ls-lint
	npx markdownlint --fix "docs/**/*.md"

lint-check:
	uv run mkdocs build --strict
	npx ls-lint
	npx markdownlint "docs/**/*.md"