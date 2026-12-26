# Contributing to RNT-LIGHT

1. Read [AGENTS.md](AGENTS.md) and [docs/repository-standard.md](docs/repository-standard.md).
2. Create a focused branch from `main`.
3. Keep Lean sources, documentation, manuscript, provenance artifacts, tests,
   and `CHANGELOG.md` in sync.
4. Run the lightweight checks in [docs/verification.md](docs/verification.md);
   for Lean changes also run the full release gate when the pinned toolchain
   and Mathlib cache are available.
5. Open a pull request with problem, change, and validation evidence. Required
   CI checks must pass; do not bypass gates.
