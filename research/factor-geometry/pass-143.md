# C143: A second determinant and a square-root bound away from one dominant prime

**55/100 (+0).** Near squares, comparing two frequency gaps improves the range of smooth divisor terms covered in the packet test. On the long window a stronger relative bound covers all but a single dominant prime times a small cofactor. The remaining signed packet energy and full fee are open.

## C1. The second determinant raises the smooth modulus from $.4133$ to $.4566$

In [C142 (147)](pass-142.md) replace the cutoff on the largest scale by $20X^{.5434}$, so $Z$ keeps fewer boxes. Then
$$
 \boxed{\displaystyle
   \mathcal P\ll\sum_{j,a} F_{ja}(Z)^2 + O(X^{1.5864+o(1)}).}               \tag{149}
$$
In particular the same $X^{1.5869}$ upper for this new right-hand sum would still imply [C140 (143)](pass-140.md) with the actual adaptive residual. We keep all of C142's mask transfer, competing list and prime-power estimate. We advance only its smooth-multiple step: $G_i=\sum_{d\mid i,\ d\le X^{.4566}} v_d(i/X)$ with the same smooth bounds. Large smooth variables are still free in the two-fold identity. The balanced arithmetic left in $Z$ is not estimated.

### Localizing each mode without translation aliases

Write $N=4W$, $J=X/W$. After removing the same reserved bands as in C142, the rational centers through $X^{.12}$ are negligible. For clarity apply C142's spacing estimate on dyadic reduced denominators $\le X^{.40}$ using the new coefficient bound $\ll X^{o(1)}/q$, still valid by the harmonic sum over all multiples. The squared mass per packet there is $\ll W X^{-.1805+o(1)}$. To square and sum, the total mass per window on this low-denominator piece is $\ll WX^{o(1)}$: indeed the subsum through $X^{.40}$ in **reduced** denominators is still divisor bounded at physical $i\asymp X$, since
$$
 \sum_{q\le X^{.40}}\frac{|c_q(i)|}{q}
 \le\sum_{q\le X^{.40}}\frac1q\sum_{l\mid(q,i)}l\ll X^{o(1)}
$$
by the Ramanujan sum identity used in [C134](pass-134.md). This costs $O(X^{1.56+o(1)})$ overall.

Now take one higher dyad of reduced centers $\alpha=r/d$, $d\asymp D$, with $X^{.40}\ll D\ll X^{.4566}$. Partition the circle into tiles $[\beta,\beta+1/N)$ anchored at the DFT modes $\beta$. In the coefficient at $\beta$ group centers by the tile starting at $\beta+k/N$, using a centered residue $k\bmod N$. Inside one such group the coefficient, up to a common phase of modulus one, is
$$
      \frac{\sqrt W}D \sum_\alpha
                    c_\alpha(j/J)e(jW\alpha).
$$
Here $\beta$ is determined by $\alpha,k$. Every fixed derivative of $c_\alpha$ is $\ll_A X^{o(1)}(1+|k|)^{-A}$ for any fixed $A$, and $c_\alpha$ is compactly supported in a fixed interval. Indeed the original $q$-center amplitude function is $\sum_{q\mid m,\ m\le X^{.4566}} v_m(y)/m$ with all derivatives $\ll X^{o(1)}/q$. Translate the sites by $jW$ and write $y=j/J+l/X$ for the local integer variable $l$. Apply repeated finite differences to the smoothly masked sum in $l$ as in C142; derivatives in $j/J$ obey the same estimate. We may prove the fourth-power bound for one $k$ and dyad, stripping off the displayed decay, and sum their fourth roots by the triangle inequality in $\ell^4_{j,a}(\ell^2_\beta)$. We may include all modes for this upper on the higher dyads.

Normalize the resulting packet mass by $W$. Its diagonal after expansion is $O(X^{o(1)}/h)$ by rational spacing, costing $O(J X^{o(1)}/h)$ in summed squares. For the off-diagonal, a pair of distinct centers $\alpha=r/d,\ \alpha_1=s/e$ in the same tile has
$$
    \Delta=\alpha-\alpha_1=q/(de),\qquad
    q=re-sd,\qquad 0<|q|\ll E:=D^2/W .
