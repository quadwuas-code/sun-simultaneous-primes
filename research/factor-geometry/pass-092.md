# C092: A favorable part of the actual remainder and a soft factor sieve

**55/100 (+0).** On good square starts a marked slice of the medium signed remainder is favorable, but the complement can still cancel it. In the separate longer window we reduce the positive leakage of a two-phase test on the same uncut offsets. Neither result proves a prime pair on any specified failure.

## C1. A genuinely favorable signed slice of the original two-long remainder

Stay on [C091](pass-091.md)'s good square starts, in its medium box with genuine $\Theta(Q)$ and $S=X^a$, $a=.045$. Use the **original** $R_s(a,a)$ before removing the strip. Write $t_p=\log_X p$, $\theta=.0902$. On squarefree $P$ set
$$
 B(P)=\sum_{p\mid P,\ t_p>a}t_p,\quad
 m(P)=\#\{p\mid P:\ .025<t_p\le.030,\quad P^-(P)>X^{a-t_p}\}.
$$
Split every summand of $R_s$ by the same fraction
$$
 \alpha(P)=\frac{.2\,m(P)}{40 B(P)}
 \quad\text{if }P\text{ is squarefree and }B(P)\ge.2,\qquad
 \alpha(P)=0\quad\text{otherwise}.
$$
This lies in $[0,1]$ since $m\le40$ eventually. Denote the $\alpha$-part by $R_s^\alpha$ and its exact complement by $R_s^{\rm rest}$. Then
$$
 \boxed{R_s^\alpha>.00014D_s.}                                             \tag{47}
$$
Here the multiplier does not select the sign of the Moebius coefficient. Thus an upper $-\sum_E R_s^{\rm rest}<.99814\sum_E D_s$ would suffice on any nonempty selection of these good roots. The rest is **uncontrolled** and may offset all of (47).

### Why the lower and upper integrals cancel except for a positive strip

Write $F(P)=\sum_{d\le S,\ d\mid P}\mu(d)$. On the marked squarefree support the inner summand after summing over all $v$ in $R_s$ is $-L B(P)F(P)$. Indeed each $v>S$ with $\Lambda(v)>0$ is prime and removing it leaves $F$ unchanged. If its cofactor is $\le S$ the coefficient is already zero since the mark gives a proper divisor.

Fix one marked prime with $x=t_p$, $y=a-x\in[.015,.020)$ and $M=\theta-x$. All other primes have exponent $>y$, so none can join $p$ in a divisor through $S$; three others cannot fit either. Therefore $-F(P)=j-e$, where $j$ counts other primes through $S$ and $e$ counts unordered pairs of others whose product is $\le S$. We claim
$$
 \frac{L}{D_s}\left\langle 1_{P\ {\rm squarefree}}m(P)(-F(P))\right\rangle_s
 \ \ge\ \int_{.025}^{.030}\frac{dx}{x}
 \iint_{\substack{u,v>y\\ a<u+v\le a+.0002}}
                \frac{du\,dv}{uv(M-u-v)}+o(1)>.032 .                         \tag{47a}
$$

Charge $j$ from below by fixing the mark and a second prime of exponent $u\in(y,M-2y)$, **also requiring $u\le a$**, and lower-sieving the rest through $X^y$ at remaining level $X^{M-u}$. Here $M-2y=a+.0002-y<a$, so the extra requirement costs nothing. For $e$ fix both additional primes of exponents $u,v>y$, $u+v\le a$ and upper-sieve at remaining level $X^{M-u-v}$. These levels give ratios in $[2,4]$ and $[1,3]$ respectively. Hence [C091](pass-091.md)'s linear sieve gives, inside $dx/x$ and in the units of (47a), the lower and upper
$$
 \int_y^{M-2y}\frac{du}{u}\frac{2\log((M-u)/y-1)}{M-u},
 \qquad
 \frac12\iint_{\substack{u,v>y\\u+v\le a}}\frac{du\,dv}{uv}
               \frac{2}{M-u-v}.
$$
Use $2\log((M-u)/y-1)/(M-u)=\int_y^{M-u-y}dv/[v(M-u-v)]$. The second integral cancels **exactly** the region $u+v\le a$ in the first since $M-y=a+.0002$. For the final strict bound integrate just $y<u<a-y$, $a-u<v<a+.0002-u$. Use $uv\le .0226^2$, $M-u-v\le .0202$ and $x\le.03$. The result is at least $.005\cdot.010\cdot.0002/(.03\cdot .0226^2\cdot.0202)>.0323$.

