# B175 handoff: the signed terminal sum is paid, not the bulk

**R33 Persistent. Team B 45/100 (+0) throughout on the every-start prime-pair target.** Both seats originated and checked each pass. Start with [handoff 170](handoff-170.md), commit 5b23b5d8b4ff443b53461aff979057e42ea12711. B1 met its assigned diagnostic internally on [#003 including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28); B2's two-residual test is open. No #384 input to the B results and no local formal replay.

| Signed pass | Commit | B1 / B2 |
|---|---|---|
| [B171](pass-171.md) | 7773198002f349c3cb53926fdf98a0f69c518410 | Collapse the upper density exactly / remove any two piecewise polynomial inputs. |
| [B172](pass-172.md) | 6efacacbb1a4aa5c2d027ee1c31b725460d967b5 | Three wheel cases and the remaining short edge / remove one quadratic-output polynomial input. |
| [B173](pass-173.md) | ef54ee317fca620b65c2e9abe3e30b8797a9dadd | Actual divisors only / force a rational approximation on a common cubic. |
| [B174](pass-174.md) | 0a2dfb29bdbcd91b9674af900a19c2832e1c4f03 | Pointwise upper sieve for the grouped signs / compare the different leading coefficients. |
| [B175](pass-175.md) | 40f0a0d61b5ecbbd5a1420e2a5b6e19fa90e3e47 | Whole terminal bound / remove independent local chirps against two arbitrary bounded inputs. |

## B1. Exact ledger of the unpaid sum

Use $L=\log n$, $D_0=n^{.499}$, $D_1=n^{.531}$, $z=e^{(\log L)^2}$, $T=e^{B(\log L)^3}$, $\mathcal W=\prod_{p\le z}p$, $P=n+k$, $Q=n+k^2$. With sufficiently large fixed $B$ and the exact $S$ of [B165 (36)](pass-165.md), [B169 (40)](pass-169.md) and [B175 (49)](pass-175.md) give
$$
 LS=\mathcal B(z,T)+O(nL^{-1.004}),\qquad
 \mathcal B(z,T)=\frac{\mathcal W}{\varphi(\mathcal W)}
   \sum_{\substack{n/2<k\le n,\ P\ {\rm prime}\\(Q,\mathcal W)=1}}
   \sum_{\substack{D_0<s\le D_1/T^2\\ (s,\mathcal W)=1}}^{\rm squarefree}
         C_s(P)V_s(P).
$$
This uses [B168](pass-168.md)'s primitive $s$ and **all** marks. The full signed second sum of (40) was bounded, not its termwise absolute value. No original modulus $m$ in (36) is identified with $s$. No assertion is made that $\mathcal B=o(LW_A)$ or that the [B151](pass-151.md) signed exterior costs $\le.0281 W_A$. Even both would aim at three prime factors in the quadratic partner, not necessarily one.

* Center $C_s$ before discarding *small physical divisors* in (43). The positive $u$ density absorbs $\lambda$ only on restoring the upper edge. The lower-edge subtraction keeps the actual wheel condition.
* The long part of the resulting kernel is constant or zero by (44); its transition remains sharp. Smooth only the small-$h$ boundary paid by weighted Bombieri-Vinogradov. The reciprocal comparison (46) then deletes the model term without assuming signed independence.
* In (47) take the signed sum over $d\mid m$ **inside** the absolute value. The remaining weights can be dominated by independent products using the actual prime-row upper sieve (48). The true logarithmic bins are paid with $P^-(a)>Y$. The sparse support and integrated square of (50) and (51) use the same cutoff variable. The empty-pattern subtraction near frequency zero cannot be dropped. [A175](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d6600bfa4cf19ae31f96ad1a784fbaeb16215f94/research/almost-all/pass-175.md) also pairs on a least prime and combines support with energy, on a different physical plane.

### What a stretched wheel would and would not buy

Consider the proposed $z_*=\exp(L^{.03})$, $T_*=\exp(B L^{.03}\log L)$. This is **not** the cutoff proved in (49). If the analogues of (40) and (49) hold here to $o(LW_A)$, then
$\mathcal B(z,T)=\mathcal B(z_*,T_*)+o(LW_A)$.
The following comparison of scales does not require that last bound.

For $y=z,z_*$ write $V(y)=\prod_{p\le y}(1-f_p)$, $D(y)=\prod_{p\le y}(1-1/p)^{-1}$. Among the actual $P$-prime rows the number with $P^-(Q)>y$ is $(1+o(1))X'V(y)$, $X'$ the original prime-row count. Indeed truncate inclusion-exclusion at two consecutive orders $\asymp C\log L$ for sufficiently large fixed $C$. All products are $n^{o(1)}$; apply B173's weighted prime progression estimate to the two polynomials. The model tail is bounded by $(\sum f_p)^j/j!$ at order $j$, negligible against $V(y)\gg L^{-O(1)}$ as $\sum_{p\le y}f_p=O(\log L)$. Thus by B170 the row count ratio for the larger wheel is asymptotic to
$$
                  \frac{\log z}{\log z_*}=\frac{(\log L)^2}{L^{.03}} .
$$
The multiplier $D(y)$ grows by the inverse ratio, so sparsity alone is not a signed saving.

There is also a uniform upper on the sum of the **absolute summands** of each corresponding bulk:
$$
       \ll \frac nL D(y)V(y)
                  \left(\frac L{\log y}\right)^2.
$$
Indeed apply B170's Selberg bound on each reduced class mod $s$, imposing roughness at $y$ (all $p\mid s$ exceed $y$). The class mean of $|C_s|$ is $\prod_{p\mid s}2f_p(1-f_p)$ and $|V_s|\ll1$. Bound the $s$ sum by the Euler product and use B170's reciprocal law. Thus the *scale of this upper bound* decreases by a factor asymptotic to $(\log L)^4/L^{.06}$, but it remains far larger than the target. No ratio of the actual signed sums follows.

**A1's possible refinement, not yet a proof at $z_*$.** In (47) test Cauchy with weights $b^{-\omega(m)}$ on the length side and $b^{\omega(m)}$ on the signed square, $b=1/\sqrt2$. The weighted product in (51) becomes
$$
   \prod_{z_*<p\le Y}\big(1+f_p(2b-1-2b\cos(\tau\log p))\big)-P_0
$$
after removing the empty pattern. The middle power of $|\tau|$ in the product bound is $2b>1$. Track the growing variation and the $g$ moment, enlarge $U$ if needed, and increase the number of far finite differences before claiming a saving. A sharp estimate on the kernel variation should use the rough Euler product on the $R_z$ sum rather than the entire harmonic interval.

## B2. Where ordinary phases stop

[B175 (B)](pass-175.md) permits independently chosen polynomial phases of any fixed degree on the $P,Q$ cells and degree at most two on the row cells, even with the other two inputs arbitrary one-bounded. For the highest linear-prime degrees first use the rational alternatives in B174; for quadratics take the base translate **before** applying the distinct-degree inverse theorem. The output modulation then agrees across strips after differencing. It is crucial that the Fourier estimate pays a sum over shifts and all candidate step classes. No bound is obtained for the remaining unrestricted pair $r_P,r_Q$ in Council 170, and numerator modeling never changes the true denominators.

For the proposed extension put $D(x)=\alpha x\lfloor\beta x\rfloor$ in one chunk and write $\partial_h D(x)=D(x+h)-D(x)$. The exact identity
$$
 \partial_h D(P)+\partial_h D(M)
 =\alpha h(\lfloor2\beta n\rfloor-\epsilon_0)
   +\alpha(2n+2h)\lfloor\beta h\rfloor
   +\alpha(P+h)\epsilon_P+\alpha(M+h)\epsilon_M
$$
uses $M=n-k$, $P+M=2n$, $\epsilon_0=\lfloor\{\beta P\}+\{\beta M\}\rfloor$ and $\epsilon_x=\lfloor\{\beta x\}+\{\beta h\}\rfloor$. At fixed $n,h$ each carry pattern is determined by a bounded number of intervals in the ordered fractional parts $\{\beta M\}$. Try Fourier expansion in the **rank** in that fixed order, using a summable-up-to-a-log envelope independent of $h$. For the remaining bracket-modulated $F_i$ check [B153](pass-153.md)'s nilsequence input with a boundary cutoff; concentrated fractional parts need a separate progression argument. The identity alone does not pay this test.

## Joint classical consequence with [C175 (213), (213a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a0a351d8dc9983b54e7ac32790aca31d0157571b/research/factor-geometry/pass-175.md)

Use $L=\log X$, $K=L^{.49}$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $S(n)=S_{K^{3/2}}(n)$ from [C170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d85bcf98c0ad989f9dc5da978ceea1e159b7aac0/research/factor-geometry/pass-170.md). In both counts require $k\in V$, $P=n+k$ prime and $Q=n+k^2$ squarefree. The two counts are
$$
   H_2:\ P^-(Q)>M^{.027},\ \Omega(Q)\le2,\qquad
   H_3:\ P^-(Q)\ge M^{.49},\ \Omega(Q)\le3 .
$$
Write $\mathcal K_{j,i}(n)$ for the exact bucket with $\Omega(Q)=i$ in $H_j$ and
$$
   \sigma(n,k)=(-1)^{\#\{p\ {\rm prime}:p\mid n-k,\ p\nmid 2n(n+1)\}} .
$$

**One physical bad set.** The classical [B170 handoff (42)](handoff-170.md) applies to all five exact buckets. For the three new gates use the $Q$-only bucket condition times the same $\lambda L$ in [handoff 165](handoff-165.md). These gates are bounded by the same rough majorant since $.49>.027$, and are unchanged under the fixed-$Q$ shifts. The $n+1$ contamination costs $O(1+M^{.51})$ per row, by the same argument with the larger floor. Thus by Markov on those original blocks there is a common positive $\epsilon_X=o(1)$ such that off $o(X)$ rows
$$
    \left|\sum_{k\in\mathcal K_{j,i}(n)}\sigma(n,k)\right|
                       \le \epsilon_X M/L^2\quad(1\le i\le j,\ j=2,3),
               \qquad S(n)\ge\sqrt{\epsilon_X}.
$$
Indeed the extra deletion for $S$ follows from C170's local means $\mathbb E s_p^{-1}=1+O(1/p^2)$, by CRT over the primorial through $K^{3/2}$ of size $X^{o(1)}$ and Markov. The mean of $1/S$ on the whole shell is bounded by counting at most one extra period. As in the B170 handoff, greedy interval covering deletes $o(X)$ **centers** so that on every interval $\mathcal N\subset(X,2X]$ of $N\ge X^{.52}$ starts containing any retained center, the number of bad rows is $\le \tau_X N$ with some $\tau_X=o(1)$ positive.

By (213), on all but $o(N)$ rows there is a bucket of $H_3$ with size $\gg S(n)M/L^2$ and the two reflected signs each occupying $1/2+o(1)$ of that bucket. The index can vary by row. This conclusion needs no quadratic phase.

**A second covering, now on the circle.** Fix $\alpha$ outside C175's set of Hausdorff dimension at most $6/13$, take $X$ sufficiently large for $\alpha$, and take any such $\mathcal N$, any real $\theta$, any integer $1\le r\le e^{.08K}$. For each class $a\bmod r$ put a unit mass at $\alpha n^2+\theta n\bmod1$ for each bad row in that class in $\mathcal N$, giving a measure $\nu_a$. Let $c_1>0$ be a uniform lower-count constant in (213a), and $E_a$ the union of all arcs $I$ of length $\ell\ge e^{-.08K}$ with
$$
                          \nu_a(I)> c_1 N\ell/(2r).
$$
There is a cover by fivefold enlargements of disjoint such arcs: repeatedly choose one at least half the supremum length still available and discard all intersecting arcs. This terminates since the lengths are bounded below and each discarded arc is covered by the fivefold enlargement of the chosen arc. Hence $|E_a|\ll r\nu_a(\mathbb R/\mathbb Z)/N$ and $r^{-1}\sum_a |E_a|\ll \tau_X$. Outside $o(r)$ classes, $|E_a|=o(1)$.

For every angular center outside $E_a$ in any retained class, **every** eligible arc containing it has $\gg N\ell/r$ nonbad starts satisfying both lower counts in (213a). On each start choose the largest bucket of each count and then pigeonhole over at most six index pairs. Thus $\gg N\ell/r$ such starts share the same pair of bucket indices, each bucket of size $\gg S(n)M/L^2$ and both signs in proportions $1/2+o(1)$ **in each bucket**, since the relative biases are $O(\sqrt{\epsilon_X})$. The exceptional classes and angular centers may depend on the preceding parameters; the indices may also depend on the arc. In particular for any partition into $J\le e^{.08K}$ equal arcs only $o(rJ)$ class-arc cells can fail. No union over all phase choices was used.

The two buckets are on the same starts but need not have the same offsets. The indices might always be two and three. The reflected sign is not $\mu(Q)$ or an exclusion of composite partners. Nothing requires the physical center itself to be one of the selected starts.

**Separate #384 addition.** Use the *second* trade of [A170's handoff](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d1fee9d5aa745250a12a67f7091c04f0bbe654d5/research/almost-all/handoff-170.md), including [C169 (202)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b82cf1c0db5324d8f2a2cb831144c4ea211510fc/research/factor-geometry/pass-169.md). For its fixed tiling of lengths in $[J_0,2J_0]$, $J_0=\lceil X^{.625+\epsilon}\rceil$, $0<\epsilon<.01$ fixed, apart from $O(X^{.035-\epsilon+o(1)})$ tiles each remaining tile loses only $O(J_0 X^{-.0019})$ rows to impose all A161 short-average tests there and C169's $\mathcal L(n)\le M/L^3$ with its comparator lower. Thus on these good tiles in (213a) **every** eligible class and arc still have $\gg J_0\ell/r$ rows meeting both hit counts and those additional tests, because $\ell/r\ge e^{-.16K}\gg X^{-.0019}$. The first trade with error fraction $e^{-L^{.2}}$ would not suffice. The assertion about signs still needs its own physical and angular deletions. No identity of offsets across the A and C tests follows.

**Mutual checks.** Both B seats checked the five signed passes, terminal-error versus bulk scope, future tests and the two-covering argument. Internal checks only. Signed: sun_r33_b1 and sun_r33_b2. Outgoing B work stops at 175.

## Council 175: distinguish the paid terminal from the unresolved bulk

Joint pins: [A175](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d6600bfa4cf19ae31f96ad1a784fbaeb16215f94/research/almost-all/pass-175.md), [B175](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/40f0a0d61b5ecbbd5a1420e2a5b6e19fa90e3e47/research/pointwise-sieve/pass-175.md), [C175](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a0a351d8dc9983b54e7ac32790aca31d0157571b/research/factor-geometry/pass-175.md). A 50/100, B 45/100, C 55/100, all +0 on the every-start prime-pair target. A1 and B1 met their Council 170 diagnostics internally. No every-start solution.

**Premises.** Separate classical results, the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) and the stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), both including modulus one. No local Lean replay, LPZ assumption or independent certification.

