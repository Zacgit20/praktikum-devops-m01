#!/usr/bin/env bash
set -euo pipefail

lint() {
  [[ -d .venv ]] || python3 -m venv .venv || return 1
  .venv/bin/pip install -q -r requirements.txt -r requirements-dev.txt || return 1
  .venv/bin/flake8 src tests || return 1
}

test_unit() {
  rm -f laporan-test.xml
  [[ -d .venv ]] || python3 -m venv .venv || return 1
  .venv/bin/pip install -q -r requirements.txt -r requirements-dev.txt || return 1
  .venv/bin/python -m pytest -q --junitxml=laporan-test.xml tests || return 1
}

build() {
  local tag="sentra:$(git rev-parse --short HEAD)"
  docker build -t "$tag" .
}

smoke() {
  local tag="sentra:$(git rev-parse --short HEAD)"
  local cname="sentra-smoke-$$"
  docker run -d --name "$cname" -p 18080:5000 "$tag" >/dev/null
  trap 'docker rm -f "$cname" >/dev/null 2>&1 || true' RETURN
  sleep 3
  curl -fsS http://127.0.0.1:18080/health >/dev/null
}

for cmd in "$@"; do
  case "$cmd" in
    lint) lint ;;
    test) test_unit ;;
    build) build ;;
    smoke) smoke ;;
    *) echo "Perintah tidak dikenal: $cmd" >&2; exit 1 ;;
  esac
done
