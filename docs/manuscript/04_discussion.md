# Discussion and limitations

The radial reduction is proved for the certified center-compliance observable;
it does not claim minimality for all representations or a reduction of the full
equilibrium to that dimension. Broader operator and observable families,
accelerator-specific implementations, and external novelty evaluation remain
research frontier items in `docs/RESEARCH_PROGRAM.md`.

The full Lean build requires a pinned Lean toolchain, Mathlib cache, and
network access for dependencies, while lightweight source, provenance,
statistics, and Python/C++ reference checks run offline. The repository's
documentation audit also expects a historical source commit that is absent
from the current imported checkout history, as documented in
`docs/verification.md`.
