# SigmaOS-welcome

SigmaOS welcome/cheatsheet — shows the welcome screen once per user

**Status:** Stable · shell · GPL-3.0-or-later

## Component Contract

- **Provides:** `welcome_screen`
- **Depends on:** none declared
- **Test evidence:** `bash -n clean; marker-file once-per-user logic`
- **Next milestone:** configurable cheatsheet sections

## Overview

`sigmaos-welcome` — shows the SigmaOS welcome/cheatsheet once per
user. Safe to run any time; pass `--force` to show again.

- **Category:** Desktop
- **Language:** Bash

Reads `/usr/share/sigmaos/welcome.txt` and records a seen-marker at
`~/.local/state/sigmaos-welcome-seen`.

## Build & Test

```sh
bash -n sigmaos-welcome
./sigmaos-welcome --force
```

## Debian package

`scripts/build-deb.sh` packs the script plus `data/welcome.txt` (the
Debian-edition welcome text installed to `/usr/share/sigmaos/`) as
`sigmaos-welcome` (`Architecture: all`) for the SigmaOS `trixie-sigmaos`
apt overlay. Version comes from `COMPONENT.toml` + `-1` (override with
`SIGMAOS_DEB_VERSION`).

```sh
scripts/build-deb.sh --output=dist
```

Publish via `SigmaOS-pkgs-deb/scripts/publish-deb.sh`.

Part of the SigmaOS multi-repository component ecosystem.

## What's next

- Declared next milestone: configurable cheatsheet sections
- Regression-watch: keep parity audits green, respond to fleet issues, and document behavior changes in `wiki/`.
- Agent entry points: `AGENTS.md` (rules), `STATUS.md` (current state + fleet connections), `COMPONENT.toml` (contract), `wiki/` (full docs).

## See Also

- [SigmaOS-doctor](https://github.com/AaryanSinghChauhan09/SigmaOS-doctor) - System diagnostics
- [SigmaOS-theme](https://github.com/AaryanSinghChauhan09/SigmaOS-theme) - Theming
- [SigmaOS-menu](https://github.com/AaryanSinghChauhan09/SigmaOS-menu) - Application launcher
- [SigmaOS-ISO](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO) - The shipping distribution images (Arch + Debian trixie tracks)

## Links

- [Repository](https://github.com/AaryanSinghChauhan09/SigmaOS-welcome)
- [README](../README.md) · [AGENTS](../AGENTS.md) · [COMPONENT.toml](../COMPONENT.toml)
- [SigmaOS Fleet Registry](https://github.com/AaryanSinghChauhan09/SigmaOS)
- [SigmaOS Documentation](https://github.com/AaryanSinghChauhan09/SigmaOS/wiki)
