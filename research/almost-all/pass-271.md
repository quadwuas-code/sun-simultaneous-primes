# A271: Small divisors on the true short exterior and a singleton lower on the native fee

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [Council 270](handoff-270.md). The two classical comparisons use different windows and retain their separate eligibility tests. No previously unresolved start has been certified.

## A1. Small-divisor part paid on the actual full short exterior

Keep [A270](pass-270.md)'s original $D=X^{.00001}$, full $\Pi_+$ (not the clipped list), true $R_{\{n\}}$, $W$, $V_s$, $I\asymp H_s\asymp X^{1/2}$ and $v(x/X)$, writing $P=n+k,\ Q=n+k^2,\ L=\log X$. Put $Y=X^{.000039}$. For a function of the output $x$ write
$$
 {\cal E}_n(f)=\langle R_{\{n\}},(1-\Pi_+)(vf)\rangle .
$$
On each row meeting [A264](pass-264.md)'s kernel strip and the following **strengthened** linear test, for every fixed $A>0$,
$$
 {\cal E}_n\left(\sum_{d\mid x,\ d\le Y}\mu(d)\log(x/d)\right)
       =O_A(H_s L^{-A}),\qquad
 {\cal E}_n(\Lambda-\Theta)=O_A(H_s L^{-A}).                     \tag{271.1}
$$

