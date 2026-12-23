#!/usr/bin/env bash
# The verified build of every package and of the test program, in the image rattlebell.com checks a
# published version in. The container "bellcheck" is kept, since its proof kit takes gigabytes:
# docker rm -f bellcheck removes it. The arguments go to bell check.
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
image="ghcr.io/rattlebell/checker@sha256:9f3c6e2e066d06b8dfd6108c7b5e5af178d397ad81385ded93b2f3f54484b47c"

if ! docker inspect bellcheck > /dev/null 2>&1; then
  docker run --detach --init --name bellcheck --platform linux/amd64 --user checker --env HOME=/home/checker \
    --volume "$root:/repo:ro" --workdir /home/checker --entrypoint sh "$image" -c 'sleep infinity'
fi
docker start bellcheck > /dev/null
exec docker exec bellcheck sh /repo/scripts/check-in-container.sh "$@"
