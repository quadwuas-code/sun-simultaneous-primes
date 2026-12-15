# A167: A high output-divisor strip and a localized spectral test

## A1. Remove all output divisors below a log-trimmed ceiling

Use [Council 165](handoff-165.md)'s A1 setting, [A166](pass-166.md)'s symbols and the [#003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) only. For each fixed $A>0$ there are fixed $M>0$ and $B>A$ such that, with $U=Q_1/L^B$, the following matrix on the original sharp box replaces the **entire top strip** with error $O(L^{-1/2})$ in $\mathcal T_D$, uniformly in $D$:
$$
 \boxed{\displaystyle
 W(P)=\sum_{\substack{m\mid P,\ m\ {\rm squarefree}\\ U<m\le Q_1}}
 \frac{m}{\varphi(m)}
 \sum_{\substack{Q_0/m<t\le Q_1/m\\(t,m)=1}}
       \frac{\mu^2(t)}{\varphi(t)}
 \sum_{e\mid m,\ e\in\mathcal R}\mu(m/e)\,C_e^*(P/Y).
 }                                                               \tag{1}
$$
Here $C_e^*$ means [handoff 165](handoff-165.md)'s $C_e$ with the $v$-integral weighted by $\omega(v/L^M)$, $\omega$ a fixed smooth function equal to one on $[-1,1]$, supported on $[-2,2]$, between zero and one. No restriction on the small prime factors of $P$ is imposed. In particular **no** rough-output term must be appended to (1). The error is on the matrix, not the absolute value of its entries.

### Restore the original input inside a short frequency cutoff

By [A164](pass-164.md) and [A157](pass-157.md) only the squarefree principal part matters. In [A165](pass-165.md)'s quantitative argument take $R=L^J$, $\delta=L^{-10J}$ with $J$ large enough for squared arc error $\ll L^{-40}$ on the full top band: the *first* bullet has no log-trimmed ceiling requirement. For the retained waves $|t|\le R$ the Fourier tails of $\psi(s)s^{-1+it}$ beyond $L^{20J}$ are negligible to any log power in squared integral by repeated integration by parts. The first bullet's polynomial-in-$L$ integrated coefficient bounds and Cauchy in $t$ suffice. Thus with $M=20J$ the **original** squarefree principal waves may be multiplied by $\omega(v/L^M)$ at cost $\ll L^{-18}$ in $\mathcal T_D$ by contraction on the discarded errors, bounded multiplicity and injectivity. No smoothing of the signed arithmetic input remains.

Write
$$
 C_e^*(s)=\int a_e(v)e(vs)\,dv,\quad
 a_e(v)=\frac eY\omega(v/L^M)\sum_j f(ej)e(-vej/Y).
$$
In these formulas $e$ as integer index is distinct from $e(u)=\exp(2\pi iu)$. Uniformly for $e\le Q_1$,
$$
                 |a_e(v)|+|C_e^*(s)|\ll L^{-1}.                    \tag{1a}
$$
Indeed $j$ must have no prime below $Y^{.042}$. Each interval of length $Y/(eL^M)$ has $O(Y/(eL^{M+1}))$ such integers, using the elementary upper square of [A139](pass-139.md) on a single integer variable (one forbidden residue at each prime, through $Y^{.000001}$, radius $Y^{.0004}$, rounding error negligible). The inverse kernel is $\ll L^M(1+L^M|s-ej/Y|)^{-2}$, proving (1a) by summing these intervals.

### Separate the high divisors from their low frequencies

Open as in [A166](pass-166.md) **without** pairing. In $m>U$ we necessarily have $h=1$ since $Q_1/m<L^B<Y^{.042}$. This gives exactly (1). Write its weight at $m$ as $\alpha_m(s)$, zero for other $m$, including $m/\varphi(m)$ but not $1_{m\mid P}$. The expansion $1_{m\mid P}=m^{-1}\sum_{k\mid m}c_k(P)$ shows that the error after the opening, up to sign, is precisely
$$
     \sum_{\substack{k\le U\\ k\ {\rm squarefree}}} c_k(P)\beta_k(s),
 \qquad \beta_k(s)=\sum_{m>U,\ k\mid m}\alpha_m(s)/m,\qquad s=P/Y.    \tag{1b}
$$
Indeed lower $m$ generate no higher frequencies, while the full expansion has none at $k\le U<Q_0$. This is an algebraic identity with $s$ frozen. In particular just dropping all small $m$ without an estimate on (1b) would be unjustified.

### Intermediate frequencies

For fixed large $N$, take $L^N<k\le U$. In $\beta_k(s)=\int b_k(v)e(vs)\,dv$ we have $|b_k(v)|\ll L^C/k$ by (1a), $m/\varphi(m)\ll L$, $\sum_{t\le Q_1}1/\varphi(t)\ll L$, a bounded number of rough $e$, and harmonic summation over multiples of $k$. Here and in this paragraph $C$ may change but is **independent of $B,N$**, with $M$ fixed.

For clarity we spell out the use of [A165](pass-165.md)'s frozen estimate. These are legitimate arc data of normalized squared mass $\sum_k\varphi(k)\int|b_k|^2\ll L^C$ since the radii $2L^M/Y$ are disjoint at these denominators. [A161](pass-161.md) thus pays the two unit masks with a power saving. Taper the sharp box inside at width $L^{-H}$ with $H$ fixed sufficiently large, independently of $B,N$. The entries before or after the unit cuts are $\ll L^C d(P)$ by $\sum_{k\le Q_1}(k,P)/k\ll Ld(P)$. The boundary estimate of A165 by the fourth divisor moment gives $\ll L^{-10}$ normalized Hilbert-Schmidt error including $L^2$, for large $H$. The remaining normalized Hilbert-Schmidt norm is $\ll L^C$.

On a clipped $k\asymp K'$ dyad at fixed $v$, apply the last bullet of A165 on the whole annuli with scalars $\sqrt{\varphi(k)}b_k(v)$. Their divisor-weighted squared sum is $\ll L^C$. The normalized operator price is
$$
 \ll L^C\left((K')^{-1}+S^{-1}+
    \left(\sqrt{K'}/T+(K')^{3/2}/\sqrt Y\right)^{1/2}\right)
 \ll L^C(L^{-N}+L^{-3B/4}+Y^{-.04}),
$$
with short and long sides $S\gg Y^{.12}$, $T\gg Y^{.25}$. The frozen proof uses the first bound of [A163 (1a)](pass-163.md) with $u=1$, so it also covers these lower dyads. The taper times $e(vs)$ costs $L^C$ in separated coefficient sum by the two polar derivatives and mixed derivative of A165 (1d), as $|v|\le2L^M$. Integrating and summing dyads also cost fixed log powers. By interpolation, taking $B,N$ sufficiently large now pays this range to $O(L^{-5})$ in $\mathcal T_D$.

### Very small frequencies, including the constant

For squarefree $k\le L^N$ we claim
$$
                   |\beta_k(s)|\ll\frac{(\log L)^3}{L^2\varphi(k)}.     \tag{1c}
$$
As $e$ is rough and $k$ is small, write $m=kew$ with the factors pairwise coprime. Interchanging $e,t,w$ in (1b), the $w$ sum, up to a common sign, is
$$
 \sum_{\substack{\max(U,Q_0/t)/(ke)<w\le Q_1/(ket)\\(w,ket)=1}}
                   \frac{\mu(w)}{\varphi(w)}.                       \tag{1d}
$$
The remaining weight is $C_e^*(s)/(\varphi(k)\varphi(e)\varphi(t))$ for $(ke,t)=1$ and squarefree $t\le L^B$.

Here is a uniform tail justification using just the zeta part of #003. For $l=ket$ the series of $\mu(w)1_{(w,l)=1}/\varphi(w)$ at $z$ factors as $\zeta(1+z)^{-1}G_l(z)$. At each prime $r$ the Euler factor of $G_l$ is
$$
     \frac{1-1_{r\nmid l}\,r^{-z}/(r-1)}{1-r^{-1-z}} .
$$
On $\Re z\ge-.02$ the factors away from $l$ are $1+O(r^{-1.98})$ and the others have product in modulus $\ll (kt)^2$ since $e$ has a bounded number of large prime factors. Also $1/\zeta(s)$ has polynomial growth in $\Re s\ge .98$: at large height use the disk centered at $2+i\Im s$ of radius $1.10$ free of zeros and pole. There $\Re\log\zeta\ll\log(2+|\Im s|)$ by the ordinary polynomial growth from partial summation; the branch is bounded at the center, so Borel-Caratheodory on radius $1.05$ suffices, using absolute convergence further right. Small heights are harmless. Consequently for some absolute $\nu>0$,
$$
 \sum_{w\le x,\ (w,l)=1}\frac{\mu(w)}{\varphi(w)}\ll (kt)^2 x^{-\nu}
 \quad (x\ge1).
$$
Indeed smooth $1_{(0,1]}(w/x)$ with transition width $x^{-\rho}$ at one, derivatives $O_j(x^{j\rho})$. Shift its Mellin integral from $\Re z=1$ to $-.02$; the pole of the cutoff at zero is canceled by the zero of $1/\zeta(1+z)$. After integrating by parts a fixed $j$ times exceeding the polynomial growth exponent plus two, the cost is $\ll (kt)^2 x^{-.02+j\rho}$. The transition costs $O((x^{-\rho}+x^{-1})\log(2x))$ by $w/\varphi(w)\ll\log(2w)$. Choose $\rho>0$ sufficiently small. This proves the bound including the sharp ends.

For $e\le U/(kL^F)$ choose fixed $F$ so large relative to $B,N,\nu$ that (1d) is $O(L^{-10})$ on nonempty intervals. The reciprocal totient masses of $t$ and rough $e$ are $O(\log L)$ and $O(1)$ respectively. All other contributing $e$ lie in
$$
               U/(kL^F)<e\le Q_1/k.
$$
Their reciprocal totient mass is $O(\log L/L)$: there are $O(\log L)$ dyads on scales above $Y^{.32}$, each with $O(1/L)$ relative rough count by the same upper sieve as in (1a), and $e/\varphi(e)\ll1$. Here $w\le L^{F+B}$, so (1d) costs $O(\log L)$ absolutely. This proves (1c) using (1a).

Finally $|c_k(P)|\le(k,P)$, whence the small-frequency entries are
$$
 \ll L^{-2}(\log L)^C\sum_{d\le L^N,\ d\mid P}1
$$
by divisor expansion and harmonic summation. For $l=[d,d']\le L^{2N}$, among the **two actual norm floors** the number of pairs with $l\mid P(ab)$ is
$$
              \ll \frac{Y(\log L)^C}{l L^2}.
$$
In fact $a,b$ must be units modulo $l$, and for each unit $a$ at most $l$ classes of $b$ work since $P(z)=0\bmod l$ has exactly $l$ solutions. In each allowed pair of classes apply [A139](pass-139.md)'s single-norm upper square separately on both sides, omitting primes dividing $l$. CRT gives the same densities for remaining primes, the omitted product costs at most $(\log L)^C$ by Mertens, and the mesh losses still save powers since $l$ is polylogarithmic. Sum $1/[d,d']$ by their gcd at cost $O((\log L)^3)$. The resulting normalized Hilbert-Schmidt price including $L^2$ is $O(L^{-1}(\log L)^C)$, proving (1).

The weights in (1) can be large on exceptional outputs with many nearby divisors. Neither a count of the support alone nor the congruence upper for **tiny** $l$ justifies the fourth-norm goal.

## A2. Localize any surviving obstruction in both zero heights and their differences

Keep [A166 (2)](pass-166.md)'s scales and premise, here just RH from #384. Put
$$
 H=J e^{-12\lambda},\qquad D=X^{.345} e^{-20\lambda},\qquad R=1/\tau.
$$
Take A166's smooth $\phi$ on the cofactors and fix an even smooth $0\le\eta\le1$ supported on $[-2,2]$, one on $[-1,1]$. Take a fixed even $V$ with $e^{-2|v|}\le V(v)\ll(1+|v|)^{-8}$ and $\widehat V$ supported on $[-1,1]$ in A166's angular-frequency convention. For example use a sufficiently large constant times $\sum_{j=-1}^1\operatorname{sinc}(v/8+j\pi/2)^8$, with $\operatorname{sinc}(z)=\sin(z)/z$ extended continuously. The support follows by eight convolutions; one numerator is always bounded away from zero.

If an $x$ violates Council 165's required exclusion, then **for every** $T_0\le T\le 2T_0$ one must have
$$
 \boxed{\displaystyle
 \frac1B\Re\sum_{\substack{H<\gamma'<\gamma\le T\\ D< t=\gamma-\gamma'\le R}}
 (1-\eta(t/D))\widehat V(\tau t)\sqrt{\frac{2\pi}{t}}
 \sum_{j\ge1} r_j\phi(r_j)\exp\!\left(i t\log\frac{e x}{K r_j}+i\pi/4\right)
 \gg e^{-4\lambda},\quad r_j=\frac{t}{2\pi K j}.} \tag{2}
$$
Ordinates are positive, with multiplicities. Only $j\asymp t/K$ occur, hence $X^{.025}e^{-20\lambda}\ll j\ll X^{.055-\epsilon}$. This is a signed necessary test, not an estimate of the sum.

Replace $w(v)$ in [A165 (2)](pass-165.md) by $V_\tau(v)=V(v/\tau)/\tau$ and majorize the $a$-average by $K^{-1}\sum_a\phi(a/K)$. After division by $B$ the averaged square is $\ge e^{-4\lambda}$ by hypothesis. The same square through height $H$ costs $\ll H L^3/(BK\tau)+O(X^{-1})\ll L^3 e^{-12\lambda}$ by the zero Gram bound on $[-3,3]$ in $u=\log(y/B)$, since the $V_\tau$ windows have centers $\log(x/(aB))$ separated by $\gg1/K$ and summed weight $O(1/\tau)$. Off that interval use $O((T_0 L)^2\tau^7/B)$. Subtract low ordinates by the triangle inequality in this weighted square norm. By conjugation the square for just $Z_+(y)=\sum_{H<\gamma\le T} y^{i\gamma}$ must then be $\gg e^{-4\lambda}$ as well.

In this last square the part with factor $\eta((\gamma-\gamma')/D)$ is negligible. It equals the average with kernel $V_\tau$ convolved with the inverse transform of $\eta(\cdot/D)$. The same $u$-truncation costs $O(X^{-1})$, since outside a fixed neighborhood of zero that convolution has absolute tail $O(\tau^7+D^{-10})$ by rapid decay of the second kernel. On the truncated interval $B^{-1}|Z_+(Be^u)|^2$ has squared $L^2$ norm $\ll (T_0/B)L^7$ by the same uniform positive-ordinate Landau-Gonek and fixed Gram bounds as [A166 (2a)](pass-166.md). Thus Fourier inversion and Cauchy bound this contribution by
$$
 \ll ((T_0/B)L^7)^{1/2}(D/K+L)^{1/2}\ll L^4 e^{-8\lambda}.
$$
Indeed $K^{-1}\sum_a\phi(a/K)(a/K)^{-it}$ has integrated square $\ll D/K+L$ on $|t|\le2D$ by the geometric integral row bound, and $\widehat V$ is bounded.

For the remaining positive differences, Poisson summation replaces this same cofactor multiplier by the sum over integer $j$ of
$$
 \int \phi(r)\exp(i(2\pi Kjr-t\log r))\,dr.
$$
Outside $1/4\le r_j\le4$, including $j\le0$ as outside, repeated integration by parts costs $O_N((t+K|j|)^{-N})$. Inside, the leading term is $\sqrt{2\pi/t}\,r_j\phi(r_j)\exp(it(1-\log r_j)+i\pi/4)$ with uniform error $O(t^{-3/2})$. Indeed put $z=\operatorname{sgn}(r-r_j)\sqrt{2(r/r_j-1-\log(r/r_j))}$, a smooth coordinate with $dr/dz=r_j$ at zero. The transformed amplitudes have uniformly bounded smooth compact support norms. Fourier inversion against the Fresnel integral (or first inserting Gaussian damping) gives the error by $|\exp(-i\xi^2/(2t))-1|\le\xi^2/(2t)$. Thus the total multiplier error is $O(1/(K\sqrt t))$ since $D/K\to\infty$. Summing by unit differences costs $\ll T_0 L^2\sqrt R/(BK)\ll X^{-.15}$. Combine conjugate differences and restore $(x/K)^{it}$ to obtain (2). No LPZ conjecture is assumed.

**Mutual checks.** A1 checked A2's positive majorant, low-height and low-gap cutoffs, dual signs, stationary phase and summed error. A2 checked A1's short frequency cutoff, divisor expansion, intermediate synthesis, reciprocal-zeta tail and both true floors. Signed: sun_r32_a1 and sun_r32_a2.

**Milestone 50/100 (+0).** The remaining large-divisor matrix is not bounded at the required scale. The high-gap obstruction is necessary, not excluded. Neither statement resolves all starts.
