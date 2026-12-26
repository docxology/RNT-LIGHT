# Results and artifacts

The machine-checked result establishes the finite recurrence closure and
coefficientwise reconstruction of the center-compliance response family, plus
the exact dimension laws and unbounded coordinate ratios as `n` grows. For
`n = 17`, the proved counts are 17,179,869,184 direct tensor words, 1,140
invariant output coefficients, and 171 sufficient radial values.

Executable artifacts record schema-checked deterministic reference runs,
exact rational checks for small `n`, a compiled C++ same-output path, and a
recorded timing observation covering `n = 4..11`. These artifacts record
sources, schema hashes, and acceptance gates; they are replayed by
`tests/reference/`. Claims and evidence classes are itemized in the README
claim ledger and `docs/TECHNICAL_VALIDATION.md`.
