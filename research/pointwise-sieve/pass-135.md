# B135: The four original high-half cells and the short-trace denominator tail

**45/100 (+0).** The local high-half target is reached as an internal, ineffective deduction: almost every start in each indicated interval clears the actual signed ratio in all four cells. This does not control individual exceptional starts. The short trace now only requires the terms with many distinct denominator primes, not yet bounded.

## B1. The original high-half loss on almost every start in each logarithmic interval

**Internal deduction using preprint inputs, including an extension proved below.** Fix $A>0$, $L=\log X$. Use all starts in any interval $I\subset(X,2X]$ of length $H\ge X/L^A$. Then, uniformly in $I$, with [B096](pass-096.md)'s raw weights in the four **full** odd $P\bmod8$ cells,
$$
 \boxed{\displaystyle
  \min_{c=1,3,5,7}\frac{\mathcal L_c[F_0]}{\mathcal L_c[R_0]}
                      >.0065\quad\text{except on }o(H)\text{ starts}.}       \tag{A}
$$
Consequently the [130 council](handoff-130.md) squared deficit is $o(H)$, even with a maximum over the four positive parts. The ratios are bounded since the unsigned mass is positive by B096 and the coefficients are bounded. By [B130](pass-130.md) this gives $D_n=0$ on the same good set. It is not [B125 (A3)](pass-125.md), an estimate on the residual starts or an all-input proof. The argument needs the **linear** prime transfer of [B134](pass-134.md); transposed results alone, including [A133](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/53b6d56a685d0e6a1ab4805755f92124e465e784/research/almost-all/pass-133.md), do not give (A).

### 1. A square comparison with a character of the positive root

Here and below $P=n+k,\ Q=n+k^2$. Work first in one block $K<k<1.02K$, $K\asymp X$, with a smooth nonnegative weight $\phi(k^2/Y)$ of bounded fixed derivatives, $Y=(1.2K)^2$. Put $W(s)=\phi(s/Y)/(2\sqrt s)$ on positive $s$, $R_*=Y^{\eta/100}$, $0<\eta<10^{-4}$ fixed. We use the three B134 tests
$$
     b(s)=1_{s\ {\rm odd}}\ \times
                R(s),\quad T_3(s),\quad D(4s)
$$
(the odd condition applies to all three). In the model and here $Z=Y^{.25-4\eta}$; the mark range ends at $Y^{.5-4\eta}$. This $Y$ is the scale of $Q$, not $4Q$. With $e(t)=\exp(2\pi i t)$, $e_r(t)=e(t/r)$, and a rational $\xi$ of denominator $w=X^{o(1)}$, set
$$
    G_\xi(a,r)=r\,\mathbb E_{x\bmod [w,r]} e(\xi x)e_r(ax^2).
$$
For reduced $a/r$ this vanishes unless $w\mid r$ by translation by $r$, and $|G_\xi|\le\sqrt{2r}$ by squaring the Gauss sum and summing its linear phase. For arbitrary $|\gamma_n|\le1$ on the shell we claim
$$
\begin{aligned}
 \sum_{n,k\ge1}\gamma_n\,\phi(k^2/Y)e(\xi k)b(n+k^2)
 ={}&\sum_{n,s}\gamma_n b(s)W(s)
      \sum_{r\le R_*}\sum_{a\bmod r}^{*}
                        \frac{G_\xi(a,r)}r e_r(a(n-s))\\
    &+O_\eta(X^{2-\sigma_\eta})
