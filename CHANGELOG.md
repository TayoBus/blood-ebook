# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-12-31

### Added

- Initial public release. Pre-alpha: no API compatibility is
  guaranteed before Blood 1.0, and 0.x releases may change at any
  time, including breaking changes.
- `epub.book`: open EPUBs from bytes (`open`, `open_with`,
  `open_index`, `chapter_at`, `resource_at`) and read one raw ZIP
  entry directly (`raw_entry`). DRM-locked books are refused.
- `epub.book` covers metadata, contents, landmarks, printed pages,
  chapters with narration, resources, and CBZ archives (ZIPs without
  a container).
- `epub.search`: full-text search (`in_book`) and passage
  anchoring (`anchor`), case- and accent-insensitive.
- `epub.locations`: regular places every 1500 characters
  (`list`) and percent-to-place / place-to-percent conversion
  (`locate`).
- `epub.cfi`: parse, compare, and spell EPUB CFI place names,
  including ranges; temporal and spatial offsets are refused.
- `epub.fonts`: read `encryption.xml` (`parse_scrambled`) and
  undo IDPF and Adobe font scrambles (`unscramble`).

[0.1.0]: https://github.com/rezhajulio/blood-ebook/releases/tag/v0.1.0
