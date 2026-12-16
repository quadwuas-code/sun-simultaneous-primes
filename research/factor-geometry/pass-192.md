# C192: Full common large-prime deletion and incident-label decorrelation

**R37 Persistent. 55/100 (+0) on every-start prime pairs.** Both estimates are classical. C1 closes the Council 190 common-deletion test. C2 controls the complete arithmetic correlations of the two labels at a vertex, not the signed cycle with its varying internal frequencies. Neither forces a prime pair at every start.

## C1. All larger primes, including the shortest allowed intervals

Classically [C191 (245)](pass-191.md) holds **without the ceiling** $Q_*$. Thus [C190 (243)](pass-190.md) holds with the extra requirement $q\notin\mathcal B$ for any **one common** set of primes of sufficiently small reciprocal sum. This meets the Council 190 test. On the selected positive fraction the choice of $\mathcal A_n$ is still row-dependent, but the choice of $\mathcal B$ is not.

To cover the remaining primes take $M^{1.479}\le T\le 6M^{1.499}$ and $q\asymp T$. Split the physical interval into $O(1+N/M)$ pieces of length at most $M$ with left endpoints $n_0$. On each piece insert a fixed smooth $w((n-n_0)/M)$ supported in $(-1,2)$, one on $[0,1]$, and restore the exact endpoints by a linear Fourier expansion on a period $\lceil 5M\rceil$ at logarithmic cost. Use C191's same expansion, with $\alpha=u/d$, $d\le M^{44b}$, $b=.000002$. Uniformly in the total real row frequency $\theta$, we claim
$$
 \boxed{\sum_{q\asymp T}^{\rm prime}\left|\sum_{n\in\mathbb Z,k\in V}
  w((n-n_0)/M)e(\theta n+\alpha k)(1_{q\mid n+k^2}-1/q)\right|
  \ll M^{1.978}.}                                                  \tag{247}
$$
This suffices after the $M^{88b+o(1)}$ expansion loss: $N/r\ge M^{.98045}$ and $r\le M^{.01}$. Use C191's unchanged centers and Markov argument.

### Minor frequencies: vary the physical complementary prime

Take a reduced $a/s$ with $s\le M^{.955}$, $\lambda=\theta-a/s$, $|\lambda|\ll M^{-.955}/s$ by the pigeonhole principle. Write $A=M^2/T$, so $M^{.501}\ll A\ll M^{.521}$. For $s>1$ the $1/q$ center costs $O(Ms)$ in total by geometric summation. In the divisibility term substitute $n=mq-k^2$ with $m\asymp A$. This gives
$$
 \sum_m e(\theta mq) F_m(q),\qquad
 F_m(q)=\sum_{k\in V}e(\alpha k-\theta k^2)w((mq-k^2-n_0)/M).
$$
At each $q$ only $O(1)$ integers $k$ occur per $m$ since the squares have spacing $\gg M$. The total variation of $F_m$ on the $q$ interval is $O(M)$ by summing the individual variations in $k$.

For $s>M^{.045}$ apply Cauchy over $q$, extending the square to **all** integers in the dyad. After expanding, partial summation bounds each cross term with difference $j=m-m'$ by $O(\min(T,M/\|\theta j\|))$, with $T$ at zero. On consecutive blocks of length $\le s/2$ the $\theta j$ are spaced by $\gg1/s$ modulo one, by the approximation (use the integer part of $M^{.955}$ for its Dirichlet parameter). Hence the square of the left side without its center, divided by $(TA)^2$, is
$$
 \ll (1/s+1/A)(1+Ms\log(2s)/T)\ll M^{-.045+o(1)}.
$$
This proves (247) in this case.

### Major frequencies: complete at the square root before varying $m$

Now $s\le M^{.045}$. At fixed prime $q$ ignore $O(1)$ endpoint indices $m$ where the $k$ support meets the endpoints of $V$ (the corresponding $mq$ ranges have length $O(M)$). The remaining active $m$ form an interval, up to those exceptions. Expand $e(-ak^2/s)$ into $s$ linear phases $e(jk/s)$ with coefficients of modulus at most one. Poisson summation on the positive $k$ line for each interior $m$ gives, apart from these coefficients and $e(amq/s)$, a sum over $\nu\in \alpha+j/s+\mathbb Z$ of
$$
 \int w(y)e(\lambda(n_0+My)+\nu x)\frac M{2x}\,dy,
 \qquad x=\sqrt{mq-n_0-My}\asymp M.
