# C067: An independent transfer and positivity check for the proposed dyadic power saving

**55/100 (+0).** This concludes R12's internal rederivation of [C065](pass-065.md)'s dyadic claim, not external validation or a novelty claim. With $H=\lfloor\sqrt X\rfloor$, the argument gives $\gg_\epsilon H X^{-\epsilon}$ genuine prime pairs at offsets $H/2<k\le H$ for every $X<n\le2X$ outside $O(X^{1-e})$ exceptional starts, with an absolute $e>0$ below. The threshold is ineffective. The exceptional set might contain **all** the counterexamples to Sun's conjecture; the statement does not supply a witness for a prescribed input.

## C1. Deriving the simultaneous AP estimate and the modulated transfer

Keep [C065](pass-065.md)'s notation with [C066](pass-066.md)'s verified list estimates. Let $K\ge1$ dominate the absolute powers in [Peluse–Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122v2#page=2), including the small-size alternative. Fix
$$
 b=10^{-7},\qquad \kappa=\frac1{100(K+1)},\qquad e=\sigma\kappa/4 .
$$
We get linear (3) off $O(X^{1-9\cdot10^{-6}})$ starts, and quadratic (4) with error $O(HX^{-e})$ off $O(X^{1-e})$. This is an existence parameter, not a practical numerical exponent.

### Linear input: discretize the target residue, not a formal offset

Use the differenced [explicit formula in Thorner–Zaman, just before (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at height $T=X^{.51}$, within its range $2\le T\le x$. For fixed unit residue $u\bmod d$, $d\le D$, real $y\in[X,2X+1]$ and a fixed prefix $V'$ of $V$, the prime sum on $y+V'$ in that residue is
$$
 \frac{1}{\varphi(d)}
 \int_{V'}\!\Big(1-\sum_{\chi\bmod d}\bar\chi(u)
             \sum_{|\Im\rho_\chi|\le T}(y+v)^{\rho_\chi-1}\Big)dv
 +O(X^{.49}L^2+L^2).
$$
The class-dependent constant cancels at common height. The height sum includes every nontrivial zero, including a possible real one. There is exactly one lift for each primitive character of conductor dividing $d$, with no additional zeros in the open strip. Use modulus 2 for modulus 1. At each exponent $j\ge2$ consecutive $j$th powers above $X$ are spaced by at least $jX^{1-1/j}$, hence the prime-power removal costs $O(L^2)$ per prefix.

For each character retain only $a_\rho<a_0$. By Cauchy in $v$ and integration in $y$, the mean square of the discarded integral divided by $H$ is at most a constant times
$$
 \sum_{\rho,\rho'} \frac{X^{-a_\rho-a_{\rho'}}}
 {1+|\Im\rho-\Im\rho'|}
 \ll L^2 \sum_{\rho} X^{-2a_\rho}.
$$
The first bound follows by integrating the complex powers on $[X+v,2X+1+v]$ (use the trivial bound when the difference of ordinates has magnitude $\le1$). The second uses $2ab\le a^2+b^2$ and C066's unit-window count. For $a_0\le a_\rho\le 1/2$ bin at $1/L$ using the fixed-modulus count [Jutila (1.3), p.46](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2), $\ll (dT)^{3.1a}$ for $a_\rho\le a$. Since $2-3.1(.51+300\sigma)>.4$, the cost including $L^2$ is $\ll L^2 X^{-.4a_0}$. For $a_\rho\ge1/2$ use $O(TL)$ zeros. Thus $O(X^{-10^{-5}})$ bounds the total mean square, also after averaging characters by convexity and including the explicit-formula remainder.

On $y\in[n,n+1)$ keep $u$ fixed. The prime sum differs from its value at $n$ by $O(L)$, and by C066 (1) the retained integral divided by $H$ changes by $O(L^8T/X)$. Take prefixes on a grid of mesh $HX^{-2b}$; Chebyshev at normalized threshold $X^{-b}$ costs
$$
 \ll X^{1-10^{-5}+2b}\,D^2 X^{2b}\ll X^{1-9\cdot10^{-6}}
$$
starts for **all** classes and grid points. Between points the trivial normalized error is $O((X^{-2b}+H^{-1})L^8)$. Now set $u=n+t\bmod d$ on integer rows. The retained integral is exactly the one with $A_d(t,v)$ in (3).

### Quadratic input: exact AP means and a power remainder

Put $h=1_{(X,4X]}(\Theta-V_R B_*)$ as in C065. Then $\|h\|_\infty\le X^{o(1)}$: indeed
$\sum_{d\le R}|c_d(x)|/\varphi(d)\le\sum_{j\mid x,\ j\le R} j\sum_{d\le R,\ j\mid d}1/\varphi(d)\ll\tau(x)L^2$
by the Ramanujan divisor formula; use C066 (2) for $B_*$. For any interval and residue modulo $\ell\le U$, the sum of $h$ on this progression is $O(XU^{-1/2})$. To check it:

* For genuine primes take the previous explicit formula with height $U$ instead of $T$. Removing higher powers costs $O(\sqrt X L^2)$ on the full support. The formula remainder is $O(XL^2/U)$, and discarding $a_\rho\ge a_0$ costs $O(X^{1-a_0} U L)$ by the unit-window count. These errors are $o(XU^{-1/2})$ since $\sigma<10^{-14}$.
* For each wave of primitive conductor $q\le U$ (also the constant term with $q=1$), set $m=[q,\ell]\le U^2$. In a full-period average including the progression indicator and $\bar\psi(x)$, every squarefree index $d$ of $V_R$ not dividing $m$ vanishes by a missing prime. All divisors of $m$ are within $R$, so the completed factor is $m1_{(x,m)=1}/\varphi(m)$. Summing over unit lifts, the mean per integer is $\bar\psi(u)/\varphi(\ell)$ if $q\mid\ell$ and the target $u$ is a unit, and zero otherwise. Nonunit targets have no primes on the support. This matches the retained formula. Incomplete periods for one $d$ cost $O(dU^2)$ by $|c_d|\le\varphi(d)$; partial summation against $x^{\rho-1}$ costs a further $O(U X^{-a_\rho})$. Summing via (2), even $O(R^2 U^3)$ is negligible.

### Inverse theorem on the last slot

Take $N=\lceil4X\rceil$, $g=1_{[1,N]}\Theta$, and $f(n)$ the conjugate phase of the error in (4), zero outside the shell. Thus the sum of absolute errors is the nonlinear Roth sum with $f,g,h$ and $W(k)$. Insert
$$
 W(k)=\int_{\mathbb R}\widehat w(s)e(-sn/X)e(sQ(k)/X)\,ds\qquad(k>0).
$$
The support automatically imposes $k\in V$ for large $X$. Outside $|s|\le U^{1/20}$ the contribution is $\ll XH X^{o(1)} U^{-1/5}$ by five integrations by parts. In the remaining integral normalize the modulated functions by their sup norms or 1, whichever is larger. The product of normalizers is $X^{o(1)}$.

If the 1-bounded correlation exceeded $\delta N^{3/2}$ with $\delta=U^{-\kappa}$, the small-$N$ alternative in the cited theorem is impossible. The **last** function would give, after undoing normalization,
$$
 \left|\sum_x h(x)e\big((\alpha+s/X)x\big)\right|\gg X U^{-1/20},
 \quad 1\le q\le U^{1/20},\quad \|q\alpha\|\le U^{1/20}/N .
$$
But writing $\alpha=a/q+\gamma$ yields $N|\gamma+s/X|\ll U^{1/20}$. Summing by residue modulo $q$ and applying partial summation gives at most $O(q U^{1/20} X U^{-1/2})=O(X U^{-2/5})$. This contradiction proves the small correlation uniformly. Integrating against $|\widehat w|$ gives total absolute row error $\ll XH X^{o(1)} U^{-\kappa}\ll XH X^{-2e}$. Markov at $HX^{-e}$ gives (4) off the stated power exception. No Fourier inverse for an arbitrary restricted set of offsets, or for the linear slot alone, was used.

## C2. The same-selector inequality and the final relative margin

We use [C065](pass-065.md)'s notation. The assumptions for this calculation are [C066](pass-066.md)'s joint wave and CRT bounds and the preceding simultaneous AP and nonlinear estimates. The point of the independent argument below is a **uniform contractive estimate for any bounded test on one conductor**, not pointwise positivity of a formal sum of zeros.

### Reconstructing (6)

Expand the right side of (4) over the Ramanujan divisor $d\le R$ and the quadratic wave, treating the constant as conductor one, exponent zero. On one class of offsets modulo $m=[d,q_\psi]\le U^{101}$ the residue factor $\mu(d)c_d(Q)\bar\psi(Q)/\varphi(d)$ is constant of modulus at most one. The real factor $W(v)Q(v)^{\rho-1}$ has sup norm plus variation $\ll U X^{-a_\rho}$ by $Q(v)\asymp X$, $\int_V Q'(v)/Q(v)\,dv=O(1)$. Apply (3) by partial summation; classes with $P$ a nonunit have no actual prime because $P>m$. Over the divisors, classes and quadratic waves the total AP error is
$$
 \ll H X^{-10^{-7}} R U^{101} U(1+\sum_{\mathcal B}X^{-a_\rho})
 \ll H X^{-10^{-7}} U^{202}.
$$
Inside the formal average over $P$-units the extra terms from extending $A_m$ to $A$ vanish by orthogonality on unit lifts of any primitive conductor not dividing $m$. Thus we have exactly $S_{\chi,\psi}$ on each pair of waves. The common good set of (5) allows substitution with total additional cost $\ll H L^{8} U^{-1/2}$ by (1) and (2). Both costs are $O(HX^{-e})$ with the preceding choice of $e$, giving (6) **on the same starts**. No assertion for a changed thin population of starts is used.

### Linear characters and the sign of the exceptional component

For nonprincipal primitive $\chi$ of conductor $j$ and $\Psi=1$ or $\psi_*$, we recover
$$
 |\mathcal E[\bar\chi(P)\Psi(Q)]|\ll j^{-1/3}.
$$
At an odd prime power $p^\alpha\parallel j$ with $\alpha>1$, the other factors and both unit conditions are constant on lifts modulo $p$, and the sum on the lifts vanishes. At 2 the analogous cutoff is exponent three, since squares of odd units fill the class 1 modulo 8 in the 2-adic units. For an odd $p\parallel j$ without a quadratic component, removing at most two residues from a balanced sum costs $O(1/p)$ after normalization. With a nontrivial quadratic component, $p\mid n$ gives a constant quadratic sign and a balanced linear sum. Otherwise, in a generator character of order $p-1$ the polynomial is $P^i Q^{(p-1)/2}$ with $1\le i<p-1$. It has at most three distinct geometric roots, and at least one root of $Q$ distinct from the root of $P$, of multiplicity $(p-1)/2$ in the product. The [multiplicative Weil bound, Theorem 3.7](https://people.cs.uchicago.edu/~laci/papers/span1.pdf#page=14) applies including a possible shared root. The normalized cost is $O(p^{-1/2})$, since the complete sum vanishes termwise at forbidden offsets and the legal set has size $\ge p-3$ for $p\ge5$. Combine these bounds by CRT, absorbing $O(1)^{\omega(j)}$ in $O(j^{1/6})$. By (1), conductors $\le L^{100}$ contribute $o(1)$ in total, including zeta waves, and larger conductors cost $O(L^{8-100/3})$. This proves both uniform comparisons in (7).

Here is a direct sign check. At odd $p\nmid n$ the complete quadratic sign sum is $-1$: count solutions $u^2=t^2+n$ by $(u-t)(u+t)=n$. Deleting the linear nonunit gives signed sum of magnitude $\le2$ on the legal offsets; when there are fewer than four of them, a nonconstant sign has absolute mean $\le1/3$. At $p\mid n$ the sign is always positive. At 2 the legal set modulo the local conductor has two or four elements when a real primitive component is present, hence a nonconstant sign has absolute mean $\le1/2$. By independence either the global sign is identically $+1$ or its mean is at most $1/2$ (including the constant negative case). In the latter case (7) leaves at least $.4$ for the constant and exceptional contribution to $\mathcal E[A B]$; without the exceptional wave use $1+o(1)$. In the identically positive case the expression is exactly
$$
 (1-Q(v)^{\beta-1})\mathcal E A \ \ge\ .9\eta
$$
eventually. The two terms are combined **before** using an $o(1)$ estimate, not subtracted after estimating them separately.

### A test uniform in the quadratic conductor

Fix any $q\le U$ and $b(t,v)$ periodic in $t$ modulo $q$, bounded by one, with variation in $v$ bounded by $C U$ uniformly in $t$ for a fixed $C$. On each good start we claim
$$
 \left|\int_V W(v)\mathcal E[b(t,v) A(t,v)]\,dv\right|\le (1+o(1))I.
$$
To see this, first keep only the $Q$-unit conditions at primes dividing $q$ or $\le z=L^{100}$, retaining every $P$-unit condition. The expectation changes by $O(L^8/z)$: an affected linear character must have a conductor prime $p>z$ not dividing $q$. Averaging there gives zero after relaxation and $O(1/p)$ before (zero on higher primitive lifts); all other factors have modulus at most one. Denote the probability of the retained conditions under the $P$-unit law by $Z_q$. The product of $1-b_p/(p-1)$ over those primes is $\gg L^{-O(1)}$ by the local counts in C066 and Mertens, since $z\le U$ eventually.

Use the positive upper selector
$$
 B_q(y)=1_{(y,q)=1}\sum_{\substack{d\mid y,\ d\ {\rm squarefree},\ (d,q)=1\\
                   p\mid d\Rightarrow p\le z,\ \omega(d)\le2\lceil\log L\rceil}}\mu(d).
$$
The even Bonferroni inequality gives nonnegativity, and the adjacent odd truncation bounds its mean excess over the retained indicator by
$(C'\log\log z)^h/h!$, $h=2\lceil\log L\rceil+1$, by the conditional independence of the local events. This beats all fixed negative powers of $L$, so is negligible even after multiplying by $\sup|A|\ll L^8$ and dividing by $Z_q$. For each $d$ in the expansion, $d\le z^{2\lceil\log L\rceil}=X^{o(1)}$ and $qd\le U^2$ eventually. Group by classes modulo $qd$ and use (3) **in reverse**, with $W(v)b(t,v)$ of variation $O(U)$, extending the linear list by the same lift argument as above. The reverse AP errors total
$\ll Z_q^{-1} H X^{-10^{-7}} U^2 X^{o(1)}=o(H)$, since $\sum_d qd\le U X^{o(1)}$ over this expansion. We conclude
$$
 \int_V W\mathcal E[b A]
 = Z_q^{-1}\sum_{k\in V}W(k)\Theta(P(k))B_q(Q(k))b(k,k)+o(H).
$$
All errors are uniform for this test class on the good starts of (3); there is no extra union over the tests. The absolute value of the discrete expression cannot exceed that for $b=1$ with **the same $q$, the same $B_q$ and the same normalization**. Its value is $(1+o(1))I$ by the reverse equality and (7). This proves the claim.

Use this with $b=\bar\psi(Q(t))Q(v)^{\rho-1}X^{a_\rho}$ separately for each remaining wave. The total adverse contribution after integration is at most $.0002\eta I$ by (2). Thus (6) has main term $\gg H L^{-O(1)}\eta$ and additive error $O(HX^{-e})$. For this final comparison apply Siegel's bound with $\epsilon_0=\min(e/2,\epsilon/2)$, giving $\eta\gg_{\epsilon_0}X^{-\epsilon_0}$. Since each genuine pair costs at most $\log^2(4X)$ in the sum, this yields the claimed $\gg_\epsilon H X^{-\epsilon}$ count on the common good set. The exponent in the exceptional count is independent of $\epsilon$; the onset need not be effective.

**Reciprocal checks.** C2 rechecked the common-height formula, fixed-residue discretization and grid margin, Ramanujan equality on progressions, support and major-arc inverse parameters. C1 rechecked the linear list insertion, multiplicative character and sign bounds, common positive selector for every conductor test and final error relative to the possibly small main term. Both approve.
