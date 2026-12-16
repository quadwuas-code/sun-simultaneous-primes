# C307: Exact odd-factor cancellation at the linear midpoint and persistence of true spikes

**R54 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C306](pass-306.md). Internal deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use actual unresolved A011-deficient names only, including $2X$ only by that test. No new name, strict high-by-long upper or native C134 proof.

## C1. A true midpoint detector and a bounded-support square cleanup

In [C306 (450)](pass-306.md) replace $D_q$ by $D=\sqrt P$ throughout the detector and the two **disjoint** false cases. Keep the actual mark $q\mid Q$, $(P,q)=1$, $y=Q/q$, and put $h=\#\{\ell\mid Py:\ell\le D,\ \ell\ {\rm prime}\}$. Write $T$ for this detector. Both identities (450) still hold with the corresponding $\mathcal V$. Indeed each fixed squarefree $d$ gives a positive-part weight $(1-\log d/\log D)_+$ of bounded variation, including the moving boundary. Rounding has exponent $.5+.011+o(1)$ and the complete double-zero bound applies pointwise in the integral, since $D\asymp X^{1/2}$. These are **alternative** detectors, not two credits.

On $P^-(y)>D$, every squarefree composite $P$ of odd arity, with **no** arity cap, now gives
\[
 T=(\log D)^{-1}\!\sum_{d\mid P}\mu(d)(\log D-\log d)_+=0.             \tag{452}
\]
Indeed the untruncated linear sum vanishes since $\omega(P)\ge2$. At odd arity $d$ and $P/d$ have opposite signs and opposite centered logarithms, so this untruncated zero is twice the truncated sum. At even arity this argument does not work.

**Repeated factors.** For any fixed $H$, the total absolute $j(Q)\log Q\,T$ on $h\le H$ with $Py$ nonsquarefree is $o(B)$. This claim only applies to the bounded support. Fix $\sigma=.001/(H+2)$, $Z=X^\sigma$. For a repeated prime $\ell\le Z$, pairing $d,\ell d$ in the positive-part detector bounds the absolute charge by $O_H(\log\ell)$, since the positive part is Lipschitz. Mark all distinct bad primes through $Z$ by the product $m$; $q>Z$. They impose $\ell'\mid PQ$ with at most three classes per $\ell'\mid m$. For $\ell\nmid 2n(n+1)$ a repetition forces one of at most three lifts modulo $\ell^2$, giving an extra factor $1/\ell$ in the density bound. For $\ell\mid2n(n+1)$ use no extra factor.

Apply [C087](pass-087.md)'s integer joint upper square off $mq$ through $Z$, radius $X^{.20}$. Every counted site survives there. The dual denominator is $\gg_H L/G_Z$ by C303's product triangle: the at most $H+1$ omitted unit and quadratic factors cost bounded constants, and $\mathbb E Z_{\rm labels}\le\sigma+o(1)$ in log-base-$X$ units. Thus before rounding the count for $(q,m,\ell)$ is
\[
 \ll_H\frac{M G_Z}{L}\frac{a_q}{m}
 \begin{cases}1/\ell,&\ell\nmid2n(n+1),\\1,&\ell\mid 2n(n+1).\end{cases}
\]
Total rounding costs exponent at most $.011+H\sigma+.40+o(1)$. Sum with the log charge: other factors cost $O_H((1+\log L)^H)$; the exceptional sum $\sum_{\ell\mid 2n(n+1)}(\log\ell)/\ell=O(\log L)$ by splitting at $L$, while $\sum_\ell(\log\ell)/\ell^2$ converges. Since $G_Z/G_z\sim\delta/\sigma$, this is $o(B)$.

For $\ell>Z$ a collision $\ell\mid P,Q$ forces $\ell\mid n(n+1)$; these exceptional primes and any $\ell\mid n$ with $\ell^2\mid Q$ cost $O_H(M/Z+1)$ offsets. The cost of $\ell^2\mid P$ is $O(M/Z+\sqrt X)$. For $\ell^2\mid Q$ with $\ell\nmid n$ the simple lifts through $M^{2/3}$ suffice, and above this [C081 (20)](pass-081.md)'s determinant still works **without assuming $P$ prime**. For $d=Q/\ell^2\le5M^{2/3}$ the class $k/\ell\bmod n$ need not be a unit, but there are at most $4\cdot 2^{\omega(n)}\sqrt{(d,n)}$ square roots by prime-power lifting (strip even valuations, or take the roots of zero). The sum of $\sqrt{(d,n)}$ here is $\ll M^{2/3}\tau(n)$ by summing over divisors of $n$. Within a class the original determinant still separates distinct primes by $2M$. All these large-prime costs remain $o(B)$ after log weights and the bounded number of $q$ marks.

**First adverse support.** On $h=3$, outside that error, $P^-(y)>D$ is paid: three small factors making up $P$ use (452); if $P$ has a larger factor the three small ones have product below $D$ and $T=0$. If $y$ has a small factor, negative sign requires a prime $p_0>D$ dividing $P$ (otherwise a squarefree $P$ alone needs at least three small factors), and at least one prime above $D$ in $y$ (otherwise the small product is at least $y>D^2$). Write $P=p_0a$, $y=b\prod_{i=1}^j p_i$ with all $p_i>D$ and $b>1$ the small part. Necessarily $j=1,2$, $a<D$ and $D<ab<D^2$ by the exact sign test in (450). Here $a=1$ is the **true** linear-prime case; the mixed cases have not disappeared. The signed residual on these sites and higher supports is unpaid. The separate $.72B$ price and flat (403) correction remain as before.

