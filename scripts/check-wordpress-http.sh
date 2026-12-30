#!/usr/bin/env bash
set -euo pipefail

URL="${1:?Usage: bash scripts/check-wordpress-http.sh http://HOST}"
STATUS="$(curl --silent --show-error --output /dev/null --write-out '%{http_code}' "${URL}")"

if [[ "${STATUS}" =~ ^[23][0-9][0-9]$ ]]; then
  echo "WordPress endpoint responded with HTTP ${STATUS}: ${URL}"
else
  echo "Unexpected HTTP status ${STATUS}: ${URL}" >&2
  exit 1
fi
