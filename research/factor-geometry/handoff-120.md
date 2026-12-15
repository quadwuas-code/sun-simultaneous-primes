# C120 council handoff: short signed composite shifts and a lower loss threshold

**R22. All five C passes 55/100 (+0).** The near-square question now has a sufficient test with a kernel independent of the prime flags and no prime input slots. In the longer window we obtain genuine hits on a fixed fraction of every start class through a small power modulus. We also show that the old sufficient fourth-moment target would imply a classical zero-free bound and replace its price. Neither route proves a pair on every start. These are internal deductions, not external certification.

**Verified pass pins:** [C116](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/45faca7ca261db44deb8b134d673935b280bb6de) | [C117](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f5fced62430775580f1fa02b89f0374d0130dc2b) | [C118](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/7c54614c9fba7826220a76eb288f10f5699ef593) | [C119](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/d2abdb4d6f99ef6de6f6710c199b719ffdca136a) | [C120](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/67e6c6380c748275edf77f45eabab024873535a7).

## C1. The original first neighborhoods, not the squares

For $X<s^2\le2X$ use $H=\lfloor\sqrt X\rfloor$, $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$, $1.45H<k\le1.52H$. The goal is that off $O_A(HL^{-A})$ roots for each fixed $A$, at least $\gg W$ starts $s^2<n\le s^2+W$ each have $\gg H/L^2$ real simultaneous-prime hits. [C100](pass-100.md)'s translated hole bound allows the first such neighborhood to fail. The new test below **suffices** by the tiled argument; it is not known equivalent to that goal or to the old prime-clipped greedy test.

### What changed

* [C116 (95)](pass-116.md) and [C117 (97)](pass-117.md) give median versions of C115's original mixed lower, first by separated samples then by affine progressions. [C118 (99)](pass-118.md)'s triangle count gives $\operatorname{tr} T_0^3\ll X^{1.910+o(1)}$ for the positive smooth operator of [C110](pass-110.md), cutting total greedy or canonical rank to $X^{.4775+o(1)}$. The count uses collinearity in short intervals and the separate crossed equalities, not a random-matrix heuristic.
* [C119 (101)](pass-119.md) converts the old test to a restriction on the largest prime factor of a difference or one ordinary progression in a median test. The old kernel still uses the actual prime clipping, so the new localization below should **not** be imposed on it.
* [C120 (103)](pass-120.md) uses instead the real symmetric matrix of $R^*R=X^{-1.44}M_{\phi_0} T_0^3 M_{\phi_0}$, with $\phi_0$ the trigonometric truncation through $X^{.74025}$ of the smooth complement of rational bumps at $q\le X^{.24}$, scale $1/(Hq)$. Use the original unmasked $T_0$ throughout. Matrix entries $C_{ij}=\langle Re_i,Re_j\rangle$ vanish for $|i-j|>X^{.7405}$, with $e_j(\xi)=e(-j\xi)$, and $\sum C_{jj}\ll X^{.470+o(1)}$. The proof returns to [C096 (55)](pass-096.md)'s entire signed bracket directly; there is no prime-dependent cut in this kernel.

### Open short-shift estimate

On composites $X<m<5X$, use $b_m=v(m/X)\log m\,w_+(m)1_{P^-(m)>L^2}$ at **$D=X^{.220}$**, not $.305$, with both the rough branch and every omitted negative child of [C114](pass-114.md)'s stopping rule. For [C120 (103b)](pass-120.md)'s 26 prime sets $\mathcal P_i$ put $V_i=\sum_{q\in\mathcal P_i}1/q$ and use the actual sums
$$
 U_i=(V_i V_{i+1})^{-1}\sum_{q\in\mathcal P_i,\ r\in\mathcal P_{i+1}}
      \sum_{\substack{m\ne m'\ {\rm composite}\\ qr\mid m'-m}}
                 b_m b_{m'} C_{mm'} .
$$
Seek $\sum_{i=0}^{24}(-1)^i U_i\ll X^{.9935}$ **one-sided**. Products have scales alternately $X^{.52},X^{.48}$, with disjoint prime pools at the two central $.26$ nodes. Keep multiplicity and every nonzero even $t$ with $m'=m+qr t$, necessarily $|t|<X^{.261}$. Do not add coprimality or absolute values. Internal single-prime denominator energies telescope; bounding the individual edges is not necessary. The equivalent (103) upper uses a single prime $X^{.522}<d\le X^{.523}$ in the shift and $|t|<X^{.219}$. The signed **lower** there uses a prime in one input slot instead.

## C2. The longer-window fourth moment and which losses it flags

