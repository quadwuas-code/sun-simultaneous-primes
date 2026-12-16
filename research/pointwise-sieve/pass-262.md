# B262: One grid-wide prefix budget and the exact surviving quotient test

**R50 Persistent. Team B 45/100 (+0) on every-start genuine pairs.** [B261](pass-261.md), [Council 260](handoff-260.md). Both parts are classical. B1 obtains the squared discrepancy at the required scale. B2 cancels the entire contribution of each marked quotient with a detected small factor; the remaining composite dropouts are not estimated here.

## B1. Price all full-grid prefix discrepancies once

Use precisely [B261](pass-261.md) (159), $H=\lceil X^{.90}\rceil$, $\theta=.6485$, $q=Dd$ for an allowed dyadic $D$ and odd squarefree $d\le X^\theta$. For every global full bin that fits some high cell take all its integer prefixes $J'$; real endpoints contribute at most $1/\varphi(q)$ in the main term. Decompose the progression error into the principal term, primitive conductors $1<r\le X^{.36}$ and $r>X^{.36}$. The $\Theta(P)$ input is supported on primes exceeding every $q$. Thus primitivizing a character on this band has no nonunit loss.

**Uniform small conductors.** For $x=2X,4X$ and $y=2H$, [Timofeev, pp. 315, 318](https://www.mathnet.ru/links/164b73265c2e7026fd1d2b989908670d/im1297_eng.pdf#page=1) covers $x/2\le N\le x$, $h\le y$, all unit classes and $t\le X^{.36}$, since $x^{3/5}(\log x)^{2(A'+64)+1}<y$ and $X^{.36}<yx^{-1/2}(\log x)^{-(A'+64)}$ for every fixed $A'$ and sufficiently large $X$. Deleting proper prime powers over all moduli costs $X^{.86+o(1)}=o(HL^{-K})$ for each fixed $K$. The bound $O(HL/\varphi(t))$ per class and Cauchy with $\sum_{t\le X}\tau(t)^{2B'}/\varphi(t)\ll L^{O_{B'}(1)}$ absorb each fixed divisor weight by increasing $A'$.

For primitive conductor $r\mid q$, inversion expresses the contribution as $\varphi(q)^{-1}\sum_{t\mid r}\mu(r/t)\varphi(t)E_{J'}(t,u)$, with $E_{J'}(t,u)$ the same true progression error at $t$ (including the principal term when $r=1$). As in [B034](pass-034.md), each $d$ has at most $\tau(d)$ actual root classes after prescribing the odd residue. Even allowing all the dyadic moduli, the total coefficient of the maximal error at $t$ is at most
\[
 \varphi(t)\sum_{t\mid q,\ q\le X^\theta L^J}\tau(q)^{O_B(1)}/\varphi(q)
 \ll \tau(t)^{O_B(1)}L^{O_B(1)}.
\]
Hence uniformly per name and bin the small and principal costs together are $o(HL^{-A})$. This remains true with the individual prefix maxima in (159).

**Large conductors on the disjoint grid.** Set $Z_{I,q,u}=\max_{J'\subset I\ \mathrm{prefix}}|E_{J'}^>(q,u)|$ for the remaining contribution. Then
\[
 \sum_I\sum_q\sum_{u\bmod q}^{\times} Z_{I,q,u}^2
       \ll X^{1+\theta+o(1)}. \tag{160}
\]
Indeed within each full bin take its aligned binary subintervals $U$ down to singleton labels (zero pad each bin to the next power of two, independently). A prefix uses $O(L)$ pieces. By Cauchy followed by Parseval on units, the left side is at most
\[
 O(L)\sum_U\sum_{X^{.36}<r\le X^\theta L^J}
 \left(\sum_{q:\,r\mid q}\frac1{\varphi(q)}\right)
 \sum_{\chi\bmod r}^{*}\left|\sum_{P\in U}\Theta(P)\chi(P)\right|^2 ,
\]
where the conductor upper bound is $X^\theta$ times the fixed dyadic log allowance in (159). The parentheses are $\ll L^{O(1)}/r$. By the [C031](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4524ec239ff1c8d74f5083b4b7b3b2d07b4b62a0/research/factor-geometry/pass-031.md) primitive large sieve at $r\asymp R$, each block costs $\ll L^{O(1)}(H/R+R)\sum_{P\in U}|\Theta(P)|^2$. Each label is in one bin and $O(L)$ of its binary blocks, so the total input energy is $O(XL^3)$, **not** this amount per bin. Since $.90-.36=.54<\theta$, this proves (160) even for varying prefixes. The actual collision sum and original signed transfer must still be supplied.

## B2. Collapse all small-factor dropouts before estimating the exterior

Keep [B261](pass-261.md)'s original already-covered low-true subcell, not B1's whole grid. All sums here use its squarefree rough support and true $\mathcal L_I$. For each actual mark $v$ of the two allowed types, $x=\log_X v\in(.504,.540]$, put $r=Q/v$, $Y=X^{.648}/v$, $R=\log r$, and $S=\{p\mid r:p\le Y\}$. The mark-dependent set $S$ is a set of **primes of the quotient**, not of the mark. In particular it is not B251's small-prime set for the whole site.

Retain every signed low term $ve\le X^{.648}$. Let $h=|S|$, let $j,t$ count the pairs and triples in $S$ with product $\le Y$, and $j_p,t_p$ count those containing $p$. Then exactly
\[
 D_v=\sum_{\substack{e\mid r\\e\le Y}}\mu(e)\log(r/e)
     =(1-h+j-t)R+\sum_{p\in S}(1-j_p+t_p)\log p.
\]
Indeed $Y<X^{.144}$ and the through-$X^{.0464}$ roughness forbids four-prime terms; triples require $x<.5088$. This is an identity with every real mark and its actual sign, not an upper with repeated charges. For instance $h=1$ gives $\log p$, whereas $h=2$ with its pair too large gives $-R+\log p+\log q<0$. Neither sign by itself is the true quotient debit.

**Exact exterior paired by quotient.** On $h>0$, $r\gg X^{1.460}>Y$ is composite, so the full remaining signed sum over $e>Y$ equals $-D_v$ mark by mark. On $h=0$ the unit is the whole low part; that same exterior is zero at prime $r$ and $-R$ at composite $r$. Thus the entire large-product remainder, with no change of marks, is
\[
 -\mathcal L_I\!\left[\sum_v a_Q(v)
       \left(1_{h>0}D_v+1_{h=0,\ r\ {\rm composite}} R\right)\right].
\]
This cancels **all** low nonunits and their accompanying units at the first kind of quotient. It does not say the unit at a rough quotient is a prime count.

For the genuine residual let $U_2,U_1$ be the positive gross weights at $h=0$, respectively $\log r$ on two-prime marks and $\log Q$ on prime marks, summed with $\mathcal L_I$; let $C_2,C_1$ restrict the same weights to composite $r$. Then
\[
 W_I=U_2-U_1-(C_2-C_1).
\]
The concrete unpaid dropout test is $C_2-C_1\le U_2-U_1+.0005LV_D$ on this very cell. Every such composite has between two and thirteen distinct prime factors in $r$: $14(.648-x)>2-x$ throughout the band. Each prime exceeds the true $Y$, so its product with $v$ lies past the marked cutoff. In particular the directed reserve in B261 was **before** the $h=0$ condition and does not lower-bound this new $U_2-U_1$. The equality uses neither a new sieve law nor a prime-label substitution. No signed credit has been transferred to the strict high-by-long upper.

**Mutual checks.** B2 checked Timofeev’s input, the primitive inversion, the grid-wide Parseval grouping and support. B1 checked the local Möbius signs, triple boundary, exact quotient cancellation and residual cap. Internal checks only. Signed: sun_r50_b1 and sun_r50_b2.
