#!/usr/bin/env bash
# behind-since.sh — print when a tap at <tap version> started falling behind:
# the publish time (ISO 8601) of the OLDEST GitHub release newer than it.
#
#   .github/scripts/behind-since.sh <owner/repo> <tap version>
#
# Why not the latest release's time: Reliant and forge release several times a
# day, so the latest release is nearly always younger than any grace period, and
# a tap a month behind would never look stale. The clock starts at the first
# release the tap is missing and does not reset when another one ships.
#
# Prints nothing when the tap is current. With no readable tap version, prints
# the oldest stable release's time (the tap is as behind as it can be).
# Drafts, prereleases and tags that are not X.Y.Z are ignored, as they are
# never published to Homebrew.
set -euo pipefail

[ $# -eq 2 ] || {
  echo "usage: $0 <owner/repo> <tap version>" >&2
  exit 2
}
REPO="$1"
HAVE="${2#v}"

releases="$(gh api --paginate "repos/$REPO/releases?per_page=100" \
  --jq '.[] | select((.draft or .prerelease) | not) | "\(.tag_name | ltrimstr("v")) \(.published_at)"' |
  grep -E '^[0-9]+\.[0-9]+\.[0-9]+ ' | sort -V || true)"

while read -r version published_at; do
  [ -n "$version" ] || continue
  if [ -z "$HAVE" ] ||
    { [ "$version" != "$HAVE" ] && [ "$(printf '%s\n%s\n' "$version" "$HAVE" | sort -V | tail -n1)" = "$version" ]; }; then
    echo "$published_at"
    exit 0
  fi
done <<<"$releases"
