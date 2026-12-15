# C181: All progressions for the rough three-factor count and two enlarged triple boxes

**55/100 (+0) on the every-start prime-pair target.** Both results are classical. C1 removes exceptional classes for the three-factor count, not yet for two factors. C2 reaches the three short smooth slots at lower denominator cutoffs and slightly enlarges the full-cutoff box. Neither statement proves prime pairs at individual starts.

## C1. Price asymmetric masks by the geometric mean, with a character correction

Use [C180](pass-180.md)'s $M,L,K,w,W,V$, pieces of length $X^{.52}/2\le N\le .02M$, and central interval of genuine prime columns. Take any $r\le M^{.01}$, any class $a\bmod r$, and the $J\sim N/r$ starts $n=a+rj$ in the piece, so $J\ge M^{.98045}$ eventually. Drop columns for which $(a+(P-a)^2,r)>1$. Let $T_d[A,B]$ sum
$$
     A(n) B(P)\,1_{(Q,W)=1}1_{d\mid Q},\qquad Q=n+(P-n)^2,
$$
on this rectangle of starts and retained prime columns, with arbitrary separate one-bounded masks shared over $d$. Then
$$
 \boxed{\displaystyle
 \sum_{\substack{d\le M^{.99015},\ \mu^2(d)=1,\ (d,rW)=1}}
      3^{\omega(d)}|T_d[A,B]-T_1[A,B]/d|\ll MJ e^{-.4K}.}              \tag{225}
$$
The level exceeds the shortest row length. The issue with just using [C172](pass-172.md)'s proof is a large row denominator paired with a small column denominator.

### Project out the unbalanced part

Take Bonferroni polynomials on $p<w$, $p\nmid r$, up to the next even degree $\ge 2K/\log K$ and its odd predecessor. First treat either polynomial or their gap in (225), even taking absolute values separately over the small-prime moduli $b$. The kernels are
$$
  1_{m\mid Q}-d^{-1}1_{b\mid Q},\qquad m=bd\le M^{.99015+o(1)} .
$$
As in C172 decompose by exact reduced Fourier denominators $q,t\mid m$ on the rows and columns respectively. The substitution $n=a+rj$ permutes numerators up to phases since $(m,r)=1$. The block is zero when $[q,t]\mid b$ and otherwise unchanged, with normalized operator norm $\le 2^{\omega(m)}/m$. In particular $[q,t]\ge w$ on retained blocks. Column restrictions are included in the input mask.

For $q,t\le M^{.97}$ use C172's weighted block estimate: on dyads $q\asymp R,t\asymp S$ the relative price is
$$
 \ll L^{O(1)}\big((1/R+R/J)(1/S+S/M)\big)^{.45}
 \ll L^{O(1)} e^{-.45K}
$$
since $4RS\ge w$. For $\max(q,t)>M^{.97}$ but $u=q/(q,t)<M^{.979}$, the ordinary spacing large sieve and the same kernel Cauchy give relative price
$$
 \ll M^{o(1)}\big((1/R+R/J)(1/S+S/M)\big)^{1/2}.
$$
This holds even when $R>J$ by the squared sampled bound $O((J+R^2)J)$, as in [C179](pass-179.md). It saves a power: $R/S\ll M^{.979}$, $S\le M^{.99015+o(1)}$, and $RS/(JM)\le M^{-.00015+o(1)}$.

For $u\ge M^{.979}$ fix $m,t$ and write $m=t l$. The projection of $1_{m\mid Q}$ to exact column denominator $t$ is
$$
      W_t(n,P)\,\frac{\nu_l(n)}{l},\qquad
      \nu_l(n)=\sum_{\substack{u\mid l\\u\ {\rm odd}}}
                       \left(\frac{-n}u\right),
