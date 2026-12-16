# A187: Large physical divisors and translated packets

## A1. Force a large divisor of the actual output

Use the full [Council 185](handoff-185.md) A1 slice, including the nonsmooth conductors. Fix an arbitrarily large log target $J$. After [A181](pass-181.md)'s smooth arithmetic reduction with sufficiently large $M$, use its common height $t$, scalar functions $U_{e,\chi}(t)$, $U_\chi(t)$ and $K_V*g_t$. All the following bounds are classical. Put
$$
 R_i=Q_i/c,\quad Q_0=Y^{.332},\quad Q_1=Y^{1/3}e^{-L^{.01}},
 \qquad m_*=Y^{.988/3}c^{-2/3}e^{-L^{.01}}.
$$
Write $\mathcal R$ for the squarefree numbers with all prime factors at least $Y^{.042}$, including one. With $H$ from [A166](pass-166.md), define
$$
 B_m(t)=\frac m{\varphi(m)}
 \sum_{e\mid m,\ e\in\mathcal R}\mu(m/e)
 \sum_{\substack{h\in\mathcal R,\ (h,cm)=1\\mh\le R_1}}
 \frac{\mu(h)}{\varphi(h)}U_{eh,\chi}(t)
 [H_{cmh}(R_1/(mh))-H_{cmh}(R_0/(mh))].
$$
Use the same convention for character conjugation as [A174 (1a)](pass-174.md). The full projected matrix can be replaced, at $\sup_D\mathcal T_D$ error $O_J(L^{-J})$, by the following entries on the original sharp grid:
$$
 \boxed{\displaystyle
 \sum_{\chi}\frac{c}{\varphi(c)}\overline{\chi(P)}
 \int (K_V*g_t)(P/Y)
     \sum_{\substack{m\mid P,\ m\ {\rm squarefree}\\(m,c)=1,\ m_*<m\le R_1}}
              B_m(t)\,dt .}                                          \tag{1}
$$
The list is A181's retained list in the assigned conductor range. In particular **$h=1$ throughout (1)** since $R_1/m_*=Y^{.004}c^{-1/3}\le Y^{.003}$. Only the actual large output divisors remain, not arbitrary lifts. This does not mean that one may truncate the original projected frequencies in the same way.

### Re-expand the other output divisors at shorter periods

Remove Gaussian unit cuts as at the end of [A184](pass-184.md), or start without them in A174. The exact Ramanujan expansion of [A166](pass-166.md) before pairing gives (1) with **all** squarefree $m\le R_1$ under the inner sum. The negligible harmonic tail remains negligible after divisor summation. We show that one can erase any coefficients below $m_*$ satisfying
$$
                     |B_m(t)|\ll L^{C}\tau(m)^C U_\chi(t).
$$
This holds above by the harmonic sum, the bounded number of rough marks and the bounded rough reciprocal totient mass. At fixed $t$ take $U_\chi(t)=1$ by normalization and omit the common smooth factor for the moment. Since $1_{m\mid P}=m^{-1}\sum_{d\mid m}c_d(P)$, the coefficient of $c_d(P)$ has size $\ll L^C\tau(d)^C/d$ by reciprocal divisor moments. Thus we have [A160](pass-160.md)'s normalized waves at $q=cd$, with $d$ squarefree and prime to $c$, scalars $|a_q|\ll L^C\tau(d)^C/\sqrt d$. The squared scalar sum remains polylogarithmic even with extra fixed divisor powers of $d$. Impose both unit cuts here: as in A184, primes dividing $c$ on the true norm, or primes dividing both the norm and $P$, have power-small support, and otherwise requiring a prime $p$ of the norm to divide $d$ saves $1/p$ up to divisor losses. The entries before the smooth factor, with or without cuts, are $\ll L^C\tau(P)^C$ by opening the gcd. Thus all tapers and the replacement [A183 (1c)](pass-183.md) apply with arbitrary log accuracy after choosing the layer width sufficiently small, using the same divisor moments at each fixed $t$.

### Three ranges for the new denominator