$$
Here and below $q$ now denotes a determinant, not a denominator. The key is $|\Delta|\le1/(4W)$, so differences between two such $\Delta$ have **no other alias** when sampled at the window step $W$.

### Count collisions with one shared denominator

Apply Cauchy to the normalized off-diagonal sum in the first denominator $d$ alone. Expanding the remaining square and summing over windows $j$, finite differences on the smooth coefficients bound the summed squares over all packets and windows by
$$
 \frac{J X^{o(1)}}{D^3}
  \sum_{\rm pairs\ of\ pairs}(1+X|\Delta-\Delta'|)^{-4}.                \tag{149a}
$$
Indeed each pair has prefactor $D^{-2}$ and Cauchy costs $O(D)$. The primed pair uses the **same** $d$, first numerator $r'$, other denominator $e'$ and determinant $q'$. Both first centers lie in the same translated packet of length $1/h$, since the tile shift $k$ is common. Each tuple belongs to at most one such packet. Put
$$
      t=qe'-q'e,\qquad T=D^3/X.
$$
The weight in (149a) is $\ll(1+|t|/T)^{-4}$.

**Nonzero $t$.** In $0<|t|\le Y$ there are at most
$$
                X^{o(1)}(D/h)\,YDE
$$
tuples. Fix $q,q',e,e'$ and put $\rho=r-r'\bmod d$ in centered representatives. Then
$$
     |\rho|\ll D/h,\qquad d\mid \rho ee'-t .
$$
For every such $\rho$ the latter integer is nonzero since $0<|t|\ll DE=o(D^2)$. Thus there are only $X^{o(1)}$ choices of $d$ for it. Given these choices the congruences for $r$ modulo $d$ have at most $(d,e,e')$ common solutions. This gcd divides $g_0=(|q|,|q'|)$; $r'$ and the second numerators are then fixed. For fixed $q,q'$ and $u=\max(|q|,|q'|)$ there are $O(Y/g_0)$ possible nonzero multiples $t$ of $g_0$, with at most $O(Dg_0/u)$ solutions $e,e'$ to each linear equation by spacing. Finally $\sum_{q,q'}g_0/u\ll E X^{o(1)}$ by summing divisors at each $u$. This proves the count. Dyadic summation with the weight gives the same estimate with $Y=T$.

**Zero $t$.** Parameterize $e=l u,\ e'=l v,\ q=b u,\ q'=b v$ with $(u,v)=1$, $u,v>0$, $b\ne0$. At a fixed $d$ the number of numerator pairs is at most
$$
   (d,e,q)(d,e',q')=(d,u(l,|b|))(d,v(l,|b|)).
$$
In fact a solvable congruence requires $(d,e)\mid q$ and similarly for the primed one. Summing this bound over $d$ gives $\ll D X^{o(1)}(l,|b|)$ by expanding the gcds over divisors and counting multiples of their lcm. For $\max(u,v)=w$ there are $O(w)$ pairs, and $l\ll D/w$, $|b|\ll E/w$. The sum of $(l,|b|)$ on this rectangle is $\ll DE X^{o(1)}/w^2$, again by divisors. This costs at most $D^2 E X^{o(1)}$ tuples overall.

Thus including the diagonal the normalized cost is
$$
 \ll J X^{o(1)}\left(\frac1h+\frac{D^4}{WXh}+\frac D W\right)
       \ll J X^{-.1541+o(1)}.
$$
Multiplication by $W^2$ gives $X^{1.5864+o(1)}$ as required. The gain uses a second determinant **and** a common packet before summing over moduli; individually counting the nearest rational neighbors gives C142's weaker range. The original long negative lags remain paid by C141, not by dropping them.

## C2. Pay all but a single dominant prime at square-root cost

In [C142 (148)](pass-142.md) the tiny exponent can be replaced by $1/2$ on a precisely delimited complement. Keep that notation, every start, interval, legal class and uncut sample, and let $D=X^{.255}$. On a candidate write $p^+=P^+(Q)$ for the largest prime factor. Then
$$
 \boxed{\displaystyle
 \#\{Q/p^+>D\}+
 \sum_{\rm sites}\sup_{D\le y\le X^{.51}}
 \left|1_{Q\ {\rm prime}}-\sum_{\substack{d\mid Q\\d\le y}}\mu(d)\right|
     \ll V\sqrt{\sigma_n}.}                                             \tag{150}
$$
The same holds on the simultaneous sparse roles with $V/\kappa$. In particular the large loss possible in C142's small-factor estimate at small $R_n$ is confined, up to this price, to $Q=a p^+$ with $1<a\le D$ and $p^+>X^{.79502}$. The displayed **short divisor sum** is exact on that entire class and on primes. This is a comparison on real candidates; no artificial binary marks appear.

### Square a sum over products rather than individual primes

Let $\mathcal E$ consist of squarefree integers $D<d\le X^{.51}$ all of whose prime factors exceed $z$ and split for $\chi$. With $a_0=1*\chi$ the following estimate is uniform:
$$
 \left(\sum_{d\in\mathcal E} \frac{2^{\omega(d)}}d\right)^2
                 \ll R_n+X^{-.004}.
$$
Indeed multiply the square by C142's $M_0$. Each term now has product $v=u d_1d_2$ strictly above $X^{.51}$ and at most $X^{1.53}$. Each $v$ has boundedly many prime factors above $z$ with multiplicity, so there are boundedly many choices of the two divisors, determining $u$. Moreover $a_0(v)\ge a_0(u)$ by splitting, even with common factors, and both $2^{\omega(d_i)}$ are absolutely bounded. Thus the expanded sum costs at most a constant times $\sum_{X^{.51}<v\le X^{1.53}}a_0(v)/v$. Use exactly C142's hyperbola estimate and $M_0\asymp L/Z$, $M_0\ge1$. The large constants do not grow with $X$.

Every candidate divisor in this range belongs to $\mathcal E$, since each prime divisor is coprime to $n$ by C142 and has a square root of $-n$ modulo that prime. Apply C140's small-root sieve per marked $d$ in the given interval and class, summing the $2^{\omega(d)}$ root choices. This costs $O(V\sqrt{\sigma_n})+O(X^{.51006+o(1)})$. For divisors between $X^{.51}$ and $\sqrt Q$ sum C142's linear estimate over dyads, using the original (C) if $\sigma_n>1$. The two costs together fit $O(V\sqrt{\sigma_n})$.

If $Q/p^+>D$, multiply primes other than $p^+$ in increasing order to the first crossing of $D$. If any such prime itself exceeds $D$, it is already a divisor in $(D,\sqrt Q]$ by ordering. Otherwise the crossing product belongs to $(D,D^2]$. This proves the count. Conversely if $Q/p^+\le D$ then $p^+\ge Q/D>4X^{.79502}$ and every divisor through any specified $y$ is precisely a divisor of $Q/p^+$. Möbius inversion is exact. On the remaining sites the absolute error is bounded by $1+2^{\omega(Q)}=O(1)$ by roughness, proving (150). The sparse transfer uses the same simultaneous bounded count tests as C142, including the supremum, which depends only on the integer divisors.

For example on C135's auxiliary sites, if $\widetilde p$ is computed with $(\log Q)/B$ times this truncated divisor sum instead of $s_i$, then $|p-\widetilde p|\ll\sqrt{\sigma_n}$, uniformly even with a different $y$ per site. This error is **not** small enough at the exact [C139 (142)](pass-139.md) scale in general. It is not inserted into the pilot, signed central polynomial, projection or matched debit. Neither the unrestricted signed divisor sum nor the price on ordinary rows has been bounded.

**Mutual checks.** C2 checked the low Ramanujan sum, translation aliases, nonzero determinant divisibility, zero case, multiplicities and exponent arithmetic. C1 checked the squared amplification with shared primes, split eligibility, root-class estimate, threshold crossing, uniform inversion and sparse transfer. Both checks are internal.
