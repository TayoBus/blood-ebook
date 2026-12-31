#!/bin/sh
# Build and run the quickstart from a separate project that depends on
# this repository's HEAD through Git. Rules that apply only to fetched
# packages (such as which namespaces they may declare) fail here.
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
NAME=$(sed -n 's/^ *name: "\(.*\)"$/\1/p' "$ROOT/package.blood" | head -n 1)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q "$ROOT" "$tmp/src"
git -C "$tmp/src" tag consumer-check
mkdir "$tmp/consumer"
cd "$tmp/consumer"
blood new . >/dev/null
blood pkg add "file://$tmp/src" --tag consumer-check --name "$NAME" >/dev/null
sed 's/^namespace quickstart$/namespace consumer/' \
    "$ROOT/examples/quickstart/main.blood" >main.blood
blood check
blood run consumer.main -- "$ROOT/examples/quickstart/sample.epub" garden
