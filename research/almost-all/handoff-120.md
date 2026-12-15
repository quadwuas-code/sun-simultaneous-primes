# Almost-all handoff after pass 120

Continue [handoff 115](handoff-115.md), pin 9ff7d1886daef111b7042cb6112bfc6e024598b7. **R22 Persistent: 50/100 (+0) throughout.** Both seats produced original results and checked each other each pass. These are internal deductions, not external certification. Means, windows and error scales are different.

|Pass|Reviewed commit|A1 / A2|
|---|---|---|
|[A116](pass-116.md)|4cca218c7a452c546c900a261b734cbefb8c8232|One-sided signed diagonal with all composite orders / selected linear prime distributions through .1418.|
|[A117](pass-117.md)|2b2377f61437cbf40f2621ba6e2710647da69a51|Signed calibration on sliding single-row intervals / four-band staircase on true double composites.|
|[A118](pass-118.md)|bf8868dcae2b8bddd8eebb54be3858dfa0872091|CRT checkerboard on long square rows / fixed centers for two short-block tests.|
|[A119](pass-119.md)|b8c16861bf6745902f45e76c43d2285c1964b74b|Pointwise moving-start parallelograms / fixed-start reflection on .499 short blocks.|
|[A120](pass-120.md)|cf24224dc9149ff13ac2a13e6dd9f27c8167b56c|A tile test with unit counts alone / a reflected comparison on individual long windows.|

## A1. One observable, one unit per double composite

Keep [handoff 115](handoff-115.md)'s square box $Y\le r^2<2Y$, $H_0=\lfloor\sqrt Y\rfloor$, $H_0/2<k\le H_0$, $P=r^2+k\in(1.1Y,1.8Y]$, $Q=r^2+k^2$, $L=\log Y$. Average over **all** fixed-origin tiles meeting this box, side $\lfloor L\sqrt{B/F_1}\rfloor$, $B=10000$. Use A066's genuine pair mass $x$ on this box.

* [A116](pass-116.md) changes A115's signed omission rule, including the entire high-order tail. Its $.052$ floor and adverse-only ratio would imply $\liminf x>.093$ if its ratio is at most 300 in the limit. This does not prove A115's two-sided $\Gamma$ bound. [A117](pass-117.md) gives different, single-row estimates. For sliding $Y^{.45}$ intervals, $z=.014$, $\delta=.14$, the limiting RMS error between $1+h_{I,z}$ and $x_I$ is below $.000040$. Neither a lower for the signal nor a microscopic tile estimate follows.
* [A118](pass-118.md)'s four-corner difference uses true double-composite counts only. For $r\equiv1\bmod30$, $k\equiv0\bmod30$, take shifts $0,12,20,32$ with signs $+,-,-,+$. The sum recovers the original pair count to arbitrary inverse-log savings in $H_0$ except arbitrary-log exceptional rows. It uses C086's oriented difference proof, including the Hecke estimate stated without detailed proof in the Fouvry-Iwaniec paper. Do not use this precision on power-short windows; count magnitudes **after** summing each rectangle, not before.
* [A119](pass-119.md) needs no prime-distribution theorem. Every $n>1$ and $H$-window admits congruence-selected parallelograms of valid starts reconstructing $N(n,k)$ pointwise except $O(\sqrt H)$ offsets. Taking shifts $O_A((\log\log H)^4)$ in the offset instead costs $O_A(H/\log^A H)$. The moving starts are not constrained to squares. Each side corner encodes one of the original compositeness bits exactly; treating the corners as independent would be circular.

**New open test from [A120](pass-120.md).** For each original tile count $N$ actual positions with $P,Q$ **both composite**, $P^-(P)\ge Y^{.0725}$ and $P^-(Q)\ge Y^{.0535}$. No squarefree test, isolation, order cap, weighting, or auxiliary offsets. The primary target is $\liminf\mathbb E N/B\ge63.23$. A stronger sufficient route is
$$
 \limsup K_{\rm cc}=\limsup\frac{\mathbb E(640339-N)_+^2}{\mathbb E N}\le100.
$$
$640339$ is a fixed benchmark, not a fitted mean. Use the pooled denominator, not per-tile ratios. The proved calibration is $62.93970-o(1)\le\mathbb E N/B-x\le63.12728+o(1)$, by A109's joint sieve and A066/A067's **aggregate** genuine margins. The ratio bound gives $\liminf x>.1113$; simply proving $\liminf\mathbb E N/B\ge63.23$ gives $>.1027$. If $x\to0$, necessarily $\liminf K_{\rm cc}>130.20$. The mean bracket allows $x=0$ even within two percent of the benchmark. This is **not** a proof of either target or of the old centered $R_*$ test.

## A2. Separate the old short blocks from the new individual-start windows