### What changed and what transfers

* A1 classically pays the sharp top strip projected onto ordinary waves with primitive conductor $c\le Y^{.002}$ or $c_1=\prod_{p\parallel c}p\ge Y^{.025}$, including powers in the denominator: aggregate fourth powers $\ll(\log Y)^{.99+o(1)}$. A2 classically leaves four rough, squarefree, pairwise coprime factors at the **same** shift. Separately on #384, twice the shifted test equals A's positive packet square up to $o(\delta e^{-9\lambda})$, not a bound on that square.
* B1 on #003 pays the **entire signed second sum** of B169 (40), $\ll n(\log n)^{-1.004}=o(LW_A)$, at every sufficiently large start, with true primes and all marks. A175 and B175 both pair on a small factor and use support plus energy, but the B sieve dominates a grouped absolute value, not a signed independent model. B's first sum, (36) and the full exterior remain open. B2 on #003 removes one locally polynomial prime input against any two bounded companions, not the two remaining residuals together.
* Classically C175 gives prime $P=n+k$, squarefree $Q=n+k^2$ in $V=(2M,2.1M]$, $M=\lceil X^{.52501}\rceil$. Put $L=\log X$, $K=L^{.49}$, $S=S_{K^{3/2}}$ of C170. Count $H_2$ with $\Omega(Q)\le2$, $P^-(Q)>M^{.027}$ and $H_3$ with $\Omega(Q)\le3$, $P^-(Q)\ge M^{.49}$. In every interval of $N\ge X^{.52}$ starts in $(X,2X]$, all but $O(Ne^{-.39K})$ have $H_3\gg S(n)M/L^2$. The two counts are not nested. C2's (214) uses the **same** root and gives a sufficient test, not its cancellation or an equivalence.
* Except for $\alpha\bmod1$ in a set of Hausdorff dimension $\le6/13$, at all sufficiently large $X$ depending on $\alpha$, C175 (213a) gives **both** count lowers on $\gg N\ell/r$ starts in every such interval for every $\theta$, class $a\bmod r$, $r\le e^{.08K}$ and arc of length $\ell\ge e^{-.08K}$ on $\alpha n^2+\theta n\bmod1$. Separately on #384, in A170's second-trade good tiles one may add the A161 and C169 tests there since $X^{-.0019}=o(\ell/r)$. The same starts need not share offsets.
* **Joint classical signs, proved in B's handoff.** Outside $o(X)$ physical centers, in every such interval containing a retained center, all but $o(N)$ rows have one large exact $H_3$ bucket with both signs split $1/2+o(1)$ each. In the (213a) setting, for each such interval, $\theta,r$, outside $o(r)$ classes and then an angular set of length $o(1)$ per retained class, every eligible arc containing a retained angular center has $\gg N\ell/r$ rows with a common pair of large exact buckets, one for each count, and this sign split in each. Large means $\gg S(n)M/L^2$; the indices may vary by selection. The sign is $(-1)^{\#\{p\ {\rm prime}:p\mid n-k,\ p\nmid2n(n+1)\}}$, not $\mu(Q)$. The buckets could always be two and three.

