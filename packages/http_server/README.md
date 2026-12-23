# @draht_dev/http_server

An HTTP/1.1 server on a pool of threads, with keep-alive, pipelining, deadlines, limits, and a clean shutdown.

## Example

```rust
#![dialect(Rust)]

use draht_dev__http::{Response, StatusCode};
use draht_dev__http_server::{Config, Server};

fn main() {
    let server = Server::bind("127.0.0.1:8080", Config::standard()).expect("bind");
    println!("listening on http://{}", server.local_addr());
    server.run(|request| Response::text(StatusCode::OK, &format!("You asked for {}\n", request.path())));
}
```

`@draht_dev/router` finds the handler of a path, and `@draht_dev/static_files` serves a folder.

## Before you run it in public

- **A panic in a handler ends the whole server,** since Rattle has no unwinding. In the Rust dialect, that includes an
  overflow, a bad index, and an `unwrap`. Run the server under something that starts it again.
- **In a container, use `docker run --init`,** or the like. As process 1, a program that panics spins and never ends.
- **There is no TLS and no HTTP/2.** Put a proxy such as Caddy or nginx before it.
- **One thread serves one connection,** also while that is idle. So `workers` slow clients can keep all threads busy
  until their deadlines. A proxy helps here as well.
- **It handles no signals.** `Server::stopper` gives what ends it from another thread.

## Config

`Config::standard()` gives these, and each is a public field.

| Field | Standard | What it limits |
|---|---|---|
| `workers` | 64 | Connections that are served at once |
| `queue` | 256 | Connections that wait, about; further ones get a 503 |
| `idle_timeout` | 5 s | A connection with no request on it |
| `request_timeout` | 15 s | From the first byte of a request to its last, else a 408 |
| `write_timeout` | 30 s | One whole response |
| `max_requests` | 1000 | Requests on one connection |
| `limits` | `Limits::standard()` | The sizes of a request, see `@draht_dev/http1` |

Bodies are whole in memory, so `workers` times `max_body_bytes` is what clients can make it hold, besides responses.

## License

Apache License 2.0, see [LICENSE](LICENSE).
