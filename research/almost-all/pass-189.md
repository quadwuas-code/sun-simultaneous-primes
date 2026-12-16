# A189: Euler factors on the actual output and joint shift samples

## A1. Collapse the physical divisor sum to a multiplicative test

Keep [A188](pass-188.md)'s parameters, $s=P/Y$ and the prescribed norm floors, sharp box and dyads throughout. For any fixed $J>0$, modulo aggregate fourth-power error $O_J(L/l^J)$, the classical A1 slice is a linear superposition with **total absolute weight** $\ll_J l^{C_J}$ of the entries
$$
 \boxed{\displaystyle
  (K_V*g_t)(s)\,\mu^2(P)1_{P^-(P)\ge Z}\,\overline{\chi(P)}
    \prod_{p\mid P}\left(1-p^{iu/L}+z\,\xi(p)\chi(p)p^{-it+iu/L}\right).} \tag{1}
$$
Here $|z|=1$, $|u|\le l^{C_J}$, $|t|\le100V$, $g_t(v)=v\psi(v)v^{it}$, $\xi$ is **one** of [A177](pass-177.md)'s prime weights, and $\chi$ is a single retained primitive character. Thus no arbitrary coefficients on long physical divisors are needed. The common scalar multiplier still depends on $P/Y$; (1) is not a bound for this test.

### Replace the two harmonic endpoints by ramps

By [A184 (1b)](pass-184.md) the nonnegative matrix
$$
                 1_{P^-(P)\ge Z}\,2^{\omega(P)}
$$
has aggregate fourth power $O(L l^{C+8b})$. Indeed on this support the first two capped sizes $g,G$ are $\gg L/l^b$, so $2^{\omega(P)}\ll l^{2b}g\Delta_G(\operatorname{rad}P)/L$; use the one-edge and three-edge sums as there. Such positive majorants also bound the fourth traces of matrices dominated entrywise, by expansion. We can discard nonsquarefree hosts: there are $O(Y/Z)$ values by summing square divisors, bounded product multiplicity, and the rough support gives $2^{\omega(P)}\le \exp(O(l^b))$. Thus even the normalized Hilbert-Schmidt loss in [A188 (1a)](pass-188.md) saves every log power.

When $(P,c)=1$, [A175](pass-175.md)'s convolution gives, uniformly for $m\mid P$,
$$
 \frac{cm}{\varphi(cm)}H_{cm}(e^w)=w_++O(l^C),\qquad w_+=\max(w,0).
$$
In fact for $w\ge l^3$ the slope before normalization is $\prod_{p\mid cm}(1-1/p)$ by the Euler factors of [A166](pass-166.md). The constant term costs $O(l^C)$ by the absolute convolution bound there and in A175 with exponent $1/l$, absorbing $\log n\ll l n^{1/l}$. For smaller $w$ use absolute harmonic summation or zero. Thus put
$$
 W(y)=\frac{\theta(Ly)}{L}\int\!
 \big[(\log R_1-v-Ly)_+-(\log R_0-v-Ly)_+\big]\,U^{-1}\phi(v/U)\,dv .
$$
The entire physical sum for that character becomes
$$
 \overline{\chi(P)}\sum_{m\mid P} W(\log_Y m)
     \sum_{e\mid m,\ e\in\mathcal R}\mu(m/e)\,L C_{e,\chi}(s).           \tag{1a}
$$
Indeed $h=1$ by [A187](pass-187.md) and A188. The ramp error per entry is $O(A l^C 2^{\omega(P)}/L)$ since only boundedly many marks $e$ occur. Summing $\sum A\ll l^{25}$ and using the positive majorant proves arbitrary $l$ savings.

### Separate the marked primes before Fourier inversion

For a fixed population, total prime count $d$ and $k=\omega(e)$, use [A181](pass-181.md)'s common height with $g_t$ as above. The coefficient $C_{e,\chi}$ is, up to its bounded population scalar and negligible tails, the integral of
$$
      (K_V*g_t)(s)\,Y^{it}D_{d-k}(\chi,-t)\,
                  \chi(e)e^{-it\log e}\prod_{p\mid e}\xi(p)
$$
against $dt/(2\pi)$. Here $\exp(-it\log e)$ uses the **integer mark** $e$. The remaining $j$-slots have weights $j^{-1-it}$, so the scale factor is $(Y/e)^{it}$. Use exactly A177's complete symmetric expansion including repeated primes, with **all** boxes having lower exponent sum $>.654$ and zero for $d-k\le0$. This choice is independent of $e$: before truncation every omitted box misses $j\asymp Y/e$ on the support of $W$, and additional boxes missing the support integrate to zero. By A177 and A181,
$$
           \sum_\chi L\int_{|t|\le Y^{.0124}} |D_{d-k}(\chi,-t)|\,dt
                      \ll l^{24}.
$$
Outside $100V$ the kernel convolution is negligible by [A183](pass-183.md).