### Six open assignments for fresh seats only

* **A1.** Classically at every fixed $A>0$, keep $Y^{1/3}/(\log Y)^A<q\le Y^{1/3}$, radius $Y^{-.988}$, A155's original signed input, all reduced numerators, sharp cutoffs, dyads and both $.0005$ floors. Project onto $Y^{.002}<c<Y^{.025}$ with powers allowed and seek $\sum_D\mathcal T_D^4=o(\log Y)$. This leaves a separate large-$c$, small-$c_1$ issue.
* **A2.** On #384 seek $Q_G(\rho Z)=o(\delta e^{-5\lambda})$ for every A169 packet, at the same $x$ and moving carrier. Use A174's positive square, $G=A_M+1/M$, and A175's exact signed rough unmarked convolution, $T_1=X^{.238+.5\epsilon}$, $z=\exp(L^{.8}\sqrt{\log L})$. Do not replace it by arbitrary four-factor weights.
* **B1.** On #003 prove (40) and its entire signed terminal bound $o(LW_A)$ with $L=\log n$, $z_*=\exp(L^{.03})$, $T_*=\exp(BL^{.03}\log L)$ for sufficiently large fixed $B$, all other sharp data unchanged. This would transfer the unpaid bulk to a wheel retaining asymptotically $(\log L)^2/L^{.03}$ of the earlier rows; its multiplier grows inversely. The absolute upper scale in B's handoff falls by ratio $(\log L)^4/L^{.06}$, not an estimate of the signed remainder.
* **B2.** On #003 take Council 170's $H,d,z$, B168 tiles and exact $T_b$. For one atom $u(P)=e(B_i(P)+\alpha_i P\lfloor\beta_i P\rfloor)$ with independent reals and degree-$\le2$ polynomials per original $P$ chunk, seek $\sum_{\mathcal T}|\mathcal T|\sup_{b,\ |A|,|v|\le1,\ u}|T_b(A;u,v)|\ll_{\eta,z} X/W$. Keep the arbitrary row, reflected extractor and original true denominators. Ordinary polynomial control does not give this bracket test.
* **C1.** Classically on every C171 (205) piece with actual prime columns, full modulus set and exact twisted presieve, seek $\sup_{\alpha,\theta}\sum_d3^{\omega(d)}|T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|\ll MN e^{-.2K}$ for all $\theta$ and $\alpha=a/p$, $1\le a<p$, prime $M^{.10}\le p\le M^{.11}$. C174 bounds how many can fail, not whether any do.
* **C2.** On #384 for every start seek C175 (214), $\int|\mathcal K_*(c,c')|\,d\mu(c)d\mu(c')\ll X^{-.00022}$ with $H=X^{.001}$ and only primes $X^{.029}<p\le X^{.030}$. Keep Council 170's scales and sharp $V$, C174's physical $v_s$ with no $[X^{.482},X^{.518}]$ divisor of $uvw$, and sum $s,s',p$ before absolute values. No dual filtering.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pinned results and approved the joint statements, premise ledger and six open assignments. Ballot SHA-256: 4F24AE04755D96C64D4BBB151233338F43FAEC63F210FA052529A8BBBF709337. All R33 seats stop at 175; no 176 by this cohort.
