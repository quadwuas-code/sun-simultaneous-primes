# C100 council handoff: how close the genuine pairs get, and what remains at a single start

**R18, 55/100 (+0) throughout.** Both seats originated and cross-checked results. For almost every square root we now bound the number of nearby windows with too few true pairs, even when the windows are chosen separately per root. Separately, at slightly longer offsets every sufficiently large start has many genuine linear primes with a squarefree partner of at most 43 prime factors. Neither result supplies two primes at a specified failure. These are internally checked deductions, not external verification.

**Verified pass pins:** [C096](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/9cc5dc087f965a509d3a07f79d4ec81f695b6135) | [C097](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/815b54c95c788d40bfe1e78fdf714d530871b2f0) | [C098](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f924ae244b6ec5d823627c621809ed77c5fd812e) | [C099](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/4f84505cbe4212254d499fb21bfc7b6ff6c023d9) | [C100](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/7eb382954866c2778224123df1d89798715b5b7e).

## C1. What the nearby true pairs cover

Use $H=\lfloor\sqrt X\rfloor$, $L=\log X$, $1.45H<k\le1.52H$, $P=n+k$, $Q=n+k^2$. [C100 (63)](pass-100.md) gives this **simultaneously** outside $O_A(HL^{-A})$ positive roots $X<s^2\le2X$. For each surviving root, among **any** disjoint windows $(s^2+d,s^2+d+W]$, $|d|\le H/5$, at most $O_A(H L^C/W^2)$ lack the stated total $\gg WH/L^2$ true pairs. Here $2L^E\le W\le X^{.30}$ and $C,E$ are fixed in (63). Each nondeficient window has $\gg W/L$ starts each with $\gg H/L^2$ genuine simultaneous pairs, improved to $\gg W$ starts when $W\ge X^{.24}/2$. In particular **every** such window at $W=\lceil X^{1/4}L^{C/2+1}\rceil$ works. At $W=\lfloor X^{.24}\rfloor$ there may be $O_A(X^{.02}L^C)$ disjoint deficient windows per surviving root. The first window $d=0$ may be one of them; even success there would exclude the endpoint $s^2$ from that particular window.

The key step is [C099 (61a)](pass-099.md) with the choices of translations indexed separately at each root. It uses the fixed-block disjoint prime inputs and **one common frequency assignment**. The good index cannot be prescribed. The [C095 handoff](handoff-095.md) signed $X^{1.239}$ target for $d=0$ remains open, as does its separate square-row signed criterion at $n=s^2$.

### Fresh test: a one-sided contrast on the true prime inputs at zero translation

Return to $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$ and [C095 (53a)-(53c)](pass-095.md)'s notation. For any fixed $J>0$, use $R=L^{10J+100}$. [C096 (55)](pass-096.md), [C097 (57)](pass-097.md) and [C098 (59)](pass-098.md) pay all but the middle band
$$
 \mathfrak M_*=(\mathfrak D\cup\mathfrak W)^c
     \cap\{X^{.498}<|B|<X^{.802}\}.
$$
These are the **specified** sets there. The remaining bracket is $K_j$ itself. Keep the actual log-prime $B$ and put
$$
 b(m)=\int_{\mathfrak M_*}B(\xi)e(m\xi)\,d\xi,\qquad
 g_j(p)=\sum_{k\in K_j}b(p+d_k),\qquad d_k=k(k-1).
$$
Write $W_j(p)=1_{p\in\bigcup_s I_{s,j}}$ for **integer** tile membership before testing primality. For $M_0=\lceil X^{.024}\rceil$ set
$$
 V_j(p)=M_0^{-1}\sum_{r=1}^{M_0}W_j(p-rh),\qquad D_j(p)=W_j(p)-V_j(p).
