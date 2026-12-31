#!/usr/bin/env bash
# Source from a service's test.sh with the service directory as argument.
# All actual operations run inside nix-shell; there is no native fallback.
set -euo pipefail
SERVICE_DIR="$(cd "$1" && pwd -P)"
SERVICE_NAME="${SERVICE_DIR##*/}"
if ! command -v nix-shell >/dev/null 2>&1; then
  printf 'ERROR: nix-shell is required (%s); no tests executed.\n' "$SERVICE_NAME" >&2
  exit 2
fi
NIX_ARGS=(--pure)
if [[ -n "${NIXPKGS_PATH:-}" ]]; then
  if [[ "$NIXPKGS_PATH" != /* || ! -f "$NIXPKGS_PATH/default.nix" ]]; then
    printf 'ERROR: NIXPKGS_PATH must be an absolute path to a local Nixpkgs checkout.\n' >&2
    exit 2
  fi
  NIX_ARGS+=(-I "nixpkgs=$NIXPKGS_PATH")
fi
WORK="$(mktemp -d "${TMPDIR:-/tmp}/nix-service-test.XXXXXXXX")"
trap 'rm -rf -- "$WORK"' EXIT
cd "$WORK"
STDOUT="$WORK/stdout"
STDERR="$WORK/stderr"
run() {
  local command="$1"
  nix-shell "${NIX_ARGS[@]}" "$SERVICE_DIR/shell.nix" --run "$command"
}
fail() {
  printf 'FAIL [%s]: %s\n' "$SERVICE_NAME" "$*" >&2
  if [[ -s "$STDERR" ]]; then cat "$STDERR" >&2; fi
  exit 1
}
capture() {
  local command="$1"
  # Default to EOF. An explicit filename supports stream/binary fixtures.
  local input="${2:-/dev/null}"
  if ! run "$command" < "$input" > "$STDOUT" 2> "$STDERR"; then
    fail "command failed: $command"
  fi
}
expect_stdout() {
  printf '%s' "$1" > "$WORK/expected"
  cmp -s "$WORK/expected" "$STDOUT" || fail "unexpected stdout"
}
expect_contains() {
  grep -Fq -- "$1" "$STDOUT" || fail "expected stdout to contain: $1"
}
expect_failure() {
  local command="$1" input="${2:-/dev/null}" status=0
  run "$command" < "$input" > "$STDOUT" 2> "$STDERR" || status=$?
  [[ "$status" -ne 0 ]] || fail "expected a non-zero exit: $command"
  [[ -s "$STDERR" ]] || fail "expected a diagnostic on stderr"
}
common_checks() {
  # Detect any shell startup output, including banners, in the data channel.
  capture 'printf "stdout-marker\n"; printf "stderr-marker\n" >&2'
  expect_stdout $'stdout-marker\n'
  grep -Fxq 'stderr-marker' "$STDERR" || fail "missing stderr marker"
  local status=0
  run 'printf "failure-marker\n" >&2; exit 7' </dev/null > "$STDOUT" 2> "$STDERR" || status=$?
  [[ "$status" -eq 7 ]] || fail "expected exit 7; got $status"
  [[ ! -s "$STDOUT" ]] || fail "failure wrote to stdout"
  grep -Fxq 'failure-marker' "$STDERR" || fail "missing failure diagnostic"
}
pass() { printf 'PASS [%s]\n' "$SERVICE_NAME"; }
