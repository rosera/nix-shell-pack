#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../test-lib.sh" "$(dirname "${BASH_SOURCE[0]}")"
common_checks
capture 'magick -version'
expect_contains 'ImageMagick'
# PPM fixture: two RGB pixels. Read stdin; return an actual binary PNG on stdout.
printf 'P3\n2 1\n255\n255 0 0 0 0 255\n' > input.ppm
capture 'magick ppm:- -resize 1x1! png:-' input.ppm
cp "$STDOUT" result.png
[[ "$(od -An -tx1 -N8 result.png | tr -d '[:space:]')" == 89504e470d0a1a0a ]] || fail 'missing PNG signature'
capture 'magick identify -format "%m %wx%h" png:-' result.png
expect_stdout 'PNG 1x1'
printf 'not a PNG' > invalid.png
expect_failure 'magick png:- png:-' invalid.png
pass
