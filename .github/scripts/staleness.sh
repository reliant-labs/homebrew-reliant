#!/usr/bin/env bash
# staleness.sh — fail, and open or update an issue, when this tap installs an
# older version than the newest release for longer than a grace period.
#
#   .github/scripts/staleness.sh <name> <tap version> <latest version> <behind since (ISO 8601)> <grace hours> [<issue title>]
#
# <behind since> is when the tap started falling behind: the publish time of the
# oldest release newer than the tap (behind-since.sh), NOT the latest release's.
# Products that release several times a day always have a latest release younger
# than any grace period, so measuring from it let the tap sit a month behind
# with every check green (1.9.0 vs 1.52.2, 2026-12-03).
#
# Caught up: closes the open issue, if any. Behind within the grace period: a
# notice (a release takes minutes to sign and publish). Behind past it: one issue
# per package, titled "<name> on Homebrew is behind its latest release" unless a
# title is given, opened once and commented on once per release it falls behind,
# and a failing job. Each caller that compares against a different source of
# "latest" passes its own title, so two checks never close each other's issue.
set -euo pipefail

[ $# -eq 5 ] || [ $# -eq 6 ] || {
  echo "usage: $0 <name> <tap version> <latest version> <behind since> <grace hours> [<issue title>]" >&2
  exit 2
}
NAME="$1"
HAVE="$2"
LATEST="$3"
BEHIND_SINCE="$4"
GRACE_HOURS="$5"
TITLE="${6:-$NAME on Homebrew is behind its latest release}"
RUN_URL="${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:-reliant-labs/homebrew-reliant}/actions/runs/${GITHUB_RUN_ID:-local}"

open_issue() {
  gh issue list --state open --search "in:title \"$TITLE\"" --json number,title \
    --jq ".[] | select(.title == \"$TITLE\") | .number" | head -n1
}

if [ -z "$LATEST" ]; then
  echo "::error::could not resolve the latest $NAME release" >&2
  exit 1
fi

if [ "$HAVE" = "$LATEST" ] ||
  [ "$(printf '%s\n%s\n' "$HAVE" "$LATEST" | sort -V | tail -n1)" = "$HAVE" ]; then
  echo "$NAME: the tap installs $HAVE; the latest release is $LATEST"
  n="$(open_issue || true)"
  if [ -n "$n" ]; then
    gh issue close "$n" --comment "Caught up: the tap installs $NAME $HAVE, the latest release ($RUN_URL)."
  fi
  exit 0
fi

since="$(date -u -d "$BEHIND_SINCE" +%s 2>/dev/null || date -u -j -f '%Y-%m-%dT%H:%M:%SZ' "${BEHIND_SINCE%.*}Z" +%s)"
age_s=$(($(date -u +%s) - since))
age_h=$((age_s / 3600))
if [ "$age_s" -lt $((GRACE_HOURS * 3600)) ]; then
  echo "::notice::$NAME: the tap installs ${HAVE:-nothing} and the latest release is $LATEST; behind for ${age_h}h (since $BEHIND_SINCE), within the ${GRACE_HOURS}h grace period"
  exit 0
fi

msg="The tap installs $NAME ${HAVE:-(none)}, but the latest release is $LATEST; the tap has been behind for ${age_h}h (since $BEHIND_SINCE), past the ${GRACE_HOURS}h grace period.

\`brew install\` hands users the old version until this is fixed. Raised by $RUN_URL; the latest runs of update-cask.yml / update-forge-formula.yml say why the bump did not land.

To retry by hand: \`gh workflow run <the update workflow> --repo ${GITHUB_REPOSITORY:-reliant-labs/homebrew-reliant} -f version=$LATEST\`. A bump that lands only as a pull request means the deploy key is missing or refused (README, \"Automation\")."
n="$(open_issue || true)"
if [ -n "$n" ]; then
  # One comment per release it falls behind, not one per scheduled run.
  if ! gh issue view "$n" --json body,comments --jq '([.body] + [.comments[].body]) | join("\n")' |
    grep -qF "but the latest release is $LATEST;"; then
    gh issue comment "$n" --body "$msg"
  fi
else
  gh issue create --title "$TITLE" --body "$msg"
fi
echo "::error::$NAME on Homebrew is ${HAVE:-(unreadable)}; the latest release is $LATEST, and the tap has been behind for ${age_h}h (since $BEHIND_SINCE)" >&2
exit 1
