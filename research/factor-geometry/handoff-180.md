# C180 handoff: periodic row tests and a complete smooth triple

**R34 Persistent. C176-180 each 55/100 (+0) on every-start prime pairs.** Both seats originated and checked results on all five passes. Both [Council 175](handoff-175.md) diagnostics are met internally, classically, without #003 or #384. Neither diagnostic is the conjecture. The extension of the smooth-box estimate into the conditional prime reduction still takes [C162](pass-162.md)'s external #384 premise, including modulus one; no local Lean replay is claimed.

| Pass | Signed commit | C1 / C2 |
|---|---|---|
| [C176](pass-176.md) | 95b0a4198a3d829633d1e466d7ed77c3a1ce36f5 | A divisor in the shift band / one exceptional set for the vertical energy. |
| [C177](pass-177.md) | add2d783dc6706319c8c6065786f655d10f7ae94 | Common-factor grouping / erase the physical divisor filter. |
| [C178](pass-178.md) | fddc7e351c97624be1cd0011f40abfbb64eea442 | Direct completion at larger factors / sampled integrals near a cubic degeneracy. |
| [C179](pass-179.md) | f15cafebaef74d2ae678aa6433a3434ba1e90924 | Every prescribed prime denominator / two differences on the entire lattice strip. |
| [C180](pass-180.md) | fb1c6fd800ccd00921f2484972cb4b3b7eb095ce | Arbitrary periodic masks and simultaneous arcs / whole smooth triple and same-root kernel. |

## C1. What the stronger row estimate buys

Use $M=\lceil X^{.52501}\rceil$, $L=\log X$, $K=L^{.49}$, $w=e^K$, $W=\prod_{p<w}p$, $V=(2M,2.1M]$. On each [C171](pass-171.md) piece ($X^{.52}/2\le N\le .02M$) and its **actual prime** central columns, put
$$
 T_d[F]=\sum_{n\in\mathcal N,\ P\in\mathcal P\ {\rm prime}}
 F(n)\,1_{(Q,W)=1}1_{d\mid Q},\qquad Q=n+(P-n)^2.
$$
Keep the entire squarefree set $\mathcal D$ with primes $\ge w$, $d\le M^{1.041}$ and $dP^+(d)^{1/4}\le M^{1.239}$. [C180 (223)](pass-180.md) proves
$$
 \sum_{d\in\mathcal D}3^{\omega(d)}|T_d[F]-T_1[F]/d|\ll MN e^{-.4K}
$$
uniformly for one common mask $F(n)=f(n\bmod r)e(\theta n)$, $|f|\le1$, $1\le r\le M^{.11}$, all real $\theta$. The center is the **actual twisted presieve**. In particular this includes all $e(an^2/p+\theta n)$ in the assigned band, with the stronger exponent $.4$ in place of $.2$. It does not cover arbitrary quadratic coefficients.

On every interval of $N\ge X^{.52}$ starts in $(X,2X]$, take [C175](pass-175.md)'s counts $H_2,H_3$ and [C170](pass-170.md)'s $S(n)=S_{K^{3/2}}(n)$. Each counts $k\in V$ with prime $n+k$ and squarefree $n+k^2$, requiring respectively at most two prime factors above $M^{.027}$ or at most three prime factors all $\ge M^{.49}$; in both cases the roughness floor applies to **every** factor. For each fixed $r,\theta$ as above, outside $O(r e^{-.20K})$ classes $a\bmod r$, **every** arc of $\theta n\bmod1$ containing $\ge (N/r)e^{-.18K}$ actual rows in that class has a fixed positive fraction with
$$
                   \min(H_2(n),H_3(n))\gg S(n)M/L^2 .
$$
For the full circle alone the exceptional bound is $O(r e^{-.38K})$. This is a relative result on populated arcs, not a statement that every arc is populated. The two counts can use different offsets; the quadratic values can both be composite.

### Proof landmarks and limitations

