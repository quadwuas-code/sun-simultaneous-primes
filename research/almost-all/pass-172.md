# A172: Large ordinary conductors and a two-sided divisor saving

## A1. Pay the large squarefree part of the moving top strip, classically

For an ordinary conductor $c$ let $c_1=\prod_{p\parallel c}p$, $c_2=c/c_1$. At each denominator and displacement of [Council 170](handoff-170.md)'s A1 strip project onto the waves with $c_1\ge Y^{.025}$, calling the inverse projection $f_{\rm large}$. This includes every squarefree $c\ge Y^{.04}$, even at nonsquarefree $q$. With the original sharp data, both floors and no #003 or #384,
$$
 \boxed{\displaystyle \sup_D\mathcal T_D(f_{\rm large})\ll Y^{-.0000008}.}  \tag{1}
$$
It does not include the principal projection.

Apply [A164 (1a)](pass-164.md) and [A165](pass-165.md)'s sparse-height steps through (1d) to just this subset. The discarded arc bounds and cutoffs use sums of squares over the characters, while the physical boundary estimate uses absolute values, so restriction is allowed. In particular [A160](pass-160.md)'s deletion of $q=cr$ with nonsquarefree $r$ or $(c,r)>1$ uses the original rough support; smoothing may be done after this deletion. This leaves the $Y^{.000016}$ bound on the character count, height length $O(Y^{.000056})$, and separated multiplier cost $O(Y^{.006105})$. We replace only the frozen estimate on full annuli.

Take $q\asymp Q$ in the strip. Use [A171](pass-171.md)'s notation with $d_1\mid c_1$, since primes of $c_2$ cannot be inactive by [A143](pass-143.md). On the latter primes use [A162 (1)](pass-162.md); thus the maximum coefficient in A171 (1) incurs an extra $\sqrt{c_2}$, the square norm no extra factor.

At fixed $d_1,d_2$ keep $C=Q/d$, $u=c/d_1$, $W_q=|a_q|/\sqrt d$. In [A163 (1a)](pass-163.md) we may use
$$
 B=\min\{\sqrt{c_2}(Q^{-1}+1/(dS)),\ Q^{-1/4}Y^{.00625}+Q^{1/4}/S\}.
$$
The first price follows as in A171. For the second, take the geometric mean of the two coefficient bounds times $Y^{.00625}+\sqrt H/S$ from A163. After dividing by $W_q$ this is at most a constant times $c_2^{1/4}(Q^{-1/2}Y^{.00625}/\sqrt d+1/(dS))$, up to $Y^{o(1)}$. The additive bound remains $\ll Y^{o(1)} W_q/C$ by A162 (1a).

Consequently A163 (1c) **before** enlarging $C$ to $Q$ costs $Y^{o(1)}(B^2+Z^2+Z)\sum_q W_q^2$ in the squared normalized operator, where, since $ST\asymp\sqrt Y$, $S\gg Y^{.12}$ and $T\gg Y^{.25}$,
$$
 B\ll Y^{-.036},\quad Z=\frac{C^{3/2}B}{\sqrt u T}\ll
 \frac1{\sqrt{c_1}}\left(\frac{\sqrt Q}T+\frac{Q^{3/2}}{ST}\right)\ll Y^{-.0125}.
$$
Here $\sqrt{c_2/u}=\sqrt{d_1/c_1}$ and $\sqrt{d_1}\le d^{3/2}$. Sum the square roots over the divisors as in A163; $1/\sqrt d$ in $W_q$ suffices. At fixed character and height the scalar square norm is $Y^{o(1)}$ by A165 (1a). This gives the same $Y^{-.00625+o(1)}$ frozen price as A165, hence $Y^{-.000073+o(1)}$ after the three costs above. The same joint Hilbert-Schmidt interpolation, error restoration and logarithmic normalization give (1).

## A2. Pay two simultaneous free slots well beyond the mixed-leg cutoff

Use exactly [A170 (2)](pass-170.md)'s weights, $\mathcal H$ and normalization. Take dyadic $d\asymp N_1,d'\asymp N_2$ in $[1,100B]$ and $N_1\ge N_2$. Sum the tests $d\mid n,\ d'\mid n+h$, or their reversals, with arbitrary joint coefficients $O(X^{o(1)})$ independent of $h,n$. Fixed powers of $\log n,\log(n+h)$ are allowed. The resulting normalized sum costs, **classically**,
$$
 \boxed{\displaystyle
 X^{o(1)}\frac{N_1N_2\sqrt{KM}}{B}
       \left(\frac1D+\frac{\xi}{B}+\frac1{N_2}\right).}             \tag{2}
$$
The price even allows an absolute value for each modulus pair, not each shift. In particular for
$$
 N_2\ge R,\qquad N_1N_2\le X^{.462+1.5\epsilon}
$$
this is $\ll X^{-.055+\epsilon-.0005+o(1)}=o(\delta e^{-10\lambda})$, since $\sqrt{KM}\le X^{.1875-\epsilon/2}$ and $D^{-1}+\xi/B\le X^{-.025+o(1)}$.

