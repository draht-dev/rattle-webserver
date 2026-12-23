# @draht_dev/http

The types of an HTTP message (RFC 9110): `Method`, `Target`, `Version`, `StatusCode`, `Headers`, `Request`, and
`Response`. Each value is checked when it is made, so a header value never holds a line break. Bad input is an `Err`,
never a panic, and no function does IO.

Built without contracts so far: its functions are partial, so a `#[total]` caller cannot call them yet.

## Example

```rust
use draht_dev__http::{Method, Request, Response, StatusCode, Target};

let request = Request::new(Method::Get, Target::parse("/users/7?full=1").unwrap());
assert_eq!(request.path(), "/users/7");
assert_eq!(request.query(), Some("full=1"));

let response = Response::text(StatusCode::OK, "hi").with_header("Cache-Control", "no-store").unwrap();
assert_eq!(response.headers.get_str("cache-control"), Some("no-store"));
assert!(response.with_header("X-Name", "a\r\nSet-Cookie: b").is_err());
```

## What to know

- Bodies are a `Vec<u8>`, whole in memory. There is no streaming.
- A path and a query stay as the client wrote them. Decode them with `@rattlebell/url`.
- Header names ignore case and are kept in lower case. A look-up walks the list.
- `Response::html` escapes nothing.

## License

Apache License 2.0, see [LICENSE](LICENSE).
