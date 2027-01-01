# Polynomial prime values

**Research manuscripts for independent review · 1 January 2027**

These papers present two proposed deductions from estimates in the number theory literature. Both have [partial Lean formalizations](../formal/README.md). Neither main theorem has been verified end to end. Neither result would prove Sun's conjecture for every integer.

| Manuscript | Main question | Files |
|---|---|---|
| I. Primes represented by shifted squares in shorter averages | How short can an average over the shift $h$ be while retaining a positive lower bound for almost all shifts? | [PDF](short-shifts/main.pdf) · [LaTeX](short-shifts/main.tex) |
| II. Infinite branching in quadratic prime chains | Can a prime on the scale of $p^2$ be chosen from many successors of $p$, indefinitely, with the next rule chosen adaptively? | [PDF](prime-chains/main.pdf) · [LaTeX](prime-chains/main.tex) |

## Mathematical status

**Paper I** proposes the exponent 0.385 with lower coefficient 0.030 and the exponent 0.390 with coefficient 0.160. Here the exponent is measured against the output ceiling and the coefficient multiplies a local prediction. See Theorem 1.1 and Corollary 1.2 for the precise normalization and exception terms. The two appendices address the frequency cutoff and the weighted divisor input. The cited factorable, bilinear and automorphic kernel estimates are essential.

**Paper II** proposes a branching bound of order $p/(\log p\log\log p)$ from almost every starting prime. The proof of the weaker $p/\log^2 p$ bound does not require the additional high moment. The paper uses [Grimmelt, Merikoski, Pandey and Pascadi, Proposition 2.4](https://arxiv.org/pdf/2610.41356v1#page=6). The four nontrivial linked Sun rows in Example 1.3 have a direct [Lean proof](../formal/Sun/Examples.lean). No assertion of infinite continuation from that specific starting value follows.

These manuscripts were prepared with AI assistance and have not undergone independent expert review. The [earlier internal audits](../research/polynomial-primes/generalization/audits/README.md) address the underlying drafts. Some arguments have since been expanded. Those reports make no priority guarantee.

## Reproducibility

The manuscripts have self-contained bibliographies. Compile with Tectonic from the repository root. These commands put new PDFs in a separate directory.

```sh
mkdir typeset
mkdir typeset/short
mkdir typeset/chains
tectonic --untrusted --outdir typeset/short papers/short-shifts/main.tex
tectonic --untrusted --outdir typeset/chains papers/prime-chains/main.tex
```

Run the [formal audit](../formal/verification.txt) from the repository root with Python 3.10 or later and the pinned Lean toolchain. The last four commands below run separate, standard-library numerical checks against the archived calculations.

```sh
python formal/verify.py
python research/polynomial-primes/generalization/scales_certificate.py
python research/polynomial-primes/generalization/audits/mass_check.py 320000
python research/polynomial-primes/generalization/audits/transfer_check.py
python research/polynomial-primes/generalization/linked_checks.py
```

The [first numerical calculation](../research/polynomial-primes/generalization/scales_checks.txt) uses eleven moments. The [second calculation and finite test outputs](../research/polynomial-primes/generalization/audits/checks.txt) use a separate implementation for the mass. Neither program supplies a proof of the analytic estimates. The exact distinction between stored integer comparisons and the unformalized continuous integrals is documented in the [proof inventory](../formal/README.md).

## Repository link update

The repository was republished with sanitized Git author metadata. The mathematical content is unchanged. The original Lean supplement snapshot is preserved at [this exact clean revision](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/5aa7d7723c01adb291ef5592f1b5a1c67ebe927e/formal), and the research archive cited in Paper I is at [this exact clean revision](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/5c3ba4ddee15481b23a57e33580648da82fc5a29/research/polynomial-primes/generalization). Previously published PDFs may still contain the original historical links.
