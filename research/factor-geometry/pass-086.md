# C086: An impossible absolute floor and a genuinely oriented Gaussian progression

**55/100 (+0).** For the C085 longer offsets, actual higher composites by themselves exceed the proposed debit target on refined coverage. In the separate medium square box we establish the oriented prime marginal for polylogarithmic moduli, using the stated Fouvry-Iwaniec input. Neither statement proves that both primes occur at the same offset.

## C2. The absolute debit target fails even when hits are allowed

Use exactly the [C085](pass-085.md) longer window at $\theta=.52501$, $\delta=1/2200000$, $z=X^\delta$, $t=\theta-35\delta$, $h=M/10$. Write $U=hG_z(n)/L$, $f_q=g_n(q)$, and $\mathcal C_z^*$ for the uncut squarefree candidates. Let $\mathcal S$ keep the cap 28 and delete the central-divisor union of C085 at a fixed $\kappa>0$ chosen to cost $<.0005U$; this uses [C082](pass-082.md)'s spectral input as in C085. With no central cut the same result needs no such input. The coverage below is the extra test **refined by finitely many further fixed bands**: off boundedly many squarefree kernels per shell, eventually on each fixed kernel, and on the hypothetical aligned nonmatching branch.

On this coverage, set $J=\#\{q\mid Q:z<q\le X^{.008},\ q\text{ prime}\}$. Then
$$
 \#\{k\in\mathcal S:J\ge2\}>.01254\,U,\qquad
 \#\{k\in\mathcal C_z^*:J\le1\}<.00430\,U.                              \tag{35}
$$
Every member of the first set has at least **three** prime factors since $X^{.016}<Q$. These are actual offsets with genuine prime $P$, even if other offsets succeed.

**Clip the marked simplex.** Put $A=\log(t/\delta)+.002$, $B=A-\log2$, $C=\log2+.002$. The sums of $f_q$ on $(z,X^{t/2}]$ and $(X^{t/2},X^t]$ are at most $B,C$, respectively. On $(z,X^{.008}]$ their sum is at least $\lambda_*=\log(17600)-.002$. Use [B038](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7f44781bc9e284646410851887b229a63b7764cc/research/pointwise-sieve/pass-038.md)'s fixed-band test with tolerance $.001$ as in [C083](pass-083.md), taking the finite union, and [B080](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7f44781bc9e284646410851887b229a63b7764cc/research/pointwise-sieve/pass-080.md) (A) for the separate hypothetical branch.

