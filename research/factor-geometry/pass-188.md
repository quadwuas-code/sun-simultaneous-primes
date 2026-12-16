# C188: A shared-root completion and simultaneous pair exclusions

**R36 Persistent. 55/100 (+0) on every-start prime pairs.** Both estimates are classical. C1 gives a new pair lemma for the sieve; its costs must still be summed there. C2 excludes large joint arithmetic or lattice distortions from the residual signed kernel, not the entire kernel.

## C1. Complete on the same root, then reciprocate on a short frequency

Here is a classical pair estimate for the next sieve step. Use [C181](pass-181.md)'s class $n=a+rj$, $r\le M^{.01}$, $M^{.98045}\le J\le M/r$. Let $f,s,t$ be squarefree positive integers, $(fst,r)=1$, $(f,st)=1$, $s,t$ odd. Suppose
$$
 f\le M^{.98},\qquad s,t\le M^{.25}.
$$
Fix any integer $\ell$, put $v=rf\ell$, $Q(n,P)=n+(P-n)^2$, and let $q=f[s,t]$, $h=(s,t)$, $R=h/(h,\ell)$. Use smooth weights $W_1(j),W_2(P)$ supported on intervals of lengths $O(J),O(M)$ with arbitrary centers, bounded by one and with derivatives of order $k$ bounded by $O_k((M^\eta/J)^k),O_k((M^\eta/M)^k)$ respectively, $\eta=.00001$. Then
$$
 \boxed{\displaystyle
 \sum_{j,P} W_1(j) W_2(P)
    1_{fs\mid Q(n,P)}1_{ft\mid Q(n+v,P)}
 =\frac{\int W_1\int W_2}{qR}
      +O\left(M^{6\eta+o(1)}\frac M{\sqrt J}\right).}             \tag{239}
$$
There is no primality mask **inside** this pair sum. In a column Cauchy step it is crucial to keep the residue of $n$ at $f$ as part of the column label. The resulting pair uses exactly the translate $v$ above. This is not a statement for independent rows.

### The two labels at nonshared primes have identical column maps

At a prime of $f$ the two equations are identical. At a prime of $h$ they are identical if it divides $\ell$, and otherwise subtraction gives $2(P-n)=1+v$ locally, determining exactly one point. These latter primes form $R$. On every remaining prime choose $z=P-n$ if the first congruence is imposed there, $z=P-n-v$ otherwise. Then, writing $\nu$ for zero in the first case and $v$ in the second,
$$
     n=-z^2-\nu,\qquad P=z-z^2
$$
locally, with one parameter per solution. In particular the column polynomial is **the same** on both sides. Thus the number of solutions modulo $q$ is $q/R$.

Poisson summation on the two residue grids has prefactor $JM/q^2$ after normalizing the Fourier transforms by the two lengths, with complete coefficient
$$
        \sum_{\text{solutions}\bmod q} e_q(mj+uP),\qquad e_q(y)=e(y/q).
$$
Zero frequency gives the main term. By parts, up to arbitrary power saving take
$$
 |m|\le H=M^{2\eta}q/J,\quad |u|\le U=M^{2\eta}q/M,\qquad A=m+ru,\quad |A|\le2H.
$$
Translations of the weights contribute just linear phases. After removing these, the normalized transforms are bounded, and at fixed $A$ their product as a function of $u$ has total variation $O(M^{2\eta})$ on the retained interval by differentiation, using $rJ\le M$. If $A=0$, every odd prime of $f$ must divide $u$ by linear orthogonality. Since $U<f/2$, only the zero frequency survives.

### The effective quadratic denominator

For nonzero $A$ write $\kappa=(q,2)$, $g=(A,q/(\kappa R))$, $q_1=q/(\kappa Rg)$, $A=g a_1$. The primes of $g$ force $g\mid u$, so $u=g u_1$ and $m=g(a_1-ru_1)$. At the primes of $R$ the point is fixed, and at two there are at most two points; these give a bounded sum of linear phases. The primes of $g$ contribute $g$. At $q_1$ the coefficient of $z^2$ is $-a_1\overline{r\kappa R}$ and that of $z$ is $u_1\overline{\kappa R}$, the bar denoting inversion modulo $q_1$. Completing the square leaves size $g\sqrt{q_1}$ overall, apart from the bounded multiplicity, and up to constant and linear phases the factor
$$
       e_{q_1}(r\overline{4a_1\kappa R}\,u_1^2)
        =e_{4a_1\kappa R}(-r\overline{q_1}\,u_1^2)
             e\left(\frac{r u_1^2}{4a_1\kappa R q_1}\right).
$$
The identity is additive reciprocity, valid also with signed denominators and trivial factors. The last phase has bounded variation since $r U^2/(|A|q)\ll M^{4\eta}r q/M^2=o(1)$. The rational quadratic has reduced denominator between $|a_1|/r$ and $8|a_1|R$. On any subinterval of $|u_1|\le U/g$, its sum with any linear phase costs
$$
      M^{o(1)}\left((U/g)\sqrt{r/|a_1|}+\sqrt{|a_1|R}\right).
$$
Indeed complete a reduced quadratic of denominator $b$ by its $b$ Fourier modes. Each coefficient is $O(b^{-1/2})$ by squaring and orthogonality, and the geometric sums with the linear shift cost $O(U/g+b\log(2b))$ in total.