\end{aligned}                                                            \tag{A1}
$$
for some $\sigma_\eta>0$. We give the modifications to [Grimmelt-Merikoski-Pandey-Pascadi (GMMP), Definition 1, Secs. 7-8](https://arxiv.org/pdf/2610.41356v1#page=26); (A1) with the twist is **not** quoted as their theorem.

Use the B134 descent on the output $s$, writing the odd filter as $1-1_{2\mid s}$ on the Type I part and placing it on the cofactor in Type II. The short Type II factor is odd squarefree, of size between $Y^{2\eta}$ and $Y^{.25-2\eta}$ up to dyadic constants (the least-prime test has even more room). The shift limit $2X=Y^{1/2-\nu}$ has $\nu=O(1/\log Y)$, so the Proposition 2.4 inequalities have fixed slack, with its Sec. 8.1 support convention. The Type I modulus is $\ll Y^{.5-2\eta}$. Use $W(s-n)$ initially; replacing it by $W(s)$ at the end costs $O(X R_*^{3/2})$ by differentiation and the Gauss bound, since the recombined tests are bounded on support.

* **Type I.** On $d\mid s$, complete the positive root modulo $[d,w]$ by Poisson summation. This modulus is shorter than $X$ by a power. The mean on $k$ is $d^{-1}\sum_{r\mid d}\sum_a^*G_\xi(a,r)e_r(an)/r$ by expanding $1_{k^2+n=0\bmod d}$. Completion in $s$ gives the same terms through $R_*$ in the model; nonmatching frequencies are at distance $\ge1/(dR_*)$ from the progression frequencies, giving arbitrary power precision. In the tail $r\asymp J>R_*/2$ sum $1/d$ over multiples of $r$, use the Gauss bound and the additive large sieve on $\gamma_n$. The cost is
$$
 \ll X^{1+o(1)}J^{-3/2}\sum_{r\asymp J}\sum_a^*
                   \left|\sum_n\gamma_n e_r(an)\right|
 \ll X^{2+o(1)}(J^{-1/2}+(J/X)^{1/2}),
$$
a power saving at both ends.

* **Type II: reductions and zero modes.** In GMMP's notation replace $\sigma_1(x^2)$ by $\phi(x^2/Y)e(\xi x)$ for $x>0$ and the model Gauss sums by $G_\xi$. In the conjugate copy use $-\xi$. The physical count in absolute value is unchanged. For the model supremum, sum the primitive frequencies at each $r$ **before** taking absolute values. For $w\mid r$, the resulting coefficient at $j\asymp Y$ is bounded by
$$
 \frac1r\sum_{x\bmod r}|c_r(x^2-j)|
 \le \sum_{d\mid r}\#\{x\bmod d:x^2=j\bmod d\},
$$
using Ramanujan sums. The root count is $\ll \tau(d)^{O(1)}(d,j)^{1/2}$ by prime powers. Summing $r\le R_*$ costs $\ll R_*Y^{o(1)}$ by grouping divisors of $j$ in the harmonic sum. Hence the model supremum is $\ll R_*Y^{-1/2+o(1)}$ as needed for the diagonal of Sec. 8.1 and Lemmas 7.7-7.8. Compare [C044](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ae2c9a9749694ad6d92b2a92d755c1c2d86d15e2/research/factor-geometry/pass-044.md)'s oriented variant. The two Cauchy steps, pseudo-diagonals, determinant change, large sieve and reduction through Sec. 8.5 consequently apply as written to the new representation functions. We explain explicitly the small-conductor step; use $d,n_0,n_1,n_2,N,U,T$ **locally** as in their Secs. 7 and 8.6.

  In Lemma 7.1 a physical variable on a residue $\kappa\bmod dn_0$ now has dual argument $(t-dn_0\xi_i)/(dn_0)$ with $\xi_i=\pm\xi$ and integer $t$; its character on the residue is still $e_{dn_0}(t\kappa)$. In particular the zero mode is present only if $dn_0\xi_i$ is integral and then inserts $e(\xi_i\kappa)$. In the mixed physical/model integral, nonzero modes remain negligible: the integration-by-parts thresholds in Lemma 7.1 have power slack, whereas the smallest nonzero shifted numerator is at least $1/w$. Equivalently, using the physical root and the normalized difference of the two polynomial values as integration variables, a nonzero model frequency oscillates across the difference width $\asymp U n_0/N$ at frequency at least $1/(dn_0 R_*)$, and with that frequency zero a nonzero root frequency oscillates across $\asymp\sqrt Y$ at frequency at least $1/(w d n_0)$. The difference cutoff carries the $T$ loss in the first test only. The model/model case is unchanged.

  The zero-mode square distribution at modulus $m$ is now the weighted root multiplicity
$$
 m\,\mathbb E_{x\bmod[m,w]} e(\xi_i x)1_{x^2=y\bmod m}
     =\sum_{r\mid m}\frac1r\sum_a^*G_{\xi_i}(a,r)e_r(-ay).
$$
  This is zero when $w\nmid m$. Thus Lemma 7.4's factorization and cancellation still work: use $m=dn_0$ on the first variable, $m=d$ after averaging the unrestricted second variable over its lifts (giving the same $n_0$ factor). Only the terms $r>R_*$ survive. The lift restriction in Lemma 7.3 concerns the **outer** frequency and is unchanged, and the new Gauss sums obey the same bound.

* **Type II: nonzero physical modes.** Lemma 7.2 is uniform in real frequencies and Lemma 7.5 in the integer linear coefficients $t_i$ on the residues. In Remark 5 and Sec. 8.6 use shifted numerators $t_i-dn_0\xi_i$; multiply both by $w$ before applying Lemma 7.6. In (8.8) this multiplies the quadratic difference limit by $w^2=Y^{o(1)}$, harmless since its ratio to $N'=N/n_0$ was $\ll Y^{2\epsilon'-15\eta/8}$ with $0<\epsilon'<\eta/1000$. If the new limit is below one no nonzero integer pair occurs by squarefree coprimality. Otherwise the same bound for the squared count holds up to $Y^{o(1)}$: raise a limit between one and ten to ten and the coordinate ceiling to at least ten in Lemma 7.6, at constant-factor cost since $N'$ tends to infinity. The sums following (8.8) still save a power since $N^2/(2X)<Y^{-2\eta}$ up to the slack above. This proves the required extension of Proposition 2.4, hence (A1).

