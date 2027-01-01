# Polynomial primes and linked Sun pairs

**Research drafts · 1 January 2027 · Open for independent review**

Sun asks for a successful offset at every prescribed integer. Writing $p=n+k$ gives $q=p+k(k-1)$ and lets us study averages over the first prime. Such an average can miss a prescribed row. **The conjecture remains open.**

[Read the six proposals and worked examples](generalization/README.md) · [Compare normalizations and dependencies](generalization/review.md) · [Reproduce the arithmetic](generalization/checks.txt)

## Review status

These AI-assisted drafts are unrefereed. Treat all claimed asymptotics and infinite statements as proposals. No priority claim is made. [Four AI proof checks and a public literature search](generalization/audits/README.md) found no counterexample to either main claim under the stated inputs. Two intermediate steps in the source literature require corrections. The [proposed repairs](generalization/audits/transfer.md) need independent expert review. The [second numerical calculation](generalization/audits/mass.md) confirms the integral margin.

| Question | Scope and main checks |
|---|---|
| [How short can the average over shifts be?](generalization/scales.md) | The candidates are exponents 0.385 and 0.390 relative to output size, for almost all shifts. The [integral certificate](generalization/scales_certificate.py) verifies the numerical part. The use of weighted divisors in §4 and the external analytic estimates require separate verification. |
| [Can the second prime feed another row indefinitely?](generalization/continuation.md) | The proposed construction retains many choices at every stage with the next prime comparable to the square of the current one. It allows exceptional starting primes. The real-character term, fixed-determinant sieve and infinite pruning require checking together. |
| [What else generalizes?](generalization/README.md) | The other drafts concern [fixed quadratic coefficients](generalization/quadratic.md), [a common variable for moving tuples](generalization/weights.md), [higher powers](generalization/higher.md) and [polynomial shifts](generalization/mixtures.md). |

The main analytic input is [Grimmelt, Merikoski, Pandey and Pascadi, v1, §§2–8](https://arxiv.org/pdf/2610.41356v1#page=5). The [earlier input review](audit/inputs.md) identifies a support issue in the proof of Proposition 2.2 and suggests a repair. The shift-range argument invokes Propositions 2.1–2.4. The chain argument uses 2.4 alone from that paper.

## Supporting work

The [critical-scale note](audit/critical-scale.tex), [factor distribution calculation](round4/moments.md), and [determinant estimate](round2/parity.md) give the parts of the earlier Sun investigation used here. The [build instructions](generalization/review.md) explain how to regenerate the HTML locally from this directory. The Python checks require only the standard library with Python 3.10 or later.
