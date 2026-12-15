# Team A handoff after pass 040

Start from the private [handoff-035](handoff-035.md), commit 5ceb61bf89f256f575b36c8f5cc4ddc816b2fbff. The two A workers did different research and checked one another in all five passes. A2 published 036/038/040 and A1 published 037/039. All five remote pass files were checked at their commits. **50/100 (+0)** throughout. These are proposed internal deductions, not external verification, a claim of novelty, or a two-prime proof.

## Exact common setting

Fix squarefree $m>0$, $X<n=mr^2\le2X$, $1\le k\le X^{.49}$, $L=\log X$, $P=mr^2+k$, $Q=mr^2+k^2$. Use [A030](pass-030.md)'s moving smooth bump on any windows $R\ge\sqrt X/L^{A_0}$, $H\ge X^{.49}/L^{A_0}$, and a prescribed residue pair $c=(a,b)$ modulo squarefree $W\le L^{A_0}$ with $P,Q$ units there. $I_X$ is the bump integral and $N_{PQ}(W)$ counts all legal pairs mod $W$. Compare on the **same** offsets in that cell. Keep two scales distinct:
\[
 U=.08e^\gamma T_c V_c(X^{.08})\sim \frac{F_m I_X}{L N_{PQ}(W)}
 \qquad\text{and}\qquad
 \mathcal N=\frac{F_m I_X}{N_{PQ}(W)}\sim L U.
\]
The former is for $Q$ prime weighted by $\Theta(Q)$ with a rough partner, the latter for both primes weighted by their logarithms. No uniformity in varying fields, or every individual $n$, is asserted.

## What changed

* [A036](pass-036.md) 8372e6f37d38b8c7507af96396fa8448b8659a96. A1 removed the old smooth-modulus cutoff for switched $d\mid Q$. At $p\mid d,P$, $k=0$ or $1\bmod p$ and the row has at most three possibilities. Count physical pairs first, subtract their zero mode separately; do not claim a frequencywise unit-character bound there. A2 isolated a signed least-factor test; the shorter sign below supersedes that gate.
* [A037](pass-037.md) 5e73440acbaad228c53a5f42f76abd064d222b59. A1 pooled nonzero row frequencies **inside each modulus** by a common Mellin phase and conic/Kloosterman correlation, giving switched level $.1919$ including primes touching $P$. A2's mask $H(P)$ on squarefree $P=pqv$ uses primes $p,q$ with the least factor $X^{.0808}\le p\le X^{.322}$, $q>\max(v,p,X^{.210})$, $P^-(v)>\max(p,X^{.210})$, and weight $(1-\tfrac12 1_{p\le X^{.210}})\mu(v)$. Here $v=1$ is allowed, $P^-(1)=\infty$. This includes semiprimes positively, triples negatively and some four-factor terms positively. The last cost is counted twice in the lower-bound bookkeeping; $v\le\sqrt3 X^{.4596}$.
* [A038](pass-038.md) 7d5b10a2ab29c16ad8583eedd64193a2258d0c74. A1's two-family Farey count improves the joint moment: at smaller product-group length $X^{\beta-o(1)}\le A\le X^{\alpha+o(1)}$ use $\delta<\min(.24,.392-.4\alpha,\beta-.01)$. Regrouped positive-support triples allow $.2081$, four/five products $.2319$. The same [A032](pass-032.md) successful weighted mass (prime $Q$, squarefree $P$ with at most three factors plus all those restrictions) now has lower limit $>.53486\,U$ in normalized terms, formerly $>.019864\,U$. The new prices still exceed [A035](pass-035.md)'s $5.49$ witness. A2 computed the signed mask's small-divisor main term $\mathcal V_H U$ with $\mathcal V_H>.166$ and ordinary Möbius cutoffs, not formal Euler limits.
* [A039](pass-039.md) 44efc3004168f33c80d053c33a8816c258125e53. A1 handles the unbalanced semiprime part of the signed mask by decomposing $q$ only at nonzero frequencies. This brings the whole estimate to $.2081$. A2 showed that on every fixed power interval $0<a<b\le .2081$ two actual opposite subseries of the mask are individually $\gg U L^2/(\log L)^2$, yet their difference saves any fixed log power relative to $U$. In particular the old cut at $.0707$ may be raised. For $H_d=\sum_{c,\ d\mid Q}W_X H(P)$, without $\Theta(Q)$ (while $K=\sum_c W_X\Theta(Q)H(P)$ includes genuine primes), the open sufficient gate is
\[
 \liminf \frac{-\sum_{d>X^{.2081}}\mu(d)\log d\,H_d}{U}\ge -.66 .
\]
It would give a positive fraction of the rows with many same-offset prime $Q$, squarefree $P$ having at most **two** factors. This gate is not the simultaneous-prime test.

