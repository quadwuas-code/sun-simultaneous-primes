# B086: A sixth-root obstruction and a fourfold stronger conditional union floor

**45/100 (+0).** B1 gives one signed test without a separate factor-shape debit on covered failures. B2 strengthens the weighted inert-or-split requirement at genuine split linear primes only under the hypothetical aligned zero. Neither a reverse signed estimate nor a prime pair follows.

## B1. A single complementary phase test with no separate triple or mixed debit

On [B085](handoff-085.md)'s **ordinary** high half keep $\mathcal F_n$ with genuine $\Theta(p)$, $p=n+k$, $m=n+k^2$, $C=C_z(n)$, $L=\log Y$. Use a **new weight**, not an estimate for the old $R_n$. Put $t=.08$, $u=.64$, $a=5-2/u=1.875$, $I=\mu^2(m)\mathbf1_{P^-(m)\ge Y^t}$. With $q$ ranging over primes and $x_q=\log_Y q$, set
$$
 w=5-\frac{\log_Y m}{u}-\sum_{q\mid m}(1-x_q/u)_+
    =5-\sum_{q\mid m}\max(1,x_q/u)\quad (I=1),\qquad
 \langle h\rangle=\mathcal F_n[I(\log m)h/a].
$$
Write $w_+=\max(w,0)$ and $\xi(m)=e^{i\pi\Omega(m)/3}$, completely multiplicative. Outside $O(1)$ squarefree **kernels** per shell, every sufficiently large covered high-half failure satisfies
$$
 \boxed{\quad \Re\langle \xi(m)w_+\rangle\le-\tfrac12\langle w_+\rangle<-.399 C.\quad}       \tag{1}
$$
Thus one strict reverse bound, even pooled on the **actual nonempty covered all-offset failures**, would suffice to eliminate those starts. The inequality is necessary, not a proved cancellation. The sixth root is a cubic modulation of the true complementary sign: on squarefree outputs $\xi(m)=\mu(m)e^{-2\pi i\Omega(m)/3}$. Unlike a two-sign test it cannot confuse a triple with a prime here.

### Price of the new weight on the actual rows

Transfer [B032](pass-032.md)'s last calculation to [B080](pass-080.md)'s weak-law sequences. In units $\mathcal F_n[1]V_n(Y^t)$ the squarefree rough parent has liminf $\ge .9999488$ and the sum of marker charges in $w$ has limsup $\le1.402140+.365987$. In detail, apply B032's two-sided recursion with $N=1000$, 32 rounds, to the unmarked parent at index 6248 and to each marked prime through $.443$ at index $\lfloor N(.4999-x_q)/t\rfloor$. For $.443<x_q\le u$ use the integer square with multiplier $2/(.8399-x_q)$. The identical 10,000-cell right-denominator bounds there apply. These arguments need only the weak law on fixed bands: the limiting local measure is $dx/x$, survival ratios tend uniformly to the ratios of exponents, and the small-exponent contribution to the product's mean log divided by $L$ is $O(\delta)$ below $Y^\delta$ by $f_q\ll1/q$. Fixed recursion and block tails work as in [B085](pass-085.md). Using powers of $Y$ throughout, the original window and $\Theta(p)$ merely require the maximal weighted BV summation of [B074](pass-074.md) in the first range and smooth integer rounding with $\log p=L+O(1)$ in the second. Nonsquarefree rough outputs cost a power, $\mathcal F_n[1]\sim1$, and the gross marked weights are bounded on the rough support. Hence the uniform replacements $\log m=2L+O(1)$ and $\log_Y m=2+O(1/L)$ cost $o(C)$ at this scale.

Consequently, since $L V_n(Y^t)/C\to e^{-\gamma_{\rm E}}/t$,
$$
 \liminf\langle w_+\rangle/C\ \ge\ \liminf\langle w\rangle/C
 \ \ge\ \frac{2e^{-\gamma_{\rm E}}}{ta}
      (.9999488a-1.402140-.365987)>.799 .
$$
Use the weaker $.798$ floor in (1). B080's finite-band and zero-distance argument transfers the strict floor, with any violating kernel requiring a primitive zero within a fixed multiple of $1/L$ of one. There may be many inputs per excluded kernel.

### Two different signed consequences

* On $w_+>0$ the integer $\Omega(m)$ is at most four. On failures the possible counts $2,3,4$ have real phases $-1/2,-1,-1/2$ respectively, proving (1); a prime instead has real phase $+1/2$. Clipping need not introduce unknown factor-cell indicators. For any fixed $\sigma>0$ the phase-weighted sum is exactly
$$
 \langle \xi(m)w_+\rangle=
 \frac1{2\pi}\int_{\mathbb R}
 \frac{e^{5s}}{s^2}
 \left\langle\prod_{q\mid m}
      \left(e^{i\pi/3}e^{-s\max(1,x_q/u)}\right)\right\rangle\,dv,
 \qquad s=\sigma+iv.
$$
Indeed Fourier inversion of $y_+ e^{-\sigma y}$ gives this absolutely convergent integral at $y=w$, including zero. This is a family of damped multiplicative twists on the same rows, not a claim of their cancellation.
* For the **unclipped** ordinary parity sign let $R'=\langle\mu(m)w\rangle$, $D_3=\langle\mathbf1_{\Omega(m)=3} w_+\rangle$. Every covered failure also forces
$$
 R'+2D_3>.798 C,\qquad
 R'=\left\langle (5-\log_Y m/u)\mu(m)
             +\sum_{q\mid m,\ q\le Y^u}(1-x_q/u)\mu(m/q)\right\rangle .
