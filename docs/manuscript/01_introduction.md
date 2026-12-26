# Introduction

Consider an exchangeable star network with a center and `n` branches, each
branch carrying an edge stiffness and a leaf-to-ground stiffness. A unit load
at the center produces a center displacement (center compliance) whose mixed
responses record how simultaneous parameter changes affect the observable.

The repository proves that for the center-compliance observable, permutation
symmetry reduces the direct tensor carrier of dimension `4^n` to occupation
coordinates and then to a smaller sufficient radial coefficient family. The
result is established in Lean against pinned toolchain and Mathlib revisions,
with executable checks of exact rational small cases and binary64 reference
implementations. The contribution is an exact reduction for the named
observable; the repository does not claim a general nonlinear prediction for
arbitrary finite parameter changes or novelty beyond the scoped prior-art
review.