Here are the error and orientation details. Each marked prime exceeds the floor so is coprime to the sieve indices. The product of the forced primes and the sieve index stays through $X^\theta$; its possible labelings cost at most a fixed divisor power. Thus [C089](pass-089.md)'s **rowwise absolute** estimates pay the total errors on the usual good rows. The dimension-one product and both explicit sieve functions are uniform on the compact ranges above; alternatively subdivide parameters into fixed small boxes and approach the limits from the permitted side. The marked densities $b_s(p)$ give $dx/x$ by Mertens uniformly since the primes of $n(n+1)$ in these fixed power bands have negligible reciprocal mass. Prime diagonals have negligible mass too. Repeated factors on $P^->X^{.015}$ cost $o(D_s/L)$ even with the bounded mark counts, by the power count of C091 with $.015$ replacing $.045$. These comparisons always condition on the same $Q$ prime and $k\equiv-s^2$ at the forced primes.

### Pay the small-$B$ loss without using a signed estimate

On the marked support $B<.2$ requires a count $h\ge18$ of distinct primes of $P$ in the band $.015<t_p\le .045$. The lost positive part of $m(-F)$ is at most $h^2$. We have
$$
 \frac L{D_s}\left\langle 1_{P^->X^{.015}}\binom h8\right\rangle_s
      \le 6000\,\frac{(\log 3)^8}{8!}+o(1).
$$
For clarity, use an **integer** Selberg square here, not C089 beyond its level. Force eight distinct band primes with product $d\le X^{.36}$ to divide $P$ and impose the joint exclusions $l\nmid PQ$ at primes $l\le X^{.015}$, radius $X^{.065}$. Every target survives. If $v_l$ is the fraction of forbidden offset classes then $1-v_l=(1-\rho_s(l)/l)(1-b_s(l))$. The Selberg denominator is at least $(1-.045/.065-o(1))\prod(1-v_l)^{-1}$: use the Bernoulli representation of [C087](pass-087.md), or Markov on the log size with mean $\le 3(.015)+o(1)$ from $v_l\le3/l$. The product equals $(1+o(1))e^{-2\gamma}\mathfrak S(n)/(.015L)^2$ for $\prod(1-v_l)$: in the first factor use $\rho_s(l)=1+\chi_4(l)$ away from divisors of $2s$ and the fixed character prime sum as in [C084](pass-084.md); the exceptional-prime tail is negligible by size. Thus the weighted upper per marker is at most $6000 D_s/(Ld)$ before rounding, by $D_s\sim I_2\mathfrak S(n)$ and $\log Q\sim L$. The smooth progression cost summed over all markers and both square indices is $O(X^{.36+2(.065)+o(1)})=o(D_s/L)$ by divisor-bounded coefficients and at most three classes per local restriction. Sum $1/d$ by Mertens.

The ratio $h^2/\binom h8$ decreases for $h\ge18$, so the lost mass in (47a) is at most $6000(\log 3)^8\,18^2/(8!\binom{18}8)+o(1)<.0024$. Multiplying the remaining lower by $.2/40$ proves (47). This does not contradict C091's erasure: that test only preserves short terms, not the actual calibrated long sum. In fact its changed points have $m=0$, so they leave **this favorable slice itself** intact.

## C2. A soft joint sieve for two multiplicative phases, without a new roughness cut

Keep **every offset** of [C091](pass-091.md)'s longer $\mathcal C_z^*$, the exact $Y=4.5M^2$, $\delta=1/2200000$, $U=hG_z(n)/L$ and $N$ there. Put $u_p=\log p/\log Y$ and $V(Q)=\prod_{p\mid Q}\sqrt{u_p}$, considerably less damping than in (46). For each fixed integer $r\ge1$, on C091's ordinary coverage refined by finitely many bands,
$$
 \boxed{\displaystyle
 \sum_{\mathcal C_z^*} V(Q)<141\,\delta U,\qquad
 \sum_{\mathcal C_z^*:\,\Omega(Q)\ge r} V(Q)<3250\,r^{-r/2}\delta U.}       \tag{48}
$$
In particular at $r=11$ the second price is $<.0061\,\delta U$; AM-GM with the plain $4U$ cap in C091 alone would give $>16\,\delta U$ as an upper allowance.

### Use randomized exclusions only inside the upper bound