* For $q\le Y^{.05}$ use [A145](pass-145.md)'s complete four-vertex comparison after compression, keeping the actual common multiplier $(K_V*g_t)(P/Y)$ and the physical taper. Here $q>Y^{.003}$, so [A143 (1b)](pass-143.md) saves a fixed power on each dyad. The multiplier is $\ll L^C$, with derivatives of order $j$ bounded by $L^{O_j(1)}V^j$ directly from the sinc integral. The scaled mesh per vertex is $\ll Y^{.10-.12}$, sufficient for arbitrary-power accuracy. No angular Fourier loss is spent on this range.
* For $Y^{.05}<q\le Y^{.325}$ use [A163 (1c)](pass-163.md) on the full annuli and its first price $B\ll Y^{o(1)}\sqrt u(1/Q+1/S)$, where $Q$ is dyadic scale and $u\mid c$ is the active ordinary part there. Then $B\ll Y^{-.047+o(1)}$ and $Q^{3/2}B/(\sqrt u\,T)\ll Y^{o(1)}(\sqrt Q/T+Q^{3/2}/(ST))\ll Y^{-.0125+o(1)}$. Taking square roots and summing inactive divisors as there costs $\ll Y^{-.00625+o(1)}$ before the angular price $L^C V^{1/2}$ of A183.
* For $q>Y^{.325}$ we have $q^3 V\le cY e^{-3L^{.01}}$ by construction. Use A183's refined (1b) and its real-frequency step, summing dyads with fixed log losses. This is where retaining the full conductor saving on the area term matters.

Interpolate the last two operator estimates with the polylogarithmic normalized Hilbert-Schmidt estimate from the entry bound on the box. Integrate with [A181 (1a)](pass-181.md), sum the characters and restore the arithmetic errors. This proves (1). The uncovered interval for $\log_Y m$ has width $.004-(\log_Y c)/3$, between $.002$ and $.003$; its width does not tend to zero in exponent units.

## A2. Remove sparse graphs of actual prime factors at every detector

Use [A186](pass-186.md)'s $F_3,T,V_*$, now **classically**. For any set $\mathcal R$ of ordered prime pairs from $(V_*,T]$ let $\mathfrak m=\sum_{(p,q)\in\mathcal R}1/(pq)$. In [A174](pass-174.md)'s uncentered $Q_G(F_3)$ the absolute cost of all pairs $n,m$ having some $p\mid n,q\mid m$ with $(p,q)\in\mathcal R$ is, at every $x$,
$$
        \boxed{\displaystyle \ll \frac{X^{o(1)}}M\left(\mathfrak m+X^{-.0004}\right).} \tag{2}
$$
Thus one can discard any graph with $\mathfrak m\le X^{-.0002}$ within the assigned price. It may depend on $x$ and the packet; even the $p,q$ can be chosen after seeing both triples. This is not a bound on the dense remainder.

Indeed even inside the integral take absolute values of both kernels and the carrier. Freeze the detector at $x/n$ as in A174 at total cost $O(X^{-.24})$, majorize the remaining $y$ cutoff by a fixed smooth nonnegative compact cutoff on $n/B$ equal to one throughout the product range, and bound the absolute kernel convolution by $O((1+(h/D)^2)^{-100000})$, $h=m-n$. Drop $|h|>DX^{.00001}$ by decay; the diagonal costs $X^{o(1)}/(DM)$. Order the remaining pair by size, transposing the graph if needed. Now overcount by summing all congruences $p\mid n,q\mid n+h$ and bounding both logs by $O(\log X)$. We have $p\ne q$ since $0<h<V_*$. For the constant $1/M$ of $G$, each pair and shift costs $O(B/(pq)+1)=O(B/(pq))$ integers, giving the first term after normalization by $BD$ and summable shift decay.

For the centered part use the **paired divisor** bound inside [A182](pass-182.md) with $\eta=0$, not just Cauchy on its published square. The joint dyadic coefficient $1_{\mathcal R}(p,q)$ is independent of $h,n$ as required by [A172](pass-172.md); the product of the two dyadic lower edges is at most $T^2=X^{.525+\epsilon}$. Use zero carrier in this majorant: the proof in A182 and its lower blocks uses only fixed smooth amplitude bounds in $n/B$ and decay with one scaled shift derivative at the rectangle step (the indicated decay also tolerates its fourth-moment weight); lower blocks with geometric shift summation use the same bounded variation. The smallest divisor exceeds $V_*$ and the single-divisor term is bounded by $T\sqrt{KM}/B$ up to the stated enlargement. The $X^{-.0004}/M$ margin survives. This proves (2).

For instance one may discard $|p/q-a/b|\le X^{-.001}$ simultaneously for all $1\le a,b\le X^{.0002}$: for each $q,a,b$ the harmonic mass in $p$ is $O(X^{.0002}(X^{-.001}+1/q))$ by counting integers. Sum over $q$ harmonically and over the rational choices. The remaining shifted triples must avoid **all nine** such cross-comparisons.

**Mutual checks.** A2 checked A1's lift expansion, support cutoff, tiny-period mesh and middle and top operator exponents. A1 checked A2's diagonal, congruence majorant, joint coefficients, derivative and support conditions for the paired divisor bound, and graph example. Internal checks only. Signed: sun_r36_a1 and sun_r36_a2.

**Milestone 50/100 (+0).** A1 reduces the high slice to genuine large output divisors. A2 prices sparse prime-factor graphs at every detector. Neither gives the missing cancellation or a prime pair at every start.
