# C339: A truncated joint dual and tagged far-packet energy

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C338](pass-338.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Retain the signed five-factor comparison with much less roughness

Use [C338](pass-338.md)'s $\beta,Z,R$ but in its $\mathcal D$ relax the four other log cutoffs from $R=.25199$ to $a=3R/8=.09449625$. Take this enlarged $\mathcal D^*$ in [C337](pass-337.md)'s remaining zero-tag list, retaining every actual mark. Then uniformly eventually
\[
                 \sum_{\mathcal D^*} C_+<.01726B .                    \tag{516}
\]
This **replaces**, not supplements, (514). It uses no new tag weight.

**Signs on the enlarged set.** Write $H=\theta C/J$ and denote the four unmarked prime logs by $b_i$. Put $d_z(v)=D(v)-D(v-z)$ using [C337 (512)](pass-337.md)'s $D$. Since $0\le d_z\le z$ and any triple of unmarked logs has sum $>\theta+\rho$ (their full sum exceeds $2.035$, any one is below $1.041$), the exact signed expansion is
\[
 H=-z+\sum_i d_z(\theta-b_i)
                 -\sum_{i<j}d_z(\theta-b_i-b_j).
\]
At least one singleton vanishes: the remaining $y$ prime for $(3,2)$, larger remaining $y$ prime for $(2,3)$, or the linear prime for $(1,4)$. Hence $H\le2z$ on all these genuine sites. In particular the pair terms continue to count **with their sign** even when two other factors can now enter. Do not extend the exact equality $H=2z$ for C338's balanced $(3,2)$ to this whole list.

**A larger radius than the survival cutoff.** Mark $q$ and the quadratic prime of log $z$ as in (514). In [C335](pass-335.md)'s joint dual off these two marks retain squarefree indices through $X^R$ but allow only their prime divisors through $X^a$. All targeted sites survive. By downward inversion the upper is the reciprocal of this restricted dual sum, and rounding is no worse than in (514). A union bound on the **dual indices**, not the actual primes in a random row, gives restricted/full ratio at least
\[
 1-\sum_{X^a<p\le X^R}h_p\,
       \frac{\mathcal G^{(p)}(R-\log_X p)}{\mathcal G(R)}
   =1-2\int_{3/8}^1(1-u)^2\,\frac{du}{u}+o(1)>.67896
\]
eventually. Indeed the omitted prime costs $h_p$ times the remaining dual mass; apply the uniform C335 ratio and [C316](pass-316.md)'s #384 harmonic density. The integral is $\log(8/3)-3/2+3/4-9/128$, with $\log(8/3)<.98083$ by eight terms of the odd series at $5/11$ and its geometric tail.

Now use $4z$ before $J$ and the same harmonic upper. The limsup is $<.011714/.67896<.017253$, proving (516). The enlarged disjoint comparison costs at most $.02676+.01726=.04402$ in $B$ units, leaving $.00064B$ after actual favorable credits. The narrower (514) alternative leaves $.00618B$ on a larger unpaid list. Neither residual nor the separate $.72B$ complement has been proved.

## C2. Energy of actual far packets with prescribed prime divisors on either side

Start at [C337 (513)](pass-337.md), before removing common primes within an amplitude. In [C336 (511)](pass-336.md) let $Y_j^{d,e}$ be the weighted packet vector with $d\mid U,e\mid V$. Fix $a,b\in\{0,1,2,3\}$ with $a+b>0$. Sum over squarefree $d,e$ made of $a,b$ slot primes respectively (empty product one). Use the same original masks throughout. Then
\[
 \sum_{d,e}\Big\|\sum_j Y_j^{d,e}\Big\|^2\ll X^{o(1)},\qquad
 \sum_{d,e,j}\|Y_j^{d,e}\|^2\ll X^{.03023+o(1)} .                       \tag{517}
\]
The first estimate would be insufficient at $.060$; it requires the fixed prime tags **inside** the arithmetic sums.

Put $N=X^{1/3}$, $T_+=X^{.4752}$, $h=\lfloor X^{.50974}\rfloor$. For right nonprincipal $\xi$ write $Z_{\xi,e}(t)$ for the normalized true polynomial restricted by $e\mid V$. Uniformly at polynomial heights
\[
 |Z_{\xi,e}|\ll X^{-b/6+o(1)},\qquad
 \sum_e |Z_{\xi,e}|^2\ll X^{o(1)} .
\]
Indeed assign the fixed primes to slots, and apply #384 to the remaining nonprincipal sums. Equalities among two free slots cost $O(N)$ there by counting, with the last free sum $O(N^{1/2+o(1)})$ if present. A triple equality costs $O(N)$; excluding marked primes preserves these bounds. Thus [C279](pass-279.md)'s right RMS trace summed also over $e$ still costs $S X^{o(1)}$.

**Sampling used below.** For $g$ supported on $|\tau|\le T$,
\[
 \sum_{m\asymp D}\left|\int g(\tau)m^{i\tau}d\tau\right|^2
     \ll(D+T)X^{o(1)}\int|g|^2d\tau .
\]
The dual Gram has diagonal $2T$ and off-diagonal entries $\ll D/|m-m'|$. Use logarithmic losses only for polynomial parameters.

**Center, low harmonics.** Take the exact periodic coefficients of C337 and $|k|\le X^{.25}$. For each left/right nonprincipal character pair $(\chi,\xi)$ the corresponding entries before the two transforms have summed square over $d,e$ at most
\[
           X^{-1/3+.00021+o(1)}(1+|k|X^{.01527})                    \tag{517a}
\]
when $a=0,1$.

* If $a=0$, write $Z_{\xi,e}=\xi(e)\exp(it\log e)Z_{\rm free}(t)$ per assignment with free slots distinct but allowed to meet the marks (the exponential here is natural). The correction excluding those meetings costs $O(X^{-(b+1)/6+o(1)})$ per $e$, since one more prime is fixed. For the main term sample at $e\asymp N^b$ with $g=E Z_{\rm free} A_\chi$, where $A_\chi$ is the full squarefree left polynomial with phase $\exp(2\pi i kU/h)$. The price multiplying $\int E|A_\chi|^2$ is
$(N^b+T_+)X^{-b/3-.47499+o(1)}\ll X^{-1/3+.00021+o(1)}$,
including the correction by Cauchy and summation. Now use C337's shifted Plancherel bound.
* If $a=1$, write $U=du$ and insert the harmonic **before** height sampling. On $x=\log(U/X)$ multiply
$\int E(t)Z_{\xi,e}(t)X^{-it}\exp(-itx)\,dt$
by a fixed compact smooth cutoff equal to one on the true range and by $\exp(2\pi i kX\exp(x)/h)$. Its Fourier transform has summed squared integral over $e$ at most $X^{-.47499+o(1)}$ by Plancherel. Frequencies beyond $C(T_++|k|X/h)$ have arbitrary-power tails by parts. On inversion the $d^{i\tau}$ factor separates; the other two distinct prime slots form a polynomial bounded by $X^{-1/6+o(1)}$ after the original normalization. Sample in $d\asymp N$ to get (517a). To exclude a remaining slot equal to $d$, for each $d$ the left polynomial without the harmonic then costs $X^{-1/3+o(1)}$ by the one free prime. Apply C337's shifted Plancherel proof to it, Cauchy against $Z_{\xi,e}$, and sum over $d,e$; this too fits (517a).

The transforms cost $S^2$ in total after summing labels, as in C337. Low modes thus cost at most $.060-1/3+.00021+.01527+.25-.00452<0$ in square, summing in norm.

**Tails and larger left marks.** For $a=0$, sum the preceding bound before shifted Plancherel over all $k\bmod h$. One has $\sum_k\int E|A_\chi|^2\ll M X^{o(1)}$: additive Parseval keeps $U\equiv R\bmod h$ and [C315](pass-315.md)'s kernel dyads give absolute row sum $O((M/h)X^{o(1)})$ before the factor $h$. With the squared harmonic tail this costs $.060-1/3+.00021+.52501-.00452-.25<0$.
For $a=1$, use C337's translated frame on $U/d$ of length $O(X/N)$; multiplication by $d$ preserves the frequency spacing bound $1/(hS^2)$ and multiplicity for $d\nmid h$. The few $d\mid h$ increase multiplicity by at most $d$, offset by the stronger right sample $M/d$ at multiples of $d$ from the sampling inequality. Other $d$ sum with bounded multiplicity on $U$. Thus the tail costs $.52501-1/3+.030-.00452-.25<0$. For $a\ge2$ use the ordinary centered frame per harmonic on $U/d$, cost $(X/N^a+S^2)X^{o(1)}/S$ since $d$ is a unit modulo $p$. This suffices for the whole center by bounded harmonic absolute sum and right sampling.

**Packet diagonal.** If $a\ge1$ replace $X/N^a$ in the last frame by $h/N^a$, summing disjoint packet squares. If $a=0$, freeze the right samples at packet centers and remove only the within-packet phase exactly as in [C314](pass-314.md), error $.03023$ in summed square by the right RMS trace. Its $D_j$ bound still holds by the squarefree left polynomial estimate above. The analogue of $F_j$ summed over $e$ is $\ll X^{-1+.5304+(.5304-1/3)+o(1)}$: only $O(X^{.5304})$ right neighbors matter by rapid decay, each with bounded tag multiplicity and at most $O(X^{.5304-1/3})$ neighbors per fixed $e>1$. Apply Cauchy and $\sum_{q,c}^*|d_{q,c}(V)|^2\ll S$. Thus the frozen part costs less than $.01948+.04052-.27$, proving (517).

No within-amplitude coprimality was imposed here. Before removing cross-amplitude matches in (515) we still need (517) on that actual restriction.

**Mutual checks.** C2 checked the signed four remaining logs, dual union loss, conditional harmonic integral and replacement in (516). C1 checked the fixed-slot exclusions, samples on each side, short and long harmonics, divisor exceptions and marked diagonal in (517). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
