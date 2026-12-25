# Makefile

usage:
	@echo "usage:"
	@echo "\tmake build"
	@echo "\tmake test"
	@echo "\tmake test-only"
	@echo "\tmake test-plus"
	@echo "\tmake local-dev"

build:
	@echo "***************************************************************************"
	@echo "*** uv build (builds project into distributable archives: tar.gz & .whl)"
	@echo "*** Install main project packages: No"
	@echo "*** Install dependency-groups    : No"
	@echo "***************************************************************************"
	PYTHONWARNINGS=error uv build

test:
	@echo "***************************************************************************"
	@echo "*** Running coverage tests and collect the coverage data"
	@echo "***************************************************************************"
	uv run coverage run -m pytest -vs tests/

	@echo "\n"
	@echo "## Create an HTML report of the coverage of the files"
	uv run coverage html

	@echo "\n"
	@echo "## Report coverage statistics on modules"
	uv run coverage report -m

test-only:
	@echo "***************************************************************************"
	@echo "*** Install main project packages: No"
	@echo "*** Install dependency-groups    : Yes (test)"
	@echo "***************************************************************************"
	uv sync --frozen --no-install-project --only-group test

test-plus:
	@echo "***************************************************************************"
	@echo "*** Install main project packages: No"
	@echo "*** Install dependency-groups    : Yes (test and security)"
	@echo "***************************************************************************"
	uv sync --frozen --no-install-project --only-group test --only-group security

local-dev:
	@echo "***************************************************************************"
	@echo "*** Install main project packages: Yes"
	@echo "*** Install dependency-groups    : Yes (all)"
	@echo "***************************************************************************"
	uv sync --frozen --all-groups

.PHONY: help build test local-dev test-only test-plus