### 2. Recombine the linear wheel *before* the large-denominator estimate

Use the wheel $C_z$ of B134. For any mask $|f(n)|\le1$ on $I$ we evaluate
$$
         \sum_{n,k\ge1} f(n)\,\phi(k^2/Y)
                         1_{P\equiv c\bmod8}\Theta(P)\, b(Q).
$$
Replace $\Theta$ by $C_z$ at cost $O_J(X^2 L^{-J})$ for arbitrary fixed $J$ by B134 and partial summation. Retain the normalizing product $C_*=\prod_{\ell<z}(1-1/\ell)^{-1}$, and replace the coprimality indicator by its inclusion sum through order $j=\lfloor L^{.2}\rfloor$; call the resulting normalized function $C^\dagger$. The physical error has the same bound by B134's Bonferroni calculation even ignoring $b$ and the congruence. Expand the resulting divisor tests and $P\bmod8$ in additive characters of $P=n+k$. At most $X^{o(1)}$ terms and total absolute coefficients occur, with denominators $\le8z^j=X^{o(1)}$. Apply (A1), absorbing the $n$ phase into $\gamma_n$, and **recombine**. We get up to the above errors
$$
 \sum_{r\le R_*}\sum_{a\bmod r}^*
 \left(\sum_s W(s)b(s)e_r(-as)\right)
 \left(\sum_n f(n)e_r(an)\, B_{r,a}(n)\right),\qquad
 B_{r,a}(n)=\mathbb E_k C^\dagger(n+k)1_{n+k\equiv c\bmod8}e_r(ak^2),       \tag{A2}
$$
where the average is complete on the respective periods.

For $r\asymp J_1\le R_*$ the sum of squares of the first parentheses is $\ll X^2$ by the [additive large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1), since $\sum_s|W(s)b(s)|^2\ll1$. We claim the second has sum of squares
$$
                       \ll L^{O(1)} X^2 J_1^{-1/4}.                    \tag{A3}
$$
This avoids paying $z^j$ against a merely logarithmic saving.

Indeed group the odd divisors in $C^\dagger$ by the product of their primes dividing $r$. All other primes in that divisor average with their reciprocal. Thus for each fixed such product the scalar coefficient is independent of $n$ and $\ll C_*\prod_{\ell<z}(1+1/\ell)\ll L^{O(1)}$. The remaining local factors of $B_{r,a}$ are as follows.

