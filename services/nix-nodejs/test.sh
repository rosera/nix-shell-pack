#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
capture 'node --version'
grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+([+-][[:alnum:].-]+)?$' "$STDOUT" || fail 'unexpected Node.js version'
printf 'hello\n' > input.txt
cat > filter.js <<'JS'
const fs = require("fs");
process.stdout.write(fs.readFileSync(0, "utf8").toUpperCase());
JS
capture 'node filter.js' input.txt
expect_stdout $'HELLO\n'
printf 'console.log("file fixture");\n' > fixture.js
capture 'node fixture.js'
expect_stdout $'file fixture\n'
expect_failure 'node -e "throw new Error(42)"'
pass
