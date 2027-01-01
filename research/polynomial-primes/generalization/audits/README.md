# Shifted squares and prime chains under review

**1 January 2027 · Four independent AI proof checks and one literature search**

The [original Sun draft](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/e0bffa47ac6edf7ed8ad25a3cf63dcf3a48dd4fa/research/polynomial-primes) asks how far a prime-counting average can be shortened and whether linked prime pairs can continue indefinitely. The four proof checks found no counterexample to either proposed conclusion **under the stated analytic inputs**. They did find two errors in intermediate steps of those inputs, one already recorded in the earlier review. Both have proposed repairs. Independent specialist review of the repairs is still needed. This is an internal assessment of research drafts, without a claim to priority or a proof for every Sun row.

## Which claim is worth pursuing first?

**The shifted-square estimate offers the clearest comparison.** For primes of the form $x^2+h$ up to $N$, let $1\le h\le H$. A lower exponent means a shorter average. The coefficient multiplies a prediction adjusted for divisibility. The exceptional set can still contain any individual shift.

| Lower end of $H$ | Lower coefficient | Status |
|---|---:|---|
| $N^{0.400}$ | 0.098 | [GMPP, Theorem 1.2](https://arxiv.org/pdf/2610.41356v1#page=2) |
| $N^{0.391}$ | 0.0001953 | Explicitly unverified suggestion in the same paper |
| $N^{0.390}$ | 0.160 | Proposed improvement in both quantities at the short end |
| $N^{0.385}$ | 0.030 | Shortest range in this draft |

The comparison uses the [same logarithmic weighting](../review.md) up to $H=\sqrt N$ for the two proposed rows. The preprint also addresses longer averages. The [new computation](mass.md) uses exact factor counts on 320,000 cells. It bounds the integral at 0.385 between **0.03569103 and 0.03580834**, and the integral at 0.390 between **0.16381499 and 0.16390263**. It checks the numerical margins, with no validation of prime distribution by computation alone.

**The most interesting chain claim is the scale and the freedom to choose the next step.** Start from almost every prime $p$ in a large interval. The proposed theorem retains many choices of $k$ comparable to $p$ for each allowed rule, leading to another retained prime comparable to $p^2$. The rule can change at each step. Choosing an appropriate interval also links nontrivial Sun pairs. The argument gives no guarantee for a prescribed prime or starting row.

A useful negative result emerged. The [structural check](structure.md) constructs a forest with exceptionally few bad vertices at each level and no infinite path. Thus the usual conclusion that almost all shifts work, even with a saving of every fixed logarithmic power, does not by itself justify the iteration. The [uniformity check](uniformity.md) explains the additional quantitative estimate and why the possible exceptional real character can be handled separately. Its final suggestions for more successors are exploratory.

## What the four checks found

| Review | Outcome | What still needs checking |
|---|---|---|
| [Analytic transfer](transfer.md) | The proposed allocation of the marked factors fits the stated bounds. Removing the cross-coprimality condition changed 10,654 finite test answers. | Verify the two source repairs and the derivation of the needed part of Proposition 2.3 from a spectral theorem. |
| [Sieve weights and numerical integral](mass.md) | The lower weight and both numerical margins survived an independent calculation. | Cell inequalities for singleton factors are interpreted almost everywhere at band endpoints. The prime contribution at 1 is included separately. |
| [Progressions and exceptional sets](uniformity.md) | The estimates distinguish a small remainder from a possible structured exception. The local factors survived the checks. | Verify the character estimates uniformly in the modulus, including possible real zeros, and the bounds after summing model frequencies. |
| [Determinant and infinite iteration](structure.md) | The endpoint sieve and backward induction work under the one-step estimate. The review also derives weaker chains with smaller steps. | Check the uniformity in the determinant and the passage from finite retained sets to all depths. |

## Two problems in the input proofs

1. The lower frequency cutoff around [GMPP (5.17)](https://arxiv.org/pdf/2610.41356v1#page=19) can omit a supported term. The example has normalized frequency $96/503<1/4$. A wider cutoff and the corresponding changes in the estimates are detailed in the [transfer audit](transfer.md).
2. After [Grimmelt–Merikoski (4.1)](https://arxiv.org/pdf/2505.00493v2#page=13), a vector proportional to $(x^2,2xy,y^2)$ satisfies $u_2^2-4u_1u_3=0$. The printed expression uses 2 in place of 4. The two determinant-one forms in the audit give 3 instead of 0 modulo 5 under the printed formula. The proposed correction gives 5. The longer reconstruction also addresses multiplicities and nonsquarefree shifts.

These examples disprove intermediate steps. Neither refutes the source theorem or the proposed exponent. The separate chain argument uses [GMPP Proposition 2.4](https://arxiv.org/pdf/2610.41356v1#page=6) and avoids both affected estimates.

## Did anyone get there first?

The [priority review and search log](priority.md) found no public result matching or clearly implying either full statement. Coverage included Hexagon, arXiv, citations, AI research archives, Reddit and other forums. Google Scholar and full GitHub code search were inaccessible. Public forum coverage was incomplete.

* [Pouly’s Hexagon draft](https://hexagonmath.org/2612.10397v1) reaches an interesting range for $x^2+m^2$. The square shifts account for at most $\sqrt H$ of the $H$ integer shifts.
* [Tao and Ziegler](https://arxiv.org/abs/1603.07817) already imply prescribed finite mixtures of square and consecutive-product steps. The [structural review](structure.md) also gives a route to infinite chains for smaller offsets using classical methods. The critical feature to defend is continued branching with $k$ comparable to $p$ at every level.

**Publication judgment.** Prepare the short-average estimate as a self-contained paper with the repairs and the exact certificate. Seek review from a specialist in analytic sieve methods, especially for the spectral estimate and squarefree restrictions. Develop the chain result separately, leading with the growth scale, number of choices and exceptional-set proof. The evidence supports further work toward publication. Acceptance and novelty remain open.

## Reproduce the checks

Use Python 3.10 or later with assertions enabled in the directory containing the generalization folder. The [recorded output](checks.txt) includes all four runs.

```text
python generalization/audits/mass_check.py 320000
python generalization/audits/transfer_check.py
python generalization/audits/uniformity_check.py
python generalization/audits/structure_check.py
```