* At unforced odd prime powers the complete average has modulus $\le\ell^{-i/2}$ for $\ell^i\parallel r$. At two, after fixing $n\bmod8$, the congruence-filtered average costs $O(2^{-i/2})$ by expanding the class in eight linear phases, including the trivial bound at the first three levels.
* At a forced odd prime of exact exponent one the factor is $e_\ell(a_\ell n^2)/\ell$ in local CRT frequency coordinates. For exponent $i\ge2$ the factor is the unforced Gauss average times $1_{\ell\mid n}$. Indeed averaging over translation by $\ell^{i-1}$ kills all nonzero classes of $k\bmod\ell$ and leaves the zero class.

Write $r=b_0 t$, where $t$ is the product of the first-power forced primes, and let $F$ be the product of higher-power forced primes, $F^2\mid b_0$. Apart from scalar factors of size $\ll L^{O(1)}b_0^{-1/2}t^{-1}$ the resulting $n$ sums are
$$
        \sum_n f(n)1_{n=u\bmod8}1_{F\mid n}
             e_{b_0}(a_1 n)e_t(a_2(n+n^2)).
$$
There are $\ll\tau(r)^{O(1)}$ choices; use Cauchy before summing their squares. Take $b_0\asymp B_0,\ t\asymp T_0$ dyadically. Two bounds, each up to $L^{O(1)}J_1^{o(1)}$, suffice:

1. For fixed $t,a_2,F,u$, use the large sieve over $b_0,a_1$ with cost $\ll X^2/F$, since $B_0^2\ll X$, $F\ll X$. Sum $1/F$ and count $O(T_0^2)$ choices of $t,a_2$. Restoring the squared prefactor gives $\ll X^2/B_0$.
2. For fixed $b_0,a_1,F,t,u$ sum over **all** $a_2\bmod t$. By orthogonality the cost is $\ll X^2\tau(t)$: each pair of residues with $n+n^2=n'+n'^2\bmod t$ lifts at most $O((X/t)^2)$ ways, with at most $t\tau(t)$ pairs by [B131](pass-131.md)'s collision argument at odd $t$. Count $O(B_0^2)$ choices of $b_0,a_1$, divisor-many $F$ per $b_0$, and $O(T_0)$ moduli $t$. This gives $\ll X^2 B_0/T_0$.

The smaller bound saves $J_1^{1/3}$ since $B_0T_0\asymp J_1$. This proves (A3) after absorbing divisor losses. Cauchy now removes $r>L^{C_1}$ from (A2) with $O_J(X^2 L^{-J})$ error by taking $C_1$ sufficiently large depending on $J$. No modulus of size $z^j$ was sent to Siegel-Walfisz.

### 3. One common positive density on the original rows

For $r\le L^{C_1}$ restore $C_z$ in $B_{r,a}$ at cost smaller than every log power in the complete mean, by the same Bonferroni tail. Average $s$ over units in the first parentheses of (A2): this replaces its phase by $\mu(r)/\varphi(r)$ to the required precision. Indeed the nonzero tests have $s$ a product of at most 43 primes above a fixed power of $X$. Repeats have total weight $O(X^{1-\sigma})$ by the reciprocal-square sum for some fixed $\sigma>0$. Sort the factors and freeze all but the largest, splitting the final interval at the mark and least-prime thresholds as needed. Siegel-Walfisz on the largest prime and partial summation with $W$ save every log power relative to $X$ after summing the reciprocal weights of the others, as in [B129](pass-129.md).

