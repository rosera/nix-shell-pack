#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
capture 'python --version'
expect_contains 'Python 3.13'
printf 'hello\n' > input.txt
capture 'python -c "import sys; sys.stdout.write(sys.stdin.read().upper())"' input.txt
expect_stdout $'HELLO\n'
printf 'print("file fixture")\n' > fixture.py
capture 'python fixture.py'
expect_stdout $'file fixture\n'
expect_failure 'python -c "raise ValueError(42)"'
pass
