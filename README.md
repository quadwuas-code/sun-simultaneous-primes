# Sun’s Simultaneous Primes Conjecture

For every positive integer $n$, does there exist an integer $0\le k\le n$ such that both $n+k$ and $n+k^2$ are prime?

For example, when $n=8$, $k=3$ gives $11$ and $17$.

## Manuscripts and Lean proofs

**Prime-chain verification update** · [What Lean proves and what remains](formal/CHAIN-STATUS.md). The supply of starting primes is now unconditional. The infinite-chain conclusion still depends on prime distribution estimates.

* [Primes represented by shifted squares in shorter averages](papers/short-shifts/main.pdf) · [LaTeX](papers/short-shifts/main.tex)
* [Infinite branching in quadratic prime chains](papers/prime-chains/main.pdf) · [LaTeX](papers/prime-chains/main.tex)

**Both main theorems remain unverified in Lean.** The [proof inventory](formal/README.md) identifies the checked parts and the outstanding analytic estimates. The [build report](formal/verification.txt) records the dependency audit and kernel replay for the supplied Lean library. [Reproduction instructions](papers/README.md) cover the manuscripts and numerical calculations.

## Research

- [Polynomial primes and linked Sun pairs](research/polynomial-primes/) · Research drafts, proof reviews and reproducible arithmetic. The proposed bounds allow exceptions. Sun’s conjecture remains open.
- [Council 001](research/council-001.md): source audit, independent computation to one million, modular obstructions, and a candidate almost-all result.
- **Status:** no general proof or counterexample. The analytic candidate allows an exceptional set and still needs a formal write-up.

## Sources

- [Sun’s final arXiv version, Conjecture and Remark 2.18](https://arxiv.org/pdf/1211.1588v29#page=7): the $100 offer and a reported check through $10^8$.
- Sun’s earlier [v15](https://arxiv.org/pdf/1211.1588v15#page=15) and [v27](https://arxiv.org/pdf/1211.1588v27#page=19) report 200 million and one billion, respectively, in earlier formulations that include the same condition. These are author reports rather than independently certified frontier results.
- [OEIS A185636](https://oeis.org/A185636) counts witnesses with $k<n$; [A204065](https://oeis.org/A204065) records the least nonnegative witness.
