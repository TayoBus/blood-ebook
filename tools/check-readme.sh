#!/bin/sh
# Fail unless the quickstart code between the markers in README.md
# matches examples/quickstart/main.blood byte for byte.
set -eu
README=${1:-README.md}
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(dirname "$SCRIPT_DIR")
MAIN="$ROOT/examples/quickstart/main.blood"
if ! grep -q '^<!-- quickstart:begin -->$' "$README"; then
    echo "check-readme: missing <!-- quickstart:begin --> marker in $README" >&2
    exit 1
fi
if ! grep -q '^<!-- quickstart:end -->$' "$README"; then
    echo "check-readme: missing <!-- quickstart:end --> marker in $README" >&2
    exit 1
fi
extracted=$(mktemp)
trap 'rm -f "$extracted"' EXIT
awk '
    /^<!-- quickstart:begin -->$/ { in_block = 1; next }
    /^<!-- quickstart:end -->$/ { in_block = 0 }
    in_block && !fence {
        if (/^```blood$/) { fence = 1 }
        next
    }
    in_block && fence {
        if (/^```$/) { fence = 0; next }
        print
    }
' "$README" > "$extracted"
if ! diff -u "$MAIN" "$extracted"; then
    echo "check-readme: quickstart code in $README differs from examples/quickstart/main.blood" >&2
    exit 1
fi
