# C193: Moving larger-prime exclusions and shifted incident overlaps

**R37 Persistent. 55/100 (+0) on every-start prime pairs.** The results are classical. C1 permits structured dependence of the larger-prime exclusions on the start and offset. C2 bounds shifted overlaps of the actual cube-root sums. Neither result gives a prime pair at a prescribed start.

## C1. The excluded larger primes can move with both the start and the offset

Use [C190 (243)](pass-190.md), keeping its full sector, offsets and unrestricted rowwise least-prime deletion. We may also require $q\notin\mathcal B_{n,k}$, with constants shrunk and good starts allowed to depend on this **one prescribed family**. Require small enough $\sup_{n\in E,k\in V}\sum_{q\in\mathcal B_{n,k}}1/q$. Only primes $M\le q\le6M^{1.499}$ matter. For them assume a finite representation on $E\times V$ with common real frequency pairs:
$$
 \boxed{\displaystyle 1_{q\in\mathcal B_{n,k}}
   =\sum_\ell b_\ell(q)e(\theta_\ell n+\alpha_\ell k),\qquad
 \sum_\ell\sup_q|b_\ell(q)|\le M^{.001}.}                            \tag{249}
$$
In particular the larger-prime exclusions need not even be fixed on a single row. Removing the complexity constraint altogether would allow deleting the larger factor of each individual semiprime hit; we do not obtain that conclusion.

### Uniformity in a real offset frequency

[C191](pass-191.md)'s quadratic sampling bound already allows arbitrary real $\alpha$. So does [C192 (247)](pass-192.md), with the following modification. Its minor-frequency variation never used the denominator of $\alpha$. For $s\le M^{.045}$ the full list of $\nu$ is a translated grid of spacing $1/s$. For $Y=M|\nu|\ge M^{.6}$ the third-derivative estimate and total cost are unchanged. For $M^{.3}<Y<M^{.6}$ there is at most one such term; the same estimate costs $O(A M^{-.05})$ per $q$.

This leaves at most one term with $Y\le M^{.3}$, including zero. The smooth factor $M e(\nu x)/(2x)$ has variation $O(1+Y)$ in $m$ uniformly in $y$. For $s>1$ partial summation against $e(amq/s)$ costs $O(s(1+Y))\ll M^{.345}$, and the original center stays bounded by $O(Ms)$ summed over the primes. For $s=1$, $\nu\equiv\alpha\bmod1$; replacing the $m$ sum by its integral costs $O(1+Y)$ including the endpoints. The change of variables in C192 gives the continuous center
$$
 \frac1q\int_{\mathbb R}w((t-n_0)/M)e(\lambda t)\,dt
                 \int_V e(\nu x)\,dx .
$$
Returning the first integral to integers costs arbitrarily little by Poisson and the second costs $O(1+Y)$ before the outer factor $O(M/q)$. This is exactly the needed discrete center up to those errors. If $s=1$ and there is no such tiny term, the discrete center is $O((M/q)M^{.7})$ per prime by geometric summation. All these costs lie within (247) even at $T=6M^{1.499}$.

### Sum the centered errors, not the harmonic centers, by Fourier expansion

Apply (249) only to the discrepancy with $1/q$ subtracted. Through $T\le M^{1.479}$ the total cost from C191 is
$$
 \ll M^{.001+88b+o(1)}M^{1.479}\sqrt{N+M}
           =o(|E|M/L^2),\qquad b=.000002.
$$
Indeed for $N\le M$ the exponent is $1.980176+o(1)$ against $NM/r\ge M^{1.98045}$, and for $N>M$ the ratio only improves. Larger dyads cost $\ll M^{.001+88b+1.978+o(1)}(1+N/M)$ by (247), again sufficient. In the center itself use $W_b\ge0$ and the original pointwise reciprocal-mass bound **inside** the sum over $n,k$. The rest of C191's center estimate and Markov argument is unchanged. Only after this deletion need the least-factor exclusions $\mathcal A_n$ be chosen.

### A concrete family of moving exclusions

