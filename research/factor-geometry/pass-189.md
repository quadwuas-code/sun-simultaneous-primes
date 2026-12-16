# C189: Common half-power offsets and uniform row energy

**R36 Persistent. 55/100 (+0) on every-start prime pairs.** C1 reaches common offsets for both long almost-prime counts. C2 bounds every row and column of the residual matrix in mean square. Both estimates are classical, not proofs for every start.

## C1. One population above the half-power threshold

Keep [C185 (233)](pass-185.md)'s first-line setup, including every class $a\bmod r$, $r\le M^{.01}$, and even its intersections of at most $\lfloor .01K/\log L\rfloor$ real-slope arc tests with $|E|\ge(N/r)e^{-.38K}$. Classically
$$
 \boxed{\displaystyle
       \#\{n\in E:H_{2,.501}(n)\ge c S(n)M/L^2\}\gg |E|.}           \tag{241}
$$
In particular the very same offsets meet $H_{3,.49}$ now. Here $n+k$ is prime and $n+k^2$ is squarefree with at most two prime factors, every one $\ge M^{.501}$. All such quadratic values could still be semiprimes. We prove no lower bound at a specified start.

### Price the tails after keeping the physical residue in the column label

In [C181 (225)](pass-181.md)'s single-piece notation take $A(n)=e(\theta n)$, and retain its arbitrary shared bounded column mask $B$. We claim its total error $\ll MJ e^{-.4K}$ for **all** squarefree $(d,rW)=1$ admitting
$$
       d=e s,\qquad e\le E_0=M^{.9799},\qquad s\le T=M^{.2446}.
$$
Assign just one such factorization to each $d$. Write
$$
     T_d-T_1/d=(T_d-T_e/s)+(T_e-T_1/e)/s.
$$
The second part satisfies C181 even summed in $s$: the harmonic cost $\sum_{s\le T}3^{\omega(s)}/s$ is only a power of $L$. To retain precisely $.4$ in the final exponent, on $e\le E_0$ use C181's proof directly: its two small denominators save $.45K$ up to log factors; for any larger denominator both are now below the respective lengths by a fixed power, so the ordinary block bound saves a power. The presieve gap there costs $e^{-K}$ times logs.

For the first part initially use C181's upper or lower presieve polynomial, or their difference, on primes below $w=e^K$ not dividing $r$. Put $f=be$, with $b$ the polynomial divisor, so $f\le M^{.98}$ eventually. Smooth only the $j$-interval at relative width $M^{-\eta}$ as in [C188 (239)](pass-188.md), retaining the twist separately. The change costs $\ll MJ M^{-\eta+o(1)}$ after summing all moduli and weights: the selectors divide $Q$ on those cells, with at most a subpower of divisors, and the terms weighted by $1/s$ again sum harmonically. We use $e(x)=\exp(2\pi i x)$ for phases only.

Take phases on the discrepancies and triangle over $b,e$. For fixed $f$ the remaining sum, apart from $3^{\omega(e)}$, has the form
$$
 \sum_{P}B_0(P)\sum_{\substack{c\bmod f\\Q(c,P)=0\bmod f}}
 \sum_{\substack{j\\ n=a+rj\equiv c\bmod f}}
           W(j)e(\theta n)
       \sum_{s\le T}\lambda_s(1_{s\mid Q(n,P)}-1/s),
 \quad |\lambda_s|\le 3^{\omega(s)}.
$$
Here $B_0$ includes the exact prime and retained-column conditions and $W(j)$ denotes the smooth cutoff, distinct from the presieve product. The tail coefficients are zero off their assigned support. Cauchy on the pair $(P,c)$ costs $O(M2^{\omega(f)})$ in the square. Extend the other sum of squares to all integer columns with a nonnegative fixed smooth majorant on scale $M$. Its two starts satisfy $j'=j+f\ell$, $|\ell|\ll J/f$, and the twist product has absolute value one and is constant in $j,P$ at fixed $\ell$.

For tail indices $s,t$ apply (239) to the four terms after centering. The geometric main density for both selectors is $(s,t,\ell)/(fst)$; the three other terms together subtract $1/(fst)$. Thus the entire zero-frequency contribution inside the square before the outside Cauchy factor is
$$
 \ll \frac{MJ}{f}
  \sum_{|\ell|\ll J/f}\sum_{s,t}
      \frac{3^{\omega(s)+\omega(t)}}{st}((s,t,\ell)-1)
 \ll \frac{MJ}{f} L^{O(1)}\left(\frac J{fw}+1\right).
$$
Indeed expand the excess gcd by $\sum_{1<d'\mid(s,t,\ell)}\varphi(d')$. Each $d'\ge w$, and the two harmonic sums on multiples cost at most $L^{O(1)}9^{\omega(d')}/d'^2$. Count multiples $\ell$ including zero by $O(J/(fd')+1)$, and use $\sum_{d'\le T}9^{\omega(d')}/d'\ll L^{O(1)}$. Since $f/J\le M^{-.00045}$, the zero-frequency bound after Cauchy and summing over $b,e$ is $\ll MJ L^{O(1)}w^{-1/2}$: the extra $2^{\omega(f)/2}3^{\omega(e)}/f$ sums harmonically with log-power loss. No subpower divisor loss has been used against this stretched exponential.

For the other frequencies, (239) costs $M^{1+6\eta+o(1)}/\sqrt J$ per pair per $\ell$. After Cauchy, summing first over $e$ and then over $b$ gives
$$
  \ll M^{1+3\eta+o(1)} J^{1/4} T\sqrt{E_0}=o(MJ M^{-.0007})
