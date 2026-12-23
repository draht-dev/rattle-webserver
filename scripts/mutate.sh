#!/usr/bin/env bash
# Breaks one line of a copy of the repository and expects the tests to fail.
# Usage: scripts/mutate.sh <file> <text> <replacement>
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
copy=$(mktemp -d /tmp/mutant.XXXXXX)
trap 'rm -rf "$copy"' EXIT
cp -R "$root/packages" "$root/tests" "$root/scripts" "$copy/"

FROM="$2" TO="$3" perl -0pi -e 'BEGIN { $n = 0 } $n += s/\Q$ENV{FROM}\E/$ENV{TO}/; END { exit($n ? 0 : 9) }' "$copy/$1"
if "$copy/scripts/test.sh" > "$copy/log" 2>&1; then
  echo "SURVIVED  $1: $2"
  exit 1
fi
echo "caught    $1: $2 ($(grep -c ': ok' "$copy/log" || true) packages passed before)"
