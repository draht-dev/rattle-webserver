#!/bin/sh
# Runs inside the checker image of rattlebell: the verified build of a copy of /repo, which is mounted
# read-only. scripts/check.sh starts it. The arguments go to bell check.
set -eu

rm -rf "$HOME/project/packages" "$HOME/project/tests/src"
mkdir -p "$HOME/project/tests"
cp -R /repo/packages "$HOME/project/"
cp -R /repo/tests/src /repo/tests/rattlebell.json /repo/tests/rattlebell.lock "$HOME/project/tests/"
cd "$HOME/project/tests"
bell toolchain install --proof-kit --frozen-lockfile
bell install --frozen-lockfile
exec bell check "$@"
