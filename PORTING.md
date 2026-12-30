# 🧭 Porting blood-gallery to a Blood OS

`blood-gallery` is written so that **all operating-system interaction lives
in one file**: [`src/platform.blood`](src/platform.blood). Everything else —
image decoding, filters, rendering, HTML generation — is pure Blood with no
OS assumptions.

## The platform contract

A Blood-based operating system only needs to provide these five functions:

| Function | Meaning |
| --- | --- |
| `platform_read_file(path) -> str` | Read a whole text file |
| `platform_write_file(path, content) -> bool` | Write a whole text file |
| `platform_args() -> [str]` | Command-line arguments |
| `platform_print(text)` | Write to the console, no newline |
| `platform_println(text)` | Write to the console, with newline |

## Why it ports cleanly

- **Text-only image format.** Images are PPM (P3), a plain-text format, so
  the app never needs binary file APIs, codecs, or graphics libraries.
- **ANSI terminal rendering.** The gallery view uses ANSI truecolor escape
  sequences — any Blood OS console that speaks ANSI can display photos.
- **No hidden dependencies.** No threads, no sockets, no environment
  variables, no locale, no floating-point formatting beyond basic math.
- **Deterministic.** Same input, same output, on every platform.

## Steps

1. Implement the five platform functions with your OS's syscalls.
2. Compile `src/main.blood` with a Blood compiler targeting your OS.
3. Run `blood-gallery demo` and `blood-gallery view heart.ppm` to verify.

That's it. The rest of the app — all ~700 lines of Blood — comes along
unchanged. 🩸
