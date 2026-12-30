#!/usr/bin/env bash
# build-deb.sh — pack sigmaos-welcome as a Debian binary .deb for the
# SigmaOS trixie-sigmaos overlay (Architecture: all — pure bash + data).
#
# Usage: build-deb.sh [--output=DIR]
# Version: SIGMAOS_DEB_VERSION, else COMPONENT.toml version + "-1".
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

OUT="${ROOT}/dist"
while [[ $# -gt 0 ]]; do
    case "$1" in
        --output=*) OUT="${1#--output=}" ;;
        --output) shift; OUT="${1:?--output requires an argument}" ;;
        -h|--help) echo "usage: build-deb.sh [--output=DIR]"; exit 0 ;;
        *) echo "build-deb: unknown option: $1" >&2; exit 2 ;;
    esac
    shift
done

if [[ -n "${SIGMAOS_DEB_VERSION:-}" ]]; then
    VERSION="$SIGMAOS_DEB_VERSION"
else
    BASE="$(awk -F'"' '/^version = /{print $2; exit}' COMPONENT.toml)"
    [[ -n "$BASE" ]] || { echo "build-deb: no version in COMPONENT.toml" >&2; exit 1; }
    VERSION="${BASE}-1"
fi

command -v dpkg-deb >/dev/null || { echo "build-deb: dpkg-deb not installed" >&2; exit 1; }
[[ -f sigmaos-welcome ]] || { echo "build-deb: sigmaos-welcome script missing" >&2; exit 1; }

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "${STAGE}/DEBIAN" \
         "${STAGE}/usr/bin" \
         "${STAGE}/usr/share/sigmaos" \
         "${STAGE}/usr/share/doc/sigmaos-welcome"
install -m 755 sigmaos-welcome "${STAGE}/usr/bin/sigmaos-welcome"
if [[ -f data/welcome.txt ]]; then
    install -m 644 data/welcome.txt "${STAGE}/usr/share/sigmaos/welcome.txt"
fi

cat > "${STAGE}/usr/share/doc/sigmaos-welcome/copyright" <<'EOF'
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: sigmaos-welcome
Upstream-Contact: SigmaOS Contributors <sigmaos@users.noreply.github.com>
Source: https://github.com/AaryanSinghChauhan09/SigmaOS-welcome

Files: *
Copyright: SigmaOS Contributors
License: GPL-3.0-or-later
License-Reference: /usr/share/common-licenses/GPL-3
EOF

# changelog.Debian.gz — Debian policy changelog for the overlay package.
{
    printf '%s (%s) trixie-sigmaos; urgency=medium\n\n' "sigmaos-welcome" "$VERSION"
    printf '  * Initial SigmaOS overlay packaging.\n\n'
    printf ' -- SigmaOS Contributors <sigmaos@users.noreply.github.com>  %s\n' \
        "$(date -u '+%a, %d %b %Y %H:%M:%S %z')"
} | gzip -9n > "${STAGE}/usr/share/doc/sigmaos-welcome/changelog.Debian.gz"

# Strip ELF payloads — Debian ships stripped binaries (lintian
# unstripped-binary-or-object); shell-script payloads are skipped.
for f in "${STAGE}"/usr/bin/* "${STAGE}"/usr/sbin/* "${STAGE}"/usr/lib/*; do
    [ -f "$f" ] || continue
    if [ "$(head -c 4 "$f" 2>/dev/null | od -An -tx1 | tr -d ' \n')" = "7f454c46" ]; then
        strip --strip-unneeded "$f"
    fi
done

cat > "${STAGE}/DEBIAN/control" <<EOF
Package: sigmaos-welcome
Version: ${VERSION}
Architecture: all
Maintainer: SigmaOS Contributors <sigmaos@users.noreply.github.com>
Section: utils
Priority: optional
Description: SigmaOS welcome/cheatsheet
 sigmaos-welcome shows the SigmaOS welcome screen once per user,
 with release notes pointer, useful commands, and support info.
EOF

mkdir -p "$OUT"
DEB="${OUT}/sigmaos-welcome_${VERSION}_all.deb"
# Normalize permissions for lintian (non-standard-dir/file-perm warnings).
find "$STAGE" -type d -exec chmod 0755 {} +
find "$STAGE" -type f -exec chmod 0644 {} +
for _bindir in "$STAGE"/usr/bin "$STAGE"/usr/sbin "$STAGE"/usr/libexec "$STAGE"/usr/local/bin; do
    [ -d "$_bindir" ] && find "$_bindir" -type f -exec chmod 0755 {} +
done
dpkg-deb --build -Zxz --root-owner-group "$STAGE" "$DEB" >/dev/null
echo "$DEB"