$$
where $W_t$ is the exact column-denominator-$t$ projection of $1_{t\mid Q}$. This follows by CRT, averaging the column at all primes of $l$ (one root at two). Each character has exact row denominator $u$ by primitivity, and multiplication by $W_t$ on the row introduces only factors of $t$. Thus **grouping all row blocks** at fixed $u=q/(q,t)$ gives exactly that summand; none are deleted since $u>b$. Also
$$
      \left|\sum_{P\ {\rm retained}} B(P)W_t(n,P)\right|
                \ll M^{o(1)}M/t .
$$
Indeed the projection is the alternating sum over $v\mid t$ of $1_{v\mid Q}\nu_{t/v}(n)/(t/v)$ with signs $\mu(t/v)$, and there are $\ll 2^{\omega(v)} M/v$ possible columns even before restrictions.

After normalization this leaves a row mask $c_t(n)$ of subpower size independent of $u,l$, including $A$. On $u\asymp U$ the [C167](pass-167.md) Heath-Brown character bound gives
$$
 \sum_{u\asymp U}^{*}\frac1u
     \left|\sum_{n} c_t(n)\left(\frac{-n}u\right)\right|
 \ll M^{o(1)}\sqrt{(X+U)J(1+N/\sqrt X)/U}
 \ll M^{o(1)}\sqrt{M^{1.953}J/U}.
$$
The star keeps odd squarefree inputs. This uses **physical** $n$ supported on the progression: for fixed $n$, those $n'$ with $nn'$ a square are spaced by $\gg\sqrt X$ even without imposing its class. Since $UJ\gg M^{1.95945}$ this saves a power against $J$. The remaining $M/t$ and $1/(l/u)$ sum harmonically; the unique split $m=bd$ and divisor weights cost subpowers. This proves the polynomial estimates.

Pay the positive Bonferroni gap against $1_{d\mid Q}$ without masks: apply the gap estimate just proved and add its $1/d$ main term. For each retained row the gap mass even over **all** integer columns is $\ll M e^{-K}$ by the two roots per prime, the factorial bound $(O(\log K))^j/j!$ at the top degree and $M^{o(1)}$ rounding. Since $\sum 3^{\omega(d)}/d\ll L^3$ on this support, (225) follows.

### A consequence for the original high floor

For any interval of $N\ge X^{.52}$ starts in $(X,2X]$, uniformly for every such class, [C175](pass-175.md)'s original count satisfies
$$
 \boxed{\#\{n\equiv a\bmod r:H_3(n)<c S(n)M/L^2\}
               \ll (N/r)e^{-.39K}.}                                  \tag{225a}
$$
Here $P$ is prime and $Q$ is squarefree, $\Omega(Q)\le3$ and $P^-(Q)\ge M^{.49}$. In particular none of the occupied sectors in the assignment loses a significant fraction to this condition.

To see this work piecewise. [C170](pass-170.md)'s comparison $S_w(n)\asymp S(n)$ holds outside $O(J e^{-.7K})$ such rows. Its moment proof for $K^{3/2}\le p<w$ is unchanged on $j$ for primes not dividing $r$, with rounding $X^{o(1)}/J$; the fixed primes have $\sum_{p\mid r,\ p\ge K^{3/2}}1/p=O(1)$ by Mertens through $L^2$ and a trivial bound above. The presieve lower there also survives the fixed column deletion, costing at most $O(L(M/w+1))$ per start in addition to the presieve. Use $1_E/S_w$ on any set of $\ge J e^{-.39K}$ starts in the class. Apply C175's marked linear sieve with $D=.99015$ instead of $.9904$, keeping $c_0=.49$, $U=.51$ and the $.47$ upper cutoff. Rates at primes dividing $r$ are zero, affecting products above $w$ by $1+o(1)$ and the mark sum negligibly. All errors fit (225), after the $O(K)$ mask cost; repeats cost $O(K M^{2-.49})$ by the same injection. The lower constant
$$
 \frac{\log((D-c_0)/c_0)}D-
 \frac{(U/D)\log(U/c_0)+(1-U/D)\log((D-U)/(D-c_0))}{4U-2}
 \in(.000304,.000305)
