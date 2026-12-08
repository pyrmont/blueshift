# Changelog

Each release lists what changed since the release before it. The changes made
since the most recent release are under Unreleased.

## Unreleased

## 0.1.1 (2026-12-08)

- The pre-built executables target a baseline CPU rather than the build
  machine's CPU, so they run on CPUs without AVX-512 or SVE. The Linux
  executables are statically linked against musl and no longer need glibc.

## 0.1.0 (2026-11-13)

- Initial release. `blues` fetches a user's Bluesky posts, converts them to
  Markdown files with YAML frontmatter and uploads them to a GitHub
  repository. It skips replies, posts beginning with '@' and, unless the
  configuration includes them, reposts and quote posts. The configuration is
  an EDN file, `config.edn` by default, which records when posts were last
  fetched so that each run uploads only new posts.
- Pre-built executables are available for macOS (aarch64) and Linux (aarch64
  and x86-64), and through a Homebrew formula. They include the Wattle runtime
  and need no other programs.
