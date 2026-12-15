# B066: A sign obstruction and genuine pairs in shorter blocks under a possible Page zero

**45/100 (+0).** B1 disproves a uniform negligible-error test on the whole shell, not on the actual short failures. B2 obtains a conditional positive proportion in much shorter blocks, not a pointwise guarantee. Both arguments are internal.

## B1. The short complement is not negligible uniformly: both signs occur

Use [B062](pass-062.md)'s high half, $U=n/2$, $Y<n\le2Y$, $L=\log Y$, $p=n+k$, $Q=n+k^2$. Let $\mathcal I_n[F]$ denote its integral kernel **retaining the actual linear prime** and replacing only $\Theta(m)$ by $F(m)$. Use $K=\exp(L^{.35})$, $l=\log K$, $D=Y^{.49}$, $\lambda(q)$ and $a_n(q)=a(q)$ from [B063](pass-063.md), with $\lambda=0$ above $K$. Let $A_K$ be $\lambda(q)$ on those arcs, zero elsewhere. Write
$$
 V_D(m)=\sum_{d\mid m,\ d\le D}\mu(d)\log(m/d),\qquad
 S(n)=\frac{\int(1-A_K)\mathcal I_n[V_D]}{U\int W}.
$$
The attempted $S(n)=o(C_K(n)/l)$ fails over all inputs: each sign occurs at magnitude $\gg C_K(n)/l$ on a positive fraction. This result does **not** put any such start in the short-failure set.

**Pointwise price.** Write
$$
 h_q(m)=\frac{\varphi(q)}q
 \sum_{\substack{e\le D/q\\(e,q)=1}}\frac{\mu(e)}e\log\frac{m}{qe},
 \qquad
 \bar h_q(n)=\frac{\int W(x/U)h_q(n+x^2)\,dx}{U\int W}.
$$
For every fixed $A$ and every input,
$$
 S(n)=\sum_{q\le D}(1-\lambda(q))a_n(q)\bar h_q(n)+O_A(L^{-A}). \tag{1}
$$
Indeed $d1_{d\mid m}=\sum_{q\mid d}c_q(m)$ gives the exact expansion
$V_D(m)=\sum_{q\le D}\mu(q)c_q(m)h_q(m)/\varphi(q)$.
On the arcs $A_K$ each reduced frequency in $c_q$ survives with multiplier $\lambda(q)$ up to negligible error. In detail, $V(m/U^2)h_q(m)$ has discrete transform
$\ll_j U^2 L^2(1+U^2\|\alpha\|)^{-j}$ by summation by parts. A different center of denominator $\le K$ is separated by at least $1/(DK)$. The summed errors are negligible by taking $j$ large, even allowing $O(D^2 K^2)$ comparisons. For a retained center of denominator $\le K$ extend its own arc to the full circle at cost $O_j(L^2K^{1-j})$ before multiplying by the linear sum, bounded by $O(UL)$; Fourier inversion restores $h_q(Q)$ since $V=1$ there. This proves the corresponding weighted expansion on the actual linear primes.

Average over $p$ with [B013](pass-013.md)'s weighted Bombieri–Vinogradov argument. Explicitly for squarefree $q$ expand $c_q(Q)=\sum_{d\mid q,\ d\mid Q}d\mu(q/d)$; the total coefficient and variation on a fixed $d$ are $\ll L^{O(1)}$ since $\sum_{q\le D:d\mid q}d/\varphi(q)\ll L^{O(1)}$. There are $\le2^{\omega(d)}$ reduced roots, so partial summation and the endpoint estimate there (integrate fixed-endpoint bounds through partial summation, or use the maximal-endpoint form up to $4Y$) give the displayed savings. Finally $\mu(q)/\varphi(q)$ times the unit-class mean of $c_q(Q)$ is $a_n(q)$ by CRT.

