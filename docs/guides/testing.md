# Testing

RNT-LIGHT has two test layers:

1. **Lean regression suite** (`RNTTest/`, including `RNTTest/V2/Axioms.lean`
   axiom guards), run by `lake test` and the pinned `scripts/reproduce.py`
   gate.
2. **Python/C++ reference tests** under `tests/reference/`, run with:

   ```bash
   python -m unittest discover -s tests/reference
   ```

The reference tests use crafted temporary files, mutation cases, and
deterministic benchmark runs; they do not mock the behavior under test.
`.github/workflows/python-reference.yml` runs the lightweight reference tests,
surface/provenance/statistics checks, and manuscript-source validation without
requiring Mathlib. `.github/workflows/lean.yml` runs the full Lean gate when
Mathlib cache access is available.
