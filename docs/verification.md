# Verification — RNT-LIGHT

RNT-LIGHT is a Lean 4 project with an independent Python/C++ executable
validation surface. Run commands from a clean checkout using Python 3.10+.

## ## Lightweight deterministic checks (no Lean toolchain required)

```bash
python -m unittest \
  tests/reference/test_provenance.py \
  tests/reference/test_release_integrity.py \
  tests/reference/test_static_analysis.py \
  tests/reference/test_response_jet.py \
  tests/reference/test_star_response.py
python scripts/check_lean_surface.py
python scripts/check_provenance.py
python scripts/generate_stats.py --check
```

These check source-level Lean proof-hole/axiom escapes, the identity-free
provenance ledger, generated release statistics, and the reference response
artifacts. The reference test modules run the deterministic Python response
runner and the C++ smoke benchmark (requires a C++ compiler). `test_docs_claims.py`
and `test_star_artifact.py` additionally replay the historical source commit
recorded in artifact metadata; they fail on this imported checkout history for
the same missing-commit reason documented below.

## Full Lean release gate

With `elan`/`lake` installed and Mathlib dependencies fetched:

```bash
python -m venv .venv && .venv/bin/pip install -r requirements-lint.txt
.venv/bin/python scripts/bootstrap_lint_tools.py
lake exe cache get
.venv/bin/python scripts/reproduce.py --require-clean
```

The full gate builds the default Lean library and public executable, runs the
Lean regression suite and linters, and runs the Python static-analysis,
reference-test, surface, provenance, statistics, and documentation audits.
`scripts/reproduce.py` pins Lean `v4.21.0-rc3` and Mathlib commit
`48cebe313b2cc4203ff3f01ccaa171dc6197a528`.

## Manuscript and compliance checks

```bash
python - <<'PY'
from pathlib import Path
import yaml
root = Path("docs/manuscript")
cfg = yaml.safe_load((root / "config.yaml").read_text())
for rel in cfg["files"]:
    p = root / rel
    assert p.is_file() and p.stat().st_size > 0, rel
print("manuscript sources OK:", len(cfg["files"]))
PY
```

## Known environment limitation

`scripts/check_docs.py` replays the historical source commit
`2e42383466e7dab1bc3e7435f5fb5dd62fabd6e7` recorded in the star-response
artifact metadata. The current docxology/RNT-LIGHT checkout history does not
contain that commit, so `scripts/check_docs.py` refuses with
`git provenance replay failed: cat-file -e ...` on this checkout before any
documentation checks run. This is a pre-existing checkout-history limitation,
not a documentation claim failure; the remaining lightweight checks above pass.
