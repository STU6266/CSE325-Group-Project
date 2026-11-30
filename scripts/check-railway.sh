#!/usr/bin/env bash
# W06: non-destructive public smoke test for the hosted Reading Tracker.
# Usage: bash scripts/check-railway.sh [https://your-app.example]
set -euo pipefail

BASE_URL="${1:-https://cse325-group-project-production.up.railway.app}"
BASE_URL="${BASE_URL%/}"

if [[ "$BASE_URL" != https://* ]]; then
    echo "ERROR: Please use an HTTPS application URL." >&2
    exit 2
fi

if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is required." >&2
    exit 2
fi

check() {
    local label="$1"
    local path="$2"
    local expected_type="$3"
    local response status content_type

    if ! response="$(curl --silent --show-error --location --max-time 25 \
        --output /dev/null --write-out '%{http_code}|%{content_type}' \
        -- "${BASE_URL}${path}")"; then
        echo "FAIL: ${label} (connection error)"
        return 1
    fi

    status="${response%%|*}"
    content_type="${response#*|}"

    if [[ "$status" != "200" || "$content_type" != *"$expected_type"* ]]; then
        echo "FAIL: ${label} (HTTP ${status}, Content-Type: ${content_type})"
        return 1
    fi

    echo "PASS: ${label}"
}

failed=0
check "Home page" "/" "html" || failed=1
check "Login page" "/Account/Login" "html" || failed=1
check "Blazor interactive script" "/_framework/blazor.web.js" "javascript" || failed=1

echo
if [[ "$failed" -eq 0 ]]; then
    echo "Public smoke checks passed."
else
    echo "Some public smoke checks failed. Review the Railway deployment and logs."
fi
echo "Manual checks still required: two-user isolation, book CRUD, filters, and persistence after redeploy."
exit "$failed"
