# Formal proofs for shifted squares and prime chains

**Scope.** This is a partial formalization of the [two manuscripts](../papers/README.md). There is no Lean proof here of either Theorem 1.1. The library contains no project axioms, proof placeholders or native evaluation shortcuts. All hypotheses of a reduction are explicit in its type. The dependency audit does not discharge them.

## Reproduce the checks

Use the Lean release in [lean-toolchain](lean-toolchain) with Lake on PATH and Python 3.10 or later. There are no external Lake dependencies. From the repository root run

```sh
python formal/verify.py
```

The [driver](verify.py) copies only the sources and configuration into an empty temporary project. It checks the version, treats Lean warnings as errors, imports every local module, and inspects every local declaration using [the audit template](Audit.lean.in). It rejects project axioms and unsafe declarations. Transitive dependencies are limited to the standard Lean foundations `propext`, `Classical.choice` and `Quot.sound`. It replays each module separately with `leanchecker` and compares the audit report with [verification.txt](verification.txt). This replay uses the Lean kernel. The run includes trial division for a 75-billion-sized prime and may take several minutes. For intentionally changed sources, inspect the changes before running `python formal/verify.py --record` to regenerate the report.

The [audit report](verification.txt) lists every module and its named theorem declarations. These include generated equations, projections and auxiliary facts. Declaration counts do not measure progress toward an asymptotic theorem.

## Paper I · [Primes represented by shifted squares in shorter averages](../papers/short-shifts/main.pdf)

| Source | Checked result | Boundary |
|---|---|---|
| [Short.lean](Sun/Short.lean) | `Sun.Short.sieve_le_prime`, `all_four_pointwise`, `sieve_prime`, `mass_eq_divisorSum`, `roughness_exact` and `truncation_forces_square` verify the number-theoretic weight, sums over divisors, and finite sieve identities. | No asymptotic estimate for the distribution of these divisors is built into the weight. |
| [ShortPrefix.lean](Sun/ShortPrefix.lean) and [ShortFactorials.lean](Sun/ShortFactorials.lean) | The marked prefix is unique under the specified size conditions. Counts of labelled allocations give the factorial normalizations. | These are combinatorial steps in the comparison and integral. |
| [ShortExponents.lean](Sun/ShortExponents.lean) | Rational exponent inequalities and exact comparisons of the reported integer bounds, including the conversion to the weighted lower bound. | The numerators and denominators are data. Their arithmetic comparison cannot establish that they enclose the integral. |
| [ShortGrid.lean](Sun/ShortGrid.lean) | Rounding, moving windows, affine interpolation and products on individual cells. | The entire grid evaluation and the derivation from the continuous simplex measure remain outside Lean. |
| [Support.lean](Sun/Support.lean) and [Resultant.lean](Sun/Resultant.lean) | The omitted frequency, the corrected window, the modulus-five counterexample, and positivity and divisibility of the corrected quartic for distinct positive forms of equal determinant. | The two source corrections are algebraic. The kernel estimates and surrounding analytic arguments remain external. |
| [Transfer.lean](Sun/Transfer.lean) | `Sun.Transfer.three_percent` bounds the number of failed rows for the actual polynomial by two signed error sums and a main-term shortfall. | No decay rate for these sums is assumed as an axiom or proved here. |

### Missing proof obligations

A formal proof still needs the square model comparison with its uniform coefficient and smoothing restrictions, the kernel estimate and its application, the complete integral enclosure, the progression and character estimates for the model, and the limiting argument for the exceptional sets. The full [Python calculations](../research/polynomial-primes/generalization/audits/checks.txt) are separate from Lean. They can be rerun using the [paper instructions](../papers/README.md).

## Paper II · [Infinite branching in quadratic prime chains](../papers/prime-chains/main.pdf)

**New verification pass.** Start with [the proof map and precise remaining premises](CHAIN-STATUS.md). The initial prime supply, numerical scale construction, and passage from a one-interval estimate to simultaneous adaptive branching have Lean proofs. Two reductions connect the linked-row problem to specific open arithmetic estimates. The discussion below describes the earlier interface on which they build.

The [chain module](Sun/Chain.lean) defines the actual prime population and actual quadratic successors on integer intervals. Its main reductions use normalizations corresponding to $\lambda=1$ and $1/4$. For a scale $X_j$, let $F_j$ count unobstructed prime parents for which some rule supplies too few prime offsets. The threshold includes the cost of removing the next exceptional congruence classes. The analytic target of the discrete reduction is

$$
4\,2^{(m+j)^2}F_j\le X_j\qquad(j\ge0).
$$

* `Sun.Chain.Plan.Data.reduce_to_counts` derives bounds on discarded parents, distinct retained offsets and adaptive choice from this bound and explicit scale restrictions. The exponent range of its finite inequality is $A\le m+j$. The theorem leaves a separate linear congruence cost. The integer estimates in the module for that cost differ from the sharper squarefree-root argument in the paper.
* `Sun.Chain.Plan.Data.linked_from_counts` derives an infinite sequence of linked Sun representations with both trivial offsets excluded. Its hypotheses include a sufficient initial prime population and a bound on failed parents after the two extra linear tests.
* [Endpoint.lean](Sun/Endpoint.lean) proves that positive composite contributions of the chain weight in range come only from products of two large primes. `Sun.Endpoint.linked_from_discrepancy` gives a further sufficient condition using integer-scaled weights, two signed discrepancies, and a main-term deficit after charging the semiprimes and unwanted linear primes. This estimate still has to be proved for the arithmetic data.
* [Examples.lean](Sun/Examples.lean) proves `Sun.Examples.four_rows` unconditionally, including primality up to 75,780,520,609, the exact offsets and exclusion of both easy cases. This is a finite example. None of the infinite reductions shows that this particular chain continues.

### Missing proof obligations

The [one-interval estimate](Sun/OneStep.lean) remains open. The alternative [analytic reduction](Sun/Analytic.lean) now includes a proved comparison for the actual square sequence, but still requires the model estimates, bilinear cancellation, an exceptional-conductor law and sufficient savings from the sifted counts. The new integer-scale proofs cover the two normalizations used for the mixed menu and linked representations. The argument for arbitrary real scale factors in the paper is outside this formalization.

## What the audit means

A universally quantified implication can have only the standard foundations in its axiom report while still taking a deep mathematical inequality as a premise. Read the theorem signature to see what remains. There is no local axiom for a conjecture, a paper or a claimed prime estimate. No theorem in this project proves Sun's conjecture for every prescribed row.
