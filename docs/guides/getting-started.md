# Getting started

Exact mixed responses through proved computational reduction: Lean 4 formalization of the star-network center-compliance response family and its finite radial reduction.

## Repository layout

- `RNT/`, `RNT.lean` — Lean 4 library and public import root.
- `RNTTest/` — Lean regression tests and axiom guards.
- `benchmarks/`, `artifacts/` — deterministic reference runners and recorded evidence artifacts.
- `scripts/` — source, documentation, provenance, and static-analysis checks.
- `tests/reference/` — Python standard-library mutation and reference tests.

## Local checks

```bash
python -m unittest discover -s tests/reference
python scripts/check_lean_surface.py
python scripts/check_provenance.py
python scripts/generate_stats.py --check
```

For the full Lean gate see [../verification.md](../verification.md) and the
repository `Makefile`-free one-command entry point
`.venv/bin/python scripts/reproduce.py`.
