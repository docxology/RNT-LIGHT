# AGENTS.md — RNT-LIGHT

Working rules for human and AI contributors.

- Follow [docs/repository-standard.md](docs/repository-standard.md) and keep
  `docs/`, `docs/manuscript/`, `docs/api/`, tests, CI, and version metadata in sync.
- Never hand-edit generated artifacts; regenerate from their producers
  (`scripts/generate_stats.py --write`) and keep provenance digests updated
  through the recorded evidence contract.
- Keep version `0.1.0` consistent across `pyproject.toml`, `CITATION.cff`,
  `CHANGELOG.md`, and `docs/manuscript/config.yaml`.
- Do not introduce proof holes, project axioms, `sorry`, or unsafe Lean escapes;
  preserve the pinned Lean/Mathlib environment and fail-closed checks.
- No force-push, no moving tags, no secrets in tracked files, no bypassing
  failing gates.
- Verify with the commands in [docs/verification.md](docs/verification.md).
