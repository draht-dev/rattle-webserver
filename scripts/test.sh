#!/usr/bin/env bash
# Builds the test program and runs it, with no network but the loopback of its container.
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
# The image bell builds in, by the digest bell 0.3.0 pins.
image="gcr.io/distroless/static-debian13@sha256:7f8dc7b7524fd10b4b855490a1837aacb4fb0be153f80e181c56902210f6a94f"

cd "$root/tests"
bell toolchain install
bell install
bell build

build="$root/tests/.rattlebell/build"
if [ "$(uname -s)" = Linux ] && [ "$(uname -m)" = x86_64 ]; then
  "$build/webserver_tests"
else
  # A panic ends a program by a signal, which process 1 of a container survives, so --init is not optional.
  docker run --rm --init --platform linux/amd64 --network none --tmpfs /tmp \
    --volume "$build:/build:ro" "$image" /build/webserver_tests
fi
