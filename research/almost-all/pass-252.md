# A252: Lower-conductor short waves and a quantitative mixed-term barrier

**R49 Persistent. 50/100 (+0) on genuine simultaneous primes at every start.** [A251](pass-251.md). A1 prices the lower-conductor non-Page part of the full short taper on the actual linear-good fixed-kernel rows. A2 shows that on the smaller strict long selector the actual mixed terms are too small to cancel the model-model contribution. No new witness on a prescribed start and no proof of the target bound.

## A1. Cover all lower conductors, and price the non-Page waves at the actual taper

Keep [A251](pass-251.md)'s actual short linear-good fixed-kernel rows, weights, full $D_+$ multiplier and $I_\rho$. This uses neither #003 nor #384. In the calculation of $T_{\psi,\rho}$ one can now allow **any** $d=\operatorname{cond}\psi\le D_+^{.9}$, not just $d\mid n$. Define the exact conditional unit density
$$ G_d(n)=\prod_{p\mid d}\frac{|\Omega_p|}{p-1} $$
and keep the same normalized finite wheel $B_d$, which omits primes dividing $d$. Then (251.1) holds with the twist $\overline{\psi}(Q)/G_d(n)$ instead of $\overline{\psi^2}(P)$, and with the positive mass
$$ \sum_k W(k)\Theta(P)B_d(P)\frac{1_{(Q,d)=1}}{G_d(n)}
    =(1+o(1))\int W(t)\,dt .                                   \tag{252.1} $$
Here the error term in the reconstruction holds for each fixed log power as before. The $o(1)$ in the positive mass is uniform in the specified $d,n$ for fixed kernel. There is no new AP-good predicate.

For the CRT verification write the primitive linear conductor $j=j_{\rm in}s$, with $j_{\rm in}$ supported at primes of $d$, and $(s,d)=1$. At a prime of $d$, the multiplying polynomial character and legal restriction depend on no more than the $d$ exponent. If $j_{\rm in}$ has a larger exponent, averaging $\overline{\chi}$ over the unit lifts kills this coefficient. Otherwise $j_{\rm in}\mid d$, and the local coefficient at each such prime is the exact conditional legal mean of $\overline\chi(P)\overline\psi(Q)$, of modulus at most one; no cancellation is assumed there. At primes off $d$ the surviving primitive exponents of $\chi$ are one, and their product of means is $\ll s^{-1+o(1)}$ as in A251. Thus $\ell=[d,j]=ds$ and the same $s>L^B$ truncation and $D_+/\ell\ge D_+^{.09}$ harmonic completion apply. On the actual prime side, $\overline\psi(Q)/G_d$ has these same inside coefficients **exactly**: it vanishes on the forbidden $Q$ classes, and in the uniform $P$-unit measure its restriction is rescaled by exactly $G_d^{-1}$. The outside finite wheel gives the same uniform coefficient errors. Complete together at moduli dividing $d$ times the wheel indices, all $<D_+$; $G_d^{-1}\ll L^2$ fits both a fixed power error and the arbitrarily small log errors from A251.

For (252.1) drop the character, not the unit restriction. In this positive normalized measure the principal term is $1+O_A(L^{-A})$. At **every** prime, including primes of $d$, the unit restriction depends only on the first digit. Each local nonprincipal exponent above one therefore cancels and each exponent one costs at most $2/|\Omega_p|$. The same near-one exclusion for fixed log-power conductors and the same $j^{-1+o(1)}$ damping for larger conductors now prove (252.1) by the actual linear-good input. Consequently
$$ |T_{\psi,\rho}(n)|\le (1+o(1))\,\mathfrak S(n)\, I\,X^{-a_\rho},
 \qquad I=\int W(t)\,dt, \qquad |\Im\rho|\le100D_+.             \tag{252.1a} $$
For the constant wave $d=1,\rho=1$ this same calculation gives $(1+o(1))\mathfrak S(n)I$ for its signed contribution.

### The radial and joint low-height budgets

To obtain the leading constant in (252.1a) for the existing taper, set $u=(x-y)D_+/X$ in $I_\rho(x)$ on the literal output range, where $v(x/X)=1$. For $|\gamma|=|\Im\rho|\le100D_+$ the phase on $|u|\le D_+^{1/4}$ is
$$ \gamma\log(x-Xu/D_+)
   =\gamma\log x-\gamma Xu/(D_+x)+O(\gamma u^2/D_+^2).