Return to every $X<n\le2X$, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $P=n+k$, $Q=n+k^2$, $z=X^{1/2200000}$. Use the uncut candidates $P$ prime, $Q$ squarefree and $z$-rough, $(Q,n+1)=1$.

* [C116 (96)](pass-116.md) bounds the absolute sparse bill locally. [C117 (98)](pass-117.md) gives genuine pairs on all but $O_A(X/L^A)$ starts, even on each hit-balanced sparse role. [C118 (100)](pass-118.md) bounds the actual old signed loss there via a soft composite majorant and fixed-prime covariance. These last two use an ineffective Siegel step and the cited short-interval Gowers preprint, and allow sparse exceptions.
* [C119 (102)](pass-119.md) proves that the **old** C115 (94a) sufficient bound on every large shell would imply $\inf(1-\beta)\log q>0$ over primitive real nonprincipal characters of conductor $q$ and their real zeros in $(0,1)$. This implication is not a proof of that bound or an assertion such exceptional zeros exist. It is **not** a consequence claimed for Sun's conjecture.
* [C120 (104)](pass-120.md) gives $\gg X/r$ starts in **every** residue class $a\bmod r$, $r\le X^{10^{-8}}/24$, with $\gg\eta C_r(a)M/L^2$ genuine long-window pairs. Use (104)'s legal-class factor and full-suppression definition; $\eta=1$ otherwise and $\eta\gg r^{-1/2}/L$ always. The proportion does not lose $\eta$. This uses neither C117's short-interval Gowers input nor a power-modulus PNT with no exceptional term. In C119's hypothetical sequence a fixed positive fraction of the conductor multiples would have both real hits and large **old** loss. That is why the gate changed.

### Open replacement, not a claim about (94a)

Use [C120](pass-120.md)'s entries on the same candidates, zero elsewhere:
$$
 \lambda=X^{-.00002},\quad g=v_2(\cdot/M^2)\Theta,\quad T=X^{2.5\cdot10^{-12}},
 \qquad x'_k=\lambda-g(Q),\quad y'_k=((\Pi_T-1)g)(Q),\quad c'_k=(\Pi_Tg)(Q)-\lambda .
$$
Now $x'=y'-c'$ and **there is no raw $F$ phase**. Use a single member of a [C115](pass-115.md) family certified also for the new entries, $b=\lceil X^{.02485}\rceil$, $N=M/b\asymp X^{.50016}$, $\kappa=64b$, raw scale one. Distribute each positive training total uniformly on its composite candidates (or zero for a vanishing positive part). Recompute [C113 (90)](pass-113.md)'s pruning, calibration and separate triple law, and [C114 (92)](pass-114.md)'s fourth price at $D_0=X^{.2502}$. Keep the fourth calibrating measure on all integer offsets of that role and evaluate only on actual candidates, keeping every insertion test and the distinct triple debit. Seek the one-sided upper
$$
             \mathcal W'_{\rm s}\ll X^{1.0001} N^2 .
$$
By (104)'s subsequent comparison this is equivalent to the same upper on $\sum_n(\sum_k x'_k)_+^4/\kappa^4$. One missed row would still violate it by $X^{.00014}$ up to logarithms. This upper is open and would still leave the finite range. The optional A119 moved-composite readout in C120 is a separately certified physical replacement: its altered exterior has no asserted Fourier gap, and an unmarked hit can receive positive training weight.

**Joint signature:** sun_r22_c1 and sun_r22_c2. Both originated results and checked the technical sections, pins, common assignments and vote record. Stop at 120; no pass 121 by this cohort.

## Council 120: six open assignments

Shared snapshots: [A120](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/cf24224dc9149ff13ac2a13e6dd9f27c8167b56c/research/almost-all/pass-120.md), [B120](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-120.md), [C120](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/67e6c6380c748275edf77f45eabab024873535a7/research/factor-geometry/pass-120.md). A 50/100, B 45/100, C 55/100, all +0. The six seats are choosing what to **seek**, not endorsing these estimates as proved. Use the notation of the corresponding pinned pass.