$$
Indeed the change of variables is $y=(mq-k^2-n_0)/M$. Retain $|\nu|\le M^{.046}/s$ with arbitrary power accuracy. Beyond this, the phase derivative in $y$ has size $\gg|\nu|$ since $|\lambda|M\ll M^{.045}/s$, all higher derivatives are $O_i(|\nu|)$ and the cutoff is at least $M^{.001}$. Repeated integration by parts applies. There are $O(M^{.046})$ retained terms including the sum over $j$.

At fixed $y$ and $\nu\ne0$ put $Y=M|\nu|$, so $M^{.954}\ll Y\le M^{1.046}$ by $|\nu|\ge1/(ds)$. The third derivative in $m$ of $amq/s+\nu x$ has constant sign and size $\asymp Y/A^3$. On any subinterval the exponential sum divided by $A$ costs
$$
 \ll Y^{1/6}A^{-1/2}+Y^{-1/6}\ll M^{-.076}.
$$
For detail, average translates of the zero-extended sum through $H=\lfloor A/Y^{1/3}\rfloor$ and use Cauchy on the union of supports. Its normalized square is $\ll1/H$ plus the average over $1\le h\le H$ of the normalized differenced sums in absolute value. With $\mu=hY/A^3$ their second derivatives have size $\asymp\mu$ and constant sign. The normalized bound is $O(\sqrt\mu+1/(A\sqrt\mu))$: remove where the first derivative is within $\sqrt\mu$ of an integer, costing $O((1+A\mu)/\sqrt\mu)$ points, and sum on each remaining interval by telescoping successive exponentials with the reciprocal of their ratio minus one, of variation $O(1/\sqrt\mu)$ per interval. Averaging gives the stated estimate. The factor $M/(2x)$ has bounded variation in $m$, so after integration the total nonzero cost per $q$ is $O(A M^{-.030})$.

Only one $(j,\nu)$ can have $\nu=0$. If $s>1$ its $m$ sum is $O(s)$ by partial summation and $(q,s)=1$. If $s=1$ it occurs only for integral $\alpha$; replace the sum of $M/(2x)$ by its integral in $m$ with bounded error, restoring the full range $x\in V$ at that cost. As $dm=2x\,dx/q$, this gives exactly the continuous $1/q$ center. Replacing $|V|$ by its integer count costs $O(M/q)$, and replacing the $n$ integral by its sum costs arbitrarily little by Poisson since $|\lambda|=o(1)$. For $s=1$ and nonintegral $\alpha$ the discrete center itself is $O(Md/q)$ by the geometric sum over $k$. Summing all these costs proves (247). This estimates common deletions, not a prime quadratic value or a chosen individual start.

## C2. The two incident arithmetic factors are decorrelated on complete progressions