## C2. Charge every central rational spike that fails to persist on a thin set of joint translations

Take [C306](pass-306.md)'s $B=X^{-.5321}$, $\mu=X^{-.000001}$ and [C301](pass-301.md)'s $H=X^{.50974},\eta$. For $\alpha=(q,c,p,a)$ on the same unit and nonzero numerator lists, let $D_{q,c}^r$ insert $e(rV)$ in the original three-prime sum and put
\[
 W_\alpha(s,r)=X^{-1/2}\sum_U a(U)e((a/p-s)U)
                   \int E(t)D_{q,c}^r(t)U^{-it}\,dt,\qquad
 L_\alpha(r)=\int\eta(v)|W_\alpha(r+v/H,r)|^2\,dv .
\]
Thus the diagonal inserts $e(r(V-U))$, while the comparison perturbs **only one** side about that point. Delete $\alpha$ if the set of $x\in[1,2]$ with
$|W_\alpha(Bx,Bx)|^2\le X^{.00001}L_\alpha(Bx)$
has measure at least $\mu$. Then
\[
 \sum_{\alpha\ {\rm deleted}}\frac p{(p-1)^2}|W_\alpha(0,0)|^2
                                  \ll X^{.034767+o(1)}.                 \tag{453}
\]
The surviving central sum must still be bounded at $.03477$. Each retained **same** numerator, modulus pair and genuine residue filter now beats the neighborhood test for all but a vanishing fraction of those translations.

**Two uniform estimates.** Write $w_p=p/(p-1)^2$. First $\sum_\alpha w_p L_\alpha(Bx)\ll X^{.03475+o(1)}$. Indeed C306's $L^2$ transport and unit Parseval give $\sum_c^*\int E|D_{q,c}^{Bx}|^2\ll X^{o(1)}$. C291 sampling then applies unchanged. Repeat C301's signed convolution including its smoothed zero on the sampled coefficients multiplied by $e(-BxU)$, of unchanged modulus.

Second, let $P_\alpha(x)$ be the cubic Taylor polynomial at zero of $W_\alpha(Bx,Bx)$. Uniformly on $[1,2]$,
$\sum_\alpha w_p|P_\alpha(x)-W_\alpha(Bx,Bx)|^2\ll X^{.03442+o(1)}$.
Indeed the fourth derivative proof of (451) gives entry error $O(X^{-.01279+o(1)})$ by Taylor, also for the left principal character: on a dyad $T$ only $T/2\le |t|\le4T$ is needed. In the convolution proof retain input $T/8\le |t|\le10T$; the discarded low input has frequency separation $\gg T$ even after the auxiliary $X^{.01}$ shifts. The principal estimate of C272 applies on the retained high input. Expand the $p$ side by C302's Gauss columns and the $q,c$ side by C279. After summing $a$ with $w_p$, each character column has squared cost $O(1/p)$, principal no larger; summing $c$ gives $O(1/q)$ by unit orthogonality. Thus the total multiplier on the uniform squared error is $O(S^2)$.

**Interpolation.** For any cubic $P$ and measurable $A\subset[1,2]$ of measure $\ge\mu$,
$|P(0)|^d\ll\mu^{-1-3d}\int_A|P|^d$ for $d=1,2$. Keep at least half the set where $|P|^d$ is at most twice its average and choose four points separated by $\mu/20$ greedily. Lagrange interpolation costs $O(\mu^{-3})$. Use $d=2$ on each deletion set and sum the two uniform estimates; $.03475+.00001+7(.000001)=.034767$.

**Actual named roots.** For $J>X^{.02495}$ in [C285 (412)](pass-285.md), apply $d=1$ to the cubic Taylor polynomial of the genuine uncentered $F^{\rm root}_{p,b}(Bx)$ from Council 300. The same principal check and bounded absolute character sum on each root give total Taylor error with the outer $J$ at most $X^{.04721+o(1)}$. Its translate average at $Bx+v/H'_n$ costs $.04989$ by the same $p\mid h$, same-root count since $e(Bxh)$ has modulus one. Delete a root if it fails the strict spike comparison with factor $X^{.000005}$ on measure at least $\mu$. Its group's total original weighted energy over all deleted roots costs $.04989+.000005+4(.000001)=.049899$. This does not change $m_p,J$ or $H'_n$; the persistent upper at $.04990$ remains only a sufficient route to the bad-root norm. No termwise return of (426), (428), (430) is used.

**Mutual checks.** C2 replayed the moving midpoint, odd complementation, repeated prime and nonunit determinant costs, and first adverse support. C1 checked the principal-height restriction, both orthogonality multipliers, translated sampling and cubic interpolation prices. The two sections have separate notation and no shared credit. Signed: sun_r54_c1 and sun_r54_c2.