**Size and sign.** Uniformly for $q\le K$, $\bar h_q=1+O_A(L^{-A})$. To see this, convolve $\mu$ with the indicator of integers $v$ supported on primes dividing $q$. The tail $v>Y^{.1}$ costs $\ll L^2Y^{-.01}\prod_{s\mid q}(1-s^{-.9})^{-1}=Y^{-.01+o(1)}$. For smaller $v$ the inner cutoff $D/(qv)>Y^{.38}$ permits replacing the two Möbius moments $\sum \mu(j)/j,\sum\mu(j)\log j/j$ by $0,-1$ with arbitrary log savings by partial summation of [the classical Mertens bound](https://arxiv.org/abs/2208.06141) and $1/\zeta$ at 1. The remaining reciprocal sum is $q/\varphi(q)$ up to the same tail.

In normalized mean square over starts,
$$
 l S(n)=2\sum_{q\le K}a_n(q)\log q+o_{L^2}(1).                    \tag{2}
$$
Here $o_{L^2}(1)$ denotes root mean square tending to zero. Indeed $B(x)=c\log x+c'+O(x^{-.1})$ in B063, since factoring $b$ into a convolution with $1/j$ leaves an absolutely summable kernel even weighted by $j^{.2}$ (the local series is $(1-s^{-1}z)/(1-b(s)z)$ at prime $s$, and $s^{.2}b(s)<1$). Hence $l(1-\lambda(q))\ll\log(2q)$ and it tends to $2\log q$ at each fixed $q$.

At a prime $s$, averaging over $n\bmod s$ gives $\mathbb E a_n(s)=1/(s-1)^2$ since $Q\equiv0$ with $p$ a unit occurs at exactly $s-2$ pairs $(n,k)$; also $|a_n(s)|\ll1/s$. Thus the complete average of $a_n(q)a_n(r)$ for squarefree $q,r$ is $O(C^{\omega(u)}/u^2)$ with $u=[q,r]$. The sum of these majorants times $\log(2q)\log(2r)$ converges since each $u$ has $\le3^{\omega(u)}$ assignments. In an incomplete-start average one can use the same bound for the complete-period term even with weights $\bar h_q,\bar h_r$ of size and total variation $O(L^2)$ each (apart from this $O(L^4)$ factor): the only moving quantity is the averaged $\log(n+x^2)$ with $x/U$ fixed. The period remainder costs at most $Y^{-1+o(1)}$ per pair by $u\le qr$ and $|a_n(q)a_n(r)|\le(qr)^{-1+o(1)}$; $D^2/Y$ saves a power. Hence the tail $q>K$ of the scaled (1) costs $o(1)$ in mean square by $\sum_{u>K}(3C)^{\omega(u)}u^{-2}\ll K^{-1/2}$. Below $K$ use $\bar h_q=1+O_A(L^{-A})$ and dominated convergence. This proves (2).

The right side has positive limiting mean $2\sum_q\mu^2(q)\log(q)/\varphi(q)^2$ and bounded second moment. To get a **negative** mean restrict starts to $n\equiv-4\bmod s$ for each prime $5\le s\le M$ with $M$ sufficiently large and fixed. At these primes $a_n(s)=-(s+1)/(s-1)^2$; elsewhere use the old mean. Calling these means $u_s$, the limiting conditional mean is
$$
 2\prod_s(1+u_s)\sum_s\frac{u_s\log s}{1+u_s}<0
$$
by divergence of $\sum(\log s)/s$. The same second moment bound (with a fixed loss) applies. Cauchy therefore gives positive proportions for both signs bounded away from zero. On each one may also require $C_K(n)$ bounded above by a sufficiently large fixed constant: $\log C_K(n)\le\sum_{s\le K}a_n(s)$ has an upper tail bounded by the latter sum's bounded second moment, by the same CRT estimate. This proves the assertion.

**Decoded-start control.** On this high half $k=\lfloor\sqrt Q\rfloor$ exactly. Hence no square occurs, and replacing $\Theta$ by $\Lambda$ in the full integral costs $O(Y^{2/3}L^3)$ by counting higher powers. The arc price of all proper powers is $O(K^3 L^3)$ by the total arc length $O(K^3/U^2)$ and $O(UL)$ powers on the quadratic support. Deleting just the prime outputs with $m-\lfloor\sqrt m\rfloor^2=n$ obliterates the pair count at that input but affects these weighted major arcs by only $O(K^3L^2)$, since there are $O(U)$ such outputs. It leaves (1) unchanged when the short term is retained and the deletion is assigned to the long residual. Such an edited weight is **not** von Mangoldt: proving positivity will require a genuinely coupled estimate for the remaining long term, not just better denominator smoothing.

## B2. Localize the suppressed high-half pairs, with the radial saving on the composite cost

Retain [B065](pass-065.md)'s **hypothetical** exceptional character and zero, $w\le\exp(L^{.30})$, $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$, $L=\log Y$. There is an absolute $\delta>0$ such that, in **every** $(x,x+J]\subseteq(Y,2Y]$ with $Y^{1-\delta}\le J\le Y/100$ and each legal cell
$$
 n\equiv a,\quad k\equiv b\pmod w,\qquad \chi(a+b)=-1,\quad\chi(a+b^2)=1,
$$
a fixed positive fraction of the $n\equiv a$ in the interval have $\gg D_*=\Delta Yw/(\varphi(w)^2 L^2)$ genuine simultaneous pairs in this offset class, with $n/2<k<n$. This includes $J=Y\exp(-L^{.31})$ eventually. It is conditional and uses the same spectral preprint as B062. It need not cover any fixed short failure.

**Localized parent.** Set $E=Y/J$. Take primes $1.70x<p<1.80x$, $p\equiv a+b\bmod w$, and $k\equiv b\bmod w$ weighted by $W((p-x-k)/J)$ for a fixed nonzero smooth $0\le W\le1$ supported in $(0,1)$. Then $n=p-k$ and $Q=k(k-1)+p$ meet all the stated geometric and residue restrictions. Use $z=Y^\alpha$ for [B064](pass-064.md)'s sufficiently small fixed roughness exponent. For each such prime, on $P^-(Q)\ge z$ the sum of the weights times $\lambda_\chi(Q)$ is $\asymp \Delta J R_p/w$ with $R_p$ as there.

Here are the uniformity details. In the $v=2k-1$ coordinate compare lengths $B=Y,Y^{1.05}$ with
$$
 (Y/B)W\left(E\left((p-x)/Y-(v/B+1/Y)/2\right)\right).
$$
Both integrals in $v$ are $2J\int W$ and the Haar integrals in [B062](pass-062.md)'s comparison match. Variation is bounded uniformly for arithmetic rounding. In [Grimmelt--Merikoski, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8) the rescaled derivatives of total order $i$ cost $O_i(E^i)$, so its smoothness parameter may be a small constant times $1/E$. The ratio of group scales is still $\asymp B/\sqrt{4p-1}$; hence the oriented discrepancy is $O(Y^{.9575+o(1)} E^C)$ for an absolute $C$. The longer-length Poisson ratio is $\gg Y^{.026-o(1)}/E$ even at the largest modulus. Choose $\delta<.001$ and $C\delta<.01$. All remaining B062 arithmetic errors still fit $O(Y^{.99})$ per test: $Q\asymp Y^2$, switched cutoff as before. Thus the summed sieve errors $O(Y^{.994+o(1)})$ are negligible even versus $JY^{-o(1)}$, using B056's lower for $\Delta$. B064's prime average (C) is unchanged up to constants because the prime interval is still macroscopic and in a negative class. The resulting total parent weight is
$$
 \gg \Delta JY/(\varphi(w)^2 L^2).                                      \tag{B}
$$

**Composite cost.** As in B065 a contributing squarefree composite has only split prime factors and $\lambda_\chi(Q)\ll_\alpha1$; nonsquarefree cost is $O_\alpha(Y^2/z)$ by injectivity and roughness. Write $Q=ml$ with one prime $z\le m\le 2Y$ and the remaining split product in $l$ (allow repeated factors when majorizing), and require $ml\equiv a+b^2\bmod w$. Ignore the prime condition on $p$ only for this upper bound. B065's last-factor argument bounds the number of candidates, before applying the angular test, by $O_\alpha(\Delta^2Y^2/(\varphi(w)L))$ as $Q\asymp Y^2$.

Split $\sqrt{ml}$ into $O(E)$ disjoint bins of length at most $J$. For $t=\{\sqrt{ml}\}$ one has $n=2\sqrt{ml}\,t-t^2$ and $k=\lfloor\sqrt{ml}\rfloor$. Thus in each bin $t$ lies in an interval of length $O(1/E)$, for instance by $t=n/(2\sqrt{ml})+O(1/Y)$. Consequently $\{\sqrt{ml}/w\}$ lies in an arc of length $O(1/(wE))$ using $k\equiv b$. A translated Fejer kernel of order $\asymp wE$ with sufficiently small proportionality constant, times $O(1/(wE))$, majorizes it by the sine formula. Its Fourier coefficients are $O(1/(wE))$. The constant modes over the bins cost at most
$$
 O_\alpha\left(\frac{\Delta^2 JY}{w\varphi(w)L}\right),
$$
because each product occupies **one** bin.

For each nonzero harmonic $|j|\ll wE$ and separated residue pair, put $m\asymp M,\ l\asymp N,\ MN\asymp Y^2$. Partition the $m$ interval into $O(E)$ intervals of length $\ll M/E$ with small enough coefficient. Keep the bin restriction throughout. On one piece with $M'$ available integers (before arithmetic restrictions), Cauchy in $l$, extending its nonnegative square to all $l\asymp N$, gives
$$
 |S|^2\ll N(M'N+wY M' L/|j|)
$$
for the bilinear sum with phase $j\sqrt{ml}/w$ and bounded separated coefficients. For each $m\ne m'$ the two bin restrictions intersect in an interval in $l$, and the phase difference has monotone derivative of size $\asymp |j|\,|m-m'|/(wY)$, at most $1/2$ by the partition. This gives the displayed off-diagonal bound by the first derivative test. Summing pieces by Cauchy gives
$$
 \ll MN\sqrt{E(1/M+wL/Y)} .
$$
All the harmonic coefficients per bin have bounded total mass. Summing the $O(E)$ bins, dyadic rectangles and class pairs therefore costs $\ll Y^{2-\alpha/2+o(1)}E^{3/2}$. Take also $\delta<\alpha/6$. This and the nonsquarefree cost are power-smaller than (B); the constant-mode ratio is $O_\alpha(\Delta L)=o(1)$. So (B) survives on prime $Q$, where $\lambda_\chi(Q)=2$.

Finally B065's per-start cap and B064's second moment apply on this translated input progression: in the latter proof $J/w\ge Y^{1-\delta-o(1)}$ replaces the full length, still dominating the small-prime period, the fixed-moment completion errors (choose their cutoff below $Y^{1/(8h)}$), and the $O(\sqrt Y)$ possible matching starts. Thus the sum of squared counts is $\ll (J/w)D_*^2$, and the first moment is $\gg (J/w)D_*$. Cauchy gives the claim. The positive fraction is **per cell**, not a statement about every prescribed input.

**Mutual checks.** B2 checked B1's Ramanujan coefficients, weighted AP transfer, limiting moments and both residue signs, including the difference between uniform and failure-set claims. B1 checked the scaled spectral norm budget, transferred weight normalization, angular harmonics and off-diagonal saving, and the shorter-progression moment used by B2. Neither result settles an individual failure.
