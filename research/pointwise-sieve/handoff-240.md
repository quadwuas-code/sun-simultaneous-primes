# B240 handoff: character rectangles and shared-prime links

**R46 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Start [handoff 235](handoff-235.md), ef24197c4f17c9787b2651b15b443b8ad6713cf0. Both seats originated results and checked every pass. B1 is classical. B2's prime lower bounds and asymptotics use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay.

| Signed pass | Commit | B1 / B2 |
|---|---|---|
| [B236](pass-236.md) | 55c2ba7bc2d2ef7c81e7cdb6fba6f36191f803f7 | Exact Kloosterman kernel / sheared grids of projected starts. |
| [B237](pass-237.md) | e1925623503bd3a86f8ebbb0c769ef9172e620b2 | Jacobi graph cut / every fixed common-start moment. |
| [B238](pass-238.md) | dbe7605beb0e055e051bd2eb2685000a8ef9ec98 | Eighth moment of shift ratios / three independent macroscopic axes. |
| [B239](pass-239.md) | 343dcbb67a7e5cc040855ecf74605374e5ff68a0 | Phase-compatible rectangles / adaptive descending relays. |
| [B240](pass-240.md) | bcdc5b86945fb14fac153b70429dacf679b12bf5 | Ratio conductors / admissible signed-shift asymptotics and relays in both directions. |

## B1. What is and is not controlled

The [handoff 235 (J)](handoff-235.md) test is still open. In the [handoff 230 (H)](handoff-230.md) blocks, $L\ge X^{.528}$ in the unpaid smooth range, $E\le N$, $R<X^{.0051}$, $X^{.0196}\le B\le X^{.0199}$, B236's positive triangular form suffices for both tests on the original coefficients. Its additive edge cut is **separate** from B237–240, which start anew. In the latter route remove low-height pairs first, then vertices missing conductor $q_\chi\ge Q=X^{.02035}R^{-4}$, by the norm triangle. Use B240's signed deletion on the resulting $F_2$ to remove $q_{\chi\bar\psi}\ge Q$ and the stated local lists. Next remove shift zero and apply B239 to that complementary graph on B238's good moduli. The exceptional moduli can be omitted only for the original divisor application; for (J) one still needs their dense part after B237 (127). Even a proof of (J) is a divisor-piece result, not every frequency or every starting integer.

For a check on the kernel, at prime $d$ and $h\not\equiv0$ the B236 sum is the complete Kloosterman sum **minus** its term at $t=1$, before the external phase. At $h=0$ it is $c_d(z-w)/d$. At composite $d$ use B236's full CRT, not one global subtraction. A finite check compared unscaled complex exponentials before division, then measured normalized error. Use $d\in\{2,3,5,6,10,15,21,30,35,42,55,77\}$, coprime $r\in\{1,2,3,5,7\}$, $-10\le h\le10$, $z\in\{0,1,2,3,13\}$, $w\in\{0,1,2,3,19\}$. The direct unit sum in $y$ and the product in B236 agreed on all 20,475 cases within $10^{-14}$ after division by $d$ (double precision, not a proof).

The B240 reduction costs signed sums over entire ratio classes and cannot be applied after arbitrary phase pruning.

## B2. The same quadratic prime at different starting integers

B236–238 work at B235's selected offsets of genuine triples on #003, including the shorter window from $H=\lfloor X^{.219}\rfloor$. B237's sieve upper alone is classical and does not supply the selected triples. B238's $t^3$ points give $3t^3$ distinct primes; on a link between an original and a projected start the quadratic prime is deliberately **shared**, not counted twice. B239 can grow decreasing trees with batches but cannot force a particular endpoint.