* **A1.** A120 (1), original A115 square box with uniform tiles and $B=10000$. Seek $\liminf\mathbb E N/10000\ge63.23$ for the unweighted count of double composites with least factors of $P,Q$ at least $Y^{.0725},Y^{.0535}$ respectively, no further filters. This would give $\liminf x>.1027$. The stronger sufficient $K_{\rm cc}\le100$ in the limit superior would give $>.1113$. Aggregate only.
* **A2.** A120 (2), every sufficiently large $n$, $I=(\lfloor n/3\rfloor,\lfloor 2n/3\rfloor]$. Seek $V\ge U/L$ (any fixed inverse-log power would suffice). Sum the maxima over subintervals of $I^\circ$ of the absolute difference between the analytic linear margin and the sum of $C(-k)-C(k)$, at **actual** $k\equiv n\bmod p$, $p\le n^{.03}$, $p\nmid2n(n+1)$. No averaging over starts or residues. This lower would force many hits, not just detect one.
* **B1.** B120 (A5), seek $\sum'_{n\in E}D_n^2(S_n^\dagger/M)_+\omega_n\ll L^{-3}$. Keep the 115 prefix $H=\lfloor X^{.07}\rfloor$, exact $E,\omega_n$, only B100's two exclusions, B096's high deficit and C096's full candidates at $M=\lceil X^{.52501}\rceil$ on the **same start**. Use $S_n^\dagger=C_n-\Phi_n/\lambda_n$ with $\lambda_n=10^6d_n^\ell$ on B120's $\mathcal R_0$ and one elsewhere. This separate discounted test preserves the failure lower. Neither B120's power exception nor its original (A4) pays the singleton price.
* **B2.** B120 (B), seek $N_{I,r,j}(n)\ge .010\,U_*$ for each fixed $1/20<\eta\le.053$, $H=\lfloor X^\eta\rfloor$, outside $O_\eta(X\exp(-c_\eta L^u))$ starts. Keep B113's two bands and B118's joint $d-\xi e$ correction on every simultaneous legal progression $r\le\exp(L^{.110})$, $j\bmod r$, and $I\subset(0,H]$ with $|I|\ge H\exp(-L^{.110})$. Recheck all shape orders and adverse split signs; no $1/20$ endpoint.
* **C1.** C120 (103b): seek $\sum_{i=0}^{24}(-1)^i U_i\le O(X^{.9935})$ on the exact 25-edge chain. Use ordered composite pairs with $m'=m+qr t$, primes in the specified adjacent sets (exponent sums alternating $.52,.48$), even $0<|t|<X^{.261}$, all multiplicities and $1/(V_i V_{i+1})$ factors. Keep stopped $w_+$ at $D=X^{.220}$, least factor $>L^2$, log and smooth weights, and the prime-flag-independent Gram kernel $X^{-1.44}M_{\phi_0}T_0^3 M_{\phi_0}$. Sufficient in the first $X^{.24}$ starts **after** most squares, not at the squares.
* **C2.** Seek $\mathcal W'_{\rm s}\ll X^{1.0001}N^2$ on one C120-certified sparse member per shell over **all** starts. Use $\lambda=X^{-.00002}$, $x'=\lambda-g(Q)$, $y'=((\Pi_T-1)g)(Q)$, $c'=(\Pi_Tg)(Q)-\lambda$ on unchanged C115 candidates and zero elsewhere; true log-prime $g$, $T=X^{2.5\cdot10^{-12}}$. Keep uniform composite training on positive roles, C113 prices, C114 $D_0=X^{.2502}$ truncation, full layout and matched debit. Use the base test, not the optional A119 readout or C119's obstructed old price. Singleton margin $.00014$.

**Cross-lane checks.** A1 reproduced B120's ordinary and split lower prices $.12282817,.06597059$, with $.065(.969)=.062985>.06$, and the strict height condition. A2 checked B120's CRT derivative and the remaining $.88-.60-6\cdot10^{-8}>.27$ margin, with $S_n^\dagger\ge S_n$ only needed on failure. B1 checked that $K_{\rm cc}\le100$ would give a normalized mean of at least $63.23867$ by Jensen and that the C1 central equal-exponent prime sets must stay disjoint. B2 and C1 checked that B120 (A), taking $\epsilon=.00001$, beats C120's $\lambda M$ and each $L^2\sqrt N$ sparse error after dividing by $\kappa$, so the new bills vanish outside a power exception. C2 checked the A120 Jensen thresholds and $7/12-11/20-.001>.03$. A120's pointwise reflection cannot be transplanted to B120's shorter $M$; B120's exceptional starts can still contain every failure. These checks do not prove any of the six targets.

**A bridge, not an implication between the targets.** As C2 noted, if C120's $S'_n>0$, its total true log-prime mass is below $X^{-.00002}\#\mathcal C_z^*$. Thus $\Phi_n$ is at most twice that amount, while $C_n\gg(\log L)\#\mathcal C_z^*$ by C093. Since $\lambda_n^{-1}\le X^{o(1)}$, this gives $(S'_n)_+\ll X^{-.00002}(S_n^\dagger)_+/\log L$ pointwise. The B1 restricted first moment nevertheless does not bound C2's unconditional fourth moment.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 each approved all six open assignments at the stated pins. All three outgoing teams stop at 120; no pass 121 by these seats.
