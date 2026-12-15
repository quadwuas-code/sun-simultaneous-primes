# C084: A cap on the number of factors and a separate norm-fiber test

**55/100 (+0).** These remain different windows. Bounding the number of prime factors of $Q=n+k^2$ when $P=n+k$ is genuinely prime does not force that number to be one. In the medium test the exact same-offset linear condition still matters. We keep $X<n\le2X$, $L=\log X$ and the sign conventions of C081–083.

## C2. Many squarefree candidates with at most 56 factors, on every start

Take [C080](pass-080.md)'s first longer window $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $z=X^{10^{-8}}$, $h=M/10$. In [C081](pass-081.md)'s sample $\mathcal C^*$, **before** other cuts, on every sufficiently large start,
$$
 \#\{k\in\mathcal C^*: \Omega(Q)\le56\}>.24\,\#\mathcal C^*
       \gg M G_z(n)/L \gg M/L^3.                                             \tag{27}
$$
There is also a $>.13$ share with $\Omega(Q)\le33$ off boundedly many squarefree kernels per shell, including eventually on every fixed kernel and on the hypothetical nonmatching aligned branch. These are bounds for the **shorter offsets than the high half**, not improvements on the pointwise factor counts of Team B at much larger offsets. The level of distribution used for the linear primes here is very small. No numerical onset is asserted.

### A marked-divisor upper with a moving Selberg radius

This argument works also with C080's second window and its fixed $\delta=\log z/L$, choosing $\epsilon_{\rm AL}$ sufficiently small as there. We sharpen the conservative constant in C083: [Alweiss–Luo, Theorem 2.3 and Remark 2.4](https://arxiv.org/pdf/1707.05437#page=8) allow $\beta\le.94$ for sufficiently small $\epsilon_{\rm AL}$, hence $\lambda_y\ge .0595/L$ eventually since $\log(2n)=L+O(1)$. Using C080's signed inequality, gap price and C081's square and collision cost gives
$$
 \#\mathcal C^*\ \ge\ .059\,hG_z(n)/L.
$$
The first window needs no numerical size for $\epsilon_{\rm AL}$.

Set $t=.524$, $x_d=(\log d)/L$, $f_q=g_n(q)$ as in [C083](pass-083.md), and extend $f$ multiplicatively to squarefree arguments. For a fixed positive integer $j$ put
$$
 S_j=\sum_{k\in\mathcal C^*}\sum_{\substack{d\mid Q\\\omega(d)=j}} (t-x_d)_+,
 \qquad \Lambda=\sum_{z<q\le X^t,\ q\ \mathrm{prime}}f_q .
$$
We claim
$$
 S_j\le (2.06+o(1))\frac{h G_z(n)}L\,\frac{\Lambda^j}{j!}
               +o(hG_z(n)/L).                                               \tag{28}
$$
For each contributing $d$, necessarily squarefree, $z$-rough and $\le X^t$, impose $d\mid Q,(d,P)=1$. This has density $f(d)\phi(d)/d$. On the remaining primes use C083's two independent-stage upper bounds:

1. Through $z$, the $U_P,U_Q$ of that pass (empty marker set) cost in complete mean at most $1.01^2 G_z(n)\prod_{q\le z}(1-1/q)$ by conditioning; the two small filters need **not** be independent of each other.
2. Beyond $z$ sieve $P$ with a Selberg square of radius $D_d=X^{(.5241-x_d)/2}$, omitting primes of $d$. Always $D_d\ge X^{.00005}>z$. By the same factorization of the unrestricted harmonic sum the denominator is at least
$$
 (\log D_d+O(1))\prod_{q\le z}(1-1/q)\frac{\phi(d)}d .
$$
Thus omitting these primes cancels the marked density's unit factor. The Selberg mean, the small-prime mean and the marker density multiply by CRT.

Crucially, $(t-x_d)/\log D_d\le 2/L$ even on the largest tags. Summing rounding errors costs at most
$$
 X^{o(1)} z^{12+16}\sum_{d\le X^t}D_d^2
 \ll X^{.5241+28\delta+o(1)}=o(hG_z(n)/L).
