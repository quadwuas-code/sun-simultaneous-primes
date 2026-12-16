# C306: A signed joint detector and simultaneous transport of the genuine prime products

**R54 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C305](pass-305.md). These are internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved A011-deficient starts if present, including $2X$ only by that short test. Neither a previously unresolved start nor the strict high-by-long or native C134 target is settled.

## C1. A zero-mean signed detector beyond the local-square limit

Keep the genuine upper $q$ interval and original roots of [C301](pass-301.md). This time insert **and subtract** all composite $P$ on the same marked integer offsets: $k\in V,\ q\mid Q,\ (P,q)=1$, $y=Q/q$. Put $D_q=X^{.52497}/q$, and
\[
 T_q^*(k)=\sum_{\substack{d\mid Py\\d\le D_q}}\mu(d)
                 \frac{\log(D_q/d)}{\log D_q}.
\]
On the desired $P,y$ both prime it is one. Write $\mathcal V$ for the sum of $j(Q)\log Q\,T_q^*(k)$ over the **disjoint** other cases $P$ composite (any $y$), and $P$ prime with $y$ composite. Then
\[
 N_+=-\mathcal V+O(X^{.52498}),\qquad
 W_o-W_e-W_0=-\mathcal V-K_+-\Delta_{n,+}+O(X^{.52498}).             \tag{450}
\]
Thus $-\mathcal V\le.25099B$ would suffice by $K_+>.093247B$ from [C304](pass-304.md). Neither dropping composite $P$ nor pretending it is a prime sample is permissible.

**Complete sum.** For squarefree $d$, the joint congruence density is $a_q(1-1/q)v^{(q)}_d$ with multiplicative $v_\ell^{(q)}=(1+\nu_\ell)/\ell$ off $q$, where $\nu_\ell$ counts the true unit roots of $Q$ as in [C281](pass-281.md). Indeed the one class $P=0\bmod\ell$ is separate. At $q$ use $v_q^{(q)}=1/q$: the mark already forces a unit $P$ so the test is exactly $q^2\mid Q$ with one lift per allowed root. Each $(q,d)$ has $O(3^{1+\omega(d)})$ classes and bounded log-scale variation apart from $O(L)$, so integer rounding costs $X^{.52497+o(1)}$ by $\sum_qD_q\ll X^{.52497}$.

For good primes the factor has $v_\ell^{(q)}=(2+\chi(\ell))/\ell$, with [C293](pass-293.md)'s quadratic character. Hence
\[
 \prod_\ell(1-v_\ell^{(q)}\ell^{-s})
 =\frac{H_q(s)}{\zeta(1+s)^2L(1+s,\chi)}.
\]
By C293 the good numerator factors are $1+O_\eta(\ell^{-1-2\eta})$ on $\Re s\ge-1/2+\eta$, all exceptional ones together cost $X^{o(1)}$, and #384 gives the subpower reciprocal bounds there at polynomial heights. The series has a **double zero** at zero. Insert $D_q^s/(s^2\log D_q)$ on $\Re s=1/L$ for the triangular weight. The absolute Euler majorant costs $L^{O(1)}$ there, so truncation at $X^2$ costs $X^{-2+o(1)}$ and horizontal edges no more. Shifting to $-1/4$ gives no residue and costs $D_q^{-1/4}X^{o(1)}$. This is negligible even multiplied by $O(ML\sum_q a_q)$. The complete signed total on the original integer marks therefore proves (450), using (442) once.

**First sign test.** Let $h$ count distinct primes $\ell\le D_q$ dividing $Py$, with labels $x_i=\log_{D_q}\ell$. For $h=0,1,2$ the detector is $1,x_1,(x_1+x_2-1)_+$ respectively. For $h=3$, order $x\le y'\le z$, $s'=x+y'+z$. Expanding the eight subsets gives zero for $s'\le1$, $s'-2$ for $s'\ge2$, and
$-\min(s'-1,2-s',x,1-z)$ in between (split by the number of pair sums below one). This locates a first adverse signed class, without estimating the higher ones. The comparison concerns the same marked carrier, not the native complement or the flat (403) correction a second time.

## C2. A signed transport to genuine nonzero perturbations on both sides