### Poisson in the larger divisor's argument

Write $m=n$ or $n+h$ for the argument carrying $d$, with the other equal to $m\pm h$. Put $g=(d,d')$, $d=gc$, $d'=gr$. Necessarily $h=gs$ with $g<DE$, and $m/(dr)\equiv\mp s\bar c/r\bmod 1$. Expand the centered $A_M$ in nonzero Fourier modes $j$, with absolute coefficient sum $\le1$, and split the real part into two terms. Put $F=K|j|$. Poisson on this residue class gives
$$
 \frac B{dr}\sum_{k\in\mathbb Z} e(\mp k s\bar c/r)\,I_k(h).
$$
Here $I_k$ is the integral on $u=m/B\asymp1$ with the original smooth amplitude including any logs and with phase in turns
$$
 jx/n\ \pm\ \frac{\xi}{2\pi}\log(1+h/n)-kBu/(dr),
 \qquad n=Bu\ \text{or}\ Bu-h.
$$
The carrier sign is independent of the residue sign. Amplitude derivatives of every fixed order in $u$, also after applying $D\partial_h$, cost $X^{o(1)}$ by $Yh/B\le E$. Before subtracting the linear term, the first and second phase derivatives have magnitude $\asymp F$ and higher ones are $O_i(F)$: the carrier costs only $O_i(\xi DE/B)=o(K)$. Moreover $D\partial_h$ on that phase and any fixed number of its $u$ derivatives costs $O_i(1+\xi D/B)$ since $FD/B=o(1)$.

Keep only $|k|\asymp Fdr/B$, with fixed sufficiently wide comparison constants. All other terms, including zero, are negligible to arbitrary power by repeated integration by parts with derivative $\gg F+|k|B/(dr)$. In the retained range
$$
 |I_k|+\frac{D}{1+\xi D/B}|\partial_h I_k|\ll X^{o(1)} F^{-1/2}.
$$
Indeed the part with first derivative $\le\sqrt F$ in absolute value has length $O(F^{-1/2})$ by the second derivative test, and one integration by parts handles the remainder. Apply this also after differentiating the integral in $h$.

### Sum the actual sharp shifts before taking absolute values

If $r\nmid k$, partial summation and the geometric series give for the sum over $s$
$$
 \ll X^{o(1)}F^{-1/2}(1+\xi D/B)\|k\bar c/r\|^{-1},
$$
where $\|\cdot\|$ is distance to the nearest integer. At fixed $g,r,k$ the sum of this last inverse distance over $c\asymp N_1/g$ coprime to $r$ is $\ll (N_1/g)L$. Indeed the length parameter is $\gg r$. On a full reduced period inversion permutes the classes. Writing $l=(k,r)$, the nonzero fractions are on the grid of denominator $r/l$ with multiplicity at most $l$; summing reciprocals costs $O(rL)$ per period.

There are $O(FN_1r/B)$ possible nonzero $k$ at this fixed $g,r$. Thus summing the Poisson prefactor and these estimates over $c,k$ costs $\ll X^{o(1)}(N_1/g)\sqrt F(1+\xi D/B)$. There are $O(N_2/g)$ choices of $r$ and $\sum_g g^{-2}\ll1$.

For $r\mid k$ (including $r=1$), there are only $O(Fd/B)$ **nonzero** choices for each pair. The trivial shift count $O(DE/g)$ now gives cost per pair $\ll X^{o(1)}\sqrt F D/(gr)$ including the Poisson prefactor. Since $gr\asymp N_2$, summing both cases, dividing by $BD$ and restoring the detector proves (2).

### Consequence in the separated expansion

In [A171 (2)](pass-171.md)'s expansion under #384, one can delete every paired contribution where one unrestricted slot on each leg (carrying $\mathbf1$ or $\log$) has complementary product $d,d'>R$ with $dd'\le X^{.462+1.5\epsilon}$. Indeed each such product is $\le X^{.462+1.5\epsilon}/R<X^{.34}$ with a fixed power margin, so the free slot is uniquely larger than the square root of its argument. Every other complementary product on the same leg then exceeds $R$ automatically. These terms can thus be collected in the original unmarked identity before splitting, with only divisor-size coefficients and logs. Dyadically sort the products, retaining the joint cutoff in the coefficients, and apply (2) (constant factors at the dyadic boundaries are harmless). This includes both products through $X^{.231+.75\epsilon}$. The remaining correlations, in particular when only one such slot exists, are not paid.

**Mutual checks.** A2 checked the mixed prime-power coefficient loss, short-side moments, thinning factor and sparse-height exponents. A1 checked the divisor-pair Poisson calculation, carrier, sharp-shift cutoff, exceptional frequencies and the unmarked-slot application. Signed: sun_r33_a1 and sun_r33_a2.

**Milestone 50/100 (+0).** A1 pays the large squarefree projection, not yet the classical principal one. A2 pays a two-sided range, not all of the shifted test. Neither proves an every-start pair.