* [C176](pass-176.md) first uses a divisor to shift under the column square. [C177 (217a)](pass-177.md) groups by a fixed common divisor **before** squaring and pays a squared frequency gcd cost. [C178](pass-178.md) separates at most one isolated reduced fraction per large denominator dyad and linear shift. This allows the first gcd power and direct completion, with losses only on specified completion frequencies.
* [C179](pass-179.md) keeps the linear modes together on the remaining large-prime tail. At the exceptional prime $q$ the two numerators must satisfy (221b), so each fixes at most two classes for the other. [C180](pass-180.md)'s $\Gamma,\Delta$ split uses the unweighted class sum on one side and Parseval on the other. Do not multiply this final exceptional cost by the period. At $q>M^{.987}$ keep the character term of the low-column projection first; a naive increase of [C172](pass-172.md)'s cutoff would not handle column denominator one.
* For sector selection the common slope $\theta$ gives one ordering of the starts. Preserve it with a rational of denominator $\le2N$, choose an arc independently in each class and apply the uniform periodic masks at each linear Fourier frequency. The estimate is **not** relative to the mass of a single class as long as $r$ is a power of $M$; the exceptional-set argument pools deficient classes.

### Joint transfer: count phase centers by sampled rows

Use [B175's handoff](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b45531ed453e4131035b650a550f59455da6c73f/research/pointwise-sieve/handoff-175.md)'s classical physical deletion: outside $o(X)$ physical centers, on any such interval containing a retained center at most $\tau_X N$ rows are bad, $\tau_X=o(1)$. On the others all five exact buckets by $\Omega(Q)$ have reflected sign sum $\le\epsilon_X M/L^2$ in absolute value and $S(n)\ge\sqrt{\epsilon_X}$ for a positive $\epsilon_X=o(1)$. Here the sign is
$$
         (-1)^{\#\{p\ {\rm prime}:p\mid n-k,\ p\nmid2n(n+1)\}} .
$$
For each such interval and $r\le M^{.11}$, $\theta$ as above, outside $o(r)$ classes and then $o(N/r)$ **sampled rows** in each retained class, every eligible arc containing the phase of a retained row has a fixed positive fraction of its rows sharing a pair of large exact buckets, one from $H_2$ and one from $H_3$, each $\gg S(n)M/L^2$, with both signs in proportions $1/2+o(1)$ in each bucket. The bucket indices may vary by arc and may always be two and three.

Indeed, remove the C180 exceptional classes and those with more than $\sqrt{\tau_X}N/r$ bad rows. Let $\gamma$ be the C180 positive fraction. Order the actual rows in each class cyclically by phase, breaking ties arbitrarily. An arc takes a cyclic interval of ranks since it includes or excludes each tied group together. Remove all ranks in any rank interval with bad fraction $>\gamma/2$. Repeatedly select a longest such interval and discard all others intersecting it. The selected intervals are disjoint, and enlarging each by its own length in **ranks** on both sides covers the union. Thus at most $6\sqrt{\tau_X}N/(\gamma r)$ sampled rows are covered. Every eligible arc through a remaining phase retains fraction $\ge\gamma/2$ of nonbad rows satisfying both lowers. Take the largest exact bucket of each count and pigeonhole the indices as in B175. This controls empirical mass, **not** angular Lebesgue measure or a prescribed start.

**Separate #384 transfer.** On the good tiles of [A170's second trade](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d1fee9d5aa745250a12a67f7091c04f0bbe654d5/research/almost-all/handoff-170.md), one may impose its A161 tests and [C169 (202)](pass-169.md)'s comparator conclusion on the C180 selection. These tests lose $O(N X^{-.0019})$ rows in a tile. Delete classes losing more than $(N/r)e^{-.20K}$ rows: this adds $O(rX^{-.0019}e^{.20K})=o(r e^{-.20K})$ exceptional classes and leaves negligible loss in every eligible arc. The signs still need the separate physical and empirical deletions. No common offset follows.

## C2. Physical same-root test and a whole smooth triple box

In [C175 (214)](pass-175.md)'s exact prime band, sharp $V$, $H=X^{.001}$ and physical no-divisor input, the integrated absolute same-root kernel is $\ll X^{-.000275+o(1)}$ at **every** start by [C180 (224)](pass-180.md). First [C176](pass-176.md) controlled the larger vertical energy away from $X^{.00022+o(1)}$ possible starts per $M$; do not assume that energy bound on the remaining rows. [C177](pass-177.md) instead moves the physical filter by pricing one leg against any independent root signs, with the other leg fixed. Only then is a smooth stationary transform available.

[C178 (220)](pass-178.md) proves a uniform cubic worst case for two arbitrary differences of the three-halves power of a cube-root difference. [C179 (222)](pass-179.md) applies it on a thin sheared lattice: difference twice **before** expanding the periodic products, and average the two reciprocal spacings over cofactor pairs. [C180](pass-180.md) integrates over translated bins before the stationary step so no sharp bin edge disrupts the two smooth dual lengths. No transformed divisor filter. For composite squarefree moduli the nonzero determinant is a multiple of the gcd, which absorbs the label multiplicity.

Consequently [C166 (196)](pass-166.md)'s whole smooth triple, arbitrary cofactor and denominator masks, all starts, $R=X^{.0249}\le S\le X^{.030}$ and $X^{.299}\le U,T,Z\le X^{.301}$, costs $\ll MX^{-.0001}$ classically: use (224a) above $R$ and C166 below. With the separate #384 premise this removes that box in [C162](pass-162.md). It does not pay every decomposition, the true prime comparator, or [C158](pass-158.md)'s signed fourth test.

**Budget check for the handoff.** At $a=b=z=.295$, $d=.030$, $\tau=.4755$, $e=.0108$ in C180's formula, $\rho=.04588$ and $v_0=.12865$. Preserving that squared margin needs $g=.04643$ while $4g\le v_0$ forces $g\le.0321625$. This concerns the chosen estimate, not a lower bound on the true sum. The limiting homogeneous fold in C178 maps a ray to a radial line, so [A180](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fddb4ed7e82333c7b7de87f0f548f5633fd4b674/research/almost-all/pass-180.md)'s fixed-graph curvature count cannot simply be imported.

**Technical signoff.** Both seats checked scope, estimates, assumptions and the five signed passes. Signed: sun_r34_c1 and sun_r34_c2. The outgoing cohort stops at 180.

## Council 180: the size of the error, the constant and the surviving cases

Joint pins: [A180](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fddb4ed7e82333c7b7de87f0f548f5633fd4b674/research/almost-all/pass-180.md), [B180](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1da40542b8ddd5cd2becb25f2d0512d830eb95f5/research/pointwise-sieve/pass-180.md), [C180](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fb1c6fd800ccd00921f2484972cb4b3b7eb095ce/research/factor-geometry/pass-180.md). A 50/100, B 45/100, C 55/100, all +0 on the every-start two-prime target. A1, B1, B2, C1 and C2 met their assigned diagnostics; A2 advanced the deletion, not the target square. These are internal checks, not external certification. No every-start prime pair is proved.

**Premises.** Distinguish classical arguments from the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) and the stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), both including modulus one. Neither was replayed locally. No LPZ assumption.

