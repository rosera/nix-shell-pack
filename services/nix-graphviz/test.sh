#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
# dot -V writes to stderr, not stdout.
capture 'dot -V'
grep -Fq 'graphviz' "$STDERR" || fail 'missing Graphviz version'
printf 'digraph { A -> B }\n' > input.dot
capture 'dot -Tpng' input.dot
cp "$STDOUT" result.png
[[ "$(od -An -tx1 -N8 result.png | tr -d '[:space:]')" == 89504e470d0a1a0a ]] || fail 'missing PNG signature'
capture 'dot -Tsvg' input.dot
expect_contains '<svg'
printf 'digraph { -> }\n' > invalid.dot
expect_failure 'dot -Tpng' invalid.dot
pass
