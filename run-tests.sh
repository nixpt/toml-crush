#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
CRUSH_RUN="${CRUSH_RUN:-/workspace/bin/release/crush-run}"
CRUSH_TEST_SRC="${CRUSH_TEST_SRC:-$ROOT/../crush-test/src}"

echo "=== 1. Zero-capability audit on src/toml.crush ==="
CAPS_OUT="$("$CRUSH_RUN" caps "$ROOT/src/toml.crush")"
echo "$CAPS_OUT"
if echo "$CAPS_OUT" | grep -qE "needs these grants to run:"; then
    echo "FAIL: toml.crush must require zero host capabilities"
    exit 1
fi
echo "OK: toml.crush requires zero capabilities"

echo ""
echo "=== 2. Running tests/test_toml.crush (powered by crush-test) ==="
"$CRUSH_RUN" run -L "$ROOT/src" -L "$CRUSH_TEST_SRC" --max-steps 50000000 "$ROOT/tests/test_toml.crush" < /dev/null

echo ""
echo "=== 3. crush-pkg check ==="
(cd "$ROOT" && /workspace/bin/release/crush-pkg check)

echo ""
echo "ALL TOML-CRUSH CHECKS PASSED."
