# C019 — A pointwise split-prime test and a conditional asymptotic

**55/100 (+0).** C2 bounded actual composites from the local splitting mass and sharpened the character-sum scale. C1 proved a transfer from a real zero and the limiting prime asymptotic. Both checked the result. This is **not** a claim that such zeros exist, nor that arbitrary $n$ passes the test.

Use the exact [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e352c3dc4f7ee4ed80057ff6fc8fd4ec3f5b3496/research/pointwise-sieve/pass-015.md) sample: $n/2<k\le n$, $p=n+k$ prime, $X'=\#\{p\}$, $Q=n+k^2$, $z=(X')^{1/28}$, $D=z^{1.3}$, $V(t)=\prod_{\ell<t}(1-f_\ell)$ with the [C017](pass-017.md) reduced-root fractions, $W=X'V(z)\gg n/\log^3 n$. Write $P$ for the number of prime $Q$, $U$ for the number of squarefree $Q$ with **all** prime factors $>D$ on these rows. Let
$$E=\sum_{D<\ell\le n,\ \ell\ {\rm prime}} f_\ell.$$
Then uniformly for large $n$,
$$U>.41 W,\qquad 0\le U-P\ll W\left(E^{1/4}+(\log n)^{-1/2}\right).$$
In particular, sufficiently small absolute $E$ suffices for a genuine prime lower bound. This is not the typical case: on sequences passing the power-interval tests of B017, even $(D,n^{1/2}]$ contributes $\log(14/1.3)+o(1)$.

Write $n=m t^2$ with squarefree $m$ and let $\chi$ be the primitive quadratic character of discriminant $-m$ if $m\equiv3\bmod4$, $-4m$ otherwise, of conductor $q\le4n$. If $L(s,\chi)$ has a real zero $\beta<1$ with $\lambda=(1-\beta)\log n\le1$, then
$$E^{11}\ll\lambda+n^{-.004}.$$
Thus there is an absolute $\lambda_0>0$ such that $\lambda<\lambda_0$ implies $P\gg W$ for all sufficiently large $n$. Along any hypothetical sequence $\lambda\to0$, we obtain **$P\sim W$**.

## C2: least factors with a uniform price near the endpoint

B015's lower bound on the rough rows, its squareful deletion and the union bound for its marked primes give
$$U\ge(.96-2e^{.04}\log1.3-o(1))W>.41W.$$
All primes $Q$ count in $U$ for large $n$. Put $\eta=\max(E^{1/4},(\log n)^{-1/2})$. If $\eta>.1$, use $U\ll W$ from B015. Otherwise each composite in $U$ has a least prime factor $D<\ell\le\sqrt Q<n+1$. For $\ell>n^{1-\eta}$ the [C017](pass-017.md) bound on each proper dyadic scale costs in total $O((1+\eta\log n)W/\log n)=O(\eta W)$, including any central semiprimes.

For $\ell\le n^{1-\eta}$ there are $(\ell-1)f_\ell\le2$ eligible classes of $k\bmod\ell$, since $p>n\ge\ell$. On each, apply the [C016](pass-016.md) upper sieve to $pQ$ at $u=n^{\eta/16}<z$, with moduli $b\le u^8=n^{\eta/2}$ coprime to $\ell$. The exact joint survival product is
$$\prod_{s<u}(1-1/s)(1-f_s)\ll\frac{V(z)}{\eta^3\log n},$$
since the omitted product from $u$ to $z$ costs $O(\eta^{-2})$ by Mertens and $f_s\le2/(s-1)$. Each modulus has at most $3^{\omega(b)}$ forbidden combinations, and $\sum_{b\le R}3^{\omega(b)}\le\sum_{b\le R}\tau_3(b)\ll R\log^2(2R)$ by counting triples. This costs
$$\ll f_\ell W/\eta^3+ n^{\eta/2}\log^2 n$$
per prime. Summing gives $O(EW/\eta^3)+O(n^{1-\eta/2}\log^2 n)=O(\eta W)$, as required.

## C1: amplifying sparse splitting from a real zero