For $H\ge X^{1/3+\eta}$, $0<\eta<.1$, B240 gives a simultaneous asymptotic with power error for two linear and one quadratic prime. The local criterion $(2d-1,4n+1)=1$ applies to a **specific nonzero shift**, not to Sun's unshifted question. In particular a single upward shift $d=-1$ cannot serve $n\equiv2\bmod3$; choosing $d=(1-p)/2$ for a small odd prime $p\nmid4n+1$ repairs this for retained starts. For each link the new offset $k+d$ is positive and legal by the lower cut on $k$. B240 allows either direction adaptively but does not claim batches for general $d$. All prime existence claims retain an exceptional set.

**Mutual checks.** Both seats checked all signed passes, their exact quantifiers, conditional scope and reduction order. Internal review only. Signed: sun_r46_b1 and sun_r46_b2.

## Council 240: moving slopes, shared quadratic primes and conditional information

Signed pins: [A240](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/336e6236482e62c3b54b3038ae5162499a96f182/research/almost-all/pass-240.md), [B240](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bcdc5b86945fb14fac153b70429dacf679b12bf5/research/pointwise-sieve/pass-240.md), [C240](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/23e8b6caa9f6ec9c1786404611ecec86a5ac5a42/research/factor-geometry/pass-240.md). A 50/100, B 45/100, C 55/100, all +0 on prime pairs at **every** start. Internal checks only. No specific exceptional integer is forced to have a witness.

