# Outer-arc signed floor: why the square-error input is GRH-hard

Task family: `wide-arc-signed-remainder` (Movan Goldbach desk).
The far-outer task `L-goldbach-cut-ef83580acdbf0d5466265099` is currently
`cut_inactive`; the registered sibling `L-goldbach-wide-remainder-outer-floor`
returns `no_available_gap`.

## Reduction already kernel-checked

The five research modules `OuterArcFourier`, `OuterArcShell`, `OuterArcPrincipal`,
`OuterArcError`, `OuterArcMixed` compile with Lean 4.36.0 + Mathlib fc4f59e and
contain:

- `outer_integral_eq` / `frozen_goal_iff`: the frozen `+-εn` floor is equivalent to
  a lower bound for `weightedKernelSum`.
- `principalShell_floor`: the discrete principal term is `≥ -εn` eventually.
- `eventually_mixed_bound`: the mixed term is `o(n)` (even without assuming `n` even).
- `eventual_square_decomposition`:
  `weightedKernelSum n = principalShell n + 2 Re cellSum(mixed) + Re cellSum(squareError)`.
- `frozen_of_square_error_floor`: the only remaining input is

  ```lean
  ∀ ε > 0, ∀ᶠ n, Even n →
    -(ε * n) ≤ (cellSum n (squareError n)).re
  ```

All six theorems have axioms `[propext, Classical.choice, Quot.sound]` only.

## Why the remaining input is not unconditional here

`cellSum` sums the annuli `Q < q ≤ U`, radii `Q n^(1/6)/(qn)` to `H/(qn)`, with
`Q = log₂(n+2)²`, `U = ⌊n^(1/3)⌋`, `H = 256 U Q`.  On these annuli the error is
`E = S - M`, `M = (μ(q)/φ(q)) D_n`.

- The module `FrontierGrhMediumZones` (private theorem `eventual_cell_l2`,
  around line 10288) proves, **under GRH**, the `L²` bound
  `Σ_{q≤U,a} ∫_{cell} ‖S - M‖² ≤ n^(5/6) = o(n)`; the cells contain the annuli
  above, so GRH gives the required square-error floor.
- Without GRH the pure `L²` estimate is short by `n^(1/3)`: for fixed `q`,
  `Σ_a ∫ |E|² ≍ n²/q · H/n = nH/q`, and summing over
  `Q < q ≤ U` gives `≍ nH log(U/Q) ≍ n^(4/3) log³ n`.
- The trusted index `verified-imports.json` has no module for a full-Dirichlet
  `7/8` zero-free half-plane (`SevenEighths`, `ZeroFree`, `QuasiRH`, `LFunction`
  all absent).  The desk discussions #6069 and #6517 reach the same conclusion:
  the sign main term needs a zero-free input; `L²` cannot supply it.

Conclusion: the reduction is complete, but the last input is a conditional
(GRH/7/8) analytic estimate, not an unconditional theorem available in the
trusted snapshot.
