#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
capture 'ruby --version'
grep -Eq '^ruby [0-9]+\.[0-9]+\.[0-9]+([[:space:]]|[^[:digit:]])' "$STDOUT" || fail 'unexpected Ruby version'
printf 'hello\n' > input.txt
capture 'ruby -e "STDOUT.write(STDIN.read.upcase)"' input.txt
expect_stdout $'HELLO\n'
printf 'puts "file fixture"\n' > fixture.rb
capture 'ruby fixture.rb'
expect_stdout $'file fixture\n'
expect_failure 'ruby -e "raise RuntimeError"'
pass