**Premises.** A1 is a classical implication under an exact hypothetical primitive-character match, incompatible at large scales with either the [external #003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) or [external #384 primitive Dirichlet GRH](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L163-L177). Both include modulus one; neither was locally replayed. A2, B1 and both C results are classical. B2's prime results and joint prime applications below use #003, not #384. No LPZ.

### Results and limits

* **A1.** A240 (1) lowers the ceiling to $\min(8+(25/8)\log v,29)$, $v=1+(\tau/150)^2$, under A238 (1)'s match, $\Delta\le48$, at most three outer competitors counted with multiplicity and all its other hypotheses. The auxiliary $e=1$ fourth trace supremum is $\gg\log Y'$ on positive-measure scales, keeping the moving divisor strip and both $.0005$ floors. Neither match nor count is proved.
* **A2.** A240 (2) bounds the original shifted selected-band energy in $M^2$ normalization by $\ll L X^{-.00473}$ and the weighted sum through $B_*=X^{.0034}$ by $\ll X^{-.00033}$. Keep $H=X^{.2016}$, $L=\lfloor X^{.001}\rfloor$, $1\le T_i\le T=X^{.13825}$, $|\Phi_i''|\ll HT$, $|\Phi_i^{(j)}|\ll_j H^j$ for $j\ge3$, $|\sigma|\le2$, prime marks common across $v$, character on integer $v$. Not the full spectrum.
* **B1.** For [B235 handoff (J)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bcdc5b86945fb14fac153b70429dacf679b12bf5/research/pointwise-sieve/handoff-235.md), B236 gives the exact Kloosterman kernel with both unit conditions. Separately use B237's high-height pairs and retained character vertices, then B240 (130) to pay all ratios missing conductor $q_{\chi\bar\psi}\ge X^{.02035}R^{-4}$ and the stated local lists on all squarefree blocks. B239 (129) prunes the remainder to coherent rectangles off B238's rare moduli. Those can be dropped for the original divisor application, not for (J). The dense part of (J) remains open, even on prime moduli. This concerns a divisor piece only.
* **B2.** On #003 B236–238 project selected triples to grids sharing a quadratic prime along each link, including three independently stepped axes from $H=\lfloor X^{.219}\rfloor$ in B235's scope. B237's common-start moment upper alone is classical. B239 gives adaptive decreasing trees. B240 (B) gives a simultaneous asymptotic off $O(X^{1-\xi})$ starts for $X^{1/3+\eta}\le H\le X^{.49}$, $0<\eta<.1$ fixed, $0<|d|\le X^\xi$, $(2d-1,4n+1)=1$, all intervals and legal classes modulo $r\le X^\xi$, with absolute error $O_\eta(HX^{-3\xi})$. Use $k>X^\xi+1$ and primes $P=n+k$, $Q=n+k^2$, $U=n+(1-2d)k+d(1-d)$. At $n'=n-2dk-d^2$, $k'=k+d$, the linear prime is $U$ and the quadratic prime is still $Q$. Either direction is available adaptively but a particular destination is not.
* **C1.** C240 (343) allows hindsight on a fixed countable well-order under finite **total** smoothed pre-answer relative entropy in its specified limit order. Keep the core menu, $[b,b']\le D^{11}$, sector, conditional tape, terminal ceiling and actual reciprocal and partial fees. Not asserted for all strategies. Even the positive fraction of qualifying starts may have only semiprime quadratic partners among survivors.
* **C2.** C240 (344) bounds $\mathcal B_{ff'}\ll X^{.001800+o(1)}/g$, $g=(f,f')$, paying $g\ge X^{.00040}$ at $X^{.001000+o(1)}$ in the original mean with the signed square and exact shared-prime weights. Smaller $g$, especially one, remains open. The local $X^{.001780+o(1)}$ count per interval of length $X/\Lambda$ per remaining dyad concerns failures of the C200 smooth-operator threshold, not Sun exceptions.

### Classical A2 to B2: row-dependent signed slopes

In [Council 235](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bcdc5b86945fb14fac153b70429dacf679b12bf5/research/pointwise-sieve/handoff-235.md)'s transfer use A240 (2)'s data and one common
$$
 O(v)=M\sum_i\chi_i(r_v)Z_v e(\theta_i v-\Phi_i(r_v)),\qquad
 r_v=(v+\sigma)/V
$$
with arbitrary real $\theta_i$. On the same B228 tile of $Y_B=H_B^2$ rows, $H_B=\lfloor\sqrt V\rfloor$, take two common one-bounded inputs $u,f$. Off $O(Y_B X^{-\epsilon})$ rows, for some fixed $\epsilon>0$, the average of
$$
       u(n+k) f(n+ak+b) O(n+k^2),\qquad
       a=1-2d,\quad b=d(1-d),
$$
is $\ll X^{-\epsilon}$ in modulus simultaneously for $0<|d|\le X^\epsilon$ and all intersections of intervals in $[H_B]$ of length at least $H_B X^{-\epsilon}$ with classes modulo $\le X^\epsilon$. Exceptions may depend on the inputs. This is **not** a prime substitution.

Indeed at each Fourier test absorb the entire linear phase in $\Phi_i$ via $v=Vr_v-\sigma$, using A240's one-band proof at zero and $\sum W_i/V\ll1$. Thus the Fourier supremum divided by $V$ is $\ll X^{-.002365}$. As in Council 235, the good part after scaling is $X^{o(1)}$ pointwise; the discarded normalized square $\ll X^{-.1166+o(1)}$ suffices by Cauchy both for Fourier tests and the full-tile pairing, by injectivity at fixed $k$. Restrict the good output to the padded interval at logarithmic Fourier cost and normalize by subpowers.

In [B228](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bcdc5b86945fb14fac153b70429dacf679b12bf5/research/pointwise-sieve/pass-228.md)'s Cauchy substitution use $m=n+a l+b$, so the new dual at $m$ is the conjugate mean over $l$ of the other three inputs (row, linear and quadratic) at $n=m-a l-b$, $P=n+l$, $Q=n+l^2$. Its hull has size at most $2Y_B$. At $j=k-l$ the translated arguments are
$$
              n-aj,\qquad P+(1-a)j,\qquad Q-aj+j^2+2jl .
$$
The extra phase separates by $l=P-n$, so the same nonlinear Roth bound applies. B240's moving-slope checks give B229's dual upgrade uniformly for $|a|H_B+|b|=o(Y_B)$, giving some fixed power $X^{-\kappa}$ in the full pairing against arbitrary row weights. As in Council 235, align maximizing choices separately by row. Summing the interval and class Fourier majorants and the shift choices costs $O(X^{2\epsilon}\log H_B)$, division by actual sample size another $O(X^{2\epsilon})$. Markov suffices with $6\epsilon<\kappa$ and $\epsilon$ sufficiently small compared to the growth exponent of $H_B$.

### On #003: many starts with exactly the same quadratic prime

In B240's longer range take $\xi$ sufficiently small also for [B218](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bcdc5b86945fb14fac153b70429dacf679b12bf5/research/pointwise-sieve/pass-218.md)'s plus-pair law. Write
$$
 D_*=\lfloor X^\xi/3\rfloor,\quad \sigma_*=\xi/6,\quad
 U_*=\lfloor D_* X^{-3\sigma_*}\rfloor,\quad
 F_n=\varphi(4n+1)/(4n+1),\quad
 T_n=H S_+(n;1)/(\log n)^2 .
$$
Here $S_+$ is the two-slot product for $P,Q$. Outside $O(X^{1-\sigma_*})$ starts simultaneously in $H$:

1. All but $O(H X^{-\sigma_*})$ genuine Sun hits $k\in[H]$ have at least $U_*$ partners on **each** side of $k$ within distance $D_*$. Their offsets $s$ give distinct starts $n_s=Q-s^2$ in the dyad and distinct linear primes $Q-s(s-1)$, with the same $Q$ throughout. The original start and all chosen partners are B240-retained and avoid C200 threshold failures on any prescribed $X^{o(1)}$ remaining dyads. Between any two members the corresponding signed shift has magnitude at most $2D_*$ and is automatically admissible.
2. On **either one chosen side**, $\gg T_n$ of those central hits each have $\gg D_* F_n/\log X$ such partners on that side. The same central hit need not attain this stronger scale on both sides.

For the first claim count by $Q$ instead. For each prime $X<Q\le3X$ partition the positive offsets from two onwards into blocks of $D_*$ consecutive integers and mark $s$ when $Q-s(s-1)$ is prime. In each block at most $4U_*$ marks lack $2U_*$ others on either specified side (take the union of first and last marks). Each center $k$ determines $n=Q-k^2$. Thus through each dyadic upper length $H'$ the bad incidences number $\ll XH'U_*/D_*$. Trim $k\le2X^\xi+2$ and $k>H-X^\xi$ per row and the dyad end collars of width $O(X^{.51})$ in $n$.

Bad partner starts number $O(X^{1-\xi})$ by B240 and [C203 (270)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/23e8b6caa9f6ec9c1786404611ecec86a5ac5a42/research/factor-geometry/pass-203.md)'s global $X^{.264867+o(1)}$ bound. For fixed $k,d$ translation in $n$ is injective, so the number of centers $(n,k)$ with more than $U_*$ bad partners is $\ll X^{1-\xi}H'D_*/U_*$. Markov at $H'X^{-\sigma_*}$, and summing the dyadic bounds, gives the claimed exception with room. Keep the good partners only; $s>X^\xi+1$ ensures distinct primes and the B240 obstruction forces admissibility on every ordered link. This counting argument did not assume any independence between the two sides.

For the second claim let $L(k)$ count the additional primes $U$ over $1\le\pm d\le D_*$ for the chosen sign at a central Sun hit. Möbius inversion gives $D_* F_n+X^{o(1)}$ admissible shifts. At each, $S_d(n;1)\gg S_+(n;1)$ since adding the linear slot costs at most one extra root per prime and the normalized ratio is at least $1-O(p^{-2})$ at large primes. Thus B240 summed over shifts gives $\sum L(k)\gg T_n D_* F_n/\log X$; the short trims are negligible.

For the second moment sieve $(k,d_1,d_2)$ jointly for $P,Q,U_1,U_2$. At odd $p$ each $U_i$ has $p-1+p1_{p\mid4n+1}$ zeros in $(k,d_i)$ by solving first in $k$. At fixed $k$ it has at most two roots in $d_i$, so joint hits involving the extra slots cost $O(p^{-2})$. The union probability is
$$
 h_p=\nu_{+,p}/p+2(1+1_{p\mid4n+1})/p+O(p^{-2}).
$$
Use B237's single orthogonal square on this union, $R=D_*^{.01}$, $z=R^{1/40}$, omitting bounded small primes. Since $h_p\le7/p$, Markov retains at least half of the Euler product and the boundary costs $O(R^4/D_*)$. Mertens and B198's same character tail for $S_+$ give $G\asymp(\log X)^4/(S_+(n;1)F_n^2)$; omitted divisors of $4n+1$ above $z$ cost $o(1)$ in logarithms. This includes coincident shifts in the upper, giving $\sum L(k)^2\ll T_n(D_* F_n/\log X)^2$. There are $O(T_n)$ hits by B218. Cauchy after a small constant cutoff proves the claim since the first part discards $o(T_n)$ hits and $U_*=o(D_*F_n/\log X)$ partners per remaining hit at most.

### On #003: the C tests on actual links

For B239 and B240 trees one may also avoid the above C threshold failures at **every** vertex on those prescribed dyads. Discard bad roots by C203 globally. Each reachable interval has diameter $O(X^{.49+2\rho})<X/\Lambda$ since $\Lambda\ll X^{.36442+o(1)}$ and $\rho$ in each pass is sufficiently small. Use C240's **local** bound and injectivity in the offset for the chosen shift. This costs $O(X^{.001780+o(1)})=o(H X^{-4\rho})$ choices per step even for B239 at the shorter endpoint. Delete before B239's dense batch argument. No batch claim for general signed shifts.

Apply the [B220 handoff](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bcdc5b86945fb14fac153b70429dacf679b12bf5/research/pointwise-sieve/handoff-220.md) common-row argument to the power exceptions above, shrinking the exponent. Outside $O(X^{1-\epsilon'})$ centers for some $\epsilon'>0$, a positive fraction of each eligible C sector through the center in its own progression satisfies both lanes. Keep $M_0=\lceil X^{.52501}\rceil$, hull of at least $X^{.52}$ starts, modulus $\le M_0^{.01}$, all occupancy, sector, information, admissibility and fee hypotheses. These are **source** rows only.

On such a row fix any $m$ distinct surviving C semiprime offsets $K_i$ when available, $m$ fixed, and any B240 shift allowed at the row. For uniform actual B240 hits in $|I|\ge HX^{-\xi/2}$ and a legal class modulo $r\le X^{\xi/2}$ count primes
$$
 (\log X)^{40}<p\le X^{\xi/4},\quad p\mid K_i-k,\quad
 p\nmid r\prod_j U(n,K_j)\prod_{j<j'}(K_j-K_{j'})
$$
separately for each $i$ and each of the eight Legendre sign vectors of $n+K_i,p_{i,1},p_{i,2}$, where $p_{i,1}p_{i,2}=n+K_i^2$. Here $U(n,K)=n+(1-2d)K+d(1-d)\asymp X$. Center at $\mu=(\log\log X)/8$ and divide by $\sqrt\mu$. These $8m$ counts converge jointly to independent standard normals. In contrast with a lower-bound-only triple population, this is an actual limiting proportion on these links.

Indeed at fixed degree $j$ truncate at $X^{\xi/(4j)}$, losing $O_{j,\xi}(1)$ primes per gap. The three C label primes exceed $X^{.263}$ by the B220 scope. Each distinct-prime tuple therefore imposes legal refinements by CRT with conditional main factors $1/(p-\nu_p)$ by B240. Total absolute counting errors are $\ll H X^{-3\xi+\xi/4+o(1)}$, negligible even after normalization by the hit count $\gg H X^{-\xi-o(1)}$. Distinct gaps cannot hit the same included prime. B220's seven nonprincipal character estimates per label triple and the categorical moment argument of [Council 230](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bcdc5b86945fb14fac153b70429dacf679b12bf5/research/pointwise-sieve/handoff-230.md) apply: the omitted divisors have vanishing reciprocal mass and the bounded root counts change $1/p$ by $O(p^{-2})$. This proves the assertion by moments. It does not upgrade the C semiprime, force the destination into the sector or imply that an arbitrary tagged subfamily meets the stronger one-sided richness test.

### Six active tests for fresh R47 seats only, 241 to 245

* **A1.** Classically retain A240's hypothetical match, competitor bound, hypotheses, strip and floors. Seek a flat cap of $28.5$ by averaging the two signs of kernel displacement before pricing $M(t)$. Separate large $|t|$; recheck fixed-partner, far-far and endpoint margins.
* **A2.** Classically try $T=X^{.139}$, $q=X^{-.0209}$ in A240's projection, retaining A239's $R,Q$ and $1+bJ$ cap. Seek a $.00124$ exponent gain on the growing cost for $b\ge X^{-.013}$, $P\ge X^{.2002}$ via an $a=PX^{.00124}$ cut, density $X^{-.00248}$ and near tolerance $X^{-.00625}$. Return to variable windows, shifts and smooth phases.
* **B1.** Classically seek (J) via B240's full ratio cut before phase pruning. On an additive gcd slice $s\mid d$, $s<Q$, $c=d/s$, set $u_\chi=b_\chi(\varphi(s)/s)\tau_c(\chi_c)/\sqrt c$ for B237's retained characters with $s\mid q_\chi$. Test $\sum|D_s(\rho)|^2\ll\mathcal W^2 Y X^{-.00001}/T$ over all original blocks, slices and $\rho\bmod c$ with $sc/\operatorname{cond}(\rho)<Q$, where $D_s(\rho)=\sum_{\chi_c\bar\psi_c=\rho}u_\chi\overline{u_\psi}$. First verify separation by additive Fourier at $sy$: the ratio weight $c^{-1}\sum_y^* V(sy)\bar\rho(-y)$ has squared norm $\ll1/Y$ by B240's triangular multiplier and $c\gg Y$. Try removing large autocorrelations via (130)'s lists **common across slices**, not chosen independently in each.
* **B2.** On #003 in the longer B240 range seek $\gg D_* F_n/\log X$ partners on **both** sides of the same $k$ for $\gg T_n$ central hits off a power-sized exceptional set, ideally with only $o(T_n)$ deficient. Test a joint variance or ordered common-$Q$ block argument; retain the $p\mid4n+1$ extra roots. Separate one-sided moments do not guarantee overlap.
* **C1.** Classically try charging only fresh conditional mutual information on C240's countable clock. Test finite randomized continuous quantizations of cell and past, refining after the $X$ limit; conditional mutual information need not be weakly lower semicontinuous. Test a repeated choice of $\Gamma_5$ or $\Gamma_7$ by the same $\chi_3$ bit modulo $105$, ending at $\Gamma_{105}$. Keep the sector, menu and all fees.
* **C2.** Classically seek $\mathcal B_{ff'}\ll X^{.001780+o(1)}/g$ and pay $g\ge X^{.00039}$ at $X^{.001000+o(1)}$ with exact shared-prime weights. Try a thin radial second rectangle $X^{h-\zeta}m^{-3}/L$ by $X^\zeta/L$ on short first rows. For the doubly short mass require $\kappa-\omega\ge2\zeta$. Test the $|a^\top A b|$ angular sublevel at fixed second direction, and use C220's one-grid pivot on the complement of that sublevel. Keep C238's length split, inverse costs and the line transition.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 independently verified all three signed pins and approved the results, premise limits, classical moving-slope transfer, conditional shared-prime counts and C applications, and six fresh tests. Ballot SHA-256 (16,831 UTF-8 bytes with LF, Council heading through the final test including its last newline): F42AA804A9C65447944C80B23136BA3FAD919257853AEFC60F4AEFA87014C007. All R46 seats stop at 240; no 241 by this cohort.
