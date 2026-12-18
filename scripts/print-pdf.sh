#!/usr/bin/env bash
#
# Print the CV to PDF with headless Chrome, using the print stylesheet.
#
# Builds the site for localhost and serves it, as the asset links are
# absolute and would otherwise load the live site's CSS.
#
# Usage: scripts/print-pdf.sh <output.pdf>
# Set CHROME to the Chrome binary if it isn't google-chrome or in the default
# macOS location.

set -euo pipefail

output=$(realpath "$1")
port=8317
site=$(mktemp -d)
profile=$(mktemp -d)

if [ -z "${CHROME:-}" ]; then
  if command -v google-chrome > /dev/null; then
    CHROME=google-chrome
  else
    CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
  fi
fi

hugo --quiet --noBuildLock --baseURL "http://localhost:${port}/" --destination "$site"

python3 -m http.server "$port" --bind 127.0.0.1 --directory "$site" > /dev/null 2>&1 &
server=$!
trap 'kill "$server"; rm -rf "$site" "$profile"' EXIT

until curl -s -o /dev/null "http://localhost:${port}/"; do
  sleep 0.2
done

# The virtual time budget lets web fonts load and the skill bars finish
# animating before printing
"$CHROME" --headless=new --disable-gpu --no-first-run \
  --user-data-dir="$profile" \
  --no-pdf-header-footer \
  --virtual-time-budget=10000 \
  --print-to-pdf="$output" \
  "http://localhost:${port}/" 2> /dev/null

test -s "$output"
echo "Printed $output"