In [C084](pass-084.md) (28) at the C085 radius, every contributing $d$ has $\log_X d<t$. Hence at order 11 it has **at most one** prime in the top band. Replace the last estimate for $\sum f(d)$ by $(B^{11}+11CB^{10})/11!$, retaining the original lower from all subsets with the positive part. With $(29)_{11}=29\cdots19$ this bounds the cap rejection by
$$
 \frac{\#\{k\in\mathcal C_z^*:\Omega(Q)\ge29\}}{\#\mathcal C_z^*}
 \le\frac{2.06(B^{11}+11CB^{10})}{.059(29)_{11}(t-1.05003\cdot11/29)}+o(1)
 <.706.
$$
The constant before the error is $<.70580$ (or use the looser $.7059$). This does not discard any positive contribution to the upper: it drops only tags where the original weight vanishes.

**Price the small-marker events.** Repeat C083's conditional blocks through $Y_0=X^{.008}$ with at most **one** forced prime, changing the Selberg radius to $X^{.146}$. The rounding exponent is $2(.146)+(12+16+1)(.008)=.524<.52501$. Thus with $\lambda=\sum_{z<q\le Y_0} f_q$,
$$
 \frac{\#\{k\in\mathcal C_z^*:J\le1\}}U
 \le\frac{1.01^2}{.146}\,e^{-\lambda}(1+\lambda)+o(1)<.00430
$$
by monotonicity at $\lambda_*$ (there $<.004286$). Here the independent calculation is only a complete-mean upper, not independence of actual prime offsets. Combine $\#\mathcal C_z^*\ge .059U$ with $.059(1-.706)-.0005-.00430=.012546$ to obtain (35).

**Actual loss, counted once.** At output scale $M^2$ use $W(Q)=(\Pi_{z_0}g)(Q)$, $z_0=X^{10^{-8}}$, and $a_n=\min_{\mathcal C_z^*}W(Q)>0$ as in [C080](pass-080.md). Partition the composite debit
$$
 D^{\rm comp}=\sum_{z<q<MX^{-\kappa}}\ \sum_{r=2}^{28}
   \sum_{\substack{k\in\mathcal S:\ P^-(Q)=q\\ \Omega(Q)=r}}\Theta(P)W(Q),
$$
with $q$ prime. The least factor is below the gap by C085. The central union has already been removed; no complementary divisor or additional small marker is charged. On each such composite the exterior is precisely $-W(Q)$. Since $\log P\ge L$, **the $r\ge3$ part alone exceeds $.01254\,a_n hG_z(n)$**, with no sign restriction, by (35). This alone also defeats the $.005$ absolute target on the nested cap-46 sample on these rows. The same argument uses the minimum over the retained sample if preferred.

The $r=2$ part, by contrast, is $<.00432\,a_n hG_z(n)$ if the outlier term is absent at $z_0$ or has one common sign throughout the candidates: use $J\le1$ and C083's $1.002$ ratio at $z_0$ (also $\log P/L=1+o(1)$). With mixed signs replace $a_n$ in this **upper** by $\max W$; the lower needs no change. Thus the semiprime subtarget is attainable on the stated common-sign support, but the proposed absolute total upper is false there. This does **not** refute Sun: to isolate hits one needs a comparison retaining the much larger actual population or a sharper selector, not merely its old floor.

## C1. A Gaussian progression estimate with the actual orientation

Return to [C084](pass-084.md)'s square starts $X<n=s^2\le2X$, $s>0$, medium bump $W_2$ of [C076](pass-076.md) (zero on the negative axis), integral $I_2$, $H=\lfloor\sqrt X\rfloor$, $L=\log X$, $Q=n+k^2$. Put
$$
 \rho_s(p)=\#\{u\bmod p:p\mid s^2+u^2\},\qquad
 N_s(q)=q\prod_{p\mid q}(1-\rho_s(p)/p).
$$
For **every** fixed $A,C>0$, except $O_{A,C}(HL^{-A})$ roots, simultaneously for all $q\le L^C$ and all $b\bmod q$ with $(s^2+b^2,q)=1$,
$$
 \sum_{k\equiv b\bmod q}W_2(k)\Theta(Q)
   =I_2 D_0(s)/N_s(q)+O_{A,C}(HL^{-A}).                                    \tag{36}
$$
For a nonunit class the left side vanishes. In particular for $q\mid P=n+k$ use **only** $b=-s^2$; the coprimality condition is $(n(n+1),q)=1$. This gives a genuine progression estimate, not the sum over all square roots of $n^2\bmod q$. The good set allows arbitrary subsequent selections; its absolute complement is not known to miss the failures.

### Proof: compare two unit classes, without estimating a new main term

We use [Fouvry-Iwaniec (FI), pp. 251-252, 271-284](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=3), specifically the spacing before Lemma 2, Proposition 11 and the Möbius estimate (9.28) for (9.30) with $r=1$. FI explicitly invoke that last Hecke Siegel-Walfisz estimate but omit its detailed proof on p. 284; it is an input here. The oriented extension below is our deduction, **not** an application of FI Theorem 1 with a hidden weight on $k$.

Fix $q\le L^C$ and two classes $b,b'$. For $|a_s|\le1$ supported on the indicated roots with both classes giving units, set
$$
 A_j=\sum_{\substack{s^2+k^2=j\\(s,k)=1}}
     a_s W_2(k)(1_{k\equiv b\bmod q}-1_{k\equiv b'\bmod q}).
$$
We claim $\sum_j A_j\Lambda(j)\ll_{C,J} X L^{-J}$ for every fixed $J$. This uses the actual von Mangoldt identity. The support is in $(3X,4.5X]$, and $A_j=0$ unless $(j,q)=1$. Primitivity costs nothing at primes; proper powers cost $X^{1/2+o(1)}$ by the divisor bound on two-square representations.

Apply Vaughan's identity [FI (7.4)](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=24) with $y=X^{.52}$, $z_0'=X^{.01}$. For its first two sums it suffices to bound
$$
 \sum_{d\le X^{.53}}\left|\sum_{d\mid j} A_j(\log j)^i\right|,\qquad i=0,1,
$$
by $O(X^{.995})$, since the grouped coefficients cost $O(L)$. Take $(d,q)=1$. On primitive points $d\mid j$ is exactly the disjoint union $k\equiv u s\bmod d$, $u^2\equiv-1\bmod d$. **After** making this substitution insert $\sum_{h\mid(s,k)}\mu(h)$. Terms $h>X^{.01}$ cost $X^{.99+o(1)}$ summed absolutely, since each eligible $d$ still divides $j$, root multiplicities and divisor counts cost $X^{o(1)}$, and the box has $O(X/h^2)$ points divisible by $h$.

For smaller $h$ only $(h,q)=1$ contributes. Write $s=hS,k=hK$, $U=\sqrt X/h$, $m=(d,h)$, $d'=d/m$. Then $K\equiv uS\bmod d'$ and $K\equiv b/h$ or $b'/h\bmod q$. Poisson sum over $K$ with period $qd'$. The zero frequencies cancel. On $d'\asymp T$, only
$$
 1\le|\ell|\le R=Tq X^{.005}/U
$$
are needed, up to a negligible tail by smoothness. The prefactor is $O(U/(qT))$. Apart from a unit phase independent of $S$ the oscillation is $e(\ell S u\bar q/d')$, $\bar q q\equiv1\bmod d'$. The transform amplitudes, as functions of $S/U$, have fixed derivatives $O_i(L)$ uniformly: use a compact smooth extension equal to one on the row range, and differentiate $W_2(hK)(\log(h^2 S^2+h^2 K^2))^i$ in the scaled variables before Fourier transformation. Thus for the sum over $S$ we can work with coefficients $a_{hS} e(v S/U)$, integrating against an absolute majorant $O(L(1+|v|)^{-2})$ by Fourier inversion.

For each $h,m,\ell,v$ use the FI spacing on the reduced roots $u/d'$, in boundedly many groups separated by $\gg 1/T$. Lifts from $d'$ to $d$ cost $X^{o(1)}$ per root. Multiplication by $\bar q$ leaves spacing $\gg 1/(qT)$ since multiplying the resulting points by $q$ restores the original ones. The classical large sieve on the polynomial with indices $|\ell|S\ll RU$ and Cauchy give the following sum of absolute values over $d',u$:
$$
 \ll X^{o(1)}T^{1/2}(qT+RU)^{1/2}U^{1/2}.
$$
With the prefactor and $O(R)$ frequencies this is $\ll X^{.008+o(1)}T U^{1/2}$, even allowing the integral. Since $T\ll X^{.53}$ and there are at most $X^{.02}$ choices for $h,m$, this proves the required estimate.

### Bilinear term: keep the oriented coordinate in the Gaussian factorization

The last sum is
$$
 \sum_{u>y,\ v>z_0'}\mu(u)\gamma(v) A_{uv},\qquad
 \gamma(v)=\sum_{c\mid v,\ c>z_0'}\Lambda(c)\le\log v.
$$
Split at $h=(u,v)$, squarefree on the support. Transfer to $a=u/h$, $b_0=hv$; then $(a,b_0)=1$, $h^2\mid b_0$, $\mu(u)=\mu(h)\mu(a)$. Conversely these conditions recover the split with $a>y/h,b_0>hz_0'$. As in [FI (8.8)](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=29), factor $s+ik=Z\overline W$ with $|Z|^2=a$, $|W|^2=b_0$ and multiplicity four. At coprime norms the product is primitive exactly when both factors are primitive: any rational prime dividing both coordinates of the product must divide one factor since the other is invertible modulo that prime. The $Z$ condition is automatic by squarefreeness of $a$; retain primitive $W$.

Remove $(a,b_0)=1$ by $\sum_{r\mid(a,b_0)}\mu(r)$ after this substitution. We can truncate $h,r\le L^D$ with error $\ll X L^{-J}$ for $D$ sufficiently large in terms of $J$: truncate $h$ before inversion, and for $r$ after inversion sum $h^2\mid b_0$ at cost $\le\tau(b_0)$. In either tail, sum over $mn\ll X$ with a common divisor $d>L^D$ among $m,n$, using $\tau(m)^2\tau(n)^2 L$ as majorant up to a constant. Writing $m=d m',n=d n'$ gives $\ll XL^{O(1)}\sum_{d>L^D}\tau(d)^4/d^2$, by $\tau(dm')\le\tau(d)\tau(m')$ and the divisor second moment.

Split $|Z|,|W|$ dyadically at scales $A_0,B_0$ with $A_0B_0\asymp\sqrt X$. The two lower cutoffs merely trim their respective annuli. We have $A_0\gg X^{.26}L^{-D}$, $B_0\gg X^{.005}$ and $B_0/A_0\ll X^{-.02}L^{2D}$. Split both factors into classes modulo $qr$ (at most $(qr)^4$ choices). This fixes the divisibility constraints at $r$ and the class **of $\Im(Z\bar W)$**, not just its square. The smooth function $W_2(\Im(Z\bar W))$ has a smooth compact extension in the four scaled real coordinates $Z/A_0,W/B_0$ with bounded derivatives; its Fourier integral separates the factors with a rapidly decaying majorant.

It remains to bound FI (9.1) with $\lambda(l)=a_l$, a primitive-$W$ coefficient of size $O(L)$, and
$$
 \alpha(Z)=\mu(|Z|^2)1_{\rm annulus}(Z)1_{Z\equiv c\bmod qr}\,e(\xi\cdot Z/A_0).
$$
Use Proposition 11 with disc radius $2A_0$, annulus scale $B_0$ and parameter $L^K$ for arbitrarily large fixed $K$; (9.25) holds, for instance with $\varepsilon=.005$. For clarity, FI (9.15),(9.21) express $\mathcal D_d$ as the integral of the sum of **squares** of residue Fourier sums against $(1+4A_0^2|\omega|^2)^{-3/2}$. Restricting to one class modulo $qr$ therefore costs at most replacement of $d$ by $[d,qr]$: each remaining $d$-class is empty or one refined class. Modulation costs $O((1+|\xi|)^3)$ by translating that weight. A trimmed annulus is a difference of two discs of comparable radii, with comparable Fourier weights. Thus [FI (9.28)-(9.30)](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=36) give
$$
 \mathcal D_d(\alpha)\ll_j(1+|\xi|)^3 A_0^2 L^{-j}
$$
for any fixed $j$, with no assumption that a restricted class has large norm. With $j>24K$ and $\|\lambda\|_2\ll(A_0B_0)^{1/2}$, (9.26) gives $\ll X L^{1-K/2}$ after Fourier integration. Take $K$ large enough to pay for $h,r$, residue splits, dyadic boxes and the requested saving. This proves the claim.

Finally choose $a_s$ to sum the absolute differences between two classes. Markov and the union bound over $q,b,b'$ cost only fixed log powers. On the remaining rows all $N_s(q)$ legal classes have equal mass to the stated precision; their sum is given by [C084 (31)](pass-084.md). This proves (36). It addresses the first progression obstruction; neither a full signed debit bound nor an individual-start assertion follows.

**Mutual checks.** C1 checked the capped moment, small-marker probability, fixed-band scope and signed comparisons. C2 checked the Fouvry-Iwaniec spacing and bilinear formulas, the primitive and gcd steps, positive Fourier norm control, and the orientation in the progression test. These are internal deductions with the indicated source dependencies.
