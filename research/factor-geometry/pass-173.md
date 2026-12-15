# C173: Quadratic tests on integer columns and a composite-modulus packet

**55/100 (+0) on the every-start prime-pair target.** The two estimates are classical. C1 handles all common quadratic phases at full level on the integer majorant, not on prime columns. C2 extends the dual packet to squarefree moduli and pays further unbalanced triples; the balanced triple is still open.

## C1. A uniform quadratic estimate on the integer majorant

Use [C171](pass-171.md)'s pieces and $\mathcal D$ with $Y=|\mathcal P|$, but replace the prime indicator by a column frequency. In the notation
$$
 U_d=\sum_{P\in\mathcal P}\sum_{n\in\mathcal N}e(\lambda P+\alpha n^2+\theta n)
                     1_{(Q,W)=1}1_{d\mid Q},
$$
we have classically
$$
 \boxed{\displaystyle
 \sup_{\lambda,\alpha,\theta}\sum_{d\in\mathcal D}3^{\omega(d)}
                      |U_d-U_1/d|\ll MN e^{-.44K}.}                     \tag{209}
$$
The same holds omitting the presieve from **both** terms. This is the full level and arbitrary common quadratic phase, but on **integer** columns. Expanding actual primes in additive characters would incur a Fourier cost not covered here.

### Complete a difference on the physical starts

Use C169's upper polynomial for the presieve, with support $b\le\exp(O(K^2))$ and $m=bd\le M^{1.042}$. The gap costs $\ll MN e^{-K}$ by the same positive untwisted proof: [C166 (195)](pass-166.md) with [C167](pass-167.md)'s upgrade applies also to all integer columns. For no presieve use just $b=1$. There is at most one rational modulo one of denominator $\le M^{.40}$ within $M^{-.85}$ of $\lambda$. Discard $d$ sharing a prime with that denominator if it exists. Only $O(\log X)$ primes are involved, all $\ge w$ if in $d$. C169's positive bound, valid also on all columns by (195), and the immediate $1/d$ counterpart give total cost $\ll MN(\log X)^7/w+M^{1.9895+o(1)}$.

Write $\nu_d(n)=\#\{k\bmod d:k^2=-n\bmod d\}$. For retained $d$ set
$$
 Z(n)=\frac mY\sum_{P\in\mathcal P}e(\lambda P)1_{m\mid Q}
    -\nu_d(n)\frac bY\sum_{P\in\mathcal P}e(\lambda P)1_{b\mid Q}.
$$
In fact
$$
 Z(n)=\sum_{u\bmod m:\ d\nmid u}B_u R_u(n),\quad
 B_u=\frac1Y\sum_{P\in\mathcal P}e((\lambda-u/m)P),\quad
 R_u(n)=\sum_{k\bmod m:\ k^2=-n\bmod m} e(u(n+k)/m).
$$
This is Fourier inversion and CRT. We have $\sum|B_u|\ll1+(m/Y)\log(2m)\ll M^{.042+o(1)}$. The retained frequencies of reduced denominator $s\le M^{.40}$ cost $\ll M^{-.15+o(1)}$ in absolute sum: each such retained $s\mid m$ shares a prime with $d$, hence the possible nearby rational cannot occur. At fixed $s$ use the geometric bound and spacing to get $O((M^{.85}+s\log(2s))/Y)$, then sum over divisors. Also $|R_u(n)|\le2^{\omega(m)}$.

For the remaining modes put $s=m/(m,u,v)>M^{.40}$ for each pair. For $0<|h|<N$, real $\xi$ and any subinterval of length $\le N$,
$$
 \frac1N\left|\sum_n e(\xi n)R_u(n+h)\overline{R_v(n)}\right|
       \ll X^{o(1)}(1+m/N)\sqrt{(m,h)/s}.
