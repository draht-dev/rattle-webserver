# @draht_dev/http1

The wire format of HTTP/1.1 (RFC 9112) without a socket. `RequestDecoder` takes the bytes of a connection in pieces of
any size and gives back whole requests, and `encode_response` writes a response. Bad input is an `Err`, never a panic,
and no function does IO.

Built without contracts so far: its functions are partial, so a `#[total]` caller cannot call them yet.

## Example

```rust
use draht_dev__http::{Response, StatusCode};
use draht_dev__http1::{encode_response, Exchange, Limits, RequestDecoder};

let mut decoder = RequestDecoder::new(Limits::standard());
decoder.feed(b"GET / HTTP/1.1\r\nHo");
assert_eq!(decoder.next(), Ok(None));
decoder.feed(b"st: example.com\r\n\r\n");
let request = decoder.next().unwrap().unwrap();

let exchange = Exchange::of(&request);
let bytes = encode_response(&Response::text(StatusCode::OK, "hi"), &exchange, None);
```

After an error, answer with `error.status()` and `Exchange::closing()`, and close the connection.

## What it refuses

Two readers that disagree on where a request ends let a client smuggle one inside another. So it refuses:

- a line that ends with LF alone, a folded header line, and a space before the colon of a header;
- `Content-Length` twice, also with one value, or beside `Transfer-Encoding`, and any value but digits;
- any `Transfer-Encoding` but `chunked`, and that in HTTP/1.0;
- a request of HTTP/1.1 without exactly one `Host`;
- a chunk size with anything but hexadecimal digits, and a chunk that does not end where its size says.

`Limits` holds the bytes of the head (16 KiB), the target (8 KiB), and the body (1 MiB), and the number of header
fields (100). The values in brackets are those of `Limits::standard`.

## What to know

- A chunked body comes joined, with a `Content-Length` in place of its `Transfer-Encoding`. Trailers are dropped.
- `encode_response` writes `Content-Length` and `Connection` itself, and ignores those of the response, but for
  `Connection: close`.
- It reads requests and writes responses, for a server. There is no client side, no upgrade, and no HTTP/2.

## License

Apache License 2.0, see [LICENSE](LICENSE).