Now write $W(y)=\int\widehat W(u)\exp(iuy)\,du$. Its support lies in a fixed compact interval, and $W^{(j)}\ll_j l^{aj}$ by differentiating the two smooth transitions. Thus its Fourier mass is $\ll l^{2a}$ and the tail past $l^{C_J}$ costs any desired negative power of $l$ by increasing $C_J$. With the full inversion we can sum over **every** divisor $m$ before integrating: use the same $e$ formula even outside the old support, where $W$ makes it irrelevant. At a prime of the squarefree host there are exactly three choices: absent from $m$, in $m/e$, or marked in $e$. This gives the product in (1) with coefficient $[z^k]$, extracted by integrating $z^{-k}$ on the unit circle with normalized angular measure. Every product there is $\ll 2^{\omega(P)}$ since $\xi$ is supported on primes $\ge Y^{.042}$, of which $P$ contains only boundedly many. Together with [A174](pass-174.md)'s $O_M(l)$ sinc bound and the positive majorant this justifies truncation and proves (1).

## A2. Sample all residues and shifts together

Use [A170](pass-170.md)'s **centered** $W_h$, retaining all $0<h\le DX^{.00001}$. For each ordered pair of distinct primes $p,q\in(V_*,T]$ choose a modulus $s=s_{pq}$ with
$$
              s\le X^{.007},\qquad pqs\le X^{.526+\epsilon}.
$$
Classically, for all original packets and every $x$,
$$
 \boxed{\displaystyle
 \frac1{BD}\sum_{p,q}\sum_h\sum_{a\bmod s}
 \left|\sum_{\substack{p\mid n,\ q\mid n+h\\n\equiv a\bmod s}} W_h(n)\right|
    \ll X^{-.0004}/M.}                                               \tag{2}
$$
Fixed powers of $\log n,\log(n+h)$ are allowed. In particular one can mask **both** complementary factors jointly modulo $X^{.001}$-sized moduli, even with a different mask for each shift and pair. This does not permit a primality test on the complementary factors.

Sort $p,q,s$ into dyads with $pq\asymp P$, $s\asymp S$, $R'=PS$ (use lower edges). The $s$ progressions are exactly those of period $\ell=pqs$ with twists
$$
       \alpha_{h,t}=\frac{-h\bar p/q+t}{s}\pmod1,\quad 0\le t<s,
$$
permuted, since $(pq,s)=1$. When $R'\le X^{.435}$ use [A172](pass-172.md)'s stationary bound at fixed shift and detector frequency: $O(F\ell/B)$ nonzero modes of size $O(X^{o(1)}B/(\ell\sqrt F))$ each, $F=K|j|$. Thus even absolute summation costs $X^{.00001+o(1)}R'\sqrt{KM}/B\ll X^{-.0574}$.

Above this use [A181](pass-181.md)'s detector dyads, $F=KJ'$, $N=FR'/B$, and the rectangle argument. Take $H_0=X^{.0249}$ for $R'\ge X^{.455}$ and $H_0=X^{.007}$ otherwise. Exclude pairs with $\|v\bar p/q\|\le 2s/N$ for some $1\le v\le 2H_0$. These cost at most $X^{.00001+o(1)}H_0 S/N\ll X^{-.06}$ after normalization: as in [A182](pass-182.md), orient toward the shorter denominator by reciprocity ($v/(pq)=o(S/N)$), then count all integers on the longer side by complete periods. The reduced grid has no zero since $v<p,q$. Use the trivial $O(B/(pq))$ count summed over all $a$ per shift. Here $N/S\gg X^{.088}$ or $X^{.068}$ respectively.

On every other pair all the rectangles of half-widths $H_0/(2D),1/(2N)$ centered at $(h/D,\alpha_{h,t})$ are disjoint **simultaneously in $h,t$**. Equal shifts use $1/s\gg1/N$; otherwise multiply the distance test by $s$ and use the exclusion. Hence the fourth-integral sampling factor in A181 is $N/(S H_0)$ when averaging over $h,t$ instead of just $h$. The average fourth integral over the $O(P)$ pairs, normalized by $P$, costs at most $S X^{o(1)}$ times the full average over $\ell\asymp R'$ since the multiplicity is bounded by a divisor power. These two factors of $S$ cancel, and the $s$ residue count outside the average cancels $s^{-1}$ in the Poisson prefactor. Apply A181's carrier rescaling and [A182 (2a)](pass-182.md) exactly as there: $N\gg X^{.075}$, $F/R'\ll X^{-.06}$, $N\ll X^{.221}$ and $F/N^{10/7}\gg X^{.037}$ suffice; the smaller $N$ only improves the tolerance margin. Thus the total up to $X^{.00001+o(1)}$ is at most
$$
 H_0^{-1/4}\big((KM)^{1/8}(R'/B)^{5/8}
 + X^{.0000075}(KM)^{7/40}(R'/B)^{3/4}
 + (KM)^{1/4}(R'/B)^{3/4}M^{-1/2}\big).
$$
At the upper endpoint these are A182's three prices with $\eta=0$; below $X^{.455}$ all save more than required even without $H_0^{-1/4}$. This proves (2).

**Mutual checks.** A2 checked the rough-host majorant, squareful deletion, ramp slope, complete symmetric expansion, height and mark signs, box support and Fourier truncation. A1 checked the residue twists, reciprocal exclusions, simultaneous rectangles, modulus multiplicity and stationary and grid margins. Internal only. Signed: sun_r36_a1 and sun_r36_a2.

**Milestone 50/100 (+0).** A1 reduces to structured prime weights but does not bound their trace. A2 controls joint residue masks, not simultaneous primality of both complementary factors. Neither proves a pair for every start.