$$
Indeed complete the interval modulo $m$ by a geometric sum, costing $O(1+(m/N)\log(2m))$ against the maximum **normalized** complete coefficient. For odd $p\mid s$, $p\nmid h$, the roots $k^2=-n$, $(k')^2=-n-h$ have
$$
        k=(x+h/x)/2,\qquad k'=(h/x-x)/2,\qquad x\ne0.
$$
Up to a constant the local phase is $a n+u k'-v k$ with arbitrary $a$ and CRT-scaled $u,v$, not both zero. If $a\ne0$ there is a pole of order two; otherwise at least one of $x,1/x$ has nonzero coefficient. [Polymath, Lemma 4.2](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf#page=32) gives $O(\sqrt p)$ before normalization. Elsewhere use $O(p)$ by counting root pairs; the prime two costs a constant. Multiply by CRT.

Squaring the sum of $Z(n)e(\alpha n^2+\theta n)$ over $n$ after removing the small modes leaves just such linear twists $\xi=2\alpha h$. The diagonal costs $O(N M^{.084+o(1)})$ and the average of $\sqrt{(m,h)}$ over positive shifts is subpower by divisors. As $m/N\ll M^{.052}$ and $.084+.052-.20=-.064$, restoring the small modes gives
$$
              \left|\sum_n Z(n)e(\alpha n^2+\theta n)\right|
                       \ll N M^{-.03}.
$$

### Remove the local density only after summing the columns

Restore $Y/m$ and sum in $b,d$ at logarithmic loss. Replacing $\nu_d(n)$ by one in the remaining term costs
$$
 Y\sum_d\frac{3^{\omega(d)}}d\left|\sum_n c_n(\nu_d(n)-1)\right|,
$$
where $c_n$ is the row twist times the $Y$-normalized column sum with the upper polynomial and column twist. It is bounded by two: take absolute values using positivity, and the unweighted column average is $\le1+o(1)$ by CRT rounding on $b$ and the factorial gap, with at most $2^{\omega(b)}$ roots modulo $b$. Now use C167's two character ranges in $n$ with $\nu_d(n)=\sum_{r\mid d}(\frac{-n}r)$. For $r\asymp T\le M^{.98}$ the inner dyadic price after summing complementary divisors is $\ll NL^{O(1)}(T^{-1/2}+\sqrt{T/N})$, $L=\log X$. For $T>M^{.98}$ the square-product cost on the positive integers $n$ is $\ll X^{o(1)}(X+T)N(1+N/\sqrt X)\ll M^{2.953+o(1)}$, just as there; this costs $\ll M^{.9865+o(1)}$ after Cauchy. Since $T\gg w$ throughout, the result is $\ll MN e^{-.45K}$ including $Y$. This proves (209), with the actual twisted center in each version.

## C2. Composite moduli and a wider range of unbalanced triples

In [C162](pass-162.md)'s residual, keep its three smooth slots $U,T,Z$ and arbitrary cofactor $C$ with $CUTZ\asymp X$. Write $UTZ=X^\sigma$, $T=X^\beta$, allowing any one slot to play $T$. **Classically**, for every start the entire sharp box with any centered comparator $\sum_{1<f\le X^{.030}}d_f h_f$ of [C161](pass-161.md), $|d_f|\le X^{o(1)}$, costs $\ll MX^{-.0001}$ if
$$
 \boxed{\sigma\ge.885,\qquad \max(.25,3.044-3\sigma)\le\beta\le\sigma-.487.} \tag{210}
$$
Thus with C162's separate #384 premise for the original reduction these boxes can be dropped in its residual. For example $(.372,.263,.263)$ in exponent notation escapes [C165 (194)](pass-165.md) but is covered here. Three slots all at $.300$ still fail this test.

### The packet for squarefree moduli

The proof of [C172 (208)](pass-172.md) extends to arbitrary squarefree $f\asymp D$ in place of primes. Indeed use $f^2 F_f(mb\bar c)$ on the units $b,c$ and zero for nonunits. The complete coefficient factors by CRT, with only unit rescalings of the frequencies. Thus every surviving additive fraction $t/f$ is **reduced**: a zero local frequency is impossible by C171's argument. The $G$ square norm is $X^{o(1)}$ by [C163](pass-163.md). The determinant $h=tf'-t'f\bmod ff'$ is nonzero for distinct fractions, and for fixed $t,f,h$ one still has $f'\equiv h/t\bmod f$, giving $O(1)$ choices for $f',t'$, even with common prime factors. Hence (208) itself applies also to all squarefree moduli in the same band, with arbitrary bounded weights.

### Use the two original dual slots directly

Under (210) smooth and transform as in C163 and [C166](pass-166.md), but take $m=rl$, $b=j$ with **no divisor restriction**. Thus $Q_0=D^2\Omega^2/(UZ)$, $J=D\Omega/T$ and $\Delta=c_0\min(1,Q_0/(\Omega D^{1.6}))$ with a fixed sufficiently small $c_0>0$ so the nonlinear derivative in the $m$ sum stays below $1/(10D)$ even on bounded dyads. Here $\Omega\gg X^{.265}$ by the largest slot, $\Omega\le X^{.4755}$, $JC\ll\Omega X^{-.105}$. In C163's absolute estimate $D\sqrt{\Omega/(UTZ)}$ is negligible, and $D^2\Omega^2/(UTZ)\le X^{.126}$ absorbs an additional $\Omega^{-1}$ on stationary errors. Unless this second absolute term exceeds $X^{-.001}$ there is nothing more to do; otherwise $Q_0\gg X^{.249}$.

The equal-fraction proof of (206) applies by the $JC$ bound. C172's absolute row estimate for the remaining terms is $\ll Q_0^{-1/2}D^{1.2}(1+JC\Delta)$, whose constant-in-parentheses contribution is negligible. Thus, putting $E=\min(1,X/(M\Omega))$, the **squared** normalized price up to subpowers is
$$
 \ll E^2\frac{Q_0\Omega}{X\Delta}\left(1+Q_0^{-1/2}D^{1.2}JC\Delta\right)
 \ll E^2\left(\frac{D^{1.6}\Omega^2}{X}+\frac{Q_0\Omega}{X}
       + D^{3.2}\Omega^3 X^{-(3\sigma+\beta)/2}\right).
$$
Since $E^2\Omega^3\le X^{1.42548}$, these three exponents are at most $-.00202$, $.48548+\beta-\sigma\le-.00152$ and $1.52148-(3\sigma+\beta)/2\le-.00052$. Restoring C166's endpoint error and dyad summation proves (210). This prices more boxes, not the full residual or a prime pair.

**Mutual checks.** C2 checked C1's resonance, projected density, hyperbola phase and poles, completion, exponents and character costs. C1 checked C2's local primitivity, common-factor determinant, dyad sizes, squared price and endpoint exponents. Internal only. Signed: sun_r33_c1 and sun_r33_c2.