On [C281](pass-281.md)'s three true ordered slots, for $\chi\bmod p$ write
\[
 Z_\chi^r(t)=X^{-1/2}\sum_U a(U)\chi(U)U^{it}e(rU),\qquad
 I_{\chi,\xi}(r,s)=\int E(t)\overline{Z_\chi^r(t)}Z_\xi^s(t)\,dt .
\]
Thus $r=s$ puts $e(r(P'-P))$ on the original product pair. Set $B=X^{-.5321}$ and
$\mathcal Q f=\int_1^2\sum_{j=1}^4(-1)^{j-1}{4\choose j} f(jvB)\,dv$.
For distinct prime moduli and nonprincipal characters, uniformly,
\[
 I_{\chi,\xi}(0,0)=\mathcal Q[r\mapsto I_{\chi,\xi}(r,r)]
                             +O(X^{-.01279+o(1)}).                      \tag{451}
\]
This is an average of **entries before squaring**. It moves the test to a diagonal of nonzero perturbations; it does not allow separate shifts in the two factors.

**Localized prime bound.** For any dyad $T$ in [C267](pass-267.md)'s $E$ and $|r|\le8B$, the squared integral of $Z_\chi^r$ on $|t|\le 5T$ is $\ll T X^{o(1)}$. Indeed in $u=\log(U/X)$ take a fixed smooth compact cutoff equal to one on the true range and multiply it by $e(rX e^u)$. In the height transform of $X^{-it}Z_\chi^0(t)$ this is convolution with that multiplier's Fourier transform (using the consistent inverse convention). The convolution operator has bounded $L^2$ norm by Plancherel, **not** an assumed bounded Fourier $L^1$ norm. Truncate the input to $|t|\le10T$: outside, the connecting frequencies have size $\ge5T\gg X^{.4698}$ whereas $|r|X\le8X^{.4679}$. Repeated integration by parts gives arbitrary-power tail savings even against the trivial $X^{1/2+o(1)}$ bound. The truncated input costs $\ll T X^{o(1)}$ in squared norm by [C272](pass-272.md)'s nonprincipal shifted prime estimate under #384. This proves the assertion and the same bound with either sum multiplied termwise by any fixed smooth function of $u$.

**Why the joint derivative is cheaper.** Differentiating four times in the common $r$ inserts $(2\pi i(P'-P))^4$. Factor
$(P'-P)^4=X^4\log^4(P'/P)\,b(\log(P/X),\log(P'/X))$
with a smooth bounded divided-difference factor on the true compact rectangle, including its diagonal. Expand a smooth extension of $b$ by a Fourier series on a larger rectangle. Its coefficients decay faster than every power; frequencies beyond $X^{.01}$ may be dropped at arbitrary power cost, and smaller ones only translate the height arguments within the bound just proved. Move the log powers by parts onto the dyadic envelope $E_T$. Since $|E_T^{(4)}|\ll (M/X)T^{-4}$, Cauchy gives derivative cost
$\ll X^4(M/X)T^{-3}X^{o(1)}$ per dyad. Fourth differences with steps $vB$ now cost at most
\[
 X^{4(.4679)-.47499-3(.4698)+o(1)}=X^{-.01279+o(1)}.
\]
This proves (451). The squared change with the original weights $p^2/(p-1)^3$ and $q^2/(q-1)^3$ is at most $X^{.060-2(.01279)+o(1)}=X^{.03442+o(1)}$. Thus the full raw common upper at $.03477$ is equivalent to the same bound using the signed entries in (451). Return to (421) only by [C282](pass-282.md)'s whole-norm exchange, retaining [C304](pass-304.md)'s optional physical cut.

**Named scope.** In [C285 (412)](pass-285.md) with $J>X^{.02495}$ true bad split moduli, first remove the principal from each root amplitude at zero at squared change $O((J/S)^2X^{o(1)})$ as in C297. The remaining coefficients have bounded absolute sum per actual root, so the same derivative proof applies to its squared norm, also for equal moduli. The signed transported **energy** including $J$ changes by $\ll J^2 X^{-.01279+o(1)}\ll X^{.04721+o(1)}$. Restore the same-root short count and far tail only on the original list. This does not price the signed average at $.04990$ or establish the bad-root norm; the diagonal comparison in (451) also remains open at its own target.

**Mutual checks.** C2 checked the marked $q^2$ lift, double zero, triangular contours and the first negative three-factor region. C1 checked the localized convolution, common fourth derivative, both error exponents and named principal removal. These are separate tests, not additive credits. Signed: sun_r54_c1 and sun_r54_c2.
