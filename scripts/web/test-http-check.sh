#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_SCRIPT="$SCRIPT_DIR/http-check.sh"

PASS=0
FAIL=0

assert_eq() {
    local name="$1" expected="$2" actual="$3"
    if [[ "$expected" == "$actual" ]]; then
        printf "  [PASS] %s\n" "$name"
        PASS=$((PASS + 1))
    else
        printf "  [FAIL] %s (expected: %q, got: %q)\n" "$name" "$expected" "$actual"
        FAIL=$((FAIL + 1))
    fi
}

assert_contains() {
    local name="$1" needle="$2" haystack="$3"
    if [[ "$haystack" == *"$needle"* ]]; then
        printf "  [PASS] %s\n" "$name"
        PASS=$((PASS + 1))
    else
        printf "  [FAIL] %s (missing: %q)\n" "$name" "$needle"
        FAIL=$((FAIL + 1))
    fi
}

# Start a harmless local mock HTTP server on an ephemeral port
PORT_FILE=$(mktemp)
SERVER_PID=""
cleanup() {
    if [[ -n "$SERVER_PID" ]]; then
        kill "$SERVER_PID" 2>/dev/null || true
        wait "$SERVER_PID" 2>/dev/null || true
    fi
    rm -f "$PORT_FILE"
}
trap cleanup EXIT

python3 - "$PORT_FILE" <<'PY' &
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer

class MockHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/ok":
            body = b"hello world"
            self.send_response(200)
            self.send_header("Content-Type", "text/plain")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
        else:
            body = b"not found"
            self.send_response(404)
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)

    def log_message(self, format, *args):
        pass

server = HTTPServer(("127.0.0.1", 0), MockHandler)
with open(sys.argv[1], "w") as f:
    f.write(str(server.server_address[1]))
server.serve_forever()
PY
SERVER_PID=$!

# Wait briefly for port file
for _ in $(seq 1 20); do
    [[ -s "$PORT_FILE" ]] && break
    sleep 0.1
done
PORT=$(cat "$PORT_FILE")
BASE_URL="http://127.0.0.1:$PORT"

echo "Running tests against $TARGET_SCRIPT (mock server: $BASE_URL)"

# Test 1: 200 OK
OUT=$(bash "$TARGET_SCRIPT" -u "$BASE_URL/ok")
assert_contains "200 OK status reported" "Status : 200" "$OUT"
assert_contains "200 OK body size reported" "Size   : 11 bytes" "$OUT"

# Test 2: 404 Not Found
OUT=$(bash "$TARGET_SCRIPT" -u "$BASE_URL/missing")
assert_contains "404 status reported" "Status : 404" "$OUT"

# Test 3: Missing -u flag
set +e
OUT=$(bash "$TARGET_SCRIPT" 2>&1)
RC=$?
set -e
assert_eq "Missing -u exits with code 2" "2" "$RC"
assert_contains "Missing -u prints error" "-u <url> is required" "$OUT"

# Test 4: Invalid URL scheme
set +e
OUT=$(bash "$TARGET_SCRIPT" -u "ftp://example.com" 2>&1)
RC=$?
set -e
assert_eq "Invalid URL scheme exits with code 2" "2" "$RC"

# Test 5: Invalid timeout
set +e
OUT=$(bash "$TARGET_SCRIPT" -u "$BASE_URL/ok" -t abc 2>&1)
RC=$?
set -e
assert_eq "Invalid timeout exits with code 2" "2" "$RC"

# Test 6: Connection refused on unused port
set +e
OUT=$(bash "$TARGET_SCRIPT" -u "http://127.0.0.1:1/" -t 2 2>&1)
RC=$?
set -e
assert_eq "Connection refused exits with curl code 7" "7" "$RC"
assert_contains "Connection refused message" "Connection failed" "$OUT"

echo
echo "Summary: $PASS passed, $FAIL failed"
[[ $FAIL -eq 0 ]]