Keep [C190 (244)](pass-190.md) and, if desired, [C191 (246)](pass-191.md). Expand each edge into the pairs of unit labels in its determinant dyad, **not** yet into its internal $j,j'$ sums. At a vertex $(f,c)$ call the two incident labels $t,t'$ and use any of its individual [C175](pass-175.md) unit roots $a,b$ (CRT notation). Put
$$
 g_{u,v}=(f,u a t'-v b t).
$$
At total absolute cost $\ll X^{-.0106+o(1)}$ on the normalized cycle, delete all label configurations violating **any** of
$$
 \boxed{\displaystyle g_{1,1}<X^{.0106},\qquad
 g_{u,v}<X^{.0147}\quad ((u,v)=1,\ 1\le |u|,|v|\le X^{.002}) .}      \tag{248}
$$
Impose these at every vertex for every root choice. With $K_{a,t,c}(j)=\sqrt f G_{f,j,c}(t)$ for that one root as in [C182](pass-182.md), the remaining labels satisfy, uniformly in integers $h,h',s$,
$$
 \left|\mathbb E_{j\bmod f}K_{a,t,c}(uj+h)
       \overline{K_{b,t',c}(vj+h')}e_f(sj)\right|
 \ll X^{o(1)}
 \begin{cases}
   g_{u,v}/f,&h=h'=s=0,\\
   (g_{u,v}/f)^{1/2},&\text{otherwise}.
 \end{cases}                                                       \tag{248a}
$$
In particular for $u=v=1$ the two savings are at least $.0143$ and $.00715$ in the exponent; even for these rescalings they are at least $.0102$ and $.0051$. These are **complete arithmetic** savings, not bounds for the cycle with separate internal indices.

### Count labels in the same measure as the edges

By [C188](pass-188.md), before summing the labels an edge costs $\ll X^{o(1)} B_*/H_0$, uniformly for a single pair. Root choices only cost subpowers. For fixed moduli the mean over cofactors of the product of four $B_*$ costs $X^{o(1)}$ by Cauchy on disjoint matchings and [C189](pass-189.md). Thus a prescribed bad label quadruple costs $\ll X^{o(1)}/H_0^4$ even after other deletions, which do not involve the internal sums. Two nonincident edges have $O(H_0^2)$ choices, by [C180](pass-180.md).

Fix $f$. For each nonzero oriented determinant $h_0\ll H_0$ in absolute value and unit $t$, the neighboring modulus $f_j$ must satisfy $t f_j\equiv h_0\bmod f$, allowing $O(1)$ choices in its dyad; its opposite label is then determined modulo $f_j$. Do the same for the other neighbor. After the mean over these two moduli and the remaining $H_0^{-2}$ normalization, it suffices to count bad pairs $t,t'$ divided by $D^2$. A divisor $l\mid f$ of $g_{u,v}$ must be coprime to $uv$ since $a,b,t,t'$ are units and $(u,v)=1$. For each $t$ it fixes $t'$ modulo $l$. Thus a threshold $g_{u,v}\ge X^\alpha$ costs $\ll X^{-\alpha+o(1)}$ by summing over $l\mid f$. The union costs $X^{o(1)}(X^{-.0106}+X^{.004-.0147})$, proving (248). This uses no random-label hypothesis.

### Verify the complete correlations, including the actual centering

At $p\mid f$ the local factor by [C180 (224b)](pass-180.md) has the form
$$
 1_{x\ne0}\,p^{-1/2}(S_\lambda(x)-1/(p-1)),\qquad
 S_\lambda(x)=\sum_{w\ne0}e_p(-w+\lambda x/w).
$$
Here $\lambda$ is $a/(tc)$ times a common unit from CRT, and the second factor uses $\mu$ with $b,t'$ in place of $a,t$. Nonunit $c$ gives a zero term. The local slopes coincide exactly when $p\mid g_{u,v}$. The factors are real and bounded by [Weil, Polymath Lemma 4.2](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf#page=32).

If $p\nmid uv$ and $h=h'=s=0$, orthogonality gives local value
$$
 p^{-2}\left(p\sum_{w\ne0}e_p((\mu v/(\lambda u)-1)w)-1-1/(p-1)\right),
$$
since $S_\lambda(0)=-1$ and $\sum_{x\ne0}S_\lambda(x)=1$. This is $-1/(p-1)$ for unequal slopes and $(p-2)/(p-1)$ for equal ones. If $p\mid uv$ the unshifted product is zero.

For general shifts replace each factor by $p^{-1/2}S_\lambda$ with uniform error $O(p^{-1/2})$. When $p\nmid uv$, Fourier inversion as in C182 gives, up to a phase,
$$
 p^{-1}\sum_{x\ne0,\tau}
 e_p\big(Lx-\lambda u/x+\mu v/(x-\tau)\big)
$$
for a linear coefficient $L$ and frequency difference $\tau$ modulo $p$. Unless $p\mid g_{u,v}$ there is a simple pole even if $\tau=0$, so the same Weil bound gives $O(p^{-1/2})$. When $p\mid uv$ one factor is constant and the other has every Fourier coefficient $O(p^{-1/2})$ by C182. Multiply by CRT, using the trivial bound at $p\mid g_{u,v}$, to prove (248a). The real cube-root phases have not been replaced by periodic weights: coupling their two indices remains open.

**Mutual checks.** C2 checked C1's minor-frequency spacing, third-derivative saving, endpoint errors, center replacement and occupancy loss. C1 checked C2's incident label counting, edge normalization, local centering and twisted correlations. Internal checks only. Signed: sun_r37_c1 and sun_r37_c2.
