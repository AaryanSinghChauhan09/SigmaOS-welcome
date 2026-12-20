# SigmaOS-welcome Component Wiki

SigmaOS welcome/cheatsheet — shows the welcome screen once per user

## Overview

SigmaOS-welcome is a SigmaOS component. **Kind:** cli_tool · **Category:** sigmaos

**Provides:** `welcome_screen`

**Depends on:** (none)

**License:** GPL-3.0-or-later · **Maturity:** Stable

**Test evidence:** bash -n clean; marker-file once-per-user logic

## Engineering principles

SigmaOS components follow fleet-wide rules: single responsibility,
fail-fast errors, secure defaults, SOLID/GRASP, DRY/KISS/YAGNI,
AAA + FIRST testing, SigmaOS identity only, GPL-3.0-or-later, and
`#![forbid(unsafe_code)]` outside kernel/driver modules.

## Development & verification

Run the build/test/lint gates before committing:

```sh
cargo build
cargo test
cargo clippy -- -D warnings
cargo fmt --check
```

See `AGENTS.md` and `COMPONENT.toml` for the full contract and agent rules.

## Roadmap

**Next milestone:** configurable cheatsheet sections

## See Also

- [Home](Home.md)
- [SigmaOS connector](https://github.com/AaryanSinghChauhan09/SigmaOS) — fleet registry and hub

---

*This page summarizes registry metadata; implementation details are established from the component repository's source, CI, and release evidence.*
