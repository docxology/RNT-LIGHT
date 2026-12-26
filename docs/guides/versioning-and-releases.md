# Versioning and releases

RNT-LIGHT uses Semantic Versioning for this repository-standard release line.
The version is consistent across:

- `pyproject.toml` → `[project].version`
- `CITATION.cff` → `version`
- `CHANGELOG.md` → newest released heading
- `docs/manuscript/config.yaml` → `paper.version`

Current version: `0.1.0`.

The Lean theorem surface is additionally pinned by `lean-toolchain` and
`lake-manifest.json`; `scripts/reproduce.py` rejects toolchain or Mathlib drift.
Before release, run the verification commands in [../verification.md](../verification.md),
update `CHANGELOG.md` and `docs/releases/`, and never move or delete tags.
