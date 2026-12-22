autoformat:
	# set -e
	# isort .
	# black --config pyproject.toml .

lint:
	# set -e
	# isort -c .
	# black --check --config pyproject.toml .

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