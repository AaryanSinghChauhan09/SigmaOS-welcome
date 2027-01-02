#!/usr/bin/env bash
# Smoke tests for sigmaos-welcome (SigmaOS-welcome)
# Verifies: syntax, help output, unknown-command rejection.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TOOL="$ROOT/sigmaos-welcome"
FAIL=0

check() { # check <desc> <cmd...>
    local desc="$1"; shift
    if "$@" >/dev/null 2>&1; then
        echo "ok - $desc"
    else
        echo "not ok - $desc"
        FAIL=$((FAIL + 1))
    fi
}

check "bash -n syntax" bash -n "$TOOL"

out=$("$TOOL" --help 2>&1); rc=$?
if [ "$rc" -eq 0 ] && [ -n "$out" ]; then
    echo "ok - --help exits 0 with output"
else
    echo "not ok - --help (rc=$rc, out empty=$([ -z "$out" ] && echo yes || echo no))"
    FAIL=$((FAIL + 1))
fi

"$TOOL" __sigmaos_no_such_cmd__ >/dev/null 2>&1
rc=$?
if [ "$rc" -ne 0 ]; then
    echo "ok - unknown command rejected (rc=$rc)"
else
    echo "not ok - unknown command accepted"
    FAIL=$((FAIL + 1))
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
tty_out=$(SIGMAOS_WELCOME_FILE="$ROOT/data/welcome.txt" SIGMAOS_WELCOME_MARKER="$TMP_DIR/seen" "$TOOL" --tty 2>&1)
if [ "$?" -eq 0 ] && printf '%s' "$tty_out" | grep -q "SigmaOS" && [ -f "$TMP_DIR/seen" ]; then
    echo "ok - --tty prints welcome text and records seen marker"
else
    echo "not ok - --tty output or marker missing"
    FAIL=$((FAIL + 1))
fi

drv_out=$(SIGMAOS_WELCOME_FILE="$ROOT/data/welcome.txt" SIGMAOS_WELCOME_MARKER="$TMP_DIR/seen2" "$TOOL" --drivers 2>&1)
if [ "$?" -eq 0 ] && printf '%s' "$drv_out" | grep -q "SigmaOS"; then
    echo "ok - --drivers exits 0 with welcome output"
else
    echo "not ok - --drivers failed"
    FAIL=$((FAIL + 1))
fi

if [ "$FAIL" -eq 0 ]; then
    echo "PASS: all smoke tests passed"
else
    echo "FAIL: $FAIL smoke test(s) failed"
fi
exit "$FAIL"