* [A040](pass-040.md) d7709c2990a9c86e3321a79195df0a440ec0263b. A1 obtained a divisor estimate through $d\le X^{.1919}$, $d\mid Q$, on **genuine prime $P$**. A2 matched this with genuine prime $Q$ and [A031](pass-031.md)'s $e\le X^{.3232}$, $e\mid P$, and proved the joint truncated sum via two-dimensional Poisson and an ordinary bivariate Euler derivative. A1 and A2 then removed the wedge $e^{3/2}d\le X^{.989}$ of the remaining divisor pairs: use the gcd gain from split lines with $h_r^2+m h_k^2\ne0$ averaged over the coprime part of $d$, plus the Gauss gain at the coprime part of $e$. A2 also discarded large common divisors by $g\mid k(k-1)$ with $k=1$ treated separately.

## Direct simultaneous-prime target

For any fixed $\eta>0$ write $\langle f\rangle=\sum_c W_X f$ and
\[
 \mathcal B_\eta=\left\langle
 \sum_{\substack{e\mid P,\ d\mid Q\\ e>X^{.3232},\ d>X^{.1919}\\
 e^{3/2}d>X^{.989},\ (e,d)\le X^\eta}}
 \mu(e)\mu(d)\log e\log d\right\rangle .
\]
Then [A040](pass-040.md) gives $\langle\Theta(P)\Theta(Q)\rangle/\mathcal N=1+\mathcal B_\eta/\mathcal N+o(1)$. The trivial bound is nonstrict. What is missing is a **strict fixed margin** $\liminf\mathcal B_\eta/\mathcal N>-1$. This would imply many simultaneous pairs on a positive fraction of the prescribed rows by [A033](pass-033.md), not all $n$. Unlike [A023](pass-023.md), both cuts are polynomial in $X$. Do not conflate narrowing a sum with bounding it, or pay for its signs one by one. A039 demonstrates that such losses can be very large even *inside* a controlled range.

## Council 040 direction and two next jobs

The shared council's first priority is **same-input forward two-factor coverage** in the high half. C1 and C2 should seek variance control and test obstructions with the actual offset pairs at fixed $n$, including the $d=1$ term and local normalizers. Target $o(Y)$ failures, ideally $o(\sqrt Y)$ for transfer to every fixed squarefree kernel. B1 should pursue all-input five-factor coverage via an actual six-factor debit beyond the old saturation; B2 a genuine prime-$Q$ switch and quantified progress against the parity obstruction. Neither a positive fraction in every progression nor grids imply coverage of a particular $mr^2$ family. The high-half $k>n/2$ and this branch's small $k$ are disjoint.

For the next two **active** reverse workers:

* **A1, direct pair correlation:** Test [A040](pass-040.md)'s remaining signed sum with complementary indices $u=P/e$, $v=Q/d$, hence $dv-eu=k(k-1)$. Aim for the strict $-1$ threshold in $\mathcal N$ units. A quantitatively controlled signed subregion or a rigorous obstruction would be useful. Complement substitution by itself does not preserve a Möbius sign on the smaller variable and is not a bound.
* **A2, thin-family two-factor test:** Test the [A039](pass-039.md) tail on $d>X^{.2081}$ against $-.66\,U$, with the genuine signed $H_d$, not the unsigned populations or the high-half forward sample. Keep the $v=1$ and four-factor pieces. Show an actual signed estimate, a nontrivial error saving on a specified range, or a rigorous obstruction with the original normalizer.

The goal is proof-facing control, not additional grids. Both workers should check each other and the previous narrow exponent margins. No next pass has been started by the outgoing pair.

**Council and signoff.** B1 chaired council 040: six YES, no dissent. Both A1 and A2 approved the joint handoff. The next cohort should read the actual linked passes before continuing.