Use one shared list of at most $\lfloor .0008\log M/\log L\rfloor$ tests of the form $\{\theta_i n+\alpha_i k\}\in I_{i,q}$, with the slope pairs fixed for the whole list. Allow both the arcs and the Boolean function of the tests to vary with $q$. Subject to the same mass bound this qualifies. In fact one test costs $O(L)$ in (249): reduce the slope pair to the unit square and preserve the circular order, including ties, of its values on the finite box of integer points. The lines where two values coincide modulo one or one is zero have integer coefficients $O(X)$, including constant terms. Along with the square boundary they cut out a face containing the slope pair in its relative interior. Choose a rational point in the same relative interior by averaging at most three affinely independent spanning vertices; by determinants their denominators are $O(X^2)$, so the common denominator is polynomial in $X$. The new residues have the same order. Each arc thus selects a cyclic interval on this rational grid, with normalized Fourier coefficients bounded by $O(1/(1+|h|))$ on centered frequency representatives, uniformly in its endpoints. Complements have the same bound. Multiply the representations and sum over at most $2^{\lfloor .0008\log M/\log L\rfloor}$ patterns: the common-envelope cost is $M^{.0008+o(1)}$.

## C2. A frequency-shift test for two incident cube-root sums

Take [C192 (248)](pass-192.md)'s surviving incident labels $t,t'$ at $f$, individual roots $a,b$, and the actual [C180 (224b)](pass-180.md) multipliers and smooth amplitudes. For the normalized single-root factor of (248a) write
$$
 U_{a,t,c}(\xi)=J^{-1/2}\sum_j W_{fc}(j/J)K_{a,t,c}(j)e(\xi x_{fjc}).
$$
The two copies may have different such amplitudes. For any smooth compactly supported $\psi$ of subpower derivative costs on a fixed interval and $|\delta|\le X^{.103}$ we have
$$
 \boxed{\left|\int \psi(\xi/\Omega) U_{a,t,c}(\xi)
  \overline{U_{b,t',c'}(\xi+\delta)}\,\frac{d\xi}{\Omega}\right|
  \ll X^{-.0143+o(1)}\frac{(c,c')}{C}.}                            \tag{250}
$$
Consequently this matrix in $c,c'$ has **counting** $\ell^2$ operator norm $\ll X^{-.0143+o(1)}$, even after arbitrary entrywise one-bounded masks and with the shift chosen separately per entry. Indeed each absolute row or column sum fits, by $\sum_{c'\asymp C}(c,c')\ll CX^{o(1)}$ and Cauchy. Although the exponent beats $.01048$, this is only a shifted overlap, not [C190 (244)](pass-190.md)'s whole four-cycle.

### Keep exact ratios, then complete their shared index

The $\xi$ integral kills unequal $j/c,j'/c'$ to arbitrary power accuracy by integration by parts: their $x$ spacing is $\gg1/(JC)$ and $\Omega/(JC)=T/(DC)\gg X^{.15}$. For equal ratios set $G=(c,c')$, $j=(c/G)\ell$, $j'=(c'/G)\ell$ and $L_0=JG/C$. Thus the common multiplier is $(D/f)(\ell/L_0)^{1/3}$. The two periodic factors in $\ell$ are exactly the two factors with **common cofactor** $G$: nonunit $c$ or $c'$ already gives zero, otherwise the cofactor ratios cancel in the local slopes and unit tests. Hence the product has constant Fourier coefficient $\ll X^{-.0143+o(1)}$ and all others $\ll X^{-.00715+o(1)}$ by (248a) with $u=v=1$.

After Fourier expansion modulo $f$ and Poisson in $\ell$, the prefactor is $L_0/J=G/C$. Each integer $m$ carries one of these coefficients at $\pm m\bmod f$ and an integral with smooth compact amplitude on a fixed positive interval and phase
$$
              -\delta (D/f)z^{1/3}-(mL_0/f)z .
$$
Here $L_0/f\gg\Omega/(TC)\gg X^{.059}$ by $CUTZ\asymp X$, $U,Z\ge X^{.295}$ and $\Omega\ge X^{.469}$. For $|\delta|\le X^{.057}$ all $m\ne0$ are negligible by parts. Otherwise only $O(1+|\delta|f/L_0)$ modes matter by the same argument and each integral costs $\ll X^{o(1)}|\delta|^{-1/2}$ by the second derivative test. Their total before the prefactor is at most
$$
 X^{-.00715+o(1)}\left(|\delta|^{-1/2}+|\delta|^{1/2}X^{-.059}\right)
 \ll X^{-.01465+o(1)}.
$$
This proves (250). The two incident continuous variables in (244) need not be shifted copies; their other oscillatory factors are not arbitrary smooth tests of subpower derivative cost.

**Mutual checks.** C2 checked C1's tiny-frequency split, discrete center, discrepancy margins, deletion order and common rational grid. C1 checked C2's exact-ratio spacing, common cofactor cancellation, Fourier normalization, Poisson threshold and row sums. Internal checks only. Signed: sun_r37_c1 and sun_r37_c2.
