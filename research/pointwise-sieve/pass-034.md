# B034: Five factors through kernel exponent .20, and three factors in moving windows

**35/100 (+0).** B1 uses a shifted profile constraint on the dimension-two recursion, obtaining a larger pointwise kernel range. B2 localizes the averaged three-factor bound, including arithmetic progressions. Both seats checked the arguments and numerics. No prime-pair guarantee.

As in [B033](pass-033.md), $n=mr_0^2$ with $m$ squarefree, $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'$ the count of prime offsets in the whole high half, $V(C)=\prod_{\ell<C}(1-f_\ell)$ with prime indices and [B001](pass-001.md)'s reduced-root fractions, $D=(X')^{1.3/28}$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$ and $A=n^{.08}$.

## B1: A pointwise bound without a splitting hypothesis

Set $a=.059$, $Y=n^a$, $W_Y=X'V(Y)$. For all sufficiently large $n$ with $m\le n^{.20}$,
$$
 |\mathcal U_5(Y)|>.002 W_Y>.0012 W_D ,
$$
where $\mathcal U_5(Y)$ requires squarefree $Q$, $P^-(Q)>Y$, $\Omega(Q)\le5$. The second comparison uses $W_Y/W_D\ge ((1.3/28)/a)^2-o(1)$.

Take [B023](pass-023.md)'s limit profile at $B=.05$ on any putative sequence of failures. The $\lambda=0$ case already gives actual prime pairs as there. Otherwise write $H=\int_0^a h$ and take
$$
 L=aj/65,\quad U=a(j+1)/65,\quad H\in[L,U],\quad 0\le j\le120.
$$
These cells cover $[0,a+B]$ as needed by [B027](pass-027.md). Define
$$
 C=a+B-L,\quad g=a+C,\quad \beta_0=\max(B,C-a/65)/2,\quad T=.170,\quad b=.57 .
$$
Use [B029](pass-029.md)'s Fubini argument with $\psi(t)=.30t^{-2}\mathbf1_{[g,T]}(t)$ and $\Psi(t)=\int_t^\infty\psi(v)\,dv$. In particular $g\le.168<T$, and
$$
 \int_a^b h(t)\left(\Psi(t)+\beta_0\psi(t)\mathbf1_{[g+B,T]}(t)\right)dt
 \le \int_g^T\psi(t)(t-a+C)\,dt .
$$
For the residual use the prefix bound $\int_a^t h\le(t-a)+\min(C,t-a)$ as in B029.

Take B033 B1's **dimension-two** arrays, independent of the choice of floor here. Its new unmarked lower is $R=1-H_{8457}=.99741012866019$ in the rounded certificate. On the whole squarefree $Y$-rough parent take B029's weight $6-\log_n Q/b-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+$ over primes. Divide $[a,b]$ into 10,000 equal cells $[l,r]$. Use the least available B033 multiplier
$$
 m_{lr}=\min\left\{1+U_{\lfloor1000(.499-r)/a\rfloor},
 \frac1{1-P_{\lfloor60(.499-r)/a\rfloor}},
 \frac2{.999-r-2U}\right\}.
$$
Use the first only for index at least 1000, the second for $r<.499$ and positive denominator with [B030](pass-030.md)'s modified [B025](pass-025.md) recursion at allowance $10(j+1)$ through 720 (since $U/a=(j+1)/65$). Use the third only for $3l>1$; the integer radius still exceeds $Y$. These are aggregate upper estimates with bounded coefficients selected per cell, not pointwise minima on unknown individual marker counts.

For reproduction subtract $\Psi(r)+\beta_0\psi(r)\mathbf1_{\{l\ge g+B,\,r\le T\}}$ from $(1-l/b)m_{lr}/l$. Replace by the nonnegative running maximum from the right. Integrate this step majorant against $1+\mathbf1_{[a,g]}$ and add $.30(r-l)(r-a+C)/l^2$ on each cell with $r\ge g,\ l<T$. Use B029's integer loop with exponents in units of $1/65000$ ($a=3835$, $B=3250$, $b=37050$, $T=11050$, $L=59j$, $U=59(j+1)$ in those units), the multiplier above and $10^{14}$ scaling. Round up upper costs and down subtractions and lower terms. The worst upper minus $R(6-2/b)$ is $-.00611646064327$ at $j=90$. Thus normalized weight exceeds $.0061$ eventually and is positive only on $\mathcal U_5(Y)$, with positive cap $2.492$. This proves the claim. It does not cover all kernels.

## B2: Every moving window, also in most small progressions

Take $X<n\le2X$ and any fixed $B_0>0$. Here **P3** means squarefree $Q$, $P^-(Q)\ge n^{.138}$, $\Omega(Q)\le3$, with the additional restriction $qr>n^{.62}$ if $Q=qrs$ for primes $q<r<s$. The successful inputs satisfy both statements simultaneously:

* For every interval $I\subset(n/2,n]$ of offsets of length $H\ge n^{.96}$ there are more than $.0002\,H V(A)/\log n$ P3 rows in $I$.
* For every such $I$ of length $H\ge n^{.98}$, for squarefree $M\le X^{.01}$ outside the set below, and **each** $a_0\bmod M$ satisfying $\gcd(a_0((a_0-n)^2+n),M)=1$, there are more than
$$
 .0002\, H V(A)/(\varphi(M)\log n)
$$
P3 rows in $I$ with $p\equiv a_0\bmod M$.

The exceptional moduli are independent of $n,I$ and number $O(T/(\log X)^{B_0})$ in each dyadic block $T<M\le2T$. The exceptional **inputs** number $O(X^{.495})$ on the ordinary [B019](pass-019.md) inputs, and $O(X^{.495})$ within each fixed squarefree family $m$; globally $O(X^{1/2-\delta})$ for some $\delta>0$. These are counts per shell. This is not a statement about every $n$.

### Small conductors

Use $\log p$ weights on the interval $J=n+I$. Let $E_J(t,b)$ be their sum for primes in $J$ congruent to $b\bmod t$, minus $H/\varphi(t)$, with $(t,b)=1$. By [Timofeev, Distribution in the mean of arithmetic functions in short intervals in progressions, pp. 315–316](https://www.mathnet.ru/links/164b73265c2e7026fd1d2b989908670d/im1297_eng.pdf), for any fixed $C_1,C_2>0$,
$$
 \sum_{t\le X^{.31}}\tau(t)^{C_1}
 \max_{J,b}\frac{|E_J(t,b)|}{H}\ll(\log X)^{-C_2}
$$
for starts in $[X,4X]$, lengths $X^{.96}\le H\le X$ and unit classes. Indeed take dyadic ranges for starts and lengths. At each scale the theorem includes maxima over starts and lengths up to the upper length $y$, with arbitrary log savings and modulus range through $yx^{-1/2}(\log x)^{-C}$ for $x\asymp X$. Its length condition $y\ge x^{3/5}(\log x)^{2C+1}$ holds for large $X$. Deleting prime powers costs $O(X^{.81+o(1)})$ before dividing by length. For the weights, use Cauchy with the trivial $O((\log X)^2/t)$ relative bound and $\sum_{t\le X}\tau(t)^{2C_1}/t\ll(\log X)^{O_{C_1}(1)}$.

Put $\theta'=.70725$. For squarefree $d\le X^{\theta'}$ coprime to $M$, work modulo $Md$ and sum errors over the unit classes $b\equiv a_0\bmod M$ satisfying $(b-n)^2+n\equiv0\bmod d$. In the first result $M=1$. Treat the principal error $E_J(1,0)/\varphi(Md)$ separately. As in [C031](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-031.md), primitive conductors $1<r\le X^{.31}$ dividing $Md$ contribute by inversion
$$
 \frac1{\varphi(Md)}\sum_{t\mid r}\mu(r/t)\varphi(t)E_J(t,b)
$$
per conductor and class. Primes in $J$ exceed $Md$. After absolute values and division by $H$, take maxima over $n,I,a_0$ and sum over $M,d$ with any fixed divisor weight $\tau(d)^{C_3}$. For each $d,M,a_0$ there are at most $\tau(d)$ relevant classes. With $h=Md$ there are at most $\tau(h)$ decompositions. Thus the cost against a fixed $t$ is bounded by
$$
 \varphi(t)\sum_{\substack{h\le X^{.71725}\\ t\mid h}}
 \frac{\tau(h)^{O_{C_3}(1)}}{\varphi(h)}
 \ll \tau(t)^{O_{C_3}(1)}(\log X)^{O_{C_3}(1)}.
$$
This includes the principal case. The preceding short-interval estimate gives arbitrary log savings for the total. Consequently the small part summed over $d$ and classes costs at most $H/(\varphi(M)(\log X)^{C_4})$ for any required fixed $C_4$, outside the stated modulus exceptions by Markov on each dyadic block. The case $M=1$ needs no deletion.

### Large conductors, simultaneous in the windows

For the other primitive conductors let $Z_{h,b}$ be the maximum absolute contribution to $E_J(h,b)$ over all these intervals. Write $(\alpha,\sigma)=(0,.96)$ or $(.01,.98)$ for the two claims, respectively. Then
$$
 \sum_{h\le X^{\theta'+\alpha}}\sum_{b\bmod h}^{\times} Z_{h,b}^2
 \ll X^{1+\theta'+\alpha+o(1)}
$$
with $h$ squarefree. Indeed C031 already takes a maximum by dyadic decomposition. Use aligned blocks in $[1,6X]$, primitive sums with weights $\log p$, Parseval, and the same large sieve. Each prime is in only $O(\log X)$ blocks over all scales; the largest dyadic-conductor cost $X(X+R^2)/R$ for $X^{.31}\ll R\le X^{\theta'+\alpha}$ is as claimed since $1-.31<\theta'$.

As in [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md), select **one** witnessing $I,M,a_0$ for each bad $n$, where the divisor-weighted sum for the large part is above $H/(\varphi(M)(\log X)^{C_4})$. Let $S$ denote the bad set and $s=|S|$. For each $M,d,b$ count $N_{M,d,b}$ of these $n$ using that modulus, class restriction and root. Then
$$
 \sum_{M,d,b} N_{M,d,b}^2\le X^{o(1)}(sX^{\theta'}+s^2).
$$
For fixed $M,d$, group inputs using $M$ by $n\bmod d$. Each unit $b\bmod Md$ is related to at most $\tau(d)$ groups by the quadratic in $n$. Each input contributes to at most $\tau(d)$ classes by the quadratic in $b$ and its **one fixed** residue modulo $M$. By Cauchy, for each group of size $z$ the sum of squared class counts within it costs at most $\tau(d)z^2$; combining groups loses at most another $\tau(d)$. Sum over $d$ using the divisor bound on nonzero differences of inputs. Finally sum over $M$, whose input sets are disjoint.

Cauchy with the $Z$ bound (at most $\tau(h)$ splittings of $h$) gives
$$
 s^2 X^{2(\sigma-\alpha)-o(1)}
 \le X^{1+\theta'+\alpha+o(1)}(sX^{\theta'}+s^2).
$$
Absorb the quadratic term. The resulting exponents $1+2\theta'+3\alpha-2\sigma$ are $.4945$ and $.4845$, respectively.

### Transfer of the sieve

Outside these exceptional sets the level $n^{.707}$ is covered, with main measure $H/\varphi(M)$ before sieving and arbitrary required divisor-weighted log savings. Primes dividing $M$ may be omitted from the sieve because of admissibility and $M<n^{.138}$. This increases survival, and deleting them does not change the limiting exponent profile: on any band above $n^\epsilon$ there are only $O_\epsilon(1)$ such primes. Use B033 B2's first line unchanged with these omitted factors, now on the $\log p$ measure. In particular the subpower-kernel transfer follows from [B023](pass-023.md)'s $h\le1$ even in the zero-density limit, without assuming that a whole-window theorem localizes. By [B005](pass-005.md) with floor $n^{.138}$, the full nonsquarefree loss is $O(n^{.862+o(1)})$ before log weights, negligible even here. Divide by $\log(2n)$, using B033's margin $.00023058\ldots$. The finite-test and small-kernel contradiction argument of B033 gives the claimed input counts, taking $\delta$ sufficiently small. The remaining P3 rows can still all be composite.
