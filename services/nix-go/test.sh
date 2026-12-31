#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
capture 'go version'
expect_contains 'go version go'
printf 'package main\nfunc main(){println("hello")}\n' > main.go
capture 'gofmt' main.go
expect_stdout $'package main\n\nfunc main() { println("hello") }\n'
cat > main.go <<'GO'
package main
import "fmt"
func main() { fmt.Println("hello from Go") }
GO
# Compile one trusted fixture, targeting the test host, not an assumed Linux architecture.
capture 'mkdir -p cache tmp; GOCACHE="$PWD/cache" GOTMPDIR="$PWD/tmp" GO111MODULE=off go build -trimpath -o result main.go'
[[ -s result && -x result ]] || fail 'missing executable artifact'
capture './result'
expect_stdout $'hello from Go\n'
printf 'package main\nfunc (\n' > invalid.go
expect_failure 'gofmt' invalid.go
pass
