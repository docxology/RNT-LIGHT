# Methods

The formal development defines the local hyper-dual response algebra and its
tensor powers, proves equivariance of the star operator and invariance of the
load and observable, and constructs the occupation and radial quotients. It
then proves coefficientwise agreement between the physical center-compliance
coefficients and the radial recurrence for every finite branch count `n`.

The executable validation layer uses deterministic Python runners with a
pinned schema and binary64 encodings, alongside a C++ implementation of the
same recurrence, exact rational oracles, negative controls, and committed
semantic validation artifacts. Verification commands and environment pinning
are recorded in `docs/verification.md` and `docs/TECHNICAL_VALIDATION.md`.