On the original [A110](pass-110.md) fixed squarefree $m>0$ cell, $n=mr^2$, $P=n+k,Q=n+k^2$, $k\asymp X^{.499}$; keep the legal $k\bmod W$, frozen bump, ordinary row mean, length-$\lfloor X^{.45}\rfloor$ blocks with final merged block, and $U=\mathfrak S_{r,W}h/(WL^2)$. Do **not** pool before a positive part.

* [A116](pass-116.md) reaches the sampled AP exponent $.1418$ for the specified split moduli, **not unrestricted AP maxima** at that level. With $e$ the genuine linear-prime margin against squarefree $.045$-rough $Q$, $10.8028<e<14.1785$ outside negligible blocks. The upper $W_*\le7.96063-x-H_*+o(1)$ (thus $V_1\le7.96844-x-H_*+o(1)$) still needs a large A112 overlap $H_*$ or a different argument to reach $.25$.
* [A117](pass-117.md) and [A118](pass-118.md) give observable tests with explicit centers. Among squarefree double composites write $u,v$ for the least-factor exponents of $P,Q$; take $p=.080,b=.0739,z=.04125,q=.045,y=.012$. In block units let $A$ count $u\ge p,v\ge q$, $B$ count $z\le u<b,v\ge q$, and $J,K$ count $y\le v<q$ with $z\le u<b$ and $b\le u<p$ respectively. Use $C_1=A-B-J-K$, $C_2=A-B-2J-K$. Either $\limsup\mathbb E(-226.17652-C_1)_+\le.0927$ or $\limsup\mathbb E(-432.511-C_2)_+\le.1642$ implies A114's $\limsup V_1<.24218$ and A115's $\liminf x>.5709$ in **these** short-cell units. Neither is proved. The comparison errors to $V_1$ are $.14943$ and $.07794$, respectively, the latter down from A117's $.14761$ at its older center. These are not bounds on the actual hinges.
* [A119](pass-119.md) compares actual double-composite indicators at $k,-k$ on the **same** start. The negative offset is an auxiliary test only. A small-factor trigger on $n-k$ and a dead norm class kill the reflected prime and calibrate the remaining linear margin. Its $R$ gives $x=\mathbb E R+o(1)$; this is not a positive lower and has exceptional blocks.

**A120 new individual-start test, different window.** Let $n$ be unrestricted and large, $L=\log n$, $I=(a,a+h]\subseteq(0,n)$ with integer endpoints, $h\ge n^{7/12+\epsilon}$, $0<\epsilon<1/12$ fixed. Use [A120 (2)](pass-120.md)'s **finite** $U$ with $Z=n^{.0015}$, not the earlier block normalization. Specifically $U=h L^{-2}\prod_{p\le Z}(1-\nu_p/p)/(1-1/p)^2$, where $\nu_p$ counts roots of $PQ$ modulo $p$. Put $P=n+k,Q=n+k^2$, $C(k)=1_{\{P,Q\ {\rm both\ composite}\}}$, $D_0=n^{.03}$ and $I^\circ=\{k\in I:n-k>D_0\}$. The proposed target on $I=(\lfloor n/3\rfloor,\lfloor2n/3\rfloor]$ is
$$
 V=\sum_{\substack{p\le D_0\ {\rm prime}\\p\nmid 2n(n+1)}}
 \max_{J\subseteq I^\circ}
 \left|\frac1{p-1}\int_J\frac{dt}{\log(n+t)}
 -\sum_{\substack{k\in J\\p\mid n-k}}(C(-k)-C(k))\right|
 \ \ge\ U/L
$$
for every sufficiently large $n$, with the maximum over integer-endpoint subintervals. Timofeev's maximal theorem pays the linear-prime count in aggregate over moduli **for each start**. The difference $C(-k)-C(k)$ reads exactly prime $P$ with composite $Q$ on these residue classes. The observed $V$ counts genuine pairs with incidences up to inverse-log errors:
$$
 N(I)-O_\epsilon(U\log L/L)\le V\le
 C_A\log L\,N(I)+O_{A,\epsilon}(hL^{-A}).
$$
The signed version $T$ in A120 instead recovers $N(I)$ up to $O(U\log L/L)$ with inverse-log error on the other side. **Use the upper on $V$** to deduce hits from the proposed lower since $U\gg h/L^3$. This would force $N(I)\gg U/(L\log L)\gg n/(L^4\log L)$ in the middle third, much stronger than a single hit. The fallback $V\ge U/L^b$ for any fixed $b>0$ also suffices for existence by taking $A>b+4$. No lower on either statistic is proved. In particular this test does not discriminate a single rare hit at unit resolution. Short-block or pooled estimates cannot substitute for the individual-start lower.

**Signed off: sun_r22_a1 and sun_r22_a2.** Each seat checked the other's proof, constants and scope. The R22 cohort stops at 120.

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
