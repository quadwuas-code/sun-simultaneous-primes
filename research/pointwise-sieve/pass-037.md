# B037: Sharp splitting rigidity and a density transfer for the switch

**45/100 (+10).** B1 proves an extremal profile theorem. B2 combines [B036](pass-036.md)'s adaptive switch with [C037](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/36cc71cf7b8ff9ec1e6afc8001b038f7f2aa3d2b/research/factor-geometry/pass-037.md) and bounds concentration. This gives prime $p$ with squarefree $Q$ of at most two prime factors on a positive proportion of inputs. Both checked both arguments. No all-input or simultaneous-primality conclusion.

## B1: Sharp split-prefix rigidity and a quantitative deficit

Use [B023](pass-023.md)'s exact limit profile, with $0<B\le1/4$, $\mu$ nonnegative and flat (constant density) past $B$, $0\le h\le2$, $t\mu=\mu*(h\,dt)$. Scale $\mu$ freely. Write $r=2-h$. For each $B/\sqrt e<a\le B$, set
$$
 v=a\sqrt e,\quad F(x)=2x^2-x^2\log(x/a),\quad D_*=\frac{F(B)+F(v)}2-F((B+v)/2).
$$
Then
$$
 \epsilon:=\int_0^a r(t)\,dt\ \ge\ \frac{D_*}{B+2D_*/B}>0.
$$
Thus at $B=.25,\ a=.20$ the limiting deficit in log-weighted split mass is $>.00082$ (substitution gives $.0008241455\ldots$). In particular the [B036](pass-036.md) construction has the longest possible initial interval of full splitting, and is **unique** up to null sets and normalization if that length is attained. Neither conclusion excludes B032's excess on a single interval.

**Repair the initial segment.** Let $P$ be the law of an independent sum of positive Poisson jumps of intensity $\mathbf1_{(0,a]}(t)r(t)\,dt/t$. The sum converges by its finite mean $\epsilon$; $P$ has mass arbitrarily close to zero by suppressing jumps above a small cutoff and applying Markov below it. As in [B029](pass-029.md), differentiation of the Laplace transform shows that $\mu*P$ satisfies the same equation with $h$ replaced by $2$ through $a$, unchanged thereafter.

Put $M(t)=\mu[0,t]$, $G(t)=(\mu*P)[0,t]$ (both zero for $t<0$). These are locally absolutely continuous away from zero by the convolution identity, with $tM'\le2M$ and likewise for $G$. Thus $M(t)/t^2$ and $G(t)/t^2$ are nonincreasing and both positive for $t>0$, since neither measure is zero. On $(0,a)$, $tG'=2G$, so there is no atom at zero and we scale to $G(t)=t^2/2$ there. For $a<t<2a$, $g=G'$ satisfies
$$
 tg(t)=2G(t)-\int_a^t(t-u)r(u)\,du,\qquad
 g'(t)=1-\int_a^t r(u)\frac{du}{u}.
