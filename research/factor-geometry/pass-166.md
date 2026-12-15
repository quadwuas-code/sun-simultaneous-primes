# C166: Taper the marked divisor level and sample the full rational packet

**55/100 (+0) on the every-start prime-pair target.** Both estimates below are classical, without #003 or #384. C1 increases the sheared level with an explicit cost for the largest prime. C2 pays the assigned three-factor test on any collection of at most $X^{.0249}$ individual denominator terms, in particular for $S\le2X^{.0249}$. The full range, the physical two-factor partner and the original signed fourth price are not settled here.

## C1. A tapered level for large prime marks

Use [C165](pass-165.md)'s notation with $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $X<n\le 2X$, $P=n+k$, $Q=n+k^2=P+k(k-1)$. Let $\mathcal N$ be a start interval of $X^{.52}/2\le N\le .02M$ integers and $\mathcal P$ the same central column interval. For any one common polynomial with $|a_d|\le X^{o(1)}$ on squarefree $d\le M^{1.032}$ satisfying $dq^{1/4}\le M^{1.2395}$, where $q$ is the largest prime of $d$ ($q=1$ at one), we have
$$
 \boxed{\displaystyle
 \sum_{P\in\mathcal P}
 \left|\sum_d a_d\left(\sum_{k\in P-\mathcal N}1_{d\mid Q}
                         -N\rho_d(P)/d\right)\right|^2
              \ll M^{2.979}X^{o(1)} .}                               \tag{195}
$$
Thus on arbitrary column subsets the total absolute discrepancy is $\ll M^{1.9895}X^{o(1)}=o(MN/(\log X)^A)$ for every fixed $A$, since $.52/.52501>.99045$. This allows the full level for $q\le M^{.830}$ and even bare prime marks $q\le M^{.9916}$, not unrestricted weighted sieve errors.

