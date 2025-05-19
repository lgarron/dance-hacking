.PHONY: check
check: lint build

.PHONY: dev
dev: setup
	bun -- script/dev.ts

.PHONY: setup
setup:
	bun install --frozen-lockfile
	uv venv --allow-existing

.PHONY: build
build: setup
	node ./script/build.js

.PHOHY: deploy
deploy: build
	bun x --no-instal -- @cubing/deploy

.PHONY: lint
lint: lint-js lint-python

.PHONY: lint-js
lint-js: setup
	bun x --no-install -- biome check ./script ./src

.PHONY: lint-python
lint-python: lint-python-style lint-python-types

.PHONY: lint-python-style
lint-python-style: setup
	uv run --locked -- ruff check

.PHONY: lint-python-types
lint-python-types: setup
	uv run --locked -- ty check

.PHONY: format
format: setup
	bun x --no-install -- biome check --write ./script ./src
	uv run --locked -- ruff check --fix

RM_RF = bun -e 'process.argv.slice(1).map(p => process.getBuiltinModule("node:fs").rmSync(p, {recursive: true, force: true, maxRetries: 5}))' --

.PHONY: clean
clean:
	${RM_RF} -- ./dist/

.PHONY: reset
reset: clean
	${RM_RF} -- ./node_modules/ ./.venv/ ./.ruff_cache/
