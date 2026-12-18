# Releasing gr4vy-android

A release publishes `com.gr4vy:gr4vy-android` to Maven Central, tags the commit
`v<version>`, and publishes a GitHub release with the AAR and the version's
`CHANGELOG.md` section as its notes. JitPack builds the
same tag, so `com.github.gr4vy:gr4vy-android:v<version>` keeps working.

1. Bump the version on a branch:

   ```sh
   ./update_version.sh 2.2.2
   ```

   This updates `VERSION` and the install examples in `README.md`, and starts
   a `2.2.2` section in `CHANGELOG.md`.

   Then write the 2.2.2 entries in `CHANGELOG.md`, under `Breaking changes`,
   `Added`, `Changed` or `Fixed`. The release stops without them, and they
   become the release notes.

2. Open a pull request and merge it when CI passes.

3. CI on `main` starts the `Release` workflow. It checks the version and the
   changelog, waits for approval in the `release-manual` environment, and posts a request in
   #sdk-updates.

4. Approve the run. The workflow signs and uploads the bundle to Maven Central,
   waits until it is published, then the gr4vy-sdk-release App tags the commit
   and publishes the GitHub release. The result goes to #sdk-updates.

A merge that doesn't change `VERSION` doesn't release.

If a release fails, open its run and click **Re-run failed jobs**. The upload
is skipped when the version is already on Maven Central, so a re-run finishes
the tag and the GitHub release. If the release failed before the upload, you
can also run the `Release` workflow on `main` from the Actions tab.

Only the gr4vy-sdk-release App can create tags. A tag ruleset enforces this.
