#!/bin/sh
# The Dockerfile FROM node tag is the one exact Node version: Dependabot bumps it, and CI installs the same
# version (in GitHub Actions the script writes it to $GITHUB_OUTPUT as "version" for actions/setup-node).
# .nvmrc names only its major, and engines.node and devEngines.runtime.version allow "^<major>", so a Dependabot
# patch or minor bump of the FROM line needs no other edit. Fails when the FROM tags differ or a major disagrees.
set -eu
cd "$(dirname "$0")/.."

status=0
fail() { echo "$1" >&2; status=1; }

# The image field of every FROM instruction: the first word after FROM that is not a --flag.
# A line continuation in a FROM instruction is not supported and fails.
[ -f Dockerfile ] || { echo "Dockerfile not found" >&2; exit 1; }
grep -Eiq '^[[:space:]]*FROM[[:space:]].*\\$' Dockerfile && fail "Dockerfile: a FROM line continues on the next line"
images=$(awk 'toupper($1) == "FROM" { for (i = 2; i <= NF; i++) if ($i !~ /^--/) { print $i; break } }' Dockerfile)
froms=""
for img in $images; do
  case "$img" in
    node|*/node|node@*|*/node@*) fail "Dockerfile: FROM $img has no version tag" ;;
    node:*|*/node:*)
      v=${img##*/}; v=${v#node:}; v=${v%%[-@]*}
      case "$v" in
        ''|*[!0-9.]*|.*|*.|*..*) fail "Dockerfile: FROM $img has no exact version such as 24.22.1"; v=none ;;
      esac
      [ "$(printf '%s' "$v" | tr -cd . | wc -c)" -eq 2 ] || { fail "Dockerfile: FROM $img has no exact version such as 24.22.1"; v=none; }
      froms="$froms $v" ;;
  esac
done
[ -n "$froms" ] || { echo "Dockerfile: no 'FROM node:<version>' line" >&2; exit 1; }
set -- $froms
want=$1
for v in $froms; do
  [ "$v" = "$want" ] || fail "Dockerfile FROM node:$v, another FROM is node:$want"
done
major=${want%%.*}

# One line, with an optional trailing newline or CRLF and nothing else.
nvmrc=$(tr -d '\r' < .nvmrc)
[ "$nvmrc" = "$major" ] || fail ".nvmrc is '$nvmrc', want '$major' (the major of Dockerfile FROM node:$want)"
engines=$(node -p 'require("./package.json").engines?.node ?? ""')
[ "$engines" = "^$major" ] || fail "engines.node is '$engines', want '^$major'"
dev=$(node -p 'require("./package.json").devEngines?.runtime?.version ?? ""')
[ "$dev" = "^$major" ] || fail "devEngines.runtime.version is '$dev', want '^$major'"

[ "$status" -eq 0 ] || exit "$status"
[ -z "${GITHUB_OUTPUT:-}" ] || echo "version=$want" >> "$GITHUB_OUTPUT"
echo "Node $want in the image and CI, Node $major everywhere else"
