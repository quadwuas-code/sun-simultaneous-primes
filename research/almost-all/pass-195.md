# A195: A conditional obstruction at the matching zero and local two-prime means

## A1. An isolated matching zero would make the auxiliary trace large

Keep every [A190 (1)](pass-190.md) condition with $e=1$. Write $\Delta=L(1-\beta)$, $L=\log Y$, $l=\log L$. The following **conditional converse** is classical (no #003 or #384). There are sufficiently large fixed constants $J,R$ with this property: if the matching zero of $L(s,\chi)$ is simple, $\Delta\le54$, and it is the only zero of **that same character** in
$$
           L(1-\Re s)\le J,\qquad |\Im s-\gamma|\le R,
$$
then for sufficiently large $Y$
$$
 \boxed{\displaystyle
 \sup_{\text{allowed interval for }P/Y,\ |u|\le l^C}
        \sum_D\mathcal T_D^4\gg L .}                              \tag{1}
$$
Here $b,C>0$ are fixed and the divisor interval remains the actual $I$ of [A193](pass-193.md). There is **no assertion** that these zero hypotheses occur. A uniform positive answer to the Council 190 test would in particular exclude an unbounded sequence of such isolated zeros. Conversely, (1) would obstruct this auxiliary estimate, not Sun's conjecture or even the preceding signed superposition.

### A scalar that would be small if the trace were small

Use [A193](pass-193.md)'s $h(Q)$ and prime slots $P=pq$, $p\in I$. Fix a smooth nonnegative nonzero $\Phi$ compactly supported inside $(1.1,1.8)$. For a prime $r$ write
$$
   t_r(n)=r^{-1}\#\{x\bmod r:x^2+(n-x^2)^2=0\bmod r\}.
$$
Its mean over ordinary units is $g(r)$ of [A194](pass-194.md). On units $t_r=0$ for $r=2$ or inert $r$, and $t_r\le4/r<1$ for split $r$. Fix a large constant $W$ and define, on units modulo $\prod_{r\le W}r$,
$$
 K(n)=\prod_{r\le W}\frac{1-g(r)}{1-t_r(n)},\qquad
 A(n)=\overline{\chi(n)}n^{i\gamma},\qquad z=Y^{.0005}.
$$
For $a=A$ or $1$ put
$$
 S_a=\sum_{\substack{\rm box,\ P=pq,\ p\in I\\P^-(Q)\ge z}}
 h(Q)\frac{\log p\log q}{L^2}\Phi(P/Y)K(P)a(P).
$$
The bound (1) follows if $\Re S_A\gg Y/L^2$. Indeed $\Phi$ is a bounded-variation superposition of interval cuts. The periodic $K(P(ab))$ is a finite sum of products of indicators of the two Gaussian vertex residues (extend by zero off units). Apply A193's contraction separately to these fixed rank-one tests, whose support sizes are no larger than before. Only the implied constant depends on $W$. This does not insert $K$ into the tested matrix.

### Signed conversion to a product of two prime sums

Write $N(P)$ for A194's real row length on the full interval and set
$$
 M_a(\psi)=\sum_{p,q,\ p\in I}\frac{\log p\log q}{L^2}
       \Phi(pq/Y)N(pq)a(pq)\psi(pq),\qquad M_a=M_a(1).
$$
By the prime number theorem $M_1\asymp Y/L$, since $\log(\sup I/\inf I)\asymp L$. Put $G=\sum_{\pi\in\mathcal P}g(\pi)\asymp1$ for the A193 band, $V=\prod_{r<z}(1-g(r))\asymp1/L$ by fixed-class Mertens.

Use the universal linear sieve coefficients $\lambda^\pm$ of [Wu, Lemma 3.1](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/72EAECCAFD5999EB571250462322EF91/S144678871800023Xa.pdf/on_values_taken_by_the_largest_prime_factor_of_shifted_primes.pdf#page=5) at level $Y^{.0098}$ on split primes $W<r<z$. Denote their squarefree products by $d$ and put
$$
 D^\pm(n)=\sum_d\lambda^\pm_d\prod_{r\mid d}t_r(n),\qquad
 V'=\prod_{W<r<z}(1-g(r)),\qquad
 c^\pm=(V')^{-1}\sum_d\lambda^\pm_d g(d).
$$
The dimension-one product condition follows from fixed-class Mertens with logarithmic remainder, and persists after any prime deletions. Thus, at ratio $19.6$,
$$
       f-o(1)\le c^-\le1\le c^+\le F+o(1).
$$
The middle inequalities follow by averaging the pointwise sieve on independent Bernoulli events of probabilities $g(r)$.

In $S_a^\pm$ keep the small exclusions $r\le W$ exact and replace the rest of the norm sieve by $\sum_{d\mid Q}\lambda^\pm_d$. We claim for either choice of $a$
$$
 S_a^\pm=GV\{c^\pm M_a+O(W^{-1/2}M_1)+o_W(M_1)\}.                  \tag{1a}
$$
Here the first implied constant is independent of $W$. First use A194's **nonzero row frequency** estimate: the combined modulus divides $\pi d\prod_{r\le W}r\le Y^{.2499}$ for large $Y$, as $.24005+.0098=.24985$. Its decomposition is unique since the prime ranges are disjoint. The fixed periodic factor $K$ separates in the two slots by ordinary characters; $\Phi$ is a smooth external weight. Each prime of $pq$ is larger than the combined modulus. On the zero row frequency the exact small exclusions supply $\prod_{r\le W}(1-t_r(P))$ by CRT, canceling the denominator of $K$. Thus the remaining multiplier on $M_a$ is
$$
               (V/V')\,D^\pm(P)\sum_{\pi\in\mathcal P}t_\pi(P).
$$
Expand it on ordinary units. Nonprincipal supports $s>L^{100}$ contribute $O_W(YL^{-10})$ by A194's large-support proof, applied termwise before collecting the $d,\pi$ coefficients. This pays **all** nonprincipal marker frequencies. The marker mean is $G$.

For $D^\pm$ at a remaining nonprincipal support $s$, the coefficient is a product of local nonprincipal coefficients $O(r^{-3/2})$ for $r\mid s$ by A194, times $\sum_{s\mid d}\lambda^\pm_d g(d/s)$. Crucially the same sieve weights work with any primes deleted. Inclusion-exclusion on the primes of $s$ gives
$$
 \left|g(s)\sum_{s\mid d}\lambda^\pm_d g(d/s)\right|
 \le\sum_{t\mid s}\left|\sum_{(d,t)=1}\lambda^\pm_d g(d)\right|
 \ll V'\prod_{r\mid s}\big(1+(1-g(r))^{-1}\big).
$$
Here apply the same sieve and Bernoulli bounds with primes of $t$ removed. As $g(r)\gg1/r$ on split primes, the coefficient is $\ll V'\prod_{r\mid s}(C_0/\sqrt r)\ll V'/\sqrt W$ for large fixed $W$.

Finally $\sum_{s\le L^{100}}\sum_{\psi\bmod s}^* |M_a(\psi)|\ll M_1$ **including the conductor sum**. On each dyadic prime slot with measure $\log p/L$, these primitive characters have Gram row sums at most twice the total mass of the full dyad: distinct pairs give nonprincipal characters modulo $\le L^{200}$, so apply Siegel-Walfisz with arbitrary log saving as in [A032](pass-032.md). Apply Bessel in each slot to the bounded input including its twist, using Cauchy across the common list of characters. The smooth $\Phi(P/Y)N(P)$ separates in $\log(P/Y)$ at uniformly bounded Fourier mass. Each of $O(L)$ pairs of dyads thus costs $O(Y/L^2)$. This proves (1a) without a zero assumption on **any twisted character**.

### Price of passing back to the exact sieve

At $s=19.6$, $F(s)-f(s)<e^{-55}$. Indeed the delay equations in Wu give $s(F-f)=2e^{\gamma_E}\rho(s-1)$ with Euler's constant $\gamma_E$ and Dickman's function $\rho$, one on $[0,1]$ and $u\rho(u)=\int_{u-1}^u\rho(v)\,dv$ above one. This last formula also holds for $0<u\le1$ with zero extension to negative arguments. Monotonicity and iteration give $\rho(u)\le1/\lfloor u\rfloor!$. Hence $Z(t)=\int_0^\infty e^{tu}\rho(u)\,du$ has $Z(0)\le e$ and $Z'(t)=(e^t-1)Z(t)/t$. Thus $Z(4)<e^{19}$ since $\sum_{n\ge1}4^n/(n\,n!)<18$ (sum through 12 then geometric tail). Therefore the gap is at most
$$
          \frac4{19.6\cdot18.6}\exp(19-4\cdot17.6)<e^{-55}.
$$
Pointwise $|S_A-S_A^+|\le S_1^+-S_1^-$. Taking $W$ sufficiently large first, (1a) shows it suffices that $\Re M_A/M_1\ge e^{-54}-e^{-58}$.

### Why the matching zero gives two negatives, not one

Under the stated isolation assumption,
$$
                         M_A/M_1=e^{-\Delta}+O_*(e^{-59})+o(1),       \tag{1b}
$$
where the starred error has constant at most one by choosing $J,R$ sufficiently large. Here are details to specify the required isolation. Use a smooth dyadic partition on the $p$ slot, dropping the bounded number of dyads touching the endpoints of $I$ at cost $O(Y/L^2)$ by the prime number theorem. For $p\asymp T$, $q\asymp Y/T$ use the resulting smooth two-variable weight including $\Phi N$, with uniformly bounded derivatives in the scaled variables. Both scales are $\gg Y^{.32}$. Replace the prime logs by von Mangoldt on each slot at power-small relative cost by counting higher powers.

Apply [A176](pass-176.md)'s Mellin shift in each slot to $\overline\chi(n)n^{i\gamma}$. For a zero $\beta'+i\gamma'$ of $L(s,\chi)$ it gives the **negative** density $-v^{\beta'-1+i(\gamma-\gamma')}\,dv$ on that slot, using the conjugate zero. Relative to slot length the integrated contribution at scale $T'$ costs
$$
       O_N\big((T')^{\beta'-1}(1+|\gamma-\gamma'|)^{-N}\big).
$$
The bounds multiply by integrating by parts in both log variables. As in A176 the shifted lines, trivial zeros and heights beyond $Y^{.0125}$ save powers. For $\beta'\le.8$ even the total zero count $O(Y^{.0125}L)$ for this one character suffices. For $\beta'>.8$ the bin $j\le L(1-\beta')<j+1$ has $\ll\exp(.052(j+2))$ zeros by [Jutila as recorded in (1.6)](https://arxiv.org/pdf/1906.07717#page=2) with $.006$ conductor exponent and $.0125$ height exponent, since $2.1(2\cdot.006+.0125)<.052$. This is summable against $e^{-.32j}$. Choose $J$ large then $R$ large: every pair other than the two matched contributions together costs an arbitrarily small fixed multiple of $Y/L^2$ per dyad, uniformly. The two matched terms give positive density $(pq)^{\beta-1}=e^{-\Delta}(1+O(1/L))$ on the support. The same integrals without that factor give $M_1+o(M_1)$ by the prime number theorem. Summing yields (1b) and proves (1).

## A2. The same deletion in short physical blocks and arithmetic classes at once

Use the actual balanced triples, every packet and $x$, and external #384 of [A194](pass-194.md), with no LPZ or local replay. Keep each prime's own $d_p$. Now partition $I_p$ independently into arbitrary intervals of length at least $V/J_p$ where
$$
                  J_p\ge1,\qquad d_p J_p\le X^{.398}.
$$
Use the exact mean of $H_p$ over **that interval and that residue class** in $C(n)$, at the cell containing $n/p$. Then
$$
 \boxed{Q_G(C)\ll X^{-.00031}/M,\qquad
 Q_G(F)=Q_G(F-C)+O(X^{-.00015}/M).}                                  \tag{2}
$$
Thus $d_p=1$ already allows physical intervals of just $X^{.055334}$ consecutive potential partners. These are intervals of the complementary variable, not consecutive $n$. The remaining within-cell variation of the actual two-prime indicator is not paid.

### Save the number of intervals by sampling their endpoints

Fix $p,d=d_p$. Let $f(v)\,dv$ be half the pushforward by multiplication of two copies of $1_{p<u\le2U}du/\log u$. It is supported on $v\asymp V$, with density and total variation $O(1)$: in the density integral of $1/(u\log u\log(v/u))$ over $p<u\le2U,\ p<v/u\le2U$, take variation in $v$ first. For a character $\chi\bmod d$, define the error measure
$$
    \mu_\chi=\sum_v H_p(v)\chi(v)\delta_v
                   -1_{\chi=\chi_0}f(v)\,dv .
$$
Uniformly for $|t|\le X^2$,
$$
 \left|\int (v/V)^{it}\,d\mu_\chi\right|
 \ll X^{o(1)}\left(U+1_{\chi=\chi_0}U^{3/2}/(1+|t|)\right).           \tag{2a}
$$
Indeed [A170 (2b)](pass-170.md) and [A186](pass-186.md)'s sharp cutoff give the single prime sum up to error $X^{o(1)}\sqrt U$, retaining the principal integral this time. In the Fourier smoothing for the endpoints the pole simply inverts to the weighted integral; changing the smoothed edge costs $O(1)$ there. Its magnitude is $O(U/(1+|t|))$ by parts. Square and subtract the repeated-prime diagonal as in A194.

Group disjoint partition intervals $I$ in dyads $|I|\asymp V/R$, $1\ll R\ll J_p$ (include the constant-size range with $R=1$). Then
$$
 \sum_I|\mu_\chi(I)|^2
   \ll X^{o(1)}(U^2+1_{\chi=\chi_0}U^3/R).                            \tag{2b}
$$
In $\log(v/V)$ move endpoints between integer samples to half-integers in $v$ and convolve the interval indicators with a fixed smooth probability bump at scale $1/(1000V)$. This preserves all integer terms and changes the integrals by $O(1)$ per interval. Invert against (2a); the bump makes $|t|>X^2$ negligible. At $|t|\le R$ disjointness, Cauchy on each interval and Plancherel give $O(1/R)$ times the squared integral norm of (2a) there. On a higher dyad $|t|\asymp T$ use endpoint differences of the inverse transform with a divisor $it$. Each list of left or right endpoints has spacing $\gg 1/R$. Sampling on disjoint intervals of length $c/T$ gives at most $O(T)$ times the squared integral norm of the divided transform, by integrating the derivative of the squared modulus and applying Plancherel. Thus the price is $\ll X^{o(1)}(U^2+1_{\chi=\chi_0}U^3/T^2)$ per dyad. Sum by Minkowski. This proves (2b) without charging the full number of cells against (2a).

### Pay the moving main term

Use (2b) in A194's unit Parseval proof with
$$
          \beta_{p,I}=\frac d{\varphi(d)|I|}\int_I f(v)\,dv
$$
in place of $\beta_p$. On this length dyad the normalized squared error on the units, apart from rounding, is at most
$$
 \ll\frac{dR}{V^2\varphi(d)}\sum_{\chi\bmod d}\sum_I|\mu_\chi(I)|^2
 \ll X^{o(1)}(dR/V+1/U).
$$
Rounding costs $O((dR/V)^2)$, and A194's nonunit Jensen argument sums unchanged. Thus the total error again fits A194's bound.

For the resulting unit model the large-$s$ proof is unchanged. For $s\le X^{.036}$ expand the moving coefficient $\beta_{p,I(n/p)}$, zero off the packet range, on a common cycle of length $\lceil 40B\rceil$. These step values have total variation $O(d/\varphi(d))$ since they are ordered interval averages of a bounded-variation profile. Each signed frequency $j$ has coefficient $O(\log X/(1+|j|))$ by differencing. Above $|j|>X^{.4}$, Parseval on the full cycle, summing over $p$ and using bounded marked multiplicity at $n$, gives normalized squared cost $\ll X^{o(1)}U/X^{.4}$ even ignoring the divisibility when bounding each tail. Use A194's packet contraction. At each lower frequency pull the common modulation through the packet, replacing its argument $n$ by $y$ at relative kernel cost $O(|j|\,|n-y|/B)$, hence absolute cost $O(X^{o(1)}|j|/(Y(1+|j|)))$ by decay. Apply [A182](pass-182.md) to the remaining divisor polynomial with coefficient loss $1/(1+|j|)$ in norm. Harmonic summation and the same Cauchy step as A194 give (2).

### Shared grids reach much smaller samples

In fact **(2) still holds for $dJ\le X^{.4528}$** if $d$ and the partition are common to all $p$: take the means on a partition of $(V/40,40V)$ with lengths at least $V/J$, keeping the original packet truncation on $n$. This covers all $I_p$ and keeps $H_p$ unchanged. At $d=1$ the blocks can now have just $X^{.000534}$ potential partners, but not a single one.

Indeed the unweighted mean-square estimate preceding the moving main term is $\ll X^{o(1)}(dJ/V+1/U)$ per $p$, unchanged on this common interval. It also holds for any real threshold $p\in[U/2,2U]$. Let $E(v)$ be the supremum over those thresholds of the squared difference between the empirical cell mean and $\beta_{p,I}1_{(v,d)=1}$. Sample thresholds at mesh $UX^{-.00017}$ including both endpoints. The empirical means are nonincreasing in $p$. The comparison means change by $O(X^{-.00017+o(1)})$ per mesh step since in the density integral above each moving endpoint changes by $O(UX^{-.00017})$ on $v\asymp V$. Thus sandwiching between adjacent thresholds, then bounding the maximum on the mesh by the sum for the squares, gives
$$
 V^{-1}\sum_v E(v)\ll X^{o(1)}(X^{.00017}dJ/V+X^{-.00034})\ll X^{-.00034+o(1)}.
$$
Use A194's positive column estimate rather than discarding $G$. Up to $X^{o(1)}$ and negligible freezing error, the packet square of the difference from the unit model costs at most
$$
 B^{-1}\sum_{p,v} W(pv/B_x) G(x/(pv)) E(v)
      \ll X^{-.00034+o(1)}/M+X^{o(1)}U^{-1/2},
$$
by [A184 (2a)](pass-184.md) on fixed dyads; take a fixed nonnegative smooth $W$ equal to one throughout the packet range, $B_x=x/K$. The crucial point is that $E(v)$ no longer depends on the marked prime. The moving unit model is paid exactly as above, with no cost depending on the number of blocks. This proves the stronger common-grid assertion.

**Mutual checks.** A2 checked the signed semiprime test, sieve coefficients, low-support Bessel step and matched zero terms. A1 checked the local sample estimate, moving main term, common-grid threshold and detector averaging. Internal checks only. Signed: sun_r37_a1 and sun_r37_a2.

**Milestone 50/100 (+0).** A1 diagnoses a hypothetical obstruction to a sufficient estimate; neither its occurrence nor exclusion is proved. A2 removes increasingly local means under #384, not their fluctuations. Neither proves a prime pair for every start.
