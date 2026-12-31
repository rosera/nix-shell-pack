#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
capture 'hugo version'
expect_contains 'hugo '
mkdir -p site/content site/layouts
printf 'baseURL = "https://example.invalid/"\ntitle = "Service fixture"\n' > site/hugo.toml
# Provide a standalone index page template (Hugo layout rules vary by version).
printf '<!doctype html><title>{{ .Site.Title }}</title>{{ .Content }}\n' > site/layouts/index.html
cp site/layouts/index.html site/layouts/home.html
printf '%s\n' '---' 'title: Home' '---' 'Hello from Hugo' > site/content/_index.md
capture 'hugo --source site --destination "$PWD/result"'
[[ -s result/index.html ]] || fail 'missing static HTML artifact'
grep -Fq 'Hello from Hugo' result/index.html || fail 'unexpected generated site'
expect_failure 'hugo --not-a-real-flag'
pass
