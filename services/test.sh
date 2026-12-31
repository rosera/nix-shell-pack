#!/usr/bin/env bash
# Run from any directory. No arguments means the whole catalog.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
if ! command -v nix-shell >/dev/null 2>&1; then
  echo "ERROR: nix-shell is required. No tests executed." >&2
  exit 2
fi
if [[ $# -eq 0 ]]; then
  set -- nix-go nix-pandoc nix-imagemagick nix-jq nix-graphviz nix-python nix-nodejs nix-ruby nix-hugo
fi
for service in "$@"; do
  case "$service" in
    nix-go|nix-pandoc|nix-imagemagick|nix-jq|nix-graphviz|nix-python|nix-nodejs|nix-ruby|nix-hugo) ;;
    *) printf 'ERROR: unknown service %s\n' "$service" >&2; exit 2 ;;
  esac
  bash "$ROOT/$service/test.sh"
done
printf 'All selected Nix service tests passed.\n'
