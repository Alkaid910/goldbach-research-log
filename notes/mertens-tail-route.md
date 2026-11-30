# Mertens tail task `L-goldbach-cut-f76b5d…`

The task is Johnston–Starichkova (arXiv:2208.01229, Lemma 3.2), the explicit
two-sided Mertens bound for `x > 10^12`:

\[
\log\log x + M_0 - \frac{2.964\cdot10^{-6}}{\log x}
\le \sum_{p<x} \frac1p \le
\log\log x + M_0 + \frac{6.836\cdot10^{-6}}{\log x}.
\]

It is a published theorem, not an open conjecture.

## Verified pieces in the station

- `Conjectures.Goldbach.MertensAbelBridge`: Abel summation from an explicit
  `θ` error `|θ(t)-t| ≤ E(t)` to a reciprocal-prime-sum error.
- `Conjectures.Goldbach.MertensSmallRangeCert`: finite certification on
  `2 ≤ x ≤ exp 10`, including `0.261497 ≤ M_0 ≤ 0.261498`.
- `Conjectures.Goldbach.ExplicitPsiSubTheta`: `0 ≤ ψ x - θ x ≤ log4·√x + 2x^(1/3)log x`.
- `Cutcbd995ca…`: upper bound for `10^12 < x ≤ e^100`, conditional on
  Büthe 2018 (θ), BKLNW 2021 (ψ), Axler 2018 (reciprocal sum).
- `Cute683ce7a…`: two-sided bound for `10^12 < x`, `log x ≤ 136`, conditional on
  four explicit premises.
- `Cut5b21eef6…`, `Cut6a089918…`, `Cut59f9e7de…`, `Cut71186b12…`: band cuts
  (`10^13–10^15`, `10^15–10^19`, integer-grid tail).

## The actual blocker

Every one of these cuts takes the Büthe 2018 explicit `θ` bound as a hypothesis:

```lean
∀ x, 10^12 ≤ x → x ≤ 10^19 →
  0.05 * √x < x - Chebyshev.theta x ∧
  x - Chebyshev.theta x ≤ 1.95 * √x
```

No verified module proves it.  The closest verified artifact is
`Task631e1ebb…` (2455 lines, ~1.5 MB certificate), which only covers a ψ bound
on `[10^6, 1018504]`.  Büthe's `[10^12, 10^19]` range is the same kind of finite
prime-counting verification, but many orders of magnitude larger.

The same applies to the BKLNW 2021 ψ bounds on `[e^40, e^200]` and Axler's
reciprocal-sum bound; the station has them as cut premises, not as proved
theorems.

Conclusion: this task is a multi-week formalization of explicit prime-counting
infrastructure, not a one-session lemma.