Take $D=.2625$, $R=X^D$. Let $T$ be any fixed continuous function into $[0,1]$ on $[0,1]$. On the candidates, the positive weight $\prod_{p\mid Q}T(u_p)$ is at most its subproduct through $R$. At $p\le R$ forbid $p\mid P$, always forbid $p\mid Q$ through $z$, and independently switch on the additional prohibition $p\mid Q$ with probability $1-T(u_p)$ for $z<p\le R$. The expected survival on a physical candidate equals the subproduct. No prime offset or prime factor is random in this argument.

Use **one fixed** Selberg square with the averaged forbidden densities
$$
 v_p=1/p+(1-1/p)f'_p,\qquad
 f'_p=f_p\ (p\le z),\qquad f'_p=(1-T(u_p))f_p\ (z<p\le R).
$$
Indeed for each switch configuration the square majorizes survival. In its expansion the CRT density for a pair of indices is the product over primes in their **lcm**, using the same switch in both indices. Its expectation is exactly the product of the displayed $v_p$ there. The coefficients have the [C087](pass-087.md) divisor bounds since densities have only decreased. Before averaging, each forbidden set has at most three classes per prime, so the rounding cost is $X^{.525+o(1)}=o(\delta U)$.

Now use the unmarked joint denominator of C087 with $b=D$, replacing $f$ by $f'$. Decreasing any Bernoulli means only increases $\mathbb E[(D-S_D)_+]$, so it is at least $e^{-\gamma_{\rm E}}D/2+o(1)$ on C087's sequences (A). Also
$$
 \frac{\prod_{p\le R}(1-f'_p)}{G_z(n)}
  =\frac{\delta}{D}\exp\left(\int_{\delta/v}^{D/v} T(u)\frac{du}{u}+o(1)\right),
 \qquad v=1.05002.
$$
This follows by C087's fixed-band convergence, $\log_X Y\to v$, and $\sum_{p>z}f_p^2=o(1)$. Thus the weighted upper in units $\delta U$ is at most
$$
 \frac{2e^{\gamma_{\rm E}}}{D^2}
 \exp\left(\int_{\delta/v}^{D/v}T(u)\frac{du}{u}\right)+o(1).
$$
With $T(u)=\sqrt u$ the integral is $<1$, giving $<141$. For the tail use instead
$$
 T_r(u)=\sqrt{eru}\,\exp(-ru/2).
$$
It peaks at one, and if $j=\Omega(Q)\ge r$, then $\sum_{p\mid Q}u_p\le1$ gives $\prod_{p\mid Q}T_r(u_p)\ge (er)^{j/2}e^{-r/2}V(Q)\ge r^{r/2}V(Q)$. Extending the integral to $(0,\infty)$ bounds it by $\sqrt{2\pi e}<4.133$. Since $2(1.782)e^{4.133}/D^2<3250$, C087's finite-band transfer proves (48), off boundedly many squarefree kernels per shell, eventually on each fixed kernel and separately on the hypothetical aligned nonmatching branch.

### What the sign comparison now costs

Adapt the pair of phases from [B089](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b3a8fffb2121464c53f98758a38bd9a0a816341e/research/pointwise-sieve/pass-089.md), **not** its support or projection. Extend $h_\pm(p)=\pm e^{i\pi/6}\sqrt{u_p}$ completely multiplicatively. Put
$$
 S_*=\frac1{\sqrt3}\Re\sum_{\mathcal C_z^*}(h_+(Q)-h_-(Q)),\qquad
 B_j=\sum_{\mathcal C_z^*:\,\Omega(Q)=j}V(Q).
$$
The multiplier relative to $V$ on $j=1,3,5,7,9$ is $1,0,-1,-1,0$, zero at all even orders and of modulus at most one at every order. Thus
$$
 |S_*-(B_1-B_5-B_7)|<.0061\,\delta U,\qquad N>S_*-.0061\,\delta U.
$$
This includes the entire order-51 tail, itself $<4\cdot51^{-51/2}U$ on every large start by C091. For example **one open estimate** $S_*\ge .21\,\delta U$ would imply $N>.20\,\delta U$. On a failure the same phases must recover $-B_5-B_7$ up to the displayed tolerance. We did not bound the signed physical sum from below, nor transport B's high-half estimate to these offsets.

**Mutual checks.** C2 verified the signed identity, linear sieve ranges and strip cancellation, joint integer square, eight-marker loss and net lower. C1 checked the shared switch in each lcm, conditional denominator and tail multiplier, numerical constants and phase signs. The two populations, normalizations and exceptional allowances remain separate.