Use $a=1*\chi$ (Dirichlet convolution). It is multiplicative and nonnegative; $a(r\ell)\ge a(r)$ for any split prime $\chi(\ell)=1$, even when $\ell\mid r$. Write $K=C\sqrt q\log(2q)$ bounding the character partial sums by [Pólya–Vinogradov](https://arxiv.org/abs/2001.05114), equivalently by completing a finite interval with primitive Gauss sums and summing the harmonic Fourier bound.

Set $X=n^{.51}$. For $x\ge X$, split $\sum_{d r\le x}\chi(d)$ at $d=\sqrt{Kx}$. The first part, by counting $r$ and extending $\sum\chi(d)/d$ by partial summation, equals $xL(1,\chi)+O(\sqrt{Kx})$. The rest has at most $\sqrt{x/K}$ choices of $r$, each costing $O(K)$. Thus
$$A(x)=\sum_{s\le x}a(s)=xL(1,\chi)+O(\sqrt{Kx}).$$
For $\Re s>1$ sum the tail of $\zeta(s)L(s,\chi)$ by parts using $A(x)$. Subtract its leading term $L(1,\chi)X^{1-s}/(s-1)$; the remaining boundary term and integral extend to $\Re s>1/2$ with size $O(\sqrt K\,X^{1/2-\beta})$ at $s=\beta$ for large $n$. Since the product vanishes there,
$$\sum_{r\le X}a(r)r^{-\beta}=\frac{L(1,\chi)X^{1-\beta}}{1-\beta}+O(n^{-.004}).$$
Indeed $\sqrt{K/X}\ll n^{-.005}\sqrt{\log n}$ and $X^{1-\beta}\le e^{.51}$. With $M=\sum_{r\le X}a(r)/r\ge1$, this implies $L(1,\chi)\ll(1-\beta)M$.

Now $D^{11}>X$ eventually, because $11(1.3)/28>.51$. Multiply $M$ by the eleventh power of the reciprocal sum over split primes in $(D,n]$. Every product $r\ell_1\cdots\ell_{11}$ is in $(X,n^{12}]$. Its multiplicity is bounded absolutely: it has at most $12\log n/\log D=O(1)$ prime factors above $D$ with multiplicity, the ordered choices determine $r$, and the coefficient $a(r)$ never exceeds the product's coefficient. Moreover $f_\ell=0$ unless $\ell$ splits on this range (a prime dividing $n$ gives no reduced root), and $f_\ell\le3/\ell$. Consequently
$$M E^{11}\ll\sum_{X<s\le n^{12}}\frac{a(s)}s\ll L(1,\chi)\log n+n^{-.004}\ll\lambda M+n^{-.004}.$$
The same proof gives $\sum_{n^\epsilon<\ell\le n} f_\ell=o(1)$ along $\lambda\to0$ for **every fixed** $0<\epsilon<1$, taking any fixed integer power $j>.51/\epsilon$ and upper endpoint $n^{j+1}$.

## Matching the count, not just proving positivity

On such a sequence take fixed even $h\ge8$ and $y=n^{1/(10h)}<z$. Sieve the actual prime-$p$ rows for $Q$ free of primes below $y$, without imposing squarefreeness yet. Use B015's dyadic-exponent Bonferroni blocks with even degrees $h+2j$, $j\ge0$. The modulus budget including one lower correction is $y^{2h+5}<n^{.49}$, so the same weighted Bombieri–Vinogradov transfer applies. As there, the relative error has limsup tending to zero with $h$: the sum of block-error majorants is
$$\sum_{j\ge0}\frac{4(\log4)^{h+2j+1}}{(h+2j+1)!}\ \longrightarrow\ 0.$$
For fixed $h$, the splitting estimate gives $V(y)/V(z)\to1$ and $\sum_{y\le\ell\le D}f_\ell=o(1)$ (use any fixed $\epsilon<1/(10h)$). The rows with a prime factor in this range cost $o_h(W)$ by C2's progression sieve, now at cutoff $u=n^{1/(20h)}<y$ so that its moduli are coprime to the mark. The survival loss is bounded in terms of $h$, and the sum of errors is $\ll D n^{8/(20h)}\log^2 n=o(W)$. The remaining nonsquarefree $z$-rough rows cost $o(W)$ by B015. Taking $n\to\infty$ first and then $h\to\infty$ proves $U\sim W$. The first bound yields $P\sim W$.

**Scope.** This tests the character attached to the actual input, not an unrelated exceptional character. It gives no unconditional infinite family of inputs with such zeros and no proof on the typical nonsparse range.