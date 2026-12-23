# A web server in Rattle

An HTTP/1.1 server for the language [Rattle](https://github.com/anthropics/rattle), and the libraries it is made of, each
a package of [rattlebell](https://rattlebell.com) of its own.

| Package | What it does | IO |
|---|---|---|
| [`@draht_dev/http`](packages/http) | Methods, targets, status codes, headers, requests, responses | none |
| [`@draht_dev/http1`](packages/http1) | The wire format: a strict request decoder and a response encoder | none |
| [`@draht_dev/http_date`](packages/http_date) | The dates of header fields | none |
| [`@draht_dev/mime`](packages/mime) | The media type of a file by its extension | none |
| [`@draht_dev/router`](packages/router) | Routes with parameters and a wildcard | none |
| [`@draht_dev/static_files`](packages/static_files) | The files of one folder | files |
| [`@draht_dev/http_server`](packages/http_server) | Sockets, threads, deadlines, shutdown | network |

`@rattlebell/url`, `@rattlebell/datetime`, and, in the example, `@rattlebell/json` do the rest.

## Try it

[`examples/hello`](examples/hello/src/main.rt) is a small website and JSON API.

```sh
cd examples/hello
bell toolchain install && bell install && bell build
```

On x86-64 Linux, run `.rattlebell/build/hello 127.0.0.1:8080 www`. Anywhere else, run it in Docker:

```sh
docker run --rm --init --platform linux/amd64 -p 127.0.0.1:8080:8080 -v "$PWD:/app:ro" \
  gcr.io/distroless/static-debian13 /app/.rattlebell/build/hello 0.0.0.0:8080 /app/www
```

Keep the `--init`: a panic ends a Rattle program by a signal, and as process 1 of a container it would spin instead.

## Work on it

- `scripts/test.sh` builds the test program and runs it.
- `scripts/check.sh` runs `bell check`, the verified build, in the image rattlebell.com checks packages in.
- `scripts/mutate.sh <file> <text> <replacement>` breaks one line of a copy and expects the tests to fail.

The verified build proves that the packages are safe: no undefined behavior, whatever a client sends. It doesn't prove
that they follow the RFCs, which the tests check, or that they never panic.

## License

Apache License 2.0, see [LICENSE](LICENSE).
