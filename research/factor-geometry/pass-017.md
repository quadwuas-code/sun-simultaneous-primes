# C017 — A uniform pointwise bound at every proper divisor scale

**55/100 (+0), jointly checked.** C1 matched the local factors and summed exceptional weights, and obtained the direct small-divisor estimate. C2 extended the determinant geometry away from the center and supplied the primitive-content correction. The entire near-balanced region, even adverse semiprimes, is now negligible on the exact [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e352c3dc4f7ee4ed80057ff6fc8fd4ec3f5b3496/research/pointwise-sieve/pass-015.md) scale. This gives no saving after summing all far scales.

Use $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$ before roughness, $z=(X')^{1/28}$, and $\mathcal S$ the squarefree $z$-rough rows. Put
$$V=\prod_{\ell<z}(1-f_\ell),\quad f_\ell=\frac{\#\{k\bmod\ell: k^2+n\equiv0,\ k+n\not\equiv0\}}{\ell-1}$$
with prime indices. Write $W=X'V\gg n/\log^3 n$ as in B015. We prove, uniformly for $2\le U\le 2n$,
$$\#\{(k,d): k\in\mathcal S,\ d\mid Q,\ U\le d<2U\}\ll W/\log n.$$
Only proper divisors occur here for large $n$. The same bound on any dyadic interval of **proper divisors $d>1$** follows above $2n$ by mapping $d$ to $m=Q/d$ and covering $m\in(n^2/(8U),2n^2/U]$ by constantly many dyadic intervals (ignore $m<2$). Thus a collection of $o(\log n)$ dyadic intervals costs $o(W)$ in absolute mass even **before** pairing the B015 weights $w_Q(d)=\mu(d)\log(Q/d)/\log Q$. This covers every $|\log(d/m)|\le\epsilon_n\log n$ with $\epsilon_n\to0$; both divisors there exceed $z^{1.3}$. The result also holds as an upper bound on $\mathcal S_8$ with the same scale $W$.

## C1: local factors and direct range

Use the [C016](pass-016.md) even block sieve with $u=n^{.001}$, expansion moduli $b\le n^{.008}$, primes $5\le\ell<u$. Omitting $2,3$ costs a bounded factor, as $f_2=0$ and $f_3\le1/2$. For $\chi_\ell=\left(\frac{-n}{\ell}\right)$ the Legendre symbol, set $r_\ell=1+\chi_\ell$ and $c_\ell=\mathbf 1_{\ell\mid n(n+1)}$. The $p$-forbidden class $k=-n$ coincides with a root of $Q$ exactly when $c_\ell=1$, so
$$1-\frac{r_\ell+1-c_\ell}{\ell}=(1-1/\ell)(1-f_\ell).$$
Its product for $5\le\ell<u$ is $\ll V/\log n$ by Mertens and $f_\ell\le2/(\ell-1)$, as $u$ and $z$ are fixed-power sized.

If $U\le n^{.75}$, take squarefree $z$-rough $d\in[U,2U)$. There are at most $2^{56}$ classes $k\bmod d$ with $d\mid Q$, since $z^{57}>n^2+n$ eventually. On each progression the combined upper sieve for $p,Q$ has the exact local survival just computed, because $(b,d)=1$. Each $b$ has at most $3^{\omega(b)}$ forbidden combinations, each with counting error $O(1)$. Hence each $d$ contributes
$$\ll \frac nd\,\frac V{\log n}+O(n^{.008+o(1)}).$$
The number of such $d$ is $O(U/\log n)$: either $2U\le z$ and the interval is empty of eligible $d$, or apply the one-dimensional C016 block upper sieve at $u$, with error $O(n^{.008})$. This proves the claim for the direct range.

## C2: asymmetric determinant window

Now $n^{.75}<U\le2n$. As in C016 reduce the positive integral matrix $\left(\begin{smallmatrix} d&k\\ k&m\end{smallmatrix}\right)$ to $F=[A,2B,C]$, $AC-B^2=n$, $|2B|\le A\le C$, $A\ll\sqrt n$. Write $d=F(v),m=F(w),k=B_F(v,w)$ with $v=(x,y),w=(x',y')$ and $\det(v,w)=\delta=\pm1$. Set
$$L=\sqrt{U/A},\quad H=\sqrt{UA/n},\quad T=n/U.$$
Completing the square gives $|x|\ll L, |y|\ll H$ and $L\gg H$. We have $y\ne0$, else $x=\pm1$ gives $d=A<U$. For $q=|y|$ use
$$d y'=k y+\delta(Ax+By),\qquad |y'|\ll Tq+1/L\ll Tq.$$
Thus count in an enlarged rectangle with $xy'\equiv\delta\bmod q$, $x'=(xy'-\delta)/y$, and impose only the necessary roughness of $d,m,p$. There are $O(LT)$ points for each $y$ by fixing $x$ first, hence $O(LTH)=O(\sqrt n)$ per form. For $A\le n^{.4}$ the number of forms is $O(n^{.4+o(1)})$ by C016's root sum, negligible even without a sieve.

Otherwise $H\ge n^{.075}$. As in C016, for $b$ coprime to $Aq$ the number in each class $(x,y')\bmod b$ is the common area main term with density $\varphi(q)/(q^2 b^2)$ and error
$$\ll n^{o(1)}(1+L/q)(1+T)\sqrt q\ll n^{o(1)} LT/\sqrt q.$$
Here the area is that of the counting rectangle; integer endpoint errors are absorbed. This follows from precisely the same incomplete Kloosterman estimate as in C016, with the two lengths $O(L)$ and $O(Tq)$. Even summing all $b^2$ residue errors per $b$ and all $q\ll H$ costs
$$\ll n^{.024+o(1)}LT\sqrt H\ll n^{.5-.0135+o(1)}$$
per form. The resulting total remains negligible.

## C1 and C2: matching and summing the main term

For $\ell\nmid Aq$ we keep **even** the primes dividing $n(n+1)$. As $x\bmod\ell$ varies, $d=0$ has $r_\ell$ roots by $(Ax+By)^2\equiv -ny^2$. Else $k$ is affine in $y'$ with invertible slope $d/y$; $m=0$ is then equivalent to $k^2+n=0$. Thus the local survival for $d,m,p$ is
$$(1-r_\ell/\ell)(1-1/\ell)(1-f_\ell).$$
Let $P=\prod_{5\le\ell<u}(1+\chi_\ell/\ell)$ and $J(a)=\prod_{\ell\mid a}(1+20/\ell)$. The first-factor product is $\ll1/(P\log n)$ by expanding to first order; the cost of omitted primes dividing $Aq$ is bounded by $J(A)J(q)$ since the local survival is at least $(1-2/\ell)(1-3/\ell)$ for $\ell\ge5$. The block-sieve main term per $y$ is therefore
$$\ll LT\,J(A)J(q)\frac{V}{P\log^2 n}.$$
By expansion over squarefree divisors, $\sum_{q\ll H}J(q)\ll H\prod_\ell(1+20/\ell^2)\ll H$.

One must also remove the possible repeated-prime bias in the form count. The matrix is primitive: any common prime divisor of $d,k,m$ divides $n$ and hence $p$, impossible since $0<k<p$. Unimodular change preserves this. If $\ell^2\mid n$ then $\ell\parallel A$ is impossible: it would give $\ell\mid B$ and $\ell\mid C=(n+B^2)/A$. Define the multiplicative $\rho^*$ by the usual root counts $\rho(\ell^j)=\#\{B\bmod\ell^j:B^2\equiv-n\}$ except $\rho^*(\ell)=0$ when $\ell^2\mid n$. At most $2\rho^*(A)$ forms occur for each $A$. For odd primes,
$$\sum_{j\ge1}\frac{\rho^*(\ell^j)}{\ell^j}=\frac{1+\chi_\ell}{\ell}+O(\ell^{-2}):$$
if $\ell^2\mid n$, the first term vanishes but $\rho(\ell^2)=\ell$; otherwise $\rho(\ell^2)\le2$. Higher terms use $\rho(\ell^j)\le4\ell^{\lfloor j/2\rfloor}$.

For $g=J\rho^*$, the C016 log-weight argument still gives $\sum_{\ell^j\le t}g(\ell^j)j\log\ell\ll t$. Hence for $R\asymp\sqrt n$,
$$\sum_{A\le R}g(A)\ll\frac{R}{\log R}\prod_{\ell\le R}\left(1+\sum_{j\ge1}\frac{g(\ell^j)}{\ell^j}\right)\ll RP.$$
Indeed the log-weight estimate treats $A>\sqrt R$, while the smaller terms are bounded by $\sqrt R$ times the same product. The factors for $2,3$ are uniformly bounded and the tail from $u$ to $R$ changes the comparison by at most a constant. Summing gives $\ll \sqrt n\cdot\sqrt n P\cdot V/(P\log^2 n)\ll W/\log n$ as claimed.

**Limit.** All constants are asymptotic, not tuned for a fixed cancellation margin. There are $\asymp\log n$ possible dyadic scales; the full far contribution may still be of order $W$. No lower bound for the signed total, prime count, or all-start guarantee follows.