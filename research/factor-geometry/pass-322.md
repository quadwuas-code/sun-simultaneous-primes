# C322: Signed residual lobes and the high harmonics of the true packet test

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C321](pass-321.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A signed residual family with genuine credit and a uniform antichain bound

In [C321 (480)](pass-321.md)'s **remaining** list take $\mathcal H_m(d)$ with $\omega(P)=2$, $\omega(y)=m+1$, $m\ge3$, where the first $m$ sorted prime logs $x_1<\cdots<x_m$ of $y$ have sum $D\le d\le.010$. Keep $\alpha$, squarefreeness, coprimality, original midpoint and all other gates. No term of $\mathcal W$ reappears. With $a=(x_1+x_2)/2$, $b$ as in C321, $s_A=\sum_{j\in A}x_j$ and $G=\psi*g_{x_1,x_2}$, one has
\[
 -\theta T_\psi=\sum_{A\subseteq\{3,\ldots,m\}}(-1)^{|A|}
   [G(b-a-s_A)+G(b+a+s_A)],\qquad
 |\theta T_\psi|\le x_1{m-2\choose\lfloor(m-2)/2\rfloor}.            \tag{482}
\]
The last $y$ log exceeds $1.02902$; the empty $P$-subset vanishes since $\theta>D+.001$, and so does the full $P$-subset. The two singletons in [C317](pass-317.md)'s expansion give (482). For each raw $t=b+w$, at most one of the two orientations contributes, and a contributing $A$ satisfies $0<|t|-s_A<2a$. Within either parity these subsets form an antichain: strict containment adds at least two labels and costs more than $2a$. A uniformly random maximal chain hits any specified size-$j$ subset with probability $1/\binom{m-2}j$ and cannot hit two members. Bound each parity separately, take the larger bound rather than their sum, then average with the same $\psi$. Nonzero charge still requires $b<D+.001$.

**Actual sign split at $m=3$.** Put $H(t)=G(t-a)-G(t-a-x_3)$. Evenness and monotonicity give $H(t)\ge0$ for $t\le D/2$, $H(t)\le0$ for $t\ge D/2$, with $H(D-t)=-H(t)$. The exact signed summand is $J[H(b)+H(-b)]/\theta$. For $b\le D/2$ it is nonnegative; for $b\ge\max(D/2,.001)$ it is nonpositive since $H(-b)=0$. Keep both terms in the remaining transition when $D<.002$. Thus the adverse and favorable populations are compared by their **actual weighted lobes**, not by counts or assumed reflection in $b$. There is no arithmetic symmetry taking a site to its reflected partner.

Next test a common native price on these disjoint residual families, retaining the favorable terms where needed. The $.21140B$ comparison on the full residual and the separate $.72B$ complement remain open.

## C2. Price the high harmonics of the actual fixed packets

Keep the original $h$ of [C321 (481)](pass-321.md). For $|k|\le h/2$ (one Nyquist copy only), define
\[
 b_r(k)=h^{-1}\sum_{s=0}^{h-1}(s/h-1/2)^r e(-ks/h).
\]
Then **exactly**, with $W_\alpha$ as in [C316](pass-316.md),
\[
 F_\alpha(\theta)=\sum_{r=0}^{216}\lambda_{\alpha,r}
                 \sum_k b_r(k) W_\alpha((\theta+k)/h).
\]
This does not replace the actual own-signal masks by new masks on the harmonics. At exponent $.03477$, (481)'s signed upper is equivalent to its restriction to $p\nmid h$ and
\[
 r\le108,\qquad |k|\le X^{(.49024-.00452r)/(2d_r-1)},\qquad
 d_r=\begin{cases}2&r>0\text{ even},\\1&\text{otherwise}.\end{cases}   \tag{483}
\]
In particular $r=0$ uses only $k=0$; the first odd and even cutoffs are $.48572$ and $.16040$.

**Divisor exception.** At most $O(1)$ primes in $(S/2,S]$ divide $h$. For each such $p$ the centered unmodulated square summed over all other labels with $w_p$ costs $.030$ by [C302](pass-302.md)'s nonprincipal Gauss columns and the $y^2$ trace. Return to the retained center using [C313](pass-313.md)'s interpolation and deleted norms, costing at most $.03476$ in square. Drop these labels only at whole-square level. Otherwise the translations can coincide.

**Translated frame.** For the remaining $p$, the frequencies $a/p+k/h$ are all distinct modulo one: multiply a putative equality by $h$ and reduce the fractions, then recover $k$. The same argument separates them from the $k/h$ zero family. Spacing is at least $1/(S^2h)$, and the added centered zero has total weight $O(1/S)$ per $k$. The interval frame in [C311](pass-311.md), using $S^2h\ll X^{.56974}$ and the unchanged $z$ traces, therefore gives uniformly
\[
 \sum_{\alpha:p\nmid h} w_p\sum_k |W_\alpha((\theta+k)/h)|^2
 \ll X^{.52501+o(1)}.
\]
Cyclic first differences of the sampled power have bounded total variation in the sense $\sum_s|\Delta t_s^r|\ll1$. For even $r>0$ the endpoints agree on the continuous period, so $\sum_s|\Delta^2 t_s^r|\ll1/h$ by the bounded second derivative away from the seam and Lipschitz bound there. Thus $|b_r(k)|\ll(1+|k|)^{-d_r}$.

By Cauchy a tail $|k|>K\ge1$ at order $r$ has squared cost at most $X^{.52501-.00452r+o(1)}K^{1-2d_r}$; for the full order omit the $K$ factor. This pays all discarded pieces at $.03477$, even with $|K_N|$ integrated since its mass is bounded. For two-way equivalence use the triangle **at the center**, not a triangle for signed integrals: Poisson in (481) reproduces both full and truncated centers, with clipping negligible by increasing the fixed decay order (the frame above suffices). No small mixed error against an unbounded square is assumed. The remaining low harmonics and zero mode are unpriced; the named and marked tests remain separate.

**Mutual checks.** C2 checked the two singleton orientations, parity antichains, sign threshold and transition in (482). C1 checked the fixed-period transform, divisor exception, cyclic differences and two-way norm comparison in (483). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