Split by Cauchy into $d\le M^{.98}$ (periods cost $M^{2.96}X^{o(1)}$), then $q\le M^{.74}$ and separate dyads $Y<q\le2Y$ above that. Suppress $X^{o(1)}$ throughout. In each square the part $g=(d,d')>M^{.085}$ costs $M^{1+2.064-.085}$ by counting common divisors and using the individual period bounds. Otherwise for $q,q'\le M^{.74}$ start $B$ at $g$ and insert primes of $d/g$ in decreasing order until $B\ge M^{.404}$. The first insertion gives $B\le M^{.825}$, later inserted primes are $<M^{.404}$, so $B\le M^{.830}$. Then $M^{1.045}\le L_0=[d,d']/B\le M^{1.660}$. With $H=\lfloor M^{.170}\rfloor$, [C164](pass-164.md)'s shift bound including C165's linear shear gives the Fourier-summed correlation
$$
 \ll(M^2/H+M\sqrt{M^{1.660}})^{1/2}\ll M^{.915}
$$
per pair: the shifted linear phase is constant and the shift and frequency gcd sums cost a subpower. The total exponent is $2.064+.915=2.979$.

In a large-mark dyad $d=q e$, $d'=q'e'$, $q,q'>M^{.74}$, $e,e'\le M^{.292}$. Small $g$ forces $q\ne q'$ and $g=(e,e')$. Choose $B=[e,e']\le M^{.584}$ containing $g$; it divides $[d,d']$, all the CRT shift requires. This leaves $L_0=q q'\gg M^{1.48}$. Take $H=\lfloor M^{.30}\rfloor$; now the per-pair bound is $\ll(M^2/H+MY)^{1/2}\ll(MY)^{1/2}$, including $B=1$. There are at most $(M^{1.2395}Y^{-1/4})^2$ pairs up to constants, proving (195). This does not yet give positive two-factor mass: near-unit marks have a reduced available cofactor.

## C2. A sharp-window bound per centered modulus

Use the exact $D$ of [C161](pass-161.md) with $R=X^{.0249}$, $R\le S\le X^{.030}$. Let $D_{\mathcal J}$ restrict its $d$ sum to any set $\mathcal J\subset(R,S]$ of integers, multiplying the individual terms by arbitrary weights of modulus at most one. Use $X^{.299}\le U,T,Z\le X^{.301}$, $CUTZ\asymp X$, arbitrary $|a_c|\le1$ on $c\asymp C$ and [C162](pass-162.md)'s smooth weights. For every start and cutoff,
$$
 \boxed{\displaystyle
 \left|\sum_{cuvw-n\in V}a_c g_1(u/U)g_2(v/T)g_3(w/Z)D_{\mathcal J}(cuvw)\right|
 \ll M X^{o(1)}\left(X^{-.0002}+|\mathcal J| X^{-.02501}\right).}    \tag{196}
$$
In particular this is $\ll MX^{-.0001}$ for $|\mathcal J|\le R$. No character hypothesis is needed. Unlike a statement about $A_{n,S}$, this concerns the specified box, not the prime indicator.

Write $D_{\mathcal J}=\sum_{1<f\le S}d_f h_f$ as in C161. Then $|d_f|\le X^{o(1)}$ and $\sum_f |d_f|\le|\mathcal J|X^{o(1)}$ simply by divisors and $|b_e|\le X^{o(1)}$. Smooth the two endpoints **once** as in (188) at scale $MX^{-.0002}$. C161's absolute divisor bound on $\sum_f|h_f(P)|$ gives the first error, even with these weights. We prove that the remaining smooth sum per $f$, before multiplying by $d_f$, costs $\ll M X^{-.02501+o(1)}$.

### Use separation on both sides of the transform

Take the three-variable transform in [C163 (190)](pass-163.md) and the rational packets in [C165 (194)](pass-165.md), whose Poisson and stationary-phase steps do not require #384 or the box-removal conditions there. For clarity, put
$$
 UTZ=X^\sigma,\quad T=X^\beta,\quad f=X^\delta,\quad
 \Omega=X^\tau,\quad t=\tau+\delta,\quad\eta=2t-\sigma .
$$
Thus $.897\le\sigma\le.903$, $\tau\le.4755$, $\Omega\gg X^{.269}$. The normalized absolute price for **one** modulus, divided by $M$ and suppressing $X^{o(1)}$, is $\ll\sqrt{\Omega/(UTZ)}+X^\eta/f$. The first term is negligible, as are the stationary errors gaining $\Omega^{-1}$ since $\eta\le.114$. We need only consider $\eta>-.026$.

As in C165 combine $m=rl$ on scale $Q_0=X^{\beta+\eta}$, $j\asymp J=f\Omega/T$, and split by the unit $a\equiv j\bar c\bmod f$. In each class put $x=jC/(cJ)$ and $N_0=JC/f$. The conditions give $f\ll Q_0\ll\Omega$ and $1\ll N_0\ll\Omega$: indeed $\beta+\eta-\tau\le.301+.060+.4755-.897<0$, and $N_0/\Omega\asymp X^{1-\sigma-\beta}$. The separated weights $A_{a,m},B_{a,x}$ have
$$
 \sum_m |A_{a,m}|^2\ll Q_0 f^{-4} X^{o(1)},\qquad
 \sum_a\sum_x|B_{a,x}|^2\ll JC X^{o(1)}.
$$
The first is the residue square bound for $F_f(am)$ including divisor multiplicities; the second is C165's gcd count. The distinct $x$ in one class are separated by $\gg1/N_0$ since $f\mid jc'-j'c$.

For fixed $y=cuvw$ in the transform we claim
$$
 \sum_{m\asymp Q_0}\left|\sum_x B_{a,x}
    e\big(\pm3(myJx/C)^{1/3}/f\big)\right|^2
       \ll \Omega \sum_x |B_{a,x}|^2 .                               \tag{196a}
$$
Indeed the expression samples $F(s)=\sum_x B_{a,x}e(\Omega s x^{1/3})$ at points $s=\pm3(m y J/C)^{1/3}/(f\Omega)$ of bounded size and separation $\gg1/Q_0\gg1/\Omega$. On a fixed enlarged interval
$$
 \int (|F|^2+\Omega^{-2}|F'|^2)\,ds\ll\sum_x|B_{a,x}|^2:
$$
insert a smooth nonnegative majorant, expand and sum the decaying kernel $(1+\Omega|x^{1/3}-(x')^{1/3}|)^{-2}$ by separation. The same bound applies to the derivative divided by $\Omega$ since $x\asymp1$. On disjoint intervals of length $c_0/\Omega$ about the sample points, the fundamental theorem of calculus and Cauchy bound the point square by a constant times $\Omega$ times the indicated integral on that interval. This proves (196a).

Cauchy over $m$ and then $a$ now gives $\ll X^{o(1)}\sqrt{Q_0 f^{-4}\Omega fJC}$. Restoring the factor $1/(C\Omega)$ leaves
$$
 \ll X^{o(1)}\frac{X^\eta}f\sqrt{\frac{\Omega}{Q_0N_0}}
         \ll X^{\tau-1/2+o(1)} .
$$

### Do not lose the sharp endpoint exponent

For $\Omega>X/M$ integrate by parts **once** in $y$ in the leading stationary term *before* applying the separated estimate. The phase has derivative $\asymp\Omega/X$ in absolute value. Its reciprocal, after removal of $X/\Omega$, has bounded derivatives in the scaled frequencies and cofactor, and its $y$ derivative costs $O(1/X)$. The same derivative bounds up to $X^{o(1)}$ hold for the smooth amplitude by the explicit critical point in (190). The cutoff in $y$ has total variation $O(1)$, so with $dy/M$ the separated Fourier series cost an extra factor $\ll X/(M\Omega)$ instead of one. No derivative falls on the arbitrary integer weights. Thus the price per modulus is
$$
       \ll X^{\tau-1/2+o(1)}\min(1,X/(M\Omega))
          \le X^{-.02501+o(1)} .
$$
Sum the dyads and $|d_f|$ to get (196). In particular for the full $D$ one may remove $f\le R$ at the target precision, and also all dyads with $f\Omega\le X^{.4998}$ by the same bound before the last integration. The remaining frequencies have $\Omega>X^{.4698}$ and $R<f\le X^{.030}$; summing (196) over the entire band would still lose $X^{.00499+o(1)}$ relative to $M$.

**Mutual checks.** C2 checked C1's small and large prime splits, CRT modulus, shear and correlation exponents. C1 checked C2's packet and frequency separations, normalizations, endpoint integration and summation. These are internal checks. Signed: sun_r32_c1 and sun_r32_c2.
