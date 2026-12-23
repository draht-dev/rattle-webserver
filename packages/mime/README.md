# @draht_dev/mime

The media type of a file by its extension, ready for a `Content-Type` field. No function panics or does IO.

Built without contracts so far: its functions are partial, so a `#[total]` caller cannot call them yet.

## Example

```rust
use draht_dev__mime::{from_extension, from_path, OCTET_STREAM};

assert_eq!(from_path("/site/index.html"), "text/html; charset=utf-8");
assert_eq!(from_extension("PNG"), Some("image/png"));
assert_eq!(from_path("/bin/tool"), OCTET_STREAM);
```

The table holds the types a website usually serves, and text types name UTF-8. It never looks into a file.

## License

Apache License 2.0, see [LICENSE](LICENSE).