$$
The second formula follows by differentiating twice in the first ($tg''=-r$ a.e., $g'(a+)=1$). Hence $G''\ge F''=1-2\log(t/a)$ on $[B,v]$.

**Cost of the repair.** For $t\ge B$,
$$
 0\le M(t)-G(t)\le 2M(B)\epsilon/B .
$$
Indeed $M$ is affine after $B$, of slope $\le2M(B)/B$. For $0\le x<B$ use $M(x)\ge(x/B)^2 M(B)$ to obtain $M(B)-M(x)\le2M(B)(B-x)/B$, also valid for negative $x$. Apply these bounds to $M(t)-M(t-z)$ averaged over $z$ with law $P$. If $\epsilon<B/2$, then $G(B)\le B^2/2$ gives $M(B)\le B^2/[2(1-2\epsilon/B)]$. The midpoint gap of $G$ on $[B,v]$ is at least $D_*$ by convexity of $G-F$, but at most $B\epsilon/(1-2\epsilon/B)$ by comparison to the affine $M$. This proves the claimed bound (automatic if $\epsilon\ge B/2$); $D_*>0$ since $F''>0$ inside.

Finally if $a=B/\sqrt e$ and $\epsilon=0$, $G=M$ is affine above $B$. In the formula for $g'$ this forces $\int_a^B r(u)\,du/u=1=2\log(B/a)$, hence $r=2$ a.e. on $(a,B)$. This determines $G$ up to $B$ and its continuous density there, then the constant density beyond. Its Laplace transform determines $h$ uniquely by B023, giving exactly B036's profile with the indicated rescaling of $B$. No realization by an actual sequence of quadratic characters has been assumed or proved.

## B2: From a pooled switch to many individual inputs

Retain [B036](pass-036.md)'s definitions with $c=.19$, $p=n+k$, $Q=n+k^2$, $n/2<k\le n$. We claim **unconditionally** for all sufficiently large $Y$,
$$
 \#\{Y<n\le2Y:P_n>.0002 X'V(n^c)\}>.0015Y,
$$
where $P_n$ counts rows at $n$ with $p$ prime, $Q$ squarefree, $P^-(Q)\ge n^c$ and $\Omega(Q)\le2$. This is **not** an almost-all statement. We do not restrict the switch average to good $n$.

Indeed B036's signed switch sum is $o(Z_c)$ by [C037](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/36cc71cf7b8ff9ec1e6afc8001b038f7f2aa3d2b/research/factor-geometry/pass-037.md): the same integer triples use the allowed fixed $Y$ thresholds, $y=.697$, and bins at $.84$. The two choices $(D,\beta)=(.38,.84),(.36,.905)$ give $3D+\beta=1.98,1.985<2$ respectively. The grouped B004 square coefficients at squarefree $d$ are bounded by $12^{\omega(d)}\le\tau(d)^4$, and the main term in each bin is its own $T_i(1)g(d)$. Thus C037's absolute estimate with $C=4,A=4$ suffices since $Z_c\asymp Y^2/\log^2 Y$.

B036 gives the lower $.1882Z_c$ for the credit on the ordinary inputs alone before subtracting the enlarged switched triples. Their half debit over **all** inputs is now $<.18192 Z_c$ eventually. Thus the ordinary $P_n$ sum exceeds $.00628 Z_c$. Each ordinary $P_n$ is at most $1.001 X'V(n^c)$ eventually, by the parent upper $1+U_{5252}=1.0008863271\ldots$ in the same recursion. Outside the indicated event the loss is at most $(.0002+o(1))Z_c$.

Here is the concentration control required for converting that positive *mass* to a number of inputs. Put $R_n=V(n^c)/\bar V(Y^c)$. On any fixed proportional subinterval, its eighth moment tends to
$$
 \mathcal M=\prod_{\ell\ge3}
 \frac{(\ell+1)/2+(1-1/(\ell-1))^8+((\ell-3)/2)(1-2/(\ell-1))^8}
 {\ell(1-g_\ell)^8}<30
$$
over odd primes. Indeed the number of unit roots has values $0,1,2$ on $(\ell+1)/2,1,(\ell-3)/2$ inputs respectively (the single-root case is $n=-1$); at 2 it vanishes. The rational product through 1,000 is $<27.76$. Above that the normalized local factor is $1+x$ with mean $x=0$ and $|x|\le(\ell+2)/(\ell^2-2\ell+2)<1.01/\ell$, so the mean eighth power is at most $1+32/\ell^2$ by expansion. The tail costs at most $\exp(32/999)$.

To justify the moment, use B036's CRT proof through $L=.1\log Y$ with the eighth power. Between $L$ and $Y^{.04}$ the centered sum has twentieth moment
$$
 O(L^{-10}+Y^{-.2}(\log\log Y)^{20}),
$$
since every index in a surviving complete-period term occurs at least twice, $\sum_{\ell>L}\ell^{-j}\ll_j L^{1-j}$ for $j\ge2$, and the period of any term is at most $Y^{.8}$. Hence the exceptional proportion at threshold $L^{-.05}$ is $O(L^{-9})$, negligible even against the trivial $O(\log^8 Y)$ bound. The log expansion error is $O(1/L)$. From $Y^{.04}$ through $Y^c$ the normalized ratio is uniformly bounded by Mertens and tends to 1 in probability by the identical centered second-moment estimate. Multiplication by this last ratio preserves the moment limit: the short product's sixteenth moment is bounded by the same CRT and summable local second-order corrections, so use Cauchy outside any fixed probability tolerance, after removing the middle exceptional set. The moving upper endpoint costs a uniform relative $o(1)$.

By $X'\sim n/(2\log n)$ and partition, the mean eighth power of $Y X' V(n^c)/Z_c$ thus tends to $\mathcal M\int_1^2(2t/3)^8dt<30\cdot2.22$. If the event has size $\delta Y$, Hölder now gives
$$
 .006 <1.001(30\cdot2.22)^{1/8}\delta^{7/8}
$$
for large $Y$, proving the stated bound. Even with the signed input, this argument yields neither squarefree $Q$ of exactly one factor nor a conclusion for any specified integer.

The moment result for $R_n$ is uniform over subintervals of $(Y,2Y]$ of lengths $J\ge Y^{.998}$: all incomplete-period powers $.2,.8,2c$ remain below $.998$. In particular on $(Y,Y+J]$ with $J=Y^{.998}$ use $Z_c(J)=JY\bar V(Y^c)/(2\log Y)$, so the geometric eighth-moment factor is 1 rather than $\int_1^2(2t/3)^8dt$. The same $.0015J$ density conclusion follows if the half debit over this interval is $<.18192Z_c(J)$, since deleting $O(Y^{.9975})$ exceptional inputs from the parent credit still costs $o(Z_c(J))$. The global debit alone cannot justify this local premise.