By partial summation multiply by $O(M^{2\eta})$. Sum first over $1\le|a_1|\le2H/g$, then over $g\mid q$, using $g\sqrt{q_1}\le\sqrt{gq/R}$. Including Poisson normalization the nonzero cost is
$$
   \ll M^{2\eta+o(1)}\frac{JM}{q^{3/2}}
       \left(U\sqrt{rH}+H^{3/2}\right)
   \ll M^{5\eta+o(1)}\left(\sqrt{rJ}+M/\sqrt J\right).
$$
This proves (239). The centered zero frequencies and the cost of summing the actual sieve moduli must still be handled separately.

## C2. A joint exclusion on modulus pairs, cofactor pairs and lattice distortion

Return to the unrestricted-mask [C186](pass-186.md) estimate in the whole assigned box through $X^{.027}$. Use its $k_*=.0498$, bin width and smoothing. On the distinct dyad of [C180 (224d)](pass-180.md) put
$$
 \rho=.0498+d+3\tau-(3\sigma+b)/2+1.5e+2\min(0,.47499-\tau),
 \quad \gamma=.00262,\quad g=\max(.003,\rho+.000205-\gamma),\quad S_0=X^g.
$$
Let $B_*$ be [C184](pass-184.md)'s maximum distortion over **all** divisor sublattices of the two periods, including the 1 in its definition. Then in the squared price we may discard the whole region
$$
  \boxed{\displaystyle (f,f')(c,c')B_*\ge X^\gamma.} \tag{240}
$$
We may also discard *any* set of $(f,f',c,c')$ of relative size $\ll X^{-2\gamma}$ in the full dyad. Each deletion costs $\ll X^{-.000205+o(1)}$ in the normalized square. Neither deletion may depend on $j,j'$. These are estimates on the actual transformed comparison, not a no-divisor filter on the smooth slots.

### The strip estimate before the cofactor mean

As in C186, use $e\le 2d-.0498+o(1)$, now with no additional determinant restriction. Then $g<.03078$, $J\eta\gg X^{.059}$, $D\eta\ll X^{-.083}$, $r/2-2g>.090$, $C^2\eta/S_0^2\gg X^{.054}$ and $C/S_0^2\gg X^{.053}$. The three C184 margins exceed $.0301,.00021,.00312$ respectively. Check all slot endpoints, $d\in\{.0249,.027\}$, $\tau\in\{.469,.47499,.47511\}$, $e\in\{0,2d-.0498\}$ and both affine branches for $g$.

After removing the scale $X^{\rho+o(1)}$ in the normalized square, the absolute price per pair before taking the four-index mean is at most
$$
                  X^{o(1)}\,\min(S_0,B_*)/S_0 .
$$
Indeed [C184](pass-184.md)'s proof before averaging loses at most $B_*^4$ on the fourth power when the original dual shortest length is $\ge\sqrt{N_*}/S_0$. Otherwise $B_*\ge S_0$ from the sublattice with divisors $1,1$, and the trivial strip count applies. The gcd exclusion in [C179](pass-179.md) was used for the **mean**, not the individual retained-pair lattice estimate. The stationary error fits by the same trivial count and $S_0\le\Lambda$. The bound is uniform in the labels $t,t'$; their multiplicity $O(H_0)$ per modulus pair, including any common primes, is already in the scale.

### A tail estimate that keeps both gcds

Write $B=\min(S_0,B_*)$. Use averages relative to all integers in the relevant dyads, zeroing excluded terms. At fixed $f,f'$ and a dyad $(c,c')\asymp G$ with $G\le S_0^2$, C184's short-dual event gives
$$
     \mathbb E_{c,c'}1_G B^2
        \ll X^{o(1)}\left(G^{-1}+G/(C^2\eta)\right).
$$
Indeed sum its $t^2/G+t^2G/(C^2\eta)$ estimate on dyadic $t$ down to $1/S_0$ and include the trivial proportion $O(1/G)$. For $(c,c')>S_0^2$ use $B\le S_0$, costing $O(1)$ in the second moment and $O(1/S_0)$ in the first. In particular $\mathbb E B^2\ll X^{o(1)}$; this already proves the arbitrary sparse deletion by Cauchy.

For (240) put $(f,f')\asymp F$, costing $O(1/F)$ in the modulus-pair mean. If $G\le S_0^2$ and $FG\ge X^\gamma$, Cauchy on this cofactor dyad gives a combined first moment at most
$$
      X^{o(1)}F^{-1}\left(G^{-1}+(C^2\eta)^{-1/2}\right)
          \ll X^{-\gamma+o(1)} .
$$
If $FG<X^\gamma$, (240) implies $B\gg X^\gamma/(FG)$ since $S_0\ge X^\gamma$. The second moment then gives $O(X^{-\gamma+o(1)}(1+G^2/(C^2\eta)))$, sufficient since $G<X^\gamma$. The larger gcd tail costs $O(1/S_0)$ as above. Restoring $X^\rho/S_0$ proves (240). Together with C186 one still has to control the signed contribution of large determinants on the remaining, arithmetically separated pairs.

**Mutual checks.** C2 checked the common parametrization, zero line, complete square, reciprocity and summation in the frequency difference. C1 checked the three strip margins, shortest-length truncation, both gcd dyads and sparse deletion. Internal only. Signed: sun_r36_c1 and sun_r36_c2.