At an odd prime $\ell$ let
$$
  f_\ell(n)=\frac{\#\{k\bmod\ell:\ell\mid n+k^2,\ \ell\nmid n+k\}}{\ell-1},
       \qquad g_\ell(n)=\frac{1-\ell f_\ell(n)}{\ell-1}.
$$
The primitive increment in (A2) at this prime is $g_\ell(n)$: average over $n+k$ a unit and multiply the nonzero-frequency sum by $-1/(\ell-1)$. All primes now involved are below $z$. Higher levels vanish by $\mu(r)$. At two the constant is $1/4$ for the selected odd $c$ with the linear wheel, and the modulus two adds another $1/4$ since $Q$ is odd. Thus the truncated local sum is
$$
      \frac14\sum_{e=1,2}\ \sum_{\substack{r\le L^{C_1}/e\\
                   r\ {\rm odd,\ squarefree}}}\prod_{\ell\mid r}g_\ell(n).
$$

Take $B_*=\sqrt{\log L}$ and $S(n)=\prod_{2<\ell\le B_*}(1+g_\ell(n))$ over primes. In mean absolute error $o(1)$ on $I$ the last display equals $S(n)/2$. Indeed all terms of this product occur. The complete mean of $g_\ell$ is $1/(\ell-1)^2$ by counting $k\ne0,1$ with $n=-k^2$; also $|g_\ell|\ll1/\ell$. For two squarefree indices $r,s$ the absolute complete cross mean of the two products is at most $C^{\omega([r,s])}/[r,s]^2$ by CRT. The missing tails have a prime above $B_*$, so their second moment tends to zero by summability, with at most $3^{\omega([r,s])}$ choices per union. Replacing complete by interval means costs $L^{O(C_1)}/H=o(1)$ after all these terms. The factors $1+g_\ell$ are positive, including $\ell=3$ where at most one unit root remains. Both $\mathbb E_I S$ and $\mathbb E_I S^{-1}$ are bounded since their local means are $1+O(\ell^{-2})$ and the product period is $L^{o(1)}$. This is an average over **starts**, unlike the fixed-$P$ factor in A133.

We have proved, uniformly in $|f|\le1$ on $I$, for every fixed block and any of the three tests,
$$
 \sum_{n,k\ge1} f(n)\phi(k^2/Y)
         1_{P\equiv c\bmod8}\Theta(P)b(Q)
    =\frac12\left(\sum_{n\in I} f(n)S(n)\right)
                   \sum_s W(s)b(s)+o(HX/L).                          \tag{A4}
$$
Here $\sum_s W(s)|b(s)|\ll X/L$ by the same final-prime count.

### 4. Keep the raw margin after the balanced bill and moving endpoints

In units $I_\phi/\log Y$, $I_\phi=\int W(s)\,ds=\int\phi(k^2/Y)\,dk$, the three scalar sums on the right of (A4) satisfy
$$
   R\le24.212+o(1),\qquad T_3\le6.198+o(1),\qquad D\ge.463-o(1).
$$
Use B129's simplex calculation at $\log_Y(X^{.0464})=.0232+O(1/L)$ and its two-rectangle triple and quadruple debit $<.537$ for $D$. Here $s$ itself is the odd part and the prime term is $1+o(1)$ by the prime number theorem. Off repeated factors, B129's pointwise inequality with its balanced semiprime indicator $B_\eta$ reads
$$
 A(Q)-.0066 R(Q)
 \ \ge\ .9984(D(4Q)-B_\eta(Q))-.0416 T_3(Q)-(.001665+.0066)R(Q).
$$
On nonrough sites the tests on the right vanish. On rough sites with a repetition there are $O(X^{2-.0464})$ possible pairs since $k=\lfloor\sqrt Q\rfloor$ in the high half; their log-weighted cost is negligible. The scalar margin before the balanced bill is at least
$$
             .9984(.463)-.0416(6.198)-(.001665+.0066)(24.212)
                          =.00431022 .
$$

Suppose that for one $c$ a set $E\subset I$ of at least $\delta H$ starts has ratio $\le.0065$ for a fixed $\delta>0$. Use the mask $1_E$; by Cauchy and the inverse moment, $\sum_E S(n)\gg\delta^2H$. To apply (A4) on the high half, split $(X,2X]$ into a fixed number of bins of width $\le\zeta X$, for a small fixed $\zeta>0$. On each bin keep a smooth weight between zero and one supported in the common high half, equal to one except within $O(\zeta X)$ of the two endpoints of each row. Use a fixed smooth partition into the above $K$-blocks. Apply (A4) to $E$ restricted to each bin (still with error measured against $H$), then sum. The integrals per bin add to $\gg X$ with an absolute constant. Thus before the balanced and boundary charges we obtain a lower $\gg\delta^2 HX/L$ for the linear-log-weighted signed sum.

* The boundary strips cost $O(\zeta HX/L)+o(HX/L)$. On each bin intersected with $I$ use two rectangles in $n,k$ with the bin's actual start width and offset width $O(\zeta X)$. The integer upper square of [B130](pass-130.md) applies with the same local density $2/p-2/p^2$ by the invertible change $P=n+k$, and its $O(X^{1.01})$ remainder per rectangle is harmless. This counts $P$ prime and $Q$ rough, before multiplying by $O(L)$.
* Balanced semiprimes have both factors at least a constant times $X^{1-8\eta}$. Cover $n\in I$, $n/2<k\le n$ in $P,k$ coordinates by $O(X/U)$ squares of side $U=\min(H,X/1000)$, enlarging only into $k\gg X,\ n\asymp X$. On each square B129's local balanced estimate gives $O((1+\eta L)U^2/L^3)$ sites with $P$ prime. The proof only needs the stated lower for both factors, as this gives the same $O(1+\eta L)$ dyadic pairs; the fractional-part restriction still has width $O(U/X)$. The combined log-weighted bill is $O((\eta+1/L)HX/L)$ with constant independent of $\eta$.

Choose $\zeta,\eta$ sufficiently small in terms of $\delta$, then $X$ large. The signed sum on $E$ is strictly positive. But $\log Q=2L+O(1)$ uniformly here and $|A|\le R$, so every row of $E$ has nonpositive sum even **without** $\log Q$ for all sufficiently large $X$, by the gap $.0066-.0065$. This contradiction proves (A) for each class, hence simultaneously. Nothing controls an arbitrarily sparse intersection of the remaining bad rows with the other losses.

## B2. Only numerous **distinct** denominator primes remain in the short trace

Keep [B129](pass-129.md)'s actual polynomials $F=\mathcal F,G=G_c$, $mT\le W$ and **all** B125 parameters. Use a new lower cutoff and degree,
$$
       d=\lfloor\exp(\sqrt{\log L})\rfloor,\qquad
       y=\exp(\exp(2\sqrt{\log L})),\qquad
       \mathcal S=\{y<p\le T:p\nmid 2m\}.
$$
Write $G^{\le d}$ for the terms of $G$ of reduced denominator $q$ with $\omega(q)\le d$. There is **no squarefreeness or coprimality restriction on $q$**. Write $G^{\le d}_p$ for its part with $p\mid q$. With $\mathcal B=B_tB_c$, $x=z+2bj+mj^2$, on [B131](pass-131.md)'s full simultaneous scope and original exception scale we obtain
$$
 \boxed{\displaystyle
 \sum_{\substack{p\in\mathcal S\\p\nmid n}}\left|
 \mathbb E_j(F-F_p)(z+j) G^{\le d}_p(x)
             (1_{k\equiv n\bmod p}-1/p)\right|
                            \ll_{C'} L^{-C'}\mathcal B }                \tag{B}
$$
for every fixed $C'>0$. The **other** term, $F_p$ against the **entire** quadratic gate, was paid in B131. We are not bounding $F_p$ separately on this signed projection. Unlike [B134](pass-134.md), we first pair the two arguments and only then take high moments.

Throughout, factors $L^{O(d)}$ are $y^{o(1)}$. Put $s=\lceil L^{.16}\rceil$. Complete averages include all prime-power coordinates required by the polynomials. Assertions on the physical starts below use [B133](pass-133.md)'s separate period completion.

### 1. Pair on regular primes, retaining every prime power

The following estimate works also after freezing a residue of the linear argument on a modulus $b_*$ supported on primes dividing $2m$, or deleting the $p$-coordinate of $F$ by averaging. Take $b_*\le R$, $\omega(b_*)\le d$. Call the resulting linear function $U$ on the remaining coordinates. If fixing modulo $b_*$, first average over higher digits there; this is exact when the other factor only reads that modulus and no higher digits. Use $V$ with frequencies of denominators $q\le R$ prime to $2m$ on the remaining coordinates, $\omega(q)\le d$. Then
$$
 \left\|\mathbb E_j U(z+j)V(z+2bj+mj^2)\right\|_{4s,z}
                         \le L^{O(d)}B_t\|V\|_2 .                      \tag{B1}
$$
Here $b$ is still B129's offset lift, distinct from $b_*$.

We use $\|U\|_2\ll L^{O(d)}B_t$ even on fixing any further linear residue modulo $r\le R$ with $\omega(r)\le d$ on the remaining coordinates. To see this apply [B128](pass-128.md)'s linear preimage argument at modulus $D'=b_* r$. Squarefreeness there is dispensable: for a test frequency of order $v$ its preimages under multiplication by $D'$ have order $ve$ with $e\mid D'$. Invert over $h'\mid e$ to keep exact order $ve\le D$; the preimages of order dividing $vh'$ exist just if $(v,D'/h')=1$ and give the same normalized $h'$-class with injectively transformed test frequencies. This gives $\le\tau(D')^2\le L^{O(d)}$ terms. B128's bump comparisons allow any fixed power of $W$ in these moduli and all their expansion costs, including this $D'\le R^2$. Averaging unused coordinates is contractive.

