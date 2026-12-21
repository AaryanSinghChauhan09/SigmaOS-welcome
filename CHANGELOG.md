# Changelog

## Unreleased

### Added

- ship changelog.Debian.gz in .deb payload (2026-12-20, `9fc76b6`)
- pack sigmaos-welcome as a Debian binary .deb (2026-12-19, `dc26fa8`)
- support xfce4-terminal in sigmaos-welcome (2026-12-18, `327811e`)
- Add CONTRIBUTING.md (2026-12-02, `dbf2b28`)
- Add docs directory (2026-12-02, `f27cb8b`)
- Add shell CI workflow (2026-11-30, `6cc7724`)
- Add missing component files (2026-11-30, `b74c90c`)

### Fixed

- strip ELF payload and repair changelog test (2026-12-20, `6d254d1`)
- emit changelog.Debian.gz and license reference in .deb (2026-12-20, `bdc5084`)
- add argument validation and --help handling (2026-12-14, `5912723`)
- strict arg parsing for --force (2026-12-14, `913077a`)

### Changed

- add set -u and guard positional args (2026-12-07, `dce96d2`)
- Initial commit: SigmaOS-welcome component (2026-11-29, `d4893fa`)
