# @draht_dev/http_date

The dates of HTTP header fields such as `Date` and `Last-Modified` (RFC 9110, section 5.6.7), from and to the `DateTime`
of `@rattlebell/datetime`. Bad input is an `Err`, never a panic, and no function reads a clock or does IO.

Built without contracts so far: its functions are partial, so a `#[total]` caller cannot call them yet.

## Example

```rust
use draht_dev__http_date::{format_http_date, parse_http_date};
use rattlebell__datetime::DateTime;

let date = DateTime::new(1994, 11, 6, 8, 49, 37, 0).unwrap();
assert_eq!(format_http_date(&date), "Sun, 06 Nov 1994 08:49:37 GMT");
assert_eq!(parse_http_date("Sun, 06 Nov 1994 08:49:37 GMT"), Ok(date));
assert_eq!(parse_http_date("Sunday, 06-Nov-94 08:49:37 GMT"), Ok(date));
assert_eq!(parse_http_date("Sun Nov  6 08:49:37 1994"), Ok(date));
```

## What to know

- A year of two digits is 1970 to 2069, whatever the current year is.
- A wrong day of the week and a leap second are refused.
- Nanoseconds are cut when a date is written.

## License

Apache License 2.0, see [LICENSE](LICENSE).