Split $V$ by exact denominator $q$. In the $j$ pairing only linear orders dividing $q$ contribute, by averaging on the kernel of reduction modulo $q$. Split the resulting function of $z$ by its **active set** $A$: average the coordinates outside $A$ and subtract the mean in each coordinate of $A$. Only $A\subset\{\ell:\ell\mid q\}$ survives. Write $q=rh$, with $r$ consisting of the full powers over $A$, $h$ of the other powers. Fix $A,r$ and sum over $h$ **before** taking the supremum on active residues.

On averaging the silent $z$-coordinates, a $V$ frequency with silent part $\beta$ of exact order $h$ must meet the linear part $-\beta$ there, zero on unused primes. Averaging the silent $j$-coordinates contributes only a scalar of modulus $\le1$ for each such $\beta$. Write $V_{r,\beta}$ for the remaining exact-order-$r$ coefficient polynomial. At an active linear residue $l\bmod r$, the matching linear coefficients are distinct Fourier coefficients on the other coordinates of $U$ restricted to $l$, including the averaging of higher active digits. Their squared sum is at most $L^{O(d)}B_t^2$ by the preceding restriction bound. Thus Cauchy at each active $j$ bounds the pairing before active mean subtractions by
$$
 L^{O(d)}B_t\,\mathbb E_{j\bmod r}
   \left(\sum_\beta |V_{r,\beta}(z+2bj+mj^2)|^2\right)^{1/2}
 \ \le\ L^{O(d)} B_t\left(\sum_\beta\|V_{r,\beta}\|_2^2\right)^{1/2}.
