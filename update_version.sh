#!/bin/bash
# Sets the version the Release workflow ships next. See RELEASE.md.
# Usage: ./update_version.sh 2.2.1
set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 <new_version>"
    echo "Example: $0 2.2.1"
    exit 1
fi

NEW_VERSION=$1
ID='(0|[1-9][0-9]*|[0-9]*[A-Za-z-][0-9A-Za-z-]*)'
SEMVER="^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-$ID(\.$ID)*)?\$"
if [[ ! $NEW_VERSION =~ $SEMVER ]]; then
    echo "Error: version must be X.Y.Z or X.Y.Z-label (e.g. 2.2.1 or 2.3.0-beta.1)"
    exit 1
fi

cd "$(dirname "$0")"
echo "$NEW_VERSION" > VERSION
# shields.io reads "-" as a separator, so a prerelease badge needs "--".
BADGE=${NEW_VERSION//-/--}
perl -pi -e "s/(img\.shields\.io\/badge\/Version-).*?(-yellowgreen)/\${1}$BADGE\${2}/" README.md
perl -pi -e "s/(com\.gr4vy:gr4vy-android:)[^']+/\${1}$NEW_VERSION/; s/(com\.github\.gr4vy:gr4vy-android:v)[^']+/\${1}$NEW_VERSION/" README.md

# Start the changelog section, unless it's there already
if ! awk -v v="$NEW_VERSION" '$1 == "##" && $2 == v { found = 1 } END { exit !found }' CHANGELOG.md; then
    awk -v h="## $NEW_VERSION - $(date +%Y-%m-%d)" '!done && /^## / { print h "\n"; done = 1 } { print }' CHANGELOG.md > CHANGELOG.md.tmp
    mv CHANGELOG.md.tmp CHANGELOG.md
fi

echo "Version set to $NEW_VERSION in VERSION and README.md."
echo "Next: write the $NEW_VERSION entries in CHANGELOG.md (the release stops without them), merge it in a PR, then approve the Release run that starts once CI passes on main."