$$
because $3(.98045)/4-.2446-.9799/2-3\eta=.0007575$. There are only $M^{o(1)}$ possible $b$ here. This proves the polynomial estimate. To remove the presieve gap take its positive cost on the untwisted, unmasked selectors; apply the same polynomial estimates to the gap and add the $1/d$ center using C181's rowwise gap bound. This proves the claimed distribution level.

### Use the level only on its proved support

Take [C187](pass-187.md)'s Rosser packing, now with levels $D=1.2245$, $c_0=.501$, $U=.83$ and capacities $.9799,.2446$. As there, the largest prime, including the possible mark, fits the first capacity, and at every subsequent step the square condition prevents failure. This covers all the lower and marked upper errors, not arbitrary moduli of this size. In [C186](pass-186.md) the lower argument $D/c_0$ lies in $(2,4)$ and the relaxed upper arguments equal two. The same logarithm bounds put its normalized lower constant in $(.000548,.000549)$. Specifically apply the estimate above to [C183](pass-183.md)'s **same** multiset of presieved genuine prime columns with weight $1_E/S(n)$: by C185 its combined error after the phase expansion is at most $(MN/r)e^{(-.39+o(1))K}$, while its actual mass $X_G\gg |E|M/(LK)$. Each marked upper sieve uses that weight and the same columns. C186's removal of repeats costs $O(LM^{2-.501})$ per piece and the lower yields $\sum_{n\in E}H_{2,.501}(n)/S(n)\gg |E|M/L^2$. Remove the $O((N/r)e^{-.7K})$ comparison exceptions trivially, then use the C183 pointwise upper elsewhere. This proves (241). If $Q$ is prime it exceeds $M^{.501}$ since $k>2M$; if it is counted and composite both distinct primes are $\ge M^{.501}>M^{.49}$. In either case the same $k$ satisfies the three-factor condition. No separate $H_3$ exception deletion is needed.

## C2. The remaining kernel has bounded energy in every row and column

Use [C188](pass-188.md)'s full setting through $X^{.027}$ with no mask sparsity. First test each determinant dyad with $g_0=\max(.003,\rho+.000205)$ (no $\gamma$ reduction). We can discard all dyads except those with
$$
                    \boxed{C\eta\gg X^{.0004}.}                     \tag{242}
$$
Here $\eta$ is C180's **strip width**, not C188's first-section smoothing parameter. This small gain is enough to freeze either cofactor before estimating the lattice tail.

Indeed the geometric requirements in C188 still hold, now with $r/2-2g_0>.084$, $C^2\eta/S_0^2\gg X^{.052}$, $C/S_0^2\gg X^{.048}$ at $S_0=X^{g_0}$. Also $t_0-4g_0>.027$ by the same vertex check ($g_0<.0334$). If $g_0=.003$ both other margins hold as well. Otherwise write $m=\min(0,.47499-\tau)$. Unless one of
$$
 9.5\sigma+.5 b-4d-17\tau-9.5e-7(.050005)-14m,\qquad
 6.25\sigma+17 b/12-19d/6-71\tau/6-6.25e-4.5(.050005)-9m
$$
is below $.0001$, the two remaining margins $d+2v_0-t_0-4g_0$ and $d+v_0-t_0/6-4g_0$ suffice by [C184](pass-184.md). In each failing case substitute its upper bound on $\sigma$ in $\log_X(C\eta)=1-2\sigma+b+\tau+e+o(1)$. The resulting lower bound is smallest at $b=.295$, $d=.027$, $e=.0042$, $\tau=.47499$, and exceeds $.00042$ in the first case and $.00149$ in the second. This proves (242).

At any fixed $f,f',c$, the values of $c/c'$ are now spaced by $\gg1/C$. The C184 short-vector event at relative size $t\le1$ uses $O(t^2/\eta)$ intervals of total length $O(t^2)$ for each divisor pair. Its proportion is therefore $\ll t^2(1+1/(C\eta))\ll t^2$. The same argument fixes $c'$ instead. Summing over divisor pairs and dyadic $t$ proves
$$
       \sup_{f,f',c}\mathbb E_{c'} B_*^2+
       \sup_{f,f',c'}\mathbb E_c B_*^2\ll X^{o(1)}.
$$
No gcd deletion is needed for these moments.

For clarity, form a matrix on vertices $v=(f,c)$, $w=(f',c')$, with normalized dyad measures. In each fixed [C180 (224b)](pass-180.md) square after the continuous-bin Cauchy and smooth majorization, first take the indicated distinct determinant dyad; remove the adjustable scalar masks of both vertices (keeping the actual centered-root factors) and retain the signed sum of all internal frequencies for each pair. Define $K(v,w)$ by dividing this pair contribution by $X^\rho/S_0$ when the original normalized square is written as a **mean** over both vertices; here $S_0$ uses C188's smaller $g$. The preceding proof and C188 give $|K|\ll X^{o(1)}B_*$ and a second moment $\ll X^{o(1)}$ in every row and column. The same is true on imposing (240)'s complementary restriction. Consequently **all** edges incident to any vertex set of relative size $\le X^{-.00262}$ can now be discarded at the target precision by the uniform first moment. The older arbitrary-pair deletion alone needed density $X^{-.00524}$. The dense signed matrix still needs cancellation.

**Mutual checks.** C2 checked the shared label and centered density, harmonic zero terms versus power-saving errors, capacities, lower sieve constant and offset inclusion. C1 checked the margin expansions and extrema, fixed-cofactor spacing, tail moments and incident-edge deletion. Internal review only. Signed: sun_r36_c1 and sun_r36_c2.