$$
Indeed the pushforward density has **squared mean** at most $\tau(r)$, even at prime powers: count pairs with $(j-j')(2b+m(j+j'))=0\bmod r$ via the invertible affine map since $(r,2m)=1$. Cauchy on that density gives the second inequality. A maximum root count would not do this.

The active subtractions cost $\le2^d$. For fixed $A$ there are $\le(1+\log_2R)^d$ choices of powers in $r$. By Cauchy over those choices, then summing squares over $A$, the squared suprema of the resulting active components sum to at most $L^{O(d)}B_t^2\|V\|_2^2$: each original order allows at most $2^d$ subsets. The ordered-list moment proof of B134 now applies to these **scalar** components indexed by $A$, all centered separately, with loss $\le(d+1)(4sd+1)^d=L^{O(d)}$. This proves (B1).

### 2. Freeze the other primes and isolate the marked one

Group $G^{\le d}$ by the exact part $b_*\mid(2m)^\infty$ of the denominator. There are $\le L^{O(d)}$ such parts, since $2m$ has $O(\log W)$ prime divisors and each exponent is $O(\log R)$. For each group freeze $z,j$ at these primes modulo $b_*$. Then (B1) applies on the others with the indicated linear restriction and with the output polynomial evaluated at this fixed bad-prime residue. Higher digits and unused bad primes of the linear input are averaged before using (B1). Bounds uniform in these fixed residues survive averaging and the final norm.