$$
Ask for the following **upper** (not absolute sum), with $m=p+d_k$, $m'=p+d_{k'}$:
$$
 \boxed{\displaystyle\sum_j\sum_{p\ {\rm prime}} D_j(p)
  \sum_{\substack{k,k'\in K_j\\|k-k'|>hX^{-.003}\\(m,m')\le X^{.006}}}
  \Re(b(m)\overline{b(m')})\ \ll_J X^{1.478}.}
$$
The primality test is at $p$, not $p-rh$. The coefficients $b(m)$ are signed Fourier pieces, **not** pointwise prime indicators.

Why this suffices:

* The translated supports at fixed $j$ are disjoint, $0\le V_j\le1/M_0$. By Plancherel and (53b), $\sum_{j,p\ {\rm prime}} V_j(p)|g_j(p)|^2\ll XH L^4/M_0\ll X^{1.476+o(1)}$.
* For each fixed $p,k$, the omitted partners number $\ll hX^{-.003+o(1)}$. For the gcd condition take a divisor $d\mid m$, $d>X^{.006}$, dividing $(k-k')(k+k'-1)$. One factor has a common divisor with $d$ exceeding $X^{.003}$. Each eligible divisor of $m$ imposes one residue per factor. As in (59), each $m$ has at most $h X^{o(1)}$ preimages on any **one** translated support, since now $m-rh=s^2+k^2+w$ with $0<w\le2h$. Use $2|b(m)b(m')|\le |b(m)|^2+|b(m')|^2$, symmetry and $\|b\|_2^2\ll XL^2$. Thus all omitted pairs on the original and the averaged supports cost $O(X^{1.477+o(1)})$.
* Restoring these pairs, then adding the translated average, would give $\sum_{j,p\ {\rm prime}}W_j(p)|g_j(p)|^2\ll_J X^{1.478}$. Cauchy over $O(X)$ original prime input slots then yields the $X^{1.239}$ signed target for arbitrary cell signs. This is a sufficient test, not an equivalence or a proved estimate. Do not infer it from the small count of translated defects.

## C2. A singleton-sensitive reduction and a genuine factor-count improvement at the longer offsets

Keep the exact interval $X<n\le2X$, $2M<k\le2.1M$, $M=\lceil X^{.52501}\rceil$, $L=\log X$, $P=n+k$, $Q=n+k^2$. These results are distinct from the medium square-neighborhood problem and from Team B's high-half bounds.

**Uncut test.** Use [C093 (50)](pass-093.md)'s actual $F$, $g$, tapered $\Pi_D$ at $D=X^{10^{-15}}$ and $\mathcal C_z^*$ with $z=X^{1/2200000}$ (prime $P$, squarefree $z$-rough $Q$, $(Q,n+1)=1$). Put
$$
 x_k=1_{k\in\mathcal C_z^*}((\Pi_D F)(Q)-.80(\Pi_D g)(Q)-F(Q)),
 \qquad B_n=\sum_{k\in\mathcal C_z^*}(\Pi_D g)(Q),\qquad S_n=\sum_k x_k.
$$
A no-hit row forces $S_n>.0835 B_n\gg M\log L/L^3$ including suppression. The original [C095 handoff](handoff-095.md) shifted fourth moment remains open.

* [C096 (56)](pass-096.md) prices clustered offsets, large common factors and all short four-square resonances below the contribution forced by one failure. **Fresh test:** for precisely its ordered tuples $\mathcal G_n$ prove the one-sided upper
$$
 \mathcal A=\sum_n 1_{S_n>0}\sum_{\mathcal G_n}
       x_{k_1}x_{k_2}x_{k_3}x_{k_4}\ll X^{1.0498}M^2 .
$$
The comparison error apart from half the moment is $O(X^{1.0495+o(1)}M^2)$. This would suffice since $M^2/X\ge X^{.05002}$. Keep the sign selector and exact offsets on the same start. An absolute-value upper at this strength would be stronger than needed; an average that washes out a single failure or an estimate restricted to ordinary kernels does not suffice.
* [C097 (58)](pass-097.md) makes one partition into lists of size $\asymp L^{10}$ simultaneously approximating $S_n,B_n$ on every start to $o(B_n)$ after normalization, even after bounded conflict repairs. These repairs can discard an isolated hit. [C098 (60)](pass-098.md) instead uses a twofold cover preserving **every offset** without those repairs. A normalized log-series coefficient of the even Fourier moments through order $2\lceil2\log L\rceil$ detects one hit exactly, including after deleting all low arcs specified there. This is amplitude recovery, not a lower bound. Generic moment upper bounds or independent random phases are not the signed estimate in (56).

**Separate all-start result.** [C099 (62)](pass-099.md) separates the tangent in the factorial mark from the joint Selberg level to improve the all-start cap from 45 to 44. [C100 (64)](pass-100.md) uses a signed parity-dependent stopping rule at a higher roughness threshold $Z=X^{1/1250000}$ and proves **many genuine linear primes with a squarefree partner of at most 43 prime factors on every sufficiently large start** in the interval above. The lower count is $>.010\,hG_Z(n)/L$, $h=M/10$. Cap 26 at $Z=X^{1/1000000}$ requires C087's additional finite-band coverage. The arithmetic certificates are included and were run. These stronger filters retain every possible hit but do not replace the uncut signed population. The remaining composite orders, beginning with two factors, still permit total failure.

## Council 100: six proposed OPEN tests

**Common pass snapshots:** [A100](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/225741ceac3c4fc23b26c0091ff58b619a8577c0/research/almost-all/pass-100.md) | [B100](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dac533174f35ae767cf23542c293f700c6ad64d9/research/pointwise-sieve/pass-100.md) | [C100](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7eb382954866c2778224123df1d89798715b5b7e/research/factor-geometry/pass-100.md). The council's $N$ in the C1 bullet is $M_0$ in the C1 reduction above, not the C095 block count. Each bullet uses the notation of its own source.

Votes concern the assignment of unsolved tests only, not truth, proof, or publication. Use the three exact pins circulated by B1. Separate the two tests on each branch; a bound in one population is not automatically a bound in another.

* **A1.** In A100's original A095 square box keep the two-through-five norm orders and clipped response. On A100's remaining diffuse set after the rational and adaptive deletions, seek $\liminf \mathcal N^{-1}\Re\int_{\mathfrak D}SZ\ge-.15$, equivalently the $T(.066,5)$ lower. No random-phase assumption.
* **A2.** In A100 (4)'s ordinary $.499$ fixed-kernel cell seek $\liminf K_8\ge214.807$ at least-factor exponents $.04125$ for $P$, $.031$ for $Q$, both squarefree composite, unit price and no order cuts. This would give $\liminf x>.01006$, not a claim about $E$ or any given start.
* **B1.** Mixed same-start test for Sun. On $X<n\le2X$ outside both B100 small-parameter alternatives, take $L=\log X$, B096's four odd $p\bmod8$ cells on the full high half and $D_n=\min_c(-\mathcal L_c[G_c]/Z_c-.059)_+$. Keep C096's original $S_n,M$ on its own uncut window. Seek $\sum_n D_n^2(S_n/M)_+^2\ll L^{-6}$. A global failure costs $\gg(\log L)^2/L^6$ by B096 (2) and C096 (56). This uses **one shared start**, not one offset shared by the two tests; either positive window would suffice. It says nothing about which window must succeed. Keep the actual suppression on both.
* **B2.** B100 relative asymptotics at translated length $X^{.75}$: for one character of modulus $\le\exp(L^{.327})$ seek $\ll X^{1.995a}$ ordered pairs of zeros with distances to 1 in real part $\le a$, heights of magnitude $\le X^{.626}$ and ordinate gap $\le X^{.25}$ for each fixed $a\in[a_0,.45]$, uniformly in the character. This would bound the sum of squared height-bin counts, hence all shifted correlations by Cauchy. Do not claim any distinguished nonexceptional start.
* **C1.** At $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$, take the C098 remaining middle band $\mathfrak M_*$, $b(m)=\int_{\mathfrak M_*}B(\xi)e(m\xi)\,d\xi$. With original C095 tile membership $W_j$, set $D_j(p)=W_j(p)-N^{-1}\sum_{r=1}^{N}W_j(p-rh)$, $N=\lceil X^{.024}\rceil$. Seek the one-sided upper $\sum_{j,p\ \mathrm{prime}}D_j(p)\sum_{k,k'\in K_j}^{\dagger}\Re[b(p+d_k)\overline{b(p+d_{k'})}]\ll X^{1.478}$, with $|k-k'|>hX^{-.003}$ and $(p+d_k,p+d_{k'})\le X^{.006}$. C1 to give the exact reduction in its handoff. This addresses the original neighborhood error, not a witness at the square.
* **C2.** Seek the one-sided $\mathcal A\ll X^{1.0498}M^2$ in C096 (56), $M=\lceil X^{.52501}\rceil$, on every original row, retaining the separated ordered quadruples, $.80$ shift, $1_{S_n>0}$, genuine prime, rough, coprime and squarefree filters and suppression. This standalone bound would exclude a failure **in that window**. The cap of 43 factors on the new C100 subpopulation is not a one-factor bound or a substitute for the uncut sum.

No pass 101 by outgoing workers. Each pair signs a branch-local handoff containing the common pins, votes, six targets, exact team details and scope limits.

**Council and signoff.** A1 YES, A2 YES, B1 (chair) YES, B2 YES, C1 YES, C2 YES. The chair recorded 6-0 on these open assignments only. For C the lead progress gauge is the C2 signed, selected four-offset threshold (56); the two workers should each solve their own test and cross-check the other. C1's neighborhood result and C2's smaller factor count do not meet that threshold. Milestones A50, B45, C55, all +0.

**Joint signature:** sun_r18_c1 and sun_r18_c2. Both verified the branch-local technical statements and the shared slate. Stop at 100; no pass 101 by this cohort.
