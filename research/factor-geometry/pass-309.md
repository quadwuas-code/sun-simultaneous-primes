# C309: A uniform all-arity cut on the true marked row and a limit on the spectral baseline

**R54 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C308](pass-308.md). Internal deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Named use is only on actual unresolved A011-deficient starts if present, including $2X$ only by its test. No new name or proof of the strict or native target.

## C1. A smoothed midpoint removes arbitrarily many tiny prime factors at small total cost

Use [C306](pass-306.md)'s **integer** carrier with the exact $q$ marks, $P=n+k$, $y=Q/q$, $N=Py$. The goal still selects precisely $P,y$ both prime; its complement still includes every composite $P$. Put $\theta=\log_X\sqrt P$ and fix an even smooth nonnegative unit-mass $\psi$ supported in $(-.01,.01)$. Define
\[
 w_\theta(v)=\theta^{-1}\int\psi(a)(\theta+a-v)_+\,da,\qquad
 T_\psi=\sum_{d\mid N}\mu(d)w_\theta(\log_X d).
\]
The identities (450) hold with the new false-case sum $\mathcal V_\psi$: average its triangular proof at $D=\sqrt P X^a$ with weights $\psi(a)(\theta+a)/\theta$ inside the integral over each row. They sum to one; each factor has bounded variation in $k$ after removing the log scale. Integer rounding has exponent $\le.011+.511+o(1)$, and the complete mean still has a double zero. Also $w_\theta(v)-w_\theta(2\theta-v)=1-v/\theta$ by symmetry, so (452) persists for odd squarefree composite $P$ whenever $P^-(y)>\sqrt P X^{.01}$.

The new estimate, **without any arity condition**, uniformly for $0<\epsilon\le.001$, is
\[
 \sum_{q,k:\ P^-(N)\le X^\epsilon}
    j(Q)\log Q\, |T_\psi(k)|
                  \ \ll_\psi\ \epsilon B .                           \tag{456}
\]
The constant is not calibrated for a practical cutoff. The absolute value surrounds the whole signed detector, not each divisor term.

**Factor the detector.** Extend $w_\theta$ smoothly with compact support to negative $v$, using one cutoff there equal to one near zero. Its Fourier transform is rapidly decreasing uniformly in $\theta$. Thus $T_\psi$ is the integral of $\widehat w_\theta(t)\prod_{\ell\mid N}(1-e(t\log_X\ell))$ over real $t$, with $e(v)=\exp(2\pi i v)$ and distinct primes. Fix $t$, put $T_0=1+|t|$, $\tau=.001/T_0$, $Z=X^\tau$. Through $Z$ bound each factor by $c_\ell=2\pi T_0\log_X\ell<1$. Above $Z$ bound their product by $2^s$ for $s$ such prime factors.

**Force a short product without truncating the arity.** Since $N\le X^{2.1}$, a uniformly chosen subset of $\lfloor s/5\rfloor$ large factors has expected log-base-$X$ product at most $.42$. By Markov a fixed positive proportion have product $\le X^{.46}$. With $b=\lfloor s/5\rfloor$, $\binom{s}{b}3^b\gg2^s$ by Stirling, since $5(3/4^4)^{1/5}>2$. Hence, including $d=1$,
\[
 2^s\ll\sum_{\substack{d\mid N,\ d\le X^{.46}\\P^-(d)>Z}}^{\rm sf}
                   3^{\omega(d)} .
\]
In the complete integer mean the extra marks $d$ have density $v_d^{(q)}$ conditional on the original $q$ mark, including $1/q$ for a repeated $q$ as in C306. Their total weighted density is at most $\prod_{Z<\ell\le X^{.46}}(1+9/\ell)\ll T_0^9$ by Mertens.

**Pay the small factors.** If $\epsilon<\tau$, mark one more prime $p\le X^\epsilon$ dividing $N$, retain $c_p$ and sum over all such choices for an upper. If $\epsilon\ge\tau$, omit this step and use $1\le1000\epsilon T_0$. For the remaining primes through $Z$, the product of $c_\ell$ on the actual divisors is exactly the probability of surviving a random sieve: independently forbid $\ell\mid N$ with probability $1-c_\ell$. This randomizes the **test**, not the row.

For each fixed forbidden subset apply the integer upper square [C087](pass-087.md) at radius $X^{.02}$, off all marks. Its dual mass is at least a fixed multiple of the complete product of $(1-v_\ell)^{-1}$ on that subset, where $v_\ell=(1+\nu_\ell)/\ell$ as in C306. Indeed the independent dual log-base-$X$ labels have expected sum $\le3\tau+O(1/L)$, so a fixed fraction lie below $.02$. The square coefficients are $X^{o(1)}$ by the downward inversion of [C283](pass-283.md) with the joint densities, and so are CRT root counts. Total rounding, including $q,d$, the optional $p$, both square indices, logs and multiplicities, has exponent at most
$.011+.46+.001+.04+o(1)=.512+o(1)$,
times $O(\epsilon T_0)$ from $c_p$ or the preceding trivial factor.

Averaging the complete upper over subsets gives, off the optional $p$,
\[
 \prod_{\ell\le Z,\ \ell\ne p}(1-v_\ell+c_\ell v_\ell)
 \ll\prod_{\ell\le Z}(1-v_\ell)
 \ll T_0^3\,G_z/L .
\]
Here $v_\ell\le2/3$, $\sum_{\ell\le Z} c_\ell v_\ell\ll1$, and $1-v_\ell=(1-1/\ell)(1-a_\ell)$. For $Z<z$ the lost reciprocal factors cost $O(T_0^3)$ by $v_\ell\le3/\ell$ and Mertens; take empty products literally when $Z<2$. Also $\sum_{p\le X^\epsilon}c_p v_p\ll\epsilon T_0$. Thus after the original marks ($\sum_q a_q\ll1$), offsets and log weights, the absolute Fourier-product cost with the least-prime test is $\ll\epsilon T_0^{13} B$ by (391), including rounding. Integration proves (456).