$$
Convolve against the fixed Schwartz transform of $\omega$, with its finite moments and rapid tail. It gives $I_\rho(x)=x^{\rho-1}\omega(\gamma X/(2\pi D_+x))+O_\omega(X^{-a_\rho}/D_+)$, so the leading bound is independent of the absolute kernel norm. For $|\gamma|>100D_+$ use the Fourier integral over $|\theta|\le D_+/X$: the output integrand phase is $\gamma\log y-2\pi\theta y$, with derivative in $y/X$ bounded below by $(1/4-2\pi/100)|\gamma|$ on the support of $v$. Smooth integration by parts gives $I_\rho\ll_N D_+ X^{-a_\rho}|\gamma|^{-N}$. The entire higher-height quadratic contribution, **also for boundary conductors**, is $O(H_sD_+^{-8})$ by the crude polynomial-log arithmetic coefficients and the two C074 (23) wave sums, taking $N$ sufficiently large. This argument has not changed the multiplier or cut the actual sample.

Put $F=100D_+$ and $\tau=\log F/L$. In the family of primitive conductors and heights at most $F$, let $\beta$ be the possible extraordinary zero at distance $<1/(50\log F)$, and $\eta=1-X^{\beta-1}$ if it is present, one otherwise. To see uniqueness, induce any two candidate characters to $q'=400001[d_1,d_2]$; for the heights in question $\log(q'F)<4\log F$ eventually. The explicit product region in [Benli–Goel–Twiss–Zaman (1.2)](https://arxiv.org/pdf/2410.06082v3#page=1) therefore gives at most one candidate, simple, real and quadratic. If $\eta\ge1/2$ take the threshold $a_*=1/(50\log F)$ for the others. If $\eta<1/2$ we have $(1-\beta)L\le2\eta$; the same modulus with the outlier and the other character satisfies $10\log q'+\log F+107\le22\log F$ and the outlier hypothesis of their Corollary 1.1. This gives
$$ a_*=\frac{\log(1/(704\tau\eta))}{22\log F}. $$
Use [Thorner–Zaman, Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2) up to the actual $.00016$ cutoff, in bins of width $1/L$, as in C068/C077. Since $99\tau<.002$ eventually, the remaining weighted sum is at most $10^{90}\exp(-a_*L/2)$, or zero if $a_* > .00016$. With $\tau=(.00001+o(1))$ this is below $10^{-12}\eta$ in either case. The enlarged family is only for the zero bound: a wave with conductor $>D_+$ has no term in this multiplier. This leading-constant budget thus prices the entire **covered low-conductor non-Page quadratic sum** by $2\cdot10^{-12}\eta\,\mathfrak S(n)I$ in the actual projection. High heights and the original analytic expansion error are separate power costs; if requiring a relative estimate, the possible $\eta$ is $X^{-o(1)}$ by the classical ineffective bound.

**Unpaid:** the low-height arithmetic terms with $D_+^{.9}<d\le D_+$ have the same global small zero weights but not the uniform summand bound (252.1a). A bound with an extra power of $L$ is insufficient against a fixed small weighted sum. If the real wave is inside the multiplier its own cancellation is also not paid by the non-Page budget. No actual short failure is excluded and no all-row reserve is inferred yet.

## A2. The strict-row mixed correlations are small for an arithmetic reason

Keep [A251](pass-251.md)'s actual all-$P$ residue and pair set, with $H=\lfloor X^{.01}\rfloor$, $V=(2M,2.1M]\cap\mathbb Z$, $N=|V|$ and its $m,b,a=m-b$. We obtain, on **every** sufficiently large named row and uniformly for every integer interval $I$ of length at most $H$,
$$
 \sum_{k\in I}|m_k|\ll H\,\frac{A_n}{N}.                              \tag{252.2}
$$
This is a positive short-interval bound on the **actual** linear-prime-weighted model; no prime AP estimate at length $H$ is assumed. Its use is to distinguish the two true cross terms from the model-model term on the smaller strict selector, not to discard the quadratic prime input.

### Take the absolute envelope before restricting the offset interval

In [B121](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve/pass-121.md) retain the completed polynomial $V_{\rm mod}$ and its nonnegative gap $E_0\ge|V_{\rm mod}-J_{\rm full}|$, where $J_{\rm full}=1_{P^-(Q)>z}/v_z$. On any pattern $Y_{\rm mod}=V_{\rm mod}+2E_0$ is nonnegative and dominates **both** $|V_{\rm mod}|$ and $J_{\rm full}$. The second copy of $E_0$ matters when $V_{\rm mod}<0$. Its complete mean on linear units is at most $(1+3\cdot10^{-90})S_z(n)$ by B121's relative error. Here $G_z(n)=v_zS_z(n)$.

As in B121 substitute the pattern $p\mid Q,\ p\nmid P$ in place of $p\mid Q$ in the whole polynomial, not just its error. On actual prime $P$ there is no change. Multiply by the nonnegative [C080 (17)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-080.md) even block upper for the events $p\mid P$ at $z$. Call the product $F_n(k)$. It is nonnegative on all integer offsets. The B121 conditional pattern bound gives $\mathbb E_{\rm CRT}F_n\le 2(1+3\cdot10^{-90})G_z(n)$: conditioned on each full pattern the linear upper mean is at most twice its exact survival, and the simultaneous survival has probability $v_z$ before the average over linear units. The cutoff exponent and the exact $w$-unit factor are those of B121; no full primorial is used in an interval count.

On the physical support the multiplier of $V_{\rm mod}$ in $P^*$ is bounded by an absolute constant, including severe suppression. On the $w$ units pair the real factor with $D$ first to get one; the other waves cost at most $10^{-12}\eta_zD\le10^{-12}$. The model is zero on the nonunits in this branch, and in the ordinary branch the unpaired absolute wave budget is bounded. Thus $|m_k|\ll 1_V(k)F_n(k)$. B121's product expansion for $F_n$ has index supports $z^{449}$ and $z^{210}$ with subpower coefficient loss. On **any** integer interval $J$ each term's sum differs from $|J|$ times its complete mean by at most one period, at most the product of its two indices. Summing gives $O(z^{1318+o(1)})$. Apply this to $J=I\cap V$:
$$
 \sum_{k\in I}|m_k|\ll |J|G_z(n)+z^{1318+o(1)}
                  \ll H G_z(n)\ll H A_n/N .
$$
The second inequality uses $1318/2200000<.000600$ and the original $G_z(n)\gg L^{-2}$. For the last, [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-085.md) in B121 gives $A_n\gg N G_z(n)/(Lv_z)$, and $Lv_z$ is bounded by a fixed constant. This proves (252.2). The ambient $n$ is never averaged or shifted.

### Isolate the actual sign obligations

In the $T_{uv}$ notation of A251, hold the actual prime-weighted site fixed. The other site lies in an interval of length $H$ and every pair coefficient is at most $2/H$. Dropping cuts is allowed **only in the absolute bound**. Thus
$$
 |T_{mb}|+|T_{bm}|\ll \frac{A_n}{N}\sum_k b_k.                        \tag{252.3}
$$
For an actual smaller strict row of [XR022 section 4](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md),
$$
 \sum_k b_k\le c_0\log L\,C_n\le c_0 v_z\log L\,A_n .
$$
Every native candidate has rough $Q$. Consequently both cross terms together are $O((\log L)/L)\,A_n^2/N$ in absolute value on this selector, **also** in severe suppression. A251's same trimmed Fejer argument applied to the real sequence $m$ alone, with the all-row reserve $\sum m_k\ge c_*A_n$ from XR022, gives $T_{mm}\ge(c_*^2-o(1))A_n^2/N$. Since $T_{bb}\ge0$, the strict row already forces
$$
 \mathcal T_n\ \ge\ (c_*^2-o(1))A_n^2/N+T_{bb}.                       \tag{252.4}
$$

One can further classify $T_{bb}$ without hiding its sign. Let $b^{\rm lo}$ be $b$ restricted to $D(Q_k)\le (L/\log L)^{1/2}$ and $b^{\rm hi}=b-b^{\rm lo}$. The bound $b^{\rm lo}\ll (L/\log L)^{1/2} L v_z\,1_V F_n$ follows because a genuine quadratic prime carries $J_{\rm full}=1/v_z$ and $\Theta(Q_k)\ll L$. Therefore the same interval bound and fixed-$b$ argument show on the actual smaller strict row
$$
 T_{bb}=T_{b^{\rm hi}b^{\rm hi}}
              +O\big((\log L/L)^{1/2} A_n^2/N\big).
$$
The remaining true-true term is nonnegative, and occurs only in the severe branch on two outputs with positive real character sign. In the ordinary branch $D=1$, so the entire true-true term is also $o(A_n^2/N)$. This is a classification on the smaller strict selector, not an estimate on the original mixed high-by-long selector or the distinct C134 fee comparison.

In particular a projected estimate that only controls the quadratic model, including if the true-prime terms are erased, cannot provide the A251 upper here. Need a genuine contradiction to (252.4), or a lower for actual $\sum b_k$ on a named row that prevents the fee shortage. Neither is proved. No #003 or #384.

**Mutual checks.** A2 checked A1’s exact inside/off-conductor coefficients, normalized unit comparison, radial expansion, large-height tail, renewed zero budget, and remaining boundary and real-wave cases. A1 checked A2’s conditional positive envelope, support exponents and interval error, fixed-site mixed terms, and severe-branch signs. Internal only. Signed: sun_r49_a1 and sun_r49_a2.
