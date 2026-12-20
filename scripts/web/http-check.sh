#!/usr/bin/env bash
set -euo pipefail

URL=""
METHOD="GET"
TIMEOUT=10
DATA=""
HEADERS=()

usage() {
    cat <<EOF
Usage: $(basename "$0") -u <url> [options]

Lightweight HTTP request & status checker (Bash + curl).

Options:
  -u <url>      Target URL (http:// or https://) [required]
  -m <method>   HTTP method: GET, HEAD, POST (default: GET)
  -t <seconds>  Max request timeout in seconds (default: 10)
  -H <header>   Custom header (repeatable, e.g. -H "Accept: application/json")
  -d <data>     Request body / query data
  -h            Show this help message

Examples:
  $(basename "$0") -u http://127.0.0.1:8080/health
  $(basename "$0") -u http://127.0.0.1:8080/api -m POST -H "Content-Type: application/json" -d '{"ok":true}'
EOF
}

while getopts ":u:m:t:H:d:h" opt; do
    case "$opt" in
        u) URL="$OPTARG" ;;
        m) METHOD="${OPTARG^^}" ;;
        t) TIMEOUT="$OPTARG" ;;
        H) HEADERS+=(-H "$OPTARG") ;;
        d) DATA="$OPTARG" ;;
        h) usage; exit 0 ;;
        :) echo "Error: Option -$OPTARG requires an argument." >&2; usage >&2; exit 2 ;;
        \?) echo "Error: Invalid option -$OPTARG." >&2; usage >&2; exit 2 ;;
    esac
done

# Input validation
if [[ -z "$URL" ]]; then
    echo "Error: -u <url> is required." >&2
    usage >&2
    exit 2
fi

if [[ ! "$URL" =~ ^https?:// ]]; then
    echo "Error: URL must start with http:// or https:// (got: $URL)" >&2
    exit 2
fi

case "$METHOD" in
    GET|HEAD|POST) ;;
    *) echo "Error: Unsupported method '$METHOD'. Use GET, HEAD, or POST." >&2; exit 2 ;;
esac

if [[ ! "$TIMEOUT" =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: Timeout must be a positive integer (got: $TIMEOUT)." >&2
    exit 2
fi

# Build curl arguments
CURL_ARGS=(
    --silent
    --show-error
    --connect-timeout "$TIMEOUT"
    --max-time "$TIMEOUT"
    --request "$METHOD"
    --write-out $'\n%{http_code}\t%{time_total}\t%{size_download}'
)

if [[ "$METHOD" == "HEAD" ]]; then
    CURL_ARGS+=(--head)
fi

if [[ ${#HEADERS[@]} -gt 0 ]]; then
    CURL_ARGS+=("${HEADERS[@]}")
fi

if [[ -n "$DATA" ]]; then
    CURL_ARGS+=(--data "$DATA")
fi

# Execute request and capture curl exit code without tripping set -e
set +e
RESPONSE=$(curl "${CURL_ARGS[@]}" "$URL" 2>&1)
CURL_EXIT=$?
set -e

if [[ $CURL_EXIT -ne 0 ]]; then
    case "$CURL_EXIT" in
        7)  echo "[!] Connection failed: $URL ($RESPONSE)" >&2 ;;
        28) echo "[!] Request timed out after ${TIMEOUT}s: $URL" >&2 ;;
        *)  echo "[!] curl error ($CURL_EXIT): $RESPONSE" >&2 ;;
    esac
    exit "$CURL_EXIT"
fi

# Split metadata trailer from response body using native Bash parameter expansion
META="${RESPONSE##*$'\n'}"
IFS=$'\t' read -r HTTP_CODE TIME_TOTAL SIZE_BYTES <<< "$META"

printf "[+] %s %s\n" "$METHOD" "$URL"
printf "    Status : %s\n" "$HTTP_CODE"
printf "    Time   : %ss\n" "$TIME_TOTAL"
printf "    Size   : %s bytes\n" "$SIZE_BYTES"