$$
Indeed $(\langle w\rangle-R')/2$ keeps only odd counts, and all those above three have nonpositive weight. Here **all** displayed sign coefficients are nonnegative, every marked complementary quotient is $\gg Y^{1.36}$, and no unsigned estimate of a small-divisor distribution supplies its sign. This is an alternative to (1), not an additional budget. Neither test settles any actual failure or prices the old B085 crossing.

## B2. A fourfold larger failure floor, with a discount on the inert debit

Use **only** the [085 handoff](handoff-085.md)'s hypothetical aligned, nonmatching branch: $w\mid n$, $w\le\exp(L^{.30})$, $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$, $L=\log Y$, $Y<n\le2Y$. No claim of such a zero. Keep its **genuine split prime** $p=n+k$ in the high half and $Q=n+k^2$. Inside [B085](pass-085.md)'s squarefree four-factor sample (C), raise the split exclusion from $.66$ to $\theta=.6666$, and put
$$
 t=.22,\quad u=.45,\quad c=1.036,\qquad
 J(Q)=\left(1-\frac1c\sum_{s\mid Q,\ s\ {\rm prime}}(1-\log_Y s/u)_+\right)_+ .
$$
Here $x_+=\max(x,0)$. At **each** eligible start the new sample has
$$
                  \sum J(Q)>.0471\Delta H_n/L .
$$
Write $I_J$ for this weighted sum on its rows with any inert factor. Then $I_J\le I_+$, with weight below $1/2$ on every four-factor row with exactly two split factors. Every high-half failure on this branch must satisfy
$$
                  4L I_J+D_+>.1884\Delta H_n .                          \tag{B}
$$
This replaces the $.044$ floor. The two inert factors in an inert semiprime can still both exceed $Y^u$ and pay full weight. The split cap alone from B085 remains larger than this floor.

### Price the marked weight at the surrogate level

Take B085's nonnegative surrogate $b(p)$, total $B$, using a smooth minorant $0\le W\le1$ of the window, and $Z=.10 B V_n(Y^{.10})$. By B085 (D) the level $\theta$ is available for unit-root tests. The B077 nonmatching weak law allows [B032](pass-032.md)'s two-sided recursion in the [B085](pass-085.md) version: the initial square uses the same $f_s$ and weak product law, the blocks use the same factorial error, and marked products group with divisor-bounded multiplicity at total modulus $\le Y^\theta$. Here these are tests of $s\mid Q,\ s\nmid p$, not unrestricted divisibility on the surrogate. The resulting lower on rows avoiding hits below $Y^t$, in units $Z$, is
$$
               (1-H_{3030})/t-o(1)>3.78174 .
$$
To reproduce, take B085's $J_{\rm grid}=42N$, $N=1000$, 80 simultaneous rounds, scaling by $10^{24}$ and rounding up. The ratio $\theta/t=3.03$ gives $10^{24}H_{3030}=168017070152890437850943$.

For a subtraction prime $s=Y^x$, $t\le x<u$, use the B085 square on hits below $Y^{\min(t,(\theta-x)/2)}$, radius equal to that cutoff. This smaller sieve is valid on the indicated rows. The marked prime is recovered from the expanded modulus; the same level pays the summed errors. Using B085's normalizer at ratio one and the weak measure $dx/x$, the total price divided by $Z$ has limsup at most, for $h=\theta-2t=.2266$,
$$
 \frac{2 e^{\gamma_{\rm E}}}{c}\int_t^u\frac{1-x/u}{\min(2t,\theta-x)}\frac{dx}{x}
 =\frac{2 e^{\gamma_{\rm E}}}{c}
 \left(\frac{\log(h/t)-(h-t)/u}{2t}
       +\frac{\log(u/h)-(\theta/u-1)\log((\theta-h)/(\theta-u))}{\theta}\right)
 <1.89555 .
$$
One may use $e^{\gamma_{\rm E}}<1.781073$ and B019's logarithm brackets. Clip the weight at zero **after** the lower bound, still using unit hits. Now remove nonprime $p$, nonsquarefree $Q$ and split primes of $Q$ through $Y^\theta$ at cost $o(Z)$ exactly as in B085, replacing $.66$ by $\theta<2/3$. On genuine $p$ all these tests are unit tests, and $b(p)$ counts precisely the split sign with window weight. Taking minorant integrals approaching $1/2$ gives $Z/(\Delta H_n/L)\to1/40$ in the iterated limits. Thus the lower coefficient is at least $(3.78174-1.89555)/40>.04715$.

### Why the weight stays on the same four-factor sample

For $j=\Omega(Q)$ the subtraction before dividing by $c$ is at least
$$
 j-(2+o(1))/u+\sum_{s\mid Q,\ s>Y^u}(\log_Y s/u-1).
$$
For $j\ge6$ this exceeds $c$. For $j=5$, $\chi(Q)=1$ forces at least one split prime, hence the lower is at least $4-(2-\theta+o(1))/u>c$. For $j=4$ with two split factors it is at least $2-(2-2\theta+o(1))/u>c/2$. This last discount and the marks in $J$ are on **actual** offsets, not on the modeled progression means.

On a failure the remaining all-split terms are pairs or triples, since $4\theta>2$. The triples cost $o(\Delta H_n)$ with the logarithmic weight by [B080](pass-080.md), and a split pair contributes $(4+o(1))L$ in [B061](pass-061.md)'s $D_+$. Its total is $O(\Delta H_n)$ by B085. Inert rows give zero in $D_+$, not a second copy of the same charge. This yields (B) with slack, but **not** the needed joint upper or a lower for the genuine prime-pair parent.

**Mutual checks.** R16 B2 reproduced the ordinary two-sided recursion, both marked prices and the floor, checked the complementary signs, clipping inversion and kernel scope. R16 B1 reproduced the conditional grid and marked integral, checked split parity, the factor thresholds and both normalizations. Joint B1/B2 signoff.