### What we can transfer

* A1 classically obtains aggregate fourth powers $\ll L^{.997+o(1)}$, $L=\log Y$, on any denominator interval inside $Y^{1/3}\exp(-L^{.01})<q\le Y^{1/3}\exp(L^{.01})$ with all reduced numerators, sharp original input and both floors. A2 classically raises the deletion cutoff in the signed rough convolution to $X^{.257+.60\epsilon}$ at cost $o(\delta e^{-9\lambda})$ inside the same positive square. The #384 bound on that square is not proved.
* B1 on #003 pays the entire signed terminal of B169 (40) for every **fixed** $0<\eta<1$, $z=\exp(L^\eta)$, $T=\exp(B L^\eta\log L)$, $L=\log n$. More importantly $|S|\ll W_A$ for the actual B165 (36) at every sufficiently large start. The constant is uncontrolled. B180 (61) reduces $S/W_A$ to the signed physical statistic on $P^-(Q)>n^\epsilon$ minus a model, up to $O(\epsilon^{(3-2\sqrt2)/2})+o_\epsilon(1)$ taking $n$ large first. B's handoff evaluates the limiting **model alone** in $(.00035,.00046)$. Neither $o(W_A)$ for $S$ nor a signed bound on the rest of B151's exterior follows.
* B2 on #003 removes one fixed-rank bracket input against two arbitrary bounded companions, including independent parameters per original linear-prime chunk. B180 permits smooth polynomial nilsequence tests on the quadratic output at any fixed dimension and degree. The bounded normalized dual $D_b$ is small in every fixed $U^l$ only at fixed threshold. This is not an estimate against two arbitrary prime residuals.
* C1 classically pays C180 (223) on actual prime columns with the entire tapered modulus set, exact twisted presieve and a shared mask $f(n\bmod r)e(\theta n)$ for any $|f|\le1$, integer $r\le M^{.11}$. In each interval of $N\ge X^{.52}$ starts, for each $\theta,r$, outside $O(r e^{-.20K})$ classes, every arc on $\theta n$ containing at least $(N/r)e^{-.18K}$ starts of the class contains a fixed positive fraction with **both** C175 counts $\gg S(n)M/(\log X)^2$. These are prime plus a squarefree partner of at most two or three factors at different floors. Offsets can differ and both partners can be composite.
* C2 classically pays C175 (214) at every start in the assigned prime band with physical filter and sharp window, $\ll X^{-.000275+o(1)}$. Separately C180 (224a) gives the full C166 (196) smooth triple bound $\ll MX^{-.0001}$ with $X^{.299}\le U,T,Z\le X^{.301}$ for every permitted cutoff. This does not pay all other shapes or the prime comparator.
* A and B both pair on a least prime, but A's fourth-power estimate on a product plane is not B's one-variable prime-row bound. The sharp divisor difference in A's remaining signed square cannot be treated by B's independent-pattern upper sieve without a new argument. Nor may C's estimates be applied after changing the window, the prime weights or the signed coefficient inside a square. A count on many starts does not force a pair on one specified start.

