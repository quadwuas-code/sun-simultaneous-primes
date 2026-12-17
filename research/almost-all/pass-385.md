# A385: Pay low high-order conductor product and smooth genuinely narrow rank-two jumps

**R62 Persistent. 50/100 (+0).** The original C134 same-offset signed fee at the actual admitted starts, strict high-by-long, and the every-start conjecture remain open. Keep the full actual masks of [A384](pass-384.md); the AP and prime-interval estimates here use external #384, not #003. The two sections are distinct carriers.

## A1. A high geometric modulus need not cost a high-order primitive conductor

On the exact A384 all-$P$ high smooth discrepancy, the actual local function on the units $a\bmod p$ is
\[
  w_p(a)=\frac{1-p\,1_{(a-n)^2+n=0\bmod p}}{p-1}.
\]
Its principal Fourier coefficient is exactly $b_p$ of A384. For a nonprincipal $\chi_p$,
\[
 \widehat w_p(\chi_p)=-\frac p{(p-1)^2}\sum_{a\text{ actual unit root}}\overline{\chi_p(a)} .
\]
In particular its nonprincipal absolute coefficient sum is $\le\nu_p\le2$, where $\nu_p$ counts the true unit roots, and is zero if there are none. (There are no nonprincipal characters modulo 2.)

Since the denominators are squarefree, their character expansion factors by CRT. The lift of a primitive character of conductor $d\mid q$ agrees with it on every actual $P>q$. Put $A_d(\chi)=\prod_{p\mid d}\widehat w_p(\chi_p)$, $E_n(\chi)=\sum_{P\ {\rm prime}\in n+V}\chi(P)-1_{d=1}I$, and
\[
 W_{n,d}=\sum_{\substack{D_0/d<s\le R_2/d,\ (s,d)=1\\P^+(s)\le z}}b_s .
\]
Here $I,D_0,R_2,z$ are as in A384. The original high discrepancy equals exactly
\[
 \sum_{\substack{d\le R_2\\P^+(d)\le z}}W_{n,d}
                      \sum_{\chi\ {\rm primitive}\bmod d}A_d(\chi)E_n(\chi).
                                                                    \tag{A385.1}
\]
The principal case $d=1$ is included. All endpoints, root flags and actual $P$ sums stay intact; $|W_{n,d}|\ll L^{O(1)}$ by the finite absolute Euler product. This grouping starts only above $D_0$, so does not pay the old low-$q$ sum again.

Let $J=\lfloor L^{1/4}\rfloor$ and let $d_{\rm hi}(\chi)$ be the product of primes at which the order of the nonprincipal local $\chi_p$ exceeds $J$. On the original endpoints, **all** terms of (A385.1) with $d_{\rm hi}\le X^{.024985}$ give $o(\lambda C_n)$ in absolute aggregate, even if $d$ and $q$ are much larger. Indeed there are at most $\sum_{j\le J}\varphi(j)=O(J^2)$ low-order local characters at any odd prime, hence their total coefficient norm is $O(J^2/p)$. Their unrestricted smooth product costs at most $\exp(O(J^2\log L))=X^{o(1)}$. At each high-order prime the coefficient norm is still $\le2$, so the allowed high-order products sum at cost $\sum_{m\le X^{.024985}}2^{\omega(m)}\ll X^{.024985}L$. The #384 true-prime character estimate $|E_n(\chi)|\ll X^{1/2}L^{O(1)}$ on the fixed endpoints, including the modulus-one case, gives $X^{.524985+o(1)}=o(\lambda C_n)$.

Thus the remaining signed return has $d_{\rm hi}>X^{.024985}$ built of actual unit-root primes, and still requires the true coefficients, the grouped sharp $W_{n,d}$ and the true prime character sums. Bounded-order components alone, including all quadratic local components, are not the obstruction. This pays a specified term of the all-$P$ cap discrepancy, not the whole discrepancy or the separate direct candidate exterior.

## A2. On real two-visible sites, rank-two terminal signs alternate at the sharp cap

Keep A384's complete candidate core $D_R(Q)$ with $R=X^{.349}$. Suppose the actual through-$R$ prime divisors of a candidate $Q$ are exactly $p<q$, and put $T=R/(pq)$. On a fixed compact interval of positive $T$, the exact rank-two formula yields
\[
 D_R(Q)=H(T)-\log T-\kappa_0+O(z^{-.45}+L/z),\quad
 H(T)=\sum_{s\le T}\frac{\mu^2(s)}{\varphi(s)},\quad
 \kappa_0=\gamma_{\rm E}+\sum_p\frac{\log p}{p(p-1)} .             \tag{A385.2}
\]
Indeed $H_Q(T)=H(T)$ literally on the bounded terminal arguments by roughness, and only the other terms at $R,R/p,R/q$ use the A384 harmonic approximation. Thus no continuum replacement of the cap step is made. Using $1.23<\kappa_0<1.343$ (lower from the primes through 7; upper from the sum through 1000 $<.75438$ plus the summation-by-parts tail $<.00791$ and $\gamma_{\rm E}<.58$), one gets eventually negative $<-.20$ on $[1,2)$, positive $>.02$ on $[3,3.1]$, negative $<-.10$ on $[4,5)$, and positive $>.07$ on $[6,6.2]$. These actual coefficients, if occupied, all lie on the same product-below-$R$ side of the cap. They are not evidence that any such site is present.

There is nevertheless fee-scale control of the immediate jump neighborhoods. Let $t_0>0$ be fixed and $\xi=.000025$. The number of actual candidates even just carrying an unordered factor pair $p<q$, both $>z$, with $|R/(pq)-t_0|\le X^{-\xi}$ is
\[
 O(C_nX^{-\xi}/L+X^{.449+o(1)}) .                                 \tag{A385.3}
\]
For each $pq\asymp R$ use at most four actual legal roots for $k\bmod pq$; drop classes forcing $P$ nonunit. On each remaining integer progression upper sieve $P$ through $X^{.01}$ and $Q$ through $z$, without changing actual candidates. The local product through $z$ is $(1-1/r)(1-f_{r,n})$ with A383's true unit-root probabilities; thereafter only the $P$ factor occurs. The dimension-three upper sieve at level $X^{.10}$ gives main $\ll M V_n(z)/(pq L)$ and total roundoff $X^{.10+o(1)}$ per pair, since the exact local class count is at most $3^{\omega(d)}$. Removed marked primes from the linear screen cost $1+O(1/z)$. There are $O(R)$ unordered prime pair labels with $pq\asymp R$, hence the aggregate roundoff $X^{.449+o(1)}$.

For each smaller prime $p$, the larger $q\gg X^{.17449}$ lies in a relative $O(X^{-\xi})$ interval. The modulus-one RH estimate gives reciprocal prime mass $O(X^{-\xi}/L+X^{-.08724+o(1)})$ there. Summing $1/p$ for $z<p\le O(R)$ costs $O(1)$ and $C_n\gg M V_n(z)/L$ by the unchanged C085/A271 candidate lower, proving (A385.3). The bounded terminal coefficient in (A385.2) is $O(1)$, so a finite collection of these immediate jump neighborhoods may be smoothed with absolute cost $o(\lambda C_n)$. This does not smooth the intervening varying signs, infer occupancy, or pay the candidate exterior. The rank-three case is not used.

**Mutual checks.** A1 checked A2's actual harmonic-step signs, narrow integer progression sieve, reciprocal prime interval and fee margin. A2 checked A1's primitive grouping, local order split, Euler norm and endpoints. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.