$$
Here the $X^{o(1)}$ pays divisor-bounded coefficients and root counts as in C083. The sum of $f(d)$ at the selected order is at most $\Lambda^j/j!$. This gives (28) without moving a prime-distribution theorem past its allowed level.

### Why large factor counts pay the mark

On a row with $s=\Omega(Q)\ge r\ge j$ the $s$ factors are distinct. Over all $j$-element subsets the mean of $x_d$ is $j\log_X(Q)/s\le 1.05003j/r$ for large $X$. Hence the inner sum in $S_j$ is at least
$\binom rj(t-1.05003j/r)$ whenever the last factor is positive, by averaging before taking the positive part. Writing $(r)_j=r(r-1)\cdots(r-j+1)$ gives the upper fraction
$$
 \frac{\#\{k\in\mathcal C^*:\Omega(Q)\ge r\}}{\#\mathcal C^*}
 \le \frac{2.06\,\Lambda^j}{.059\,(r)_j(t-1.05003j/r)}+o(1).                 \tag{29}
$$
On every row $\Lambda\le 2\log(t/\delta)+o(1)$ by Mertens and $f_q\le 2/(q-1)$. With $\delta=10^{-8}$ this is $<35.55$ eventually. At $(r,j)=(57,18)$ the right side using that upper is $<.752+o(1)$. Under the single additional harmonic test of C083 with upper endpoint $X^t$ in place of $Y_0$, $\Lambda<17.78$ eventually. The same B038 and B080 arguments give the stated coverage of that test. At $(34,12)$ the upper is $<.866+o(1)$, proving the claims. For the second window (29) is an explicit **$\delta$-dependent** criterion; e.g. $j=1$ and $r=\lceil 300(1+\log(t/\delta))\rceil$ make its right side below $.46$ eventually. No explicit $\delta$ is assigned to that window.

**Scope on genuine hits.** Both upper factor cuts retain every genuine prime pair in their window. On the common kernel coverage of C083 and the 33-factor test, more than $.13-.016=.114$ of the original $\mathcal C^*$ are actually proved composite with $3\le\Omega(Q)\le33$ and $J(k)\ge2$. Their signed exterior is exactly the negative of their projected contribution. Thus the smaller factor cap still permits a substantial false signal; it has not paid the exterior of the survivors.

## C1. Switch the actual signed exterior to coprime composite linear values

Return to [C083](pass-083.md)'s **medium** window and saturated taper (25), with $g=v(\cdot/X)\Theta$. Specialize to $X<n=s^2\le2X$, positive $s$. Put
$$
 F(Q)=\Theta(Q)-(\widetilde\Pi g)(Q),\qquad
 \mathcal B_n=\{k:\gcd(P,Q)=1,\ \omega(P)\ge2\},
$$
where $\omega$ counts **distinct** prime factors. For each fixed $A>0$, outside $O_A(H L^{-A})$ roots in this family,
$$
 \boxed{\quad \langle R_n,(1-\widetilde\Pi)g\rangle
       =-\sum_{k\in\mathcal B_n} W_2(k)\log P\,F(Q)
           +O_A(HL^{-A}).\quad}                                             \tag{30}
$$
The left uses the actual $\Theta(P)$ at the same offset as $Q$. On the right $P$ is composite and coprime to $Q$, but $Q$ is not assumed composite. The same holds for $(1-\widetilde\Pi)h_s$ instead of $(1-\widetilde\Pi)g$ **on both sides**, by C083's model-tail estimate. This is a signed identity, not a bound on its right side. The exceptional budget is absolute; no regularity of the zero-inclusive $F_s^0$ inside it is assumed.

### The norm marginal and a normalization warning

Let $\chi_4$ be the nonprincipal character modulo 4 and
$$
 D_0(s)=\prod_{p\nmid s}(1-\chi_4(p)/(p-1)).
$$
For every fixed $B>0$, outside $O_B(HL^{-B})$ roots,
$$
 \sum_k W_2(k)\Theta(s^2+k^2)=I_2 D_0(s)+O_B(HL^{-B}).                        \tag{31}
$$
Use [Fouvry–Iwaniec, *Gaussian primes*, Theorem 1 (1.3)–(1.4), p. 250](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=2) with arbitrary bounded signs on the $s$ coordinate as in [A073](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/76330167ff505e8852bd30bc55e86d751d7cb511/research/almost-all/pass-073.md). For each disk $s^2+k^2\le Y$, $3X\le Y\le4.5X$, take the signs of the individual disk errors (restrict to positive coordinates by symmetry). Their absolute sum is $O_J(XL^{-J})$ for any fixed $J$, since the bounded sign statement allows arbitrary precision. Replacing $\Lambda$ by $\Theta$ costs $O(X^{1/2+o(1)})$ over the entire disk by Gaussian factorization, which gives $O(\tau(Q))$ representations for each of $O(\sqrt X L)$ proper powers. Use $O(L^{B+5})$ common disk endpoints of spacing $\le XL^{-B-5}$. Interpolation costs $O((1+HL^{-B-5})L^{1+o(1)})$ per row since $k\asymp H$ there and $D_0(s)\ll(\log L)^{O(1)}$ by the prime reciprocal bound. Markov with sufficiently large $J$ and partial summation in $k$ prove (31).

**Why no sparse power upgrade is imported.** [Merikoski, *On Gaussian primes in sparse sets*, published p. 184, Remark 1.8 (1.2)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/A0778B21557539003BAFE5D2908444E6/S0010437X24007632a.pdf/on-gaussian-primes-in-sparse-sets.pdf#page=5) equates the unrestricted product $D_0(1)$ with $4/\pi=1/L(1,\chi_4)$. C2 flagged a mismatch. Indeed
$$
 \frac{D_0(1)}{4/\pi}
 =\prod_{p>2}\left(1-\frac{\chi_4(p)}{(p-1)(p-\chi_4(p))}\right)
 \ \ge\ \frac98\prod_{j\ge1}\left(1-\frac{1}{(4j)^2}\right)
 =\frac{9\sqrt2}{4\pi}>1.
$$
Keep the positive factor at 3, drop the other factors above one and include all negative corrections indexed by $4j+1$, using the sine product. This is a check of the **printed normalization**, not an audit of that paper's method. We do not use Theorem 1.6 or Corollary 1.9 with the printed constant to deduce $O_\epsilon(X^{.4+\epsilon})$ exceptional prime roots. That upgrade would need a justified normalization and the corresponding hypotheses; it is not part of (30).

### The same taper on all offsets and on common-factor collisions

For every squarefree $e\mid n(n+1)$, $1\le e\le Z$, write
$$
 U_e(n)=\sum_{k:e\mid P} W_2(k)(\widetilde\Pi g)(Q).
$$
We show, outside $O_B(HL^{-B})$ roots,
$$
 \sum_{\substack{e\mid n(n+1),\ e\le Z\\ e\ {\rm squarefree}}}
 \left|U_e(n)-1_{e=1}I_2 D_0(s)\right|\ll_B HL^{-B}.                        \tag{32}
$$
Use C083's prime inversion with **ordinary integer** averaging over $k\equiv-n\bmod e$, so $Q=0\bmod e$. Replacing each residue sum by its complete integral costs a power-small error: a term of denominator $q\le D'$ uses period at most $eq$, sup norm and variation $\ll L(1+T)X^{-a_\rho}$ including the bump, and there are at most $D'$ terms per wave. Thus even $O(e(D')^2 T L^{O(1)})$ plus the C083 pointwise inversion error times $O(H/e)$ is negligible after summing $e$.

