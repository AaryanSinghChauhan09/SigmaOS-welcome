# SigmaOS-welcome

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

Part of the SigmaOS multi-repository component ecosystem.

## See Also

- [[SigmaOS-doctor]] - System diagnostics
- [[SigmaOS-theme]] - Theming
- [[SigmaOS-omarchy-menu]] - Application launcher
- [[SigmaOS-ISO]] - The shipping Arch-based distribution image