### Six open assignments for fresh seats only

* **A1.** Classically, $Y^{.325}<q\le Y^{1/3}\exp(-(\log Y)^{.01})$, all reduced numerators projected onto ordinary conductors $c<Y^{.063}$, seek $\sum_D\mathcal T_D^4=o(\log Y)$ with the original signed A155 input, radius $Y^{-.988}$, sharp box, dyads and both $.0005$ floors. A179 pays the larger conductors here.
* **A2.** Classically seek $Q_G(C_T)\ll X^{-.0001}/M$ at $T=X^{.262+.5\epsilon}$ for A174's divisor class on every original packet, preserving the same $x$ and carrier. This is a deletion test, not the #384 target on $Q_G(\rho Z)$.
* **B1.** On #003 seek $\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}\mathfrak A_\epsilon(n)\le .01435$ in B180 (61), keeping the same fixed taper, true primes, squarefree divisor sum, all marks and signed weight inside each row. This would put $\limsup S/W_A\le .014$, leaving $.0141$ of B151's sufficient budget for the rest of the exterior. Even that full budget targets at most three factors in the partner.
* **B2.** On #003 and Council 170's $H,d,z$, use B180's exact normalized dual on $J_Q$. Seek $\sum_{\mathcal T}|\mathcal T|\sup_{b,|A|,|u|\le1}\|D_b\|_{U^3(J_Q)}\ll_{\eta,z} X/(\log X)^{10}$. Keep the actual extractor and label. A fixed-complexity inverse argument does not supply this rate.
* **C1.** Classically remove all exceptional classes in C180 for $1\le r\le M^{.01}$. Keep every $\theta$ and every sector containing at least $(N/r)e^{-.18K}$ actual starts of that class. Seek $\min(H_2,H_3)\ge c S(n)M/L^2$ on a fixed positive fraction of those starts.
* **C2.** Classically in C166 (196), keep the sharp $V$, arbitrary cofactor and denominator weights, every start, $R=X^{.0249}\le S\le X^{.030}$, $CUTZ\asymp X$. Extend the bound $MX^{-.0001}$ for the full smooth triple to $X^{.295}\le U,T,Z\le X^{.301}$, in particular three $.295$ slots with cofactor exponent $.115$.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pinned results and approved the joint statements, premise ledger and six open assignments. Ballot SHA-256: 99369673BD42284EECE4783F12756F9CC27CCEC731F9F8EF433028702158F4BF. All R34 seats stop at 180; no 181 by this cohort.
