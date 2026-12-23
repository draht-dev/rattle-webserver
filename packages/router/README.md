# @draht_dev/router

Finds the route of an HTTP request by its method and path. A `Router<T>` maps patterns to values of any type, such as
handlers. No request panics, and no function does IO.

Built without contracts so far: its functions are partial, so a `#[total]` caller cannot call them yet.

## Example

```rust
use draht_dev__http::Method;
use draht_dev__router::{Match, Router};

let mut router: Router<&'static str> = Router::new();
router.add(Method::Get, "/users/:id", "user").unwrap();
router.add(Method::Get, "/files/*path", "files").unwrap();

match router.find(&Method::Get, "/users/7") {
    Match::Found { value, params } => assert_eq!((*value, params.get("id")), ("user", Some("7"))),
    Match::MethodNotAllowed { allowed } => { /* 405, with `allowed` in the Allow field */ }
    Match::NotFound => { /* 404 */ }
    Match::InvalidPath => { /* 400 */ }
}
```

## Rules

- `:name` takes one segment that is not empty, and gives it decoded. An escaped `/` stays inside its segment.
- `*name` is the last segment and takes the rest of the path, also an empty one. It gives the rest as the client wrote
  it, still percent-encoded.
- Of several routes that fit, a literal beats a `:name`, and that a `*name`, whatever the order they were added in.
- `HEAD` takes the route of `GET` when it has none of its own.
- A `/` at the end counts: `/a` and `/a/` are two paths.
- A path with a `.` or `..` segment, also an escaped one, is `InvalidPath`, and so is a broken escape.
- A look-up walks every route.

## License

Apache License 2.0, see [LICENSE](LICENSE).
