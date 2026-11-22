# Wrapper so that `make` works from PowerShell / Windows Terminal.
# GNU make runs recipes with cmd.exe here (no sh on PATH).
# `make` builds dist/; it never starts a server (use `make dev` for that).
.PHONY: all build install dev preview help

all: build

node_modules:
	npm install

install:
	npm install

build: node_modules
	npm run build

dev: node_modules
	npm run dev

preview: build
	npm run preview

help:
	@echo make          - typecheck and build dist\ (npm run build; npm install first if needed)
	@echo make install  - npm install
	@echo make dev      - Vite dev server with HMR (npm run dev)
	@echo make preview  - build, then serve dist\ locally (npm run preview)
	@echo make help     - this list
	@echo Live site: https://bitshifters.github.io/envelope-tool/ (deployed by GitHub Actions on push to main)
