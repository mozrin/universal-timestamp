# ![Universal Timestamp](assets/wordmark.png)

[![C11](https://img.shields.io/badge/C-C11-blue.svg)](https://en.wikipedia.org/wiki/C11_(C_standard_revision))
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

A C11 library for parsing, formatting and comparing UTC timestamps. It stores signed Unix nanoseconds and uses the platform clock for current time.

## Features

- ✅ **Always UTC** — No timezone ambiguity
- ✅ **UTC format** — `YYYY-MM-DDTHH:MM:SS.nnnnnnnnnZ`
- ✅ **Nanosecond precision** — Up to nine fractional digits, with trailing zeros trimmed on output
- ✅ **Monotonic mode** — Timestamps never go backwards
- ✅ **Strict & lenient parsing** — Validate or be flexible
- ✅ **Zero dependencies** — No locale, no timezone files
- ✅ **6 calendar systems** — Gregorian, Thai, Dangi, Minguo, Japanese, ISO week
- ✅ **Platform clocks** — Windows, POSIX systems and a standard C fallback
- ✅ **Wrappers** — C++, Python, Rust, Go, Bash and PowerShell

Both parsers accept instants from `1677-09-21T00:12:43.145224192Z` through
`2262-04-11T23:47:16.854775807Z`, inclusive. A valid date outside this range
returns `UT_ERR_OUT_OF_RANGE` and leaves the output unchanged.

## Quick Start

```c
#include "universal_timestamp.h"
#include <stdio.h>

int main(void) {
    ut_timestamp_t ts;
    ut_error_t error = ut_parse_strict("2024-12-14T03:13:21.050Z", &ts);
    if (error != UT_OK) {
        fprintf(stderr, "%s\n", ut_error_string(error));
        return 1;
    }

    char text[UT_MAX_STRING_LEN];
    if (ut_format(ts, text, sizeof(text), true) < 0) {
        return 1;
    }
    printf("%s\n", text);
    printf("%lld\n", (long long)ut_to_unix_nanos(ts));
    return 0;
}
```

Save the example as `example.c` in the repository root.

```sh
make build_c
cc -std=c11 -Iinclude example.c dist/libuniversal_timestamp.a -o example
./example
```

The output is `2024-12-14T03:13:21.05Z` followed by `1734146001050000000`. The formatter drops the trailing zero without changing the instant.

## Testing

Run `make test_c` for the core. The [wrapper guides](https://github.com/mozrin/universal-timestamp/wiki/wrappers) explain the additional toolchains and tests.

## Installation

After building:

```bash
make install_c PREFIX="$HOME/.local"
```

This installs:

- `$HOME/.local/lib/libuniversal_timestamp.a`
- `$HOME/.local/include/universal_timestamp.h`
- `$HOME/.local/lib/pkgconfig/universal_timestamp.pc`

### Using with pkg-config

```bash
export PKG_CONFIG_PATH="$HOME/.local/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
gcc myapp.c $(pkg-config --cflags --libs universal_timestamp)
```

## API Reference

### Core Functions

| Function | Description |
|----------|-------------|
| `ut_now()` | Get current UTC timestamp |
| `ut_now_monotonic()` | Get monotonic timestamp (never goes backwards) |
| `ut_format()` | Format timestamp to ISO-8601 string |
| `ut_parse_strict()` | Parse with strict validation |
| `ut_parse_lenient()` | Parse with relaxed rules |
| `ut_from_unix_nanos()` | Create from Unix nanoseconds |
| `ut_to_unix_nanos()` | Convert to Unix nanoseconds |
| `ut_get_clock_precision()` | Detect hardware clock precision (0=ns, 1=µs, 2=ms, 3=s) |

### Calendar Conversions

| Function | Description |
|----------|-------------|
| `ut_gregorian_to_thai()` | Gregorian → Thai Buddhist Era (+543) |
| `ut_gregorian_to_dangi()` | Gregorian → Korean Dangi (+2333) |
| `ut_gregorian_to_minguo()` | Gregorian → Taiwan ROC (−1911) |
| `ut_to_japanese_era()` | Get Japanese era and year |
| `ut_to_iso_week()` | Get ISO week-date components |

## Documentation

The [public wiki](https://github.com/mozrin/universal-timestamp/wiki) covers parsing, clock behavior, calendar conversions and the language wrappers. See the [draft specification](https://github.com/mozrin/universal-timestamp/wiki/specification) for the format and test vectors and the [changelog](CHANGELOG.md) for release history.

## Project Structure

```text
universal_timestamp/
├── include/
│   └── universal_timestamp.h    # Public API
├── src/
│   ├── core/
│   │   ├── ut_internal.h        # Private declarations
│   │   └── ut_core.c            # Date/time utilities
│   ├── ut_now.c                 # now(), monotonic(), conversions
│   ├── ut_format.c              # Formatting
│   ├── ut_parse.c               # Parsing
│   └── ut_calendar.c            # Calendar conversions
├── test/
│   └── test.c                   # Test suite
├── wrappers/                    # Language bindings and shell adapters
├── assets/                      # Logo and wordmark
├── dist/                        # Generated library and test binaries
├── Makefile
└── README.md
```

## Contributing

See the [contributor guide](.github/CONTRIBUTING.md) for issues, branches and tests.

## License

MIT License. See [LICENSE](LICENSE) for details.

by-dolly
