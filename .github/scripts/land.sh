#!/usr/bin/env bash
# land.sh — land one validated bump on main with no human step, and close the
# bump pull requests it supersedes.
#
#   .github/scripts/land.sh <file> <name> <version>
#   .github/scripts/land.sh Formula/forge.rb forge 1.34.0
#   .github/scripts/land.sh Casks/reliant.rb Reliant 1.55.0
#
# Run it only after the workflow's validation passed: that validation is the
# review. The bump goes through a pull request, opened by github-actions[bot]
# (GH_TOKEN, the workflow's GITHUB_TOKEN), then approved and squash-merged by
# the Reliant GitHub App (APP_TOKEN). The tap's "main" ruleset is unchanged:
# the App is no bypass actor, so it can only approve a pull request somebody
# else opened, and a pull request a human opens still needs a human review.
#
# Without APP_TOKEN (the App's credentials are not set in this repository) the
# pull request is left open for a human, with a warning.
set -euo pipefail

[ $# -eq 3 ] || {
  echo "usage: $0 <file> <name> <version>" >&2
  exit 2
}
FILE="$1"
NAME="$2"
VERSION="$3"
PREFIX="update-$(echo "$NAME" | tr '[:upper:]' '[:lower:]')-"
BRANCH="${PREFIX}${VERSION}"
TITLE="Update ${NAME} to ${VERSION}"
RUN_URL="${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:-reliant-labs/homebrew-reliant}/actions/runs/${GITHUB_RUN_ID:-local}"

# Close every open bump pull request for this package at or below VERSION,
# except KEEP. Pull requests anyone but this workflow opened are never touched.
supersede() {
  local keep="$1" v n
  gh pr list --state open --limit 500 --json number,headRefName,author,isCrossRepository \
    --jq ".[] | select(.isCrossRepository | not)
               | select(.author.login == \"app/github-actions\" or .author.login == \"github-actions\")
               | select(.headRefName | startswith(\"${PREFIX}\"))
               | \"\(.headRefName | ltrimstr(\"${PREFIX}\")) \(.number)\"" |
    while read -r v n; do
      [ "$n" = "$keep" ] && continue
      echo "$v" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || continue
      [ "$(printf '%s\n%s\n' "$v" "$VERSION" | sort -V | tail -n1)" = "$VERSION" ] || continue
      gh pr close "$n" --delete-branch \
        --comment "Superseded: ${NAME} ${VERSION} is landing on main (${RUN_URL})."
      echo "closed #$n (${NAME} ${v})"
    done
}

if git diff --quiet -- "$FILE"; then
  echo "$FILE already installs ${NAME} ${VERSION}; nothing to land"
  supersede ""
  exit 0
fi

git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git checkout -B "$BRANCH"
git add "$FILE"
git commit -m "$TITLE"
# A re-run for the same version replaces its branch.
git push --force -u origin "$BRANCH"
SHA="$(git rev-parse HEAD)"

PR="$(gh pr list --head "$BRANCH" --state open --json number --jq '.[0].number // empty')"
if [ -z "$PR" ]; then
  gh pr create --base main --head "$BRANCH" --title "$TITLE" \
    --body "Automated update of ${NAME} to ${VERSION}. Validated by [this run](${RUN_URL}) before it opened; the Reliant App lands it."
  PR="$(gh pr list --head "$BRANCH" --state open --json number --jq '.[0].number')"
fi
echo "pull request #$PR at $SHA"

supersede "$PR"

if [ -z "${APP_TOKEN:-}" ]; then
  echo "::warning::#$PR needs a human approval: set the RELIANT_APP_CLIENT_ID variable and the RELIANT_APP_PRIVATE_KEY secret so the Reliant App lands bumps"
  exit 0
fi
GH_TOKEN="$APP_TOKEN" gh pr review "$PR" --approve --body "Validated by ${RUN_URL}."
GH_TOKEN="$APP_TOKEN" gh pr merge "$PR" --squash --delete-branch --match-head-commit "$SHA"
echo "landed #$PR: ${TITLE}"
