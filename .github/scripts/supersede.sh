#!/usr/bin/env bash
# supersede.sh — close the automated bump pull requests that can no longer land.
#
#   .github/scripts/supersede.sh formula|cask
#
# A bump that could not be pushed to main falls back to a pull request
# (publish.sh). Before this script, every release added one and none was ever
# closed: by 2026-12-03 79 of them were open, the newest for Reliant 1.52.2 and
# the oldest for 1.9.x, while main still installed 1.9.0.
#
# Of the open pull requests this tap's workflows opened for one package
# (head branch update-forge-X.Y.Z or update-reliant-X.Y.Z, author
# github-actions), it closes, and deletes the branch of:
#   - every one whose version main already installs, or a newer one;
#   - every one older than the newest such pull request, which supersedes it.
# So at most one stays open: the newest, the one a human would approve.
# Pull requests anyone else opened are never touched.
#
# SUPERSEDE_DRY_RUN=true prints what it would close and closes nothing.
set -euo pipefail

case "${1:-}" in
  formula) PREFIX="update-forge-" ;;
  cask) PREFIX="update-reliant-" ;;
  *)
    echo "usage: $0 formula|cask" >&2
    exit 2
    ;;
esac
KIND="$1"
HERE="$(cd "$(dirname "$0")" && pwd)"
RUN_URL="${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:-reliant-labs/homebrew-reliant}/actions/runs/${GITHUB_RUN_ID:-local}"

# newer_or_equal A B: A >= B as versions.
newer_or_equal() {
  [ "$(printf '%s\n%s\n' "$1" "$2" | sort -V | tail -n1)" = "$1" ]
}

git fetch --quiet origin main
ON_MAIN="$("$HERE/tap-version.sh" "$KIND" origin/main || true)"

# "<version> <number>" per open automated pull request, oldest version first.
prs="$(gh pr list --state open --limit 500 \
  --json number,headRefName,isCrossRepository,author \
  --jq ".[] | select(.isCrossRepository | not)
             | select(.author.login == \"app/github-actions\" or .author.login == \"github-actions\")
             | select(.headRefName | test(\"^${PREFIX}[0-9]+\\\\.[0-9]+\\\\.[0-9]+\$\"))
             | \"\(.headRefName | ltrimstr(\"${PREFIX}\")) \(.number)\"" |
  sort -V)"
if [ -z "$prs" ]; then
  echo "no automated $KIND pull requests are open"
  exit 0
fi
newest="$(tail -n1 <<<"$prs")"
newest_version="${newest% *}"
newest_number="${newest#* }"
echo "main installs $KIND ${ON_MAIN:-(unreadable)}; open automated pull requests: $(wc -l <<<"$prs"), newest #$newest_number ($newest_version)"

closed=0
while read -r version number; do
  if [ -n "$ON_MAIN" ] && newer_or_equal "$ON_MAIN" "$version"; then
    why="main already installs $ON_MAIN, so this bump to $version is obsolete."
  elif [ "$number" != "$newest_number" ]; then
    why="superseded by #$newest_number, the bump to $newest_version."
  else
    continue
  fi
  if [ "${SUPERSEDE_DRY_RUN:-false}" = "true" ]; then
    echo "would close #$number ($version): $why"
    continue
  fi
  gh pr close "$number" --delete-branch --comment "Closed automatically: $why ($RUN_URL)"
  echo "closed #$number ($version): $why"
  closed=$((closed + 1))
done <<<"$prs"
echo "closed $closed automated $KIND pull request(s)"
