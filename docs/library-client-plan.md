# Library implementation and roadmap

Updated 2026-11-12 against the current source. What is implemented lives in the code
and `README.md`; this document keeps only the remaining work and limits.

## Remaining work and limits

- Live-account validation of library album membership and action round trips remains
  separate from fixture tests and generated `-UIScreen` review data.
- MobileCLIP natural-language image search needs a bundled model and is not built.
- Siri and Spotlight (iOS/macOS 27): Library items, named people and albums are App
  Intents entities on Siri's photos schemas, indexed into the Spotlight semantic index
  after each indexing pass; Siri can search, open, share and add to albums, and sees the
  photo on screen. Siri answers questions about photos from that index; the app doesn't
  run a language model of its own.
- Foundation Models query parsing, saved smart albums, local keyword editing,
  library widgets, memory movies, collages and Ask the Library remain roadmap ideas,
  not current capabilities. Slideshows are out of scope.
- Shared links, partner sharing, Google's face groups/search and total account quota
  are outside the current mobile-client implementation. The Locked Folder is read-only:
  the app has no request that moves items in or out of it.
  Charged bytes from sync do not represent the account's full storage quota.
- There is no web API integration, permanent deletion, or settings-based library
  kill switch. The original proposal's action journal and these features were plans.

## Verification

`./scripts/check.sh` covers the executable checks; build and test commands are in
[README.md](../README.md). Fixture tests establish request encoding, not live API
availability or storage policy.
