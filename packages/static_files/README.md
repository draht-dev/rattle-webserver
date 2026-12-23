# @draht_dev/static_files

Answers HTTP requests with the files of one folder, and with nothing outside it.

## Example

```rust
use draht_dev__static_files::StaticFiles;

let files = StaticFiles::new("www")?;
// In a handler:
let response = files.serve(&request);
// Below a route such as /static/*path:
let response = files.serve_path(&request, params.get("path").unwrap_or(""));
```

## What it does

- A folder gives its `index.html`, and a redirect to the path with a `/` when that is missing. It never lists a folder.
- It sends `Content-Type` by the extension, `X-Content-Type-Options: nosniff`, and `Last-Modified`, and answers
  `If-Modified-Since` with 304.
- It answers 404 to dot segments, names that start with a dot, backslashes, control bytes, an escaped `/`, a symbolic
  link that leads out of the folder, anything that is no regular file, and a file above the limit.

## What to know

- Each request reads its file whole into memory, up to 16 MiB. `with_max_bytes` changes that.
- There are no ranges, no compression, and no `ETag`.
- It checks a path and then opens it. Whoever can change the folder between the two can get another file served, so let
  no one you don't trust write to it.
- `/.well-known/` starts with a dot, so it is hidden too.

## License

Apache License 2.0, see [LICENSE](LICENSE).
