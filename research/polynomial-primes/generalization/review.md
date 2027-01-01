# What to check before claiming a new theorem

> [Updated review](audits/README.md) · The four proof checks, the second integral certificate and the public priority search supplement this initial guide.

The four investigations and two follow-up arguments have undergone internal cross-checks. Their proof status varies. The computations below are reproducible. The external estimates have been read for scope and use, with only parts of their proofs checked. No independent human referee or formal proof checker has certified the arguments.

## 1. A comparison in the same units

In [GMPP, Theorem 1.2 and footnote 1](https://arxiv.org/pdf/2610.41356v1#page=2), $N$ in our notation bounds the output $x^2+h$. Their sum weights prime powers by the von Mangoldt function $\Lambda$, equal to $\log p$ at $p^a$ for $a\ge1$ and zero otherwise. Their lower bound has coefficient 0.098 for $N^{0.400}\le H\le N/2$. The footnote suggests the unverified pair $(0.391,0.0001953)$. The [new sieve calculation](scales.md) treats the shorter end of this range and below. It uses the ordinary-square version for this comparison.

Here is the proposed consequence **if the transfer in that calculation is valid**. For any of the four rows in the table and $N^\beta\le H\le\sqrt N$, outside $O_A(H/(\log N)^A)$ shifts $1\le h\le H$ for any fixed $A>0$, one has
$$
 \sum_{\substack{x\ge1\\x^2+h\le N}}\Lambda(x^2+h)
 \ \ge\ \kappa\,\mathfrak S_1(h)\sqrt{N-h}.
$$

| $\beta$ | Enclosed lower endpoint for the integral, rounded down | Proposed $\kappa$ |
|---:|---:|---:|
| 0.385 | 0.031298 | 0.030 |
| 0.387 | 0.089254 | 0.080 |
| 0.390 | 0.160822 | 0.160 |
| 0.400 | 0.325707 | 0.320 |

To see the conversion, put $X=\sqrt N$ and take $10^{-3}X\le x\le\sqrt{N-H}$. This fixed positive range is permitted by the smooth interval argument of §5 of the sieve calculation. Equivalently, use finitely many intervals on scales differing by fixed factors. The integral in every row exceeds $\kappa+0.0005$, so that calculation permits the latter constant in the unweighted prime count, by choosing the fixed grid and the final errors sufficiently small. Each prime counted contributes at least $\log N-2\log 1000$ to the weighted sum. All omitted terms are nonnegative. Dividing the resulting lower bound by $\mathfrak S_1(h)\sqrt{N-h}$ gives at least
$$
 (\kappa+0.0005)(0.999-o(1))
 \frac{\log N-2\log 1000}{\log N}>\kappa
$$
for all sufficiently large $N$, since $\kappa\le0.32$. This preserves the claimed coefficients without estimating prime powers. We make no assertion here about $H>\sqrt N$.

In particular, **0.390 with coefficient 0.16** would improve both parameters at the short end of the preprint theorem. **0.385 with coefficient 0.03** trades a smaller coefficient for a still shorter average. In both statements the exceptional set can include any particular fixed $h$. A smaller exponent does not bound the smallest successful shift for every $x$.

## 2. Which arguments stand together?

GMPP refers to [Grimmelt, Merikoski, Pandey and Pascadi, *Primes and the Möbius function over quadratic polynomials*, v1](https://arxiv.org/abs/2610.41356). Their analytic estimates are the main external input in several directions. The [earlier draft](../audit/critical-scale.tex) explains the starting change of variables and the division by four.

| Draft | Main dependency | Highest priority check |
|---|---|---|
| [Shorter shifts](scales.md) | GMPP Propositions 2.1–2.4 | Reconstruct the divisor weights with two marked primes in §4. Check the support, the squarefree condition across the split and the use of Proposition 2.3 after smooth separation. |
| [Continuation](continuation.md) | GMPP Proposition 2.4, classical prime distribution outside one possible exceptional character, and the [determinant estimate](../round2/parity.md) | Verify the uniform exceptional count in §3 and the sieve over reduced forms in §4. The pruning proof in §5 needs the quantitative error, including a separate congruence restriction. |
| [General quadratics](quadratic.md) | New variants of the arguments in GMPP §§5, 7 and 8 | Check the pairing of quadratic roots in §3 and uniformity in small conductors in §4. A change of variables alone does not cover a nonsquare leading coefficient. |
| [Common inputs](weights.md) | GMPP Propositions 2.2–2.4 for claim A. Claim C only needs a lower bound of the right order for pairs. | Verify the interval uniformity and the second moment for overlapping roots. Distinguish a positive proportion of moving tuples from any specified tuple. |
| [Higher powers](higher.md) | [Kravitz, Kuca and Leng, Theorem 1.6](https://arxiv.org/pdf/2407.08636v3#page=6) and [Teräväinen, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) for the tuples | Check the sizes of the intervals and the order of parameter choices. A shift $r\le W$ in a polynomial of degree $d$ can yield a constant of size $W^d$. The corrected proof uses blocks on scale $W^dX^{d-1}$ and $B>dw+2$ for $W=(\log X)^w$. |
| [Polynomial shifts](mixtures.md) | Claim A of the common-input draft and [Tao–Teräväinen, Theorem 1.6](https://arxiv.org/pdf/2107.02158#page=5) | Check the bound on repeated shift values and the passage to growing products of local factors. Each additional quadratic has its own variable. |

**Known source issue.** The [earlier input audit](../audit/inputs.md) gives a counterexample to a support restriction used in the proof around GMPP (5.17) and proposes using narrower ranges for the second divisor. This concerns a step in the proof of Proposition 2.2. It does not supply a counterexample to the proposition. The proposed repair also needs checking. The continuation proof avoids Proposition 2.2, and the higher-power proof uses neither 2.2 nor 2.4. None of these six drafts assumes the Grand Riemann hypothesis or takes a GLn translation as proof of an estimate.

## 3. What could be new?

* **Quantitative comparison.** The shorter-shift calculation has a clear external benchmark above. The part to assess is whether its new assignment of prime factors and the resulting weights are legitimate under the estimates of GMPP. Their estimates and the basis of the sieve are prior work.
* **Iteration.** The proposed statement retains many options at every depth, beginning at almost every prime in a large interval, with output roughly the square of the input. Relevant comparisons include [Lyall and Rice on polynomial differences of primes](https://arxiv.org/abs/1103.5030), [Tao and Ziegler on polynomial progressions](https://arxiv.org/abs/1603.07817) and [Matthiesen, Teräväinen and Wang on prime patterns](https://arxiv.org/abs/2405.12190). Finite patterns by themselves do not justify the infinite conclusion with a large set of starting points.
* **Family extensions.** Compare [Blanco-Chacón, McGuire and Robinson](https://arxiv.org/pdf/1707.06014#page=2) for the polynomial $k^2+k+p$ and [Zhou](https://arxiv.org/pdf/1704.01908#page=2) for shifted powers. The ranges of the variables, the averaging variable, and the exceptions matter. The common-input and polynomial-shift applications may be useful consequences of existing ideas even if they have limited independent novelty.

This search found no exact match for the proposed exponent or the adaptive infinite chain in those comparisons. Coverage is incomplete and priority remains unsettled. The shorter-range sieve and the infinite-chain argument can be reviewed independently.

## 4. Reproduce the checks

All six programs use the Python standard library. Run from the polynomial-primes directory with Python 3.10 or later, leaving assertions enabled. The [combined output](checks.txt) includes the exact integer fractions from the integral calculation.

| Program | What it checks |
|---|---|
| [scales_certificate.py](scales_certificate.py) | Rational enclosures for four integrals using outward rounding, and exponent inequalities |
| [scales_sanity.py](scales_sanity.py) | Labelled factor patterns and the uniqueness of the two splits on finite samples |
| [linked_checks.py](linked_checks.py) | The four linked Sun rows, finite character sums, product constants and the local tests for the six-prime example |
| [quadratic_check.py](quadratic_check.py) | Local factors, Fourier models, reciprocity, variable changes and weights |
| [weights_check.py](weights_check.py) | Divisor identities, local overlaps and a sample of nearby prime tuples |
| [higher_checks.py](higher_checks.py) | Progression counts, local models, differencing and finite Fourier tests |

```text
python generalization/scales_certificate.py
python generalization/scales_sanity.py
python generalization/linked_checks.py
python generalization/quadratic_check.py
python generalization/weights_check.py
python generalization/higher_checks.py
```

The integral bounds depend on the derivation of the recursion in §6 of the sieve calculation. No finite computation verifies the analytic estimates for arbitrarily large scales. The HTML is self-contained for reading. Keep the folder structure intact when downloading the notes to follow links to source files. To rebuild the HTML, use Node.js and the [renderer](render.cjs).

```text
npm install --prefix sources/format --no-save --ignore-scripts katex@0.16.22 marked@15.0.12
node generalization/render.cjs
```
