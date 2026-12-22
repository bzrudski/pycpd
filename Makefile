autoformat:
	uv run --locked ruff check --fix .
	uv run --locked ruff format .

lint:
	uv run --locked ruff check .
	uv run --locked ruff format --check .

test:
	set -e
	uv run --locked pytest

dev:
	uv sync --locked --group dev

requirements:
	uv sync --locked

build:
	uv build

visualize:
	uv sync --group visualization

doc:
	uv run --locked pdoc --output-dir docs/ --html --force pycpd
	mv docs/pycpd/* docs/
	rm -rf docs/pycpd