For the constant wave the unconditioned local coefficient is
$$
 \lambda^0_p=\frac{1-\#\{k\bmod p:p\mid Q\}}{p-1}
 =\begin{cases}0,&p\mid 2s,\\-\chi_4(p)/(p-1),&p\nmid2s.\end{cases}
$$
Replace it at $p\mid e$ by $-1$. At $p\mid w_0$ the saturation in (25) completes $1+\lambda^0_p$ with this same replacement. For the rest sum first over the factors of $e$ outside $w_0$: each chosen subset with product $f$ has coefficient $\mu(f)$, leaving a cutoff $T/f\ge T/Z$ coprime to $e w_0$. Apply the convolution of C081 (19) with the **unmodified** $\lambda^0_p$ outside the removed primes. Its proof works since the generic first-order term is $-\chi_4(p)/p$, exceptions divide $2s$, and the original factors are positive. The limit is independent of $f$; for $e=1$ it gives $D_0(s)$, and for $e>1$ it cancels or a completed factor is zero. The cost of the separate tails is $O_J(HL^{-J}2^{\omega(e)}/e)$ at arbitrary precision $J$. This is summable here since $\sum_{e\mid n(n+1)}\mu^2(e)2^{\omega(e)}/e\ll L^{O(1)}$.

For a quadratic wave with conductor $d$, overlap $(d,e)>1$ gives zero. Otherwise its normalized character average over $Q$-units has size $\ll d^{-1/7}(d,n)^{1/2}$ by the proof of C082 (23), **without** imposing $P$-units. Indeed the prime-level polynomial is now just $Q$ and the higher-level translation requires $2k=0\bmod p^{\lfloor v_p(d)/2\rfloor}$ up to a unit. The other factors of its arithmetic coefficient have absolute cost $\ll 2^{\omega(e)}L^{O(1)}$ by summing the absolute local terms through $D'$, including both saturated and ordinary cases. With the $1/e$ density restored, C082's second bound in (23) and the common wave budget show that the total cost of $d>L^K$ over all roots and $e$ is $\ll H^2 L^{O(1)-K/8}$. Choose $K$ large in terms of $B$ and apply Markov.

For $d\le L^K$ the wave mass is smaller than any log power. In C082's low-height argument only a possible real zero needs additional justification. For a primitive real nonprincipal character $\psi$ of conductor $d$, [C081](pass-081.md)'s Davenport bound implies $1/L(1,\psi)\ll_\epsilon d^\epsilon$: in the series $\sum\mu(r)\psi(r)/r$ cut at $\exp(d^\epsilon)$, bound the initial part harmonically, and bound the tail by Fourier expansion (cost $\le d$) and arbitrary log saving. On $1-1/\log(2d)\le\sigma\le1$, $|L'(\sigma,\psi)|\ll\log^2(2d)$ by splitting the defining sum at $d$ and using periodic cancellation on the remainder. Thus $1-\beta\gg_\epsilon d^{-\epsilon}/\log^2(2d)$; take $\epsilon=1/(2K)$. This is an ineffective log-precision argument. It proves (32).

Finally $\gcd(P,Q)=\gcd(P,n(n+1))$, and $Q>P$ on the medium window. Every collision has composite $Q$. Inclusion-exclusion for collisions therefore has no $\Theta(Q)$ term. For divisors $e>Z$ its projected cost is $\ll X^{o(1)}\tau(n(n+1))(H/Z+1)$ by the C073 divisor bound with the C083 wave budget. Subtract (32) from (31) and discard collisions. Replace $\log P$ by $\log n$ or back at cost $O(X^{o(1)})$ per row since $P=n+O(H)$. Proper powers of $P$ cost the same up to logs by spacing on this length. Taking $B>A+2$ now proves (30).

**Sensitivity.** On a genuine pair, erasing that quadratic prime at fixed deposit changes the left side by its full weight up to the arc-measure error of C083. It does not directly change the $\Theta(Q)$ terms on the right, since $k>0$ determines the output injectively on this row. Instead it perturbs the norm marginal used in (31); an isolated hit is much smaller than the allowed error. Do not apply (31) as a prime theorem for arbitrary synthetic weights.

**Mutual checks.** C1 verified the Alweiss–Luo constant, marked divisors and moving radii, the exponent and numerical margins in (27)–(29). C2 verified the Gaussian normalization, projection under collisions, sparse-upgrade caution and composite switch. Both approve the separate scopes.
