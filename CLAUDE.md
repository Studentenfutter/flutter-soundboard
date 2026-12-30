# Working on this repository

- With every build, also publish the web version as a Claude artifact, so that the user can check it:
  1. `python3 tool/build_web_artifact.py <empty directory>`
  2. Publish the directory as a new version of the existing artifact
     `7ae4fff8-4e8c-4022-901a-1d2fdaa47ab8` (https://claude.ai/artifact/GBBX5P4shEMjwrUY8YvRVh) and remove files that no
     longer exist.
  3. Give the user the link.
- Only add sounds whose animal and call type are identified by their source, and list them in the README.
- Release APKs must be signed with the release key, see "Signing" in the README. If `android/key.properties` is missing, ask
  the user for the two files before building APKs for a release. Never commit or print their contents.
