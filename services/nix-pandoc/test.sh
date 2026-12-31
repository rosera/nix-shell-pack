#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
capture 'pandoc --version'
expect_contains 'pandoc '
printf '# Hello World\n' > input.md
capture 'pandoc -f markdown -t html' input.md
expect_stdout $'<h1 id="hello-world">Hello World</h1>\n'
capture 'pandoc -f markdown -t docx -o result.docx input.md'
[[ -s result.docx ]] || fail 'missing DOCX'
capture 'pandoc -f docx -t plain result.docx'
expect_contains 'Hello World'
expect_failure 'pandoc -f markdown -t nonexistent-format' input.md
pass
