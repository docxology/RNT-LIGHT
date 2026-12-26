# API index — RNT-LIGHT

## Lean theorem surface

| Root / module | Role |
| --- | --- |
| `RNT.lean` | Public import root for the library |
| `RNT/V2/Physics/StarOccupationRecurrence.lean` | Exact three-branch occupation recurrence and response table |
| `RNT/V2/Physics/StarRadialBridge.lean` | Coefficientwise bridge between physical center compliance and the finite radial family |
| `RNT/V2/Physics/StarRadialQuotient.lean` | Finite recurrence closure and reconstruction |
| `RNT/V2/Algebra/`, `Dynamics/`, `Examples/`, `Jet/`, `Oracle/` | Reusable response algebra, dynamics, examples, jet responses, and oracles |
| `RNTTest/PublicSurface.lean`, `RNTTest/V2/Axioms.lean` | Public theorem surface checks and axiom guards |
| `RNTLint.lean`, `Main.lean` | Lint driver and public-root check executable |

## Python scripts and artifacts

| Unit | Location | Role |
| --- | --- | --- |
| Release gate | `scripts/reproduce.py` | Runs the full pinned Lean/Python/C++ release gate |
| Lean surface audit | `scripts/check_lean_surface.py` | Fails on proof holes, project axioms, or audit-obscuring escapes |
| Provenance audit | `scripts/check_provenance.py` | Validates identity-free provenance and evidence digests |
| Documentation audit | `scripts/check_docs.py` | Validates README claims, links, examples, and artifacts |
| Static analysis | `scripts/check_static_analysis.py` | Aggregates Ruff, Pyright, actionlint, ShellCheck, JSON schema, and Lean checks |
| Statistics | `scripts/generate_stats.py` | Generates/checks `artifacts/release-stats-v1.json` |
| Response runners | `benchmarks/response_jet_reference.py`, `benchmarks/star/run_star_benchmark.py` | Deterministic binary64 reference and star-response benchmark runners |
| Artifact validators | `benchmarks/star/validate_star_artifact.py` | Replays committed star-response benchmark semantics |
