#!/bin/bash
# Builds the bundle Maven Central's Publisher API takes, at
# GravySDK/build/central-bundle.zip. Set ORG_GRADLE_PROJECT_signingInMemoryKey
# and ORG_GRADLE_PROJECT_signingInMemoryKeyPassword to sign it.
set -euo pipefail
cd "$(dirname "$0")/.."

VERSION=$(tr -d '[:space:]' < VERSION)
STAGING=GravySDK/build/staging-deploy
rm -rf "$STAGING" GravySDK/build/central-bundle.zip
./gradlew --no-daemon GravySDK:publishReleasePublicationToStagingRepository

DIR="$STAGING/com/gr4vy/gr4vy-android/$VERSION"
BASE="$DIR/gr4vy-android-$VERSION"
for FILE in "$BASE.aar" "$BASE.pom" "$BASE-sources.jar" "$BASE-javadoc.jar"; do
  for EXT in "" .asc .md5 .sha1; do
    if [ ! -f "$FILE$EXT" ]; then
      echo "::error::The bundle has no $(basename "$FILE$EXT")"
      exit 1
    fi
  done
done

(cd "$STAGING" && zip -qr ../central-bundle.zip com -x '*maven-metadata.xml*')
unzip -l GravySDK/build/central-bundle.zip