$$
by C175's logarithm bounds. Hence the weighted lower is $\gg |E|M/L^2$. Apply it to deficient rows off the comparison exceptions and sum the pieces. This does not prove the two-factor count with the lower roughness floor.

## C2. Trade the bin width against the absolute denominator ceiling

Classically, [C166 (196)](pass-166.md)'s full smooth triple costs $\ll MX^{-.0001}$ at every start, with sharp $V$, arbitrary allowed cofactor and denominator masks, $CUTZ\asymp X$, in either range
$$
 \boxed{\begin{array}{c|c}
     X^{.295}\le U,T,Z\le X^{.301} & R\le S\le X^{.0255}\\
     X^{.2988}\le U,T,Z\le X^{.301} & R\le S\le X^{.030}.
   \end{array}}                                                       \tag{226}
$$
Here $R=X^{.0249}$. This is not yet the full assigned box.

Smooth once at $MX^{-.00015}$ before the removals; $.47499+.00015<.4752$ permits truncation at $\Omega\le X^{.4752}$. C166's estimates remain valid on these scales: $\sigma\in[.885,.903]$, $\Omega\gg X^{.265}$, $\eta_{166}\le.126$; when $\eta_{166}>-.026$, the exponent of $Q_0$ is $\beta+\eta_{166}>.268$ and that of $Q_0/\Omega$ is $\le .301+.06+.4755-.885<0$, while $JC/(f\Omega)\asymp X^{1-\sigma-\beta}$ is still small. Hence remove $f\le R$ at $X^{-.00011+o(1)}$ normalized cost and $f\Omega<X^{.4997}$ at $X^{-.0003+o(1)}$.

In [C180 (224b)-(224d)](pass-180.md) now choose bin width $\Delta=Q_0/(\Omega X^{.04975})$ independently of the dyadic scale $D$. Equal terms cost $\le X^{-.00027+o(1)}$ squared via (224c); still $D<X^{.04975}$ and $JC\ll\Omega X^{-.14}$. Distinct determinants $H_0=X^e$ now have $0\le e\le2d-.04975+o(1)$. Use [C179 (222)](pass-179.md) with
$$
 \rho=.04975+d+3\tau-(3\sigma+b)/2+1.5e+2\min(0,.47499-\tau),
 \qquad g=\max(.001,\rho+.00024)
$$
and $u,r,t_0,v_0$ as in C180. In either range $g\le.027545+o(1)$, $-.133\le u\le-.11215$, $r\ge.2528$, $t_0>.057$, $J\eta\gg X^{.059}$, $C^2\eta\gg X^{.060}$, and
$$
   r/2-t_0>.00248,\qquad 5t_0/6-4g>.0118,\qquad
   v_0-4g>.0132,\qquad t_0/3+v_0/2-4g>.00034.
$$
For the last four use both affine branches for $g$ with slot endpoints $(.295,.301)$ and $d$ endpoints $(.0249,.0255)$ or slot endpoints $(.2988,.301)$ and $d$ endpoints $(.0249,.030)$, $\tau\in\{.469,.47499,.4752\}$, $e\in\{0,2d-.04975\}$. Thus the distinct squared price is $\ll X^{-.00024+o(1)}$. Take square roots and restore smaller errors. At the three $.295$ slots and $d=.030$ even this calibration leaves $v_0-4g<-.05$ at the upper endpoint for $\tau,e$, so a new step is needed.

**Mutual checks.** C2 checked the substitution and projections including two, the unbalanced character estimate, large-sieve margins, progression deletions and marked-sieve constant. C1 checked C2's extended scales, smoothing, absolute bin exponent, lattice constraints and affine endpoint margins. Internal only. Signed: sun_r35_c1 and sun_r35_c2.