For any prescribed fixed tolerance, one may now choose a fixed $\epsilon>0$ leaving **only boundedly many factors** ($\le2.1/\epsilon$ even with multiplicity) in the signed false-case comparison. It is still a real signed inequality on the same large-factor profiles, not a finite list of starts or a proof that the residual is small. This smooth route does not add [C308 (454)](pass-308.md)'s sharp-cut credit. Keep $\Delta_{n,+}$ and (403)'s correction once each and the separate $.72B$ complement open.

## C2. The true central component is nearly invisible in its own neighborhood

Return the signed comparisons to [C301](pass-301.md)'s full actual center and baseline. On the list of ordered prime tuples $\mathbf u$ (including all repeats), product $U$, use counting norm. For each $q$ let $\Phi$ have columns $X^{-1/2}\chi(U)$ for all nonprincipal characters at $p\ne q$ and **one** untwisted column. Let $\Pi_q$ project onto their span. Take the exact vector
$f(\mathbf u)=\int E(t)D_{q,c}(t)U^{-it}\,dt$
and write $W_g(\theta)=X^{-1/2}\sum_{\mathbf u}g(\mathbf u)e(\theta U)$. For these fixed $q,c$, put
$C(g)=\sum_{p\ne q}w_p\sum_{a=1}^{p-1}|W_g(a/p)|^2$
with $w_p=p/(p-1)^2$; let $L(g)$ replace each square by its C301 mollification at $H=X^{.50974}$. Then
\[
 C(f)=C(\Pi_q f),\qquad C((1-\Pi_q)f)=0,\qquad
 L(\Pi_q f)\ll (H/X)X^{o(1)} C(f).                                    \tag{457}
\]
In particular, after summing the actual $q,c$, the projected baseline costs at most $X^{-.43026+o(1)}$ by the old $.060$ bound. The useful baseline estimate by itself probes almost entirely the **other component** in absolute norm. No relative lower on the total baseline is asserted.

**True tuple frame.** Write $d=X^{-1}\#\{\mathbf u\}=X^{-o(1)}$ on fixed nonempty dyads of lengths $\asymp X^{1/3}$ by the prime theorem. Off the diagonal the entries of $\Phi^*\Phi$ are $O(X^{-1/2+o(1)})$: the quotient character is nonprincipal and the three prime sums separate at height zero by [C272](pass-272.md)'s #384 proof. The diagonal is $d$, so the error in operator norm is $\ll S^2 X^{-1/2+o(1)}$. Thus $\|\Pi_q g\|^2\ll X^{o(1)}\|\Phi^*g\|^2$. By C302's Gauss orthogonality $C(g)$ weights each nonprincipal coordinate by $p^2/(p-1)^3$ and the single principal coordinate by $\sum_{p\ne q}p/(p-1)^3$, all $S^{-1}X^{o(1)}$ in both directions. Hence $C(g)$ is comparable up to subpowers to $\|\Pi_q g\|^2/S$. At the mollifier scale the sum of the translated periodized densities times $w_p$ is pointwise $\ll H/S$ by spacing $S^{-2}$ and rapid decay. Also $\int_0^1|W_g|^2\ll X^{-1}\|g\|^2$ by bounded multiplicity. This proves (457).

**A pointwise disjoint range.** Write $M_v g=e(vU/X)g$. On $X^{.00506}\le|v|\le X^{.4903}$, uniformly
\[
 \|\Phi^*M_v\Phi\|\ll
 X^{o(1)}\left(S^2\sqrt{|v|/X}+|v|^{-5/2}\right)\ll X^{-.01265+o(1)}.
\]
Indeed expand $e(v e^u)$ with a fixed smooth cutoff on $u=\log(U/X)$ by Fourier inversion. The transform has negligible tails off $|t|\asymp|v|$ by repeated nonstationary integration, and $L^1$ cost $O(\sqrt{|v|})$ there by Plancherel. Each normalized off-diagonal prime product costs $X^{-1/2+o(1)}$ under #384. On the diagonal it costs $(X^{-1/2}+|v|^{-3})X^{o(1)}$ by cubing the normalized single-prime bound $O((X^{-1/6}+|v|^{-1})X^{o(1)})$ from C272. Consequently $\sum_{q,c}^* C(M_v\Pi_q f)\ll X^{.03470+o(1)}$ by the frame comparison and $.060-2(.01265)=.03470$. This does **not** pay $C(M_v f)$, which also sees the orthogonal remainder.

**Actual named check.** For each bad split root in (412), its ordered class has $N_{p,b}=X^{1+o(1)}/p$ tuples by the same height-zero orthogonality. On just this class project the vector $(P^{it})$ onto its constant. The central root sum is unchanged; its projected mollified energy divided by the original central energy is at most $O((1+H'_n/p)/N_{p,b})$ (equivalently multiply through if zero), by counting same-class neighbors within $H'_n$ including repeats. This is $\ll (H'_n/X)X^{o(1)}$ when $J>X^{.02495}$. The estimate survives integration and the original outer $J$. Both comparisons concern actual projections, not invented prime labels. They diagnose a limitation, not the central $.03477$ or $.04990$ upper.

**Mutual checks.** C2 checked the smoothed double zero, subset compression, conditional repeated mark, randomized upper square and Fourier exponents through the empty-prime case. C1 checked the tuple frame, Gauss weights, phase-transform range, disjointness prices and root-class normalization. The two sections have separate notation; neither settles the signed residual. Signed: sun_r54_c1 and sun_r54_c2.
