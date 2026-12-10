# AGENTS.md

How to work in this repository.

## What this is

The Homebrew tap of OpenFjord: one formula for each command-line tool, in
`Formula/`. Users install from it with `brew install openfjord/tap/<tool>`.
There is no CI, so a push to `main` reaches users at once.

| Formula | Tool |
|---|---|
| `Formula/of-lang.rb` | [`of-lang`](https://github.com/openfjord/of-lang), built from source with Go |

## Updating a formula for a release

1. Set `url` to the source archive of the new tag, such as
   `https://github.com/openfjord/of-lang/archive/refs/tags/v0.4.0.tar.gz`.
2. Set `sha256` to the checksum of that archive:

   ```bash
   curl -sL <url> | shasum -a 256
   ```

3. Make sure the `test do` block still passes against the new version. It
   runs the tool on a small package, so a change to the language can break
   it. Run the same commands with a build of the new version.
4. Commit as `Update <tool>: release X.Y.Z`, and push.
5. Users get the release after `brew update`, which fetches the tap. Until
   then, `brew info` and `brew upgrade` still offer the version before it.

## Adding a tool

Add `Formula/<tool>.rb`, a row to the table above, and a row to the table in
`README.md`.