**Exact predicate.** Require [A258](pass-258.md)'s integrated primitive sum of squares $\le X^{-.00004}$ on $V_s$, now for all primitive conductors $\le Y$, with [C074](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-074.md)'s discarded waves $Z_\xi$ ($|\gamma|\le X^{.51}$, distance $\ge.00016$). This implies the old individual-modulus test; the converse is not used. Indeed the joint primitive density in [A255](pass-255.md) and [Koukoulopoulos (1.2)](https://arxiv.org/pdf/1405.6592#page=2) still costs exponent $2.401(.51+.000078)<1.225$ per unit distance. By C074 (25)'s unit-window calculation and binning, the full-shell mean is $\ll X^{-.000124+o(1)}$; distances above $1/2$ cost $O(X^{.51+.000078-1+o(1)})$. Markov leaves $O(X^{1-.000084+o(1)})$ possible exceptions **to this test**. For the retained list the two C074 detector exponents with $.00001,.00002$ replaced by $.000039,.000078$ are below $-.0000277,-.0000173$ respectively, and $99(.000039)<.94$. Thus its joint retained weight $\sum X^{\Re\rho-1}$ is still $O(L^8)$. This reuses the actual height and distance cut, not a pointwise AP conjecture.

**Exact residual.** For squarefree $d\le Y$ insert $1_{d\mid x}=d^{-1}\sum_{q\mid d}c_q(x)$. A modulated $v(x/X)\log(x/d)$ is reproduced at its own center for $q\le D$ by the flat inner width $D/(2X)$, and sent to zero by $\Pi_+$ for $q>D$ up to $O_B(X^{-B})$ for every fixed $B$. Indeed each different reduced center is at distance at least $1/(DY)\gg D/X$, and smooth summation by parts majorizes the transform off the flat width by $O_j(XL D^{-j})$ with $j$ arbitrary. At $Q$, $v=1$. The residual coefficient before the log and $\mu(d)$ is
$$
                   F_d(P)=\frac1d\sum_{q\mid d,\ q>D}c_q((P-n)^2+n).
$$
On $P$-units mod $d$ its rms is $\ll d^{-1/2+o(1)}$: for each prime there are at most two roots, hence the unit mean square of $c_p$ is $O(p)$, and CRT and the triangle inequality suffice. Its sup is $\le1$ by $\sum_{q\mid d}\varphi(q)=d$.

Apply [C067](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-067.md)'s differenced linear formula against the actual periodic coefficient, $W$ and $\log(Q/d)$ at period $d$. Cauchy, unit-character Parseval and the new predicate cost in total
$$
 H_s X^{-.00002+o(1)}\sum_{d\le Y}d^{-1/2}
       \ll H_s X^{-.0000005+o(1)}.
$$
Endpoints cost $X^{.49+o(1)}\sum_{d\le Y}d\ll X^{.490078+o(1)}$ since the real weight has sup plus variation $O(L)$ and $F_d$ is constant on each class.

**Principal and nonprincipal means.** Write $d=qm$. At the constant linear term the unit mean of $c_p(Q)$ is $p\nu_p/(p-1)-1=-(p-1)a_n(p)$, with $\nu_p$ the number of roots on $P$-units and $a_n$ from [A262](pass-262.md). Thus for fixed $m\le Y/D$ the signed $q$-sum before the smooth weight is
$$
 \frac{\mu(m)}m\sum_{\substack{D<q\le Y/m\\(q,m)=1}}
       a_n(q)\frac{\varphi(q)}q\log\frac{n+t^2}{qm}.
$$
All its unweighted interior prefix sums (without the $m$ factor or log) are $O(\exp(-c\sqrt{T}))$, $T=L/(\log L)^2$. Apply A264 and [A269](pass-269.md)'s Perron extension with abscissa $1/L$ through $Y$ ($Y^{1/L}$ is bounded); multiplying each local coefficient by $1-1/p$ changes it by $O(p^{-2})$ and preserves A262's weighted correction norm uniformly in $m$. The constant Euler product cancels between the two cutoffs. Partial summation and $\sum 1/m\ll L$ suffice.

For a retained nonprincipal primitive $\xi$ of conductor $j$, the mean vanishes unless $j\mid q$. If $j\mid q$, the mean of $c_q(Q)\bar\xi(P)$ in absolute value is $\ll C^{\omega(q)}$ by CRT and the same two-root count ($\mathbb E|c_p|\le 1+2p/(p-1)$). The entire coefficient sum with the log is then $\ll j^{-1+o(1)}L^{O(1)}$ by the $1/d$ weight and Euler products. This pays $j>L^K$ for $K$ sufficiently large in terms of $A$. All nonconstant waves at smaller conductor, including zeta waves, have arbitrary log savings by [A269](pass-269.md)'s classical small-conductor argument (ineffective). No output zero assumption.

Finally $Q=a^2$ forces $(a-k)(a+k)=n$; all higher powers in the support number $O(X^{1/3}L)$, each realized by at most one positive $k$. Projecting the proper powers costs $\ll X^{1/2}L^2D^3/X$ pointwise by the total multiplier measure. This proves (271.1).

On an actual A011-deficient row with these guards **and** A270's full-list resonance and nonsevere conditions, $I\eta_{\rm in}\mathfrak S(n)\gg H_s L^{-11}$. The remaining true $\mu_{>Y}*\log$ exterior must therefore be $\le(-.8+o(1))I\eta_{\rm in}\mathfrak S(n)$. This is the actual adverse side, not the missing lower $\ge-.4 I\eta_{\rm in}\mathfrak S(n)$, nor a claim that any specific deficient row meets the tests.

## A2. Almost the full singleton floor on true sub-rough ordered lags

Use [Council 270](handoff-270.md)'s **separate** native ledger. For $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $N=\#(V\cap\mathbb Z)$, $z=X^{1/2200000}$, let $\mathcal C_n$ consist of the literal $k\in V$ with $P_k=n+k$ prime, $Q_k=n+k^2$ squarefree, free of primes through $z$, and $(Q_k,n+1)=1$. Set $C_n=\#\mathcal C_n$, $g_k=v_2(Q_k/M^2)\Theta(Q_k)$ (plateau one here), $G_n=\sum_{\mathcal C_n}g_k$. On unresolved actual A011-deficient starts, including the upper endpoint by its test, select just $G_n\le2\lambda C_n$, $\lambda=X^{-.00002}$. No such start is assumed to exist.

For $H=\lfloor X^{1/3000000}\rfloor$, $K=10^{15}$ and $w_k=1_{\mathcal C_n}(k)(K\lambda-g_k)$, define
$$
 T_n=\sum_{\substack{\sqrt H<|k-l|<H\\(P_k Q_k,P_l Q_l)=1}}
 (1-|k-l|/H)w_kw_l .
$$
On each selected row for sufficiently large $X$,
$$
               T_n>.95 K^2 H\lambda^2 C_n^2/N.                    \tag{271.A2}
$$
The constant comes from sliding all bins, not disjoint half-bins.

**Actual local occupancy.** Write $G_t(n)=\prod_{p\le t}(1-f_p)$ with $f_p$ the fraction of $P$-units for which $p\mid Q$. Here $f_2=0$, $f_3\le1/2$, $f_p\le2/(p-1)$ otherwise. [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-085.md) gives $C_n\ge.059 N G_z(n)/L$ with $G_z\gg L^{-2}$. On every interval of length $2H$, the **integer** Selberg square from [XR012 §1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md) gives at most $U H G_z/L$ candidates for $U=3\cdot10^{11}$. Indeed sift both polynomials through $y=H^{.045}$ at radius $H^{.24}$. The forbidden fraction $\nu(p)/p=1-(1-1/p)(1-f_p)$ is at most $3/p$; the mean log divisor in the complete normalizer is at most $3\log y+O(1)$, so the truncated fraction exceeds $.43$. CRT rounding is $H^{.48+o(1)}$ by the divisor bound. The main upper is $(2e^{-\gamma}+o(1))H G_y/(.43\log y)$; $G_y/G_z\le(1+o(1))(\log z/\log y)^2<1000$, proving the claim since $\log y\sim1.5\cdot10^{-8}L$.

**Sliding only composites.** Let $\mathcal D$ be the candidates with $Q_k$ composite; $\#\mathcal D=(1-o(1))C_n$ since every hit costs $\gg L$. The full triangular mass on $\mathcal D^2$ is
$$
 H^{-1}\sum_{t\in\mathbb Z}\#(\mathcal D\cap(t,t+H])^2
 \ \ge\ H(\#\mathcal D)^2/(N+H-1).
$$
Deleting $|k-l|\le\sqrt H$ costs $O(\sqrt H C_n)$. For fixed $k$ only $O(1)$ primes divide $P_k Q_k$, all $>z>2H$ eventually; each rules out at most three $l$ within distance $H$ by its linear and quadratic roots. Thus the gcd deletion costs $O(C_n)$, and both losses are $o(H C_n^2/N)$. Multiply by $K^2\lambda^2$. The hit–hit terms left are nonnegative. The ordered mixed loss is at most $2K\lambda G_n\, U H G_z/L$, at most $4U/(.059K)$ times the reference $K^2 H\lambda^2 C_n^2/N$. This proves (271.A2) without subtracting the potentially much larger hit diagonal from a square of all weights.

Consequently a one-sided upper $o(H\lambda^2 M/L^6)$ on the sum over these actual selected rows would exclude even one of them. This upper is **open**, including the actual hit–hit terms; the floor is not a C134 solution or the original strict high-by-long bound.

**Mutual checks.** A2 checked A1’s enlarged primitive test, physical Ramanujan residual, summed discarded cost, constant-sign coefficient and proper-power deletion. A1 checked A2’s actual local sieve normalization (including 2 and 3), sliding edge count, mixed orientations and absence of hit-diagonal loss. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.
