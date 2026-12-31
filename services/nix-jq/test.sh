#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
capture 'jq --version'
expect_contains 'jq-'
printf '{"z":1,"a":2}\n' > input.json
capture 'jq -cS .' input.json
expect_stdout $'{"a":2,"z":1}\n'
printf '{bad\n' > invalid.json
expect_failure 'jq .' invalid.json
pass