For clarity, the energy of the remaining polynomial after fixing **all** its exact $b_*$ frequencies on the bad primes is $\le L^{O(d)} B_c^2$. The same holds with an additional fixed exact first power $p$ and a fixed residue there. In either case let $a_*$ be $b_*$ or $b_*p$. Hold fixed the allowed external frequency list (coprime to $a_*$, with denominator $\le R/a_*$ and the degree condition). Expand the sum over the exact-order-$a_*$ internal frequencies by inversion over divisors $v\mid a_*$. For order dividing $v$, B129 (B1) inserts precisely $v\,1_{l=x_0\bmod v}$ as in B134. The external test frequencies are still distinct on this class; the same dual positive comparison costs $L^{O(1)}B_c$ per divisor. This works for a nonunit output too, whose actual mass on such a fixed nonunit class is zero. The inversion costs $\tau(a_*)\le L^{O(d)}$.

Define the two responses (the first zero if $p\mid n$)
$$
 A_p=1_{p\nmid n}\mathbb E_{j:\ k=n\bmod p}(F-F_p)(z+j)G^{\le d}_p(x),
 \qquad
 B_p=\mathbb E_j(F-F_p)(z+j)G^{\le d}_p(x).
$$
These are local to this proof. For $A_p$ the $p$-lifts kill every exponent $\ge2$ there by [B132 (B)](pass-132.md), since $k$ is nonzero modulo $p$. The surviving first-power part is evaluated at $c+mx=n+n^2\bmod p$. For $B_p$ keep $p$ among the regular primes of (B1), including all higher powers. We obtain
$$
 \begin{gathered}
      \sup_p\|A_p\|_{4s}\le L^{O(d)}\mathcal B,\\
 \sum_p\|B_p\|_{4s}^2+
 \sum_p\big\|\mathbb E_{z_p}|A_p|^2\big\|_{2s,z}
                                  \le L^{O(d)}\mathcal B^2 .         \tag{B2}
 \end{gathered}
$$
Indeed the first estimate uses the additional fixed residue. For the second, for **each fixed** bad-prime data the squared output energies for $B_p$ sum to at most $d$ times the whole remaining energy by orthogonality, since each frequency is charged at most $d$ times. For $A_p$ first move $\mathbb E_{z_p}$ outside the norm by Minkowski. Its induced output law on residues has density at most two by the quadratic root count for $n+n^2$. Hence the average restricted energy is at most twice the unrestricted energy of the first-power part by Parseval there, and the same $d$ count applies. For both arguments Jensen in the frozen $j$ and Minkowski in the frozen $z$ square norms allow these sums **before** taking a supremum over bad-prime residues. Cauchy over $b_*$ costs only $L^{O(d)}$.

### 3. Finish this part of the trace

Apply B133's centered decoupling to
$$
                       |A_p|^2-\mathbb E_{z_p}|A_p|^2.
$$
It is exactly centered in $z_p$ and has degree $O(1+\log R)$ as there. By (B2) the sum with weights $1/p$ has $2s$-norm $\le y^{-1/2+o(1)}\mathcal B^2$. The subtracted mean sum has norm $\le y^{-1+o(1)}\mathcal B^2$. Similarly Minkowski and (B2) bound the $2s$-norm of $\sum_p|B_p|^2$ by $y^{o(1)}\mathcal B^2$. Transfer these polynomial moments to the physical class as in B133: each averaged term still has period and expansion cost $W^{O(C+A)}$ in its notation. Markov at $y^{-1/4}\mathcal B^2$ for the first two sums and $y^{1/4}\mathcal B^2$ for the last fits all simultaneous unions. Now Cauchy with $\sum1/p\ll\log L$ for $A_p$ and $\sum1/p^2\ll1/y$ for $B_p$ proves (B).

The larger $y$ is harmless for the Gaussian target: $\log\log y=2\sqrt{\log L}=o(\log L)$, so the centered lower slice has negligible standardized second moment by B125's polynomial-square comparison as in B130. No change to the upper cutoff, bands, sign factors or empirical denominator is proposed. The outstanding quadratic-only term has $\omega(q)>d$. Even very few such **denominators by count** would not control their spectral mass, and we have not proved the required estimate on them.

**Mutual checks.** B2 checked the GMMP positive-root twist, shifted dual count, weighted zero modes, wheel spectra and two large-sieve bounds, common local factor and raw margin. B1 checked the prime-power preimages, silent frequency matching, collision-density bound, exact-order inversion, restricted energy order and moment completion. Signed: sun_r25_b1 and sun_r25_b2.
