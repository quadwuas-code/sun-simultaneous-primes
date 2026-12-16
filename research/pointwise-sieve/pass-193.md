# B193: Ordered crossings on true rows and two centered reflected convolutions

**R37 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Keep the entire history at the first failure

With [B188](pass-188.md)'s signed sum $T$ in (75), its part $L_0$ on $r\le\beta$, and [B190](pass-190.md)'s $H_{.420}$ on **actual prime rows**, write $O_c=T-L_0-H_c$. We have
$$
 \boxed{\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}|O_{.420}|<.000151.} \tag{81}
$$
This is an absolute value **after** summation. In particular [B191](pass-191.md)'s credit now makes $.00307$ on $H_{.420}$ sufficient for the non-gap bound ($.00307-.00213+.000151<.00110$). Neither this relaxed bound nor Council 190's $.00231$ on $H_{.420}$ is proved.

At the first failure in [B189](pass-189.md), let $\ell$ be the new exponent, $x$ the preceding total and $p$ the parity of the preceding count. Rather than allowing all preceding lists, let $G_p(\ell,x)$ be their reciprocal density in $x$, **nonempty and retained**, all exponents in $(\ell,a)$, in decreasing order. Deleting their smallest exponent $u$ gives
$$
 G_p(\ell,x)=\frac{1_{p=1,\ \ell<x<a,\ 2x\le c}}{x}
       +\int_{\ell}^{\min(a,c-x)}G_{1-p}(u,x-u)\frac{du}{u},
$$
zero for $x\le0$, empty ranges zero. This enforces every previous test because the last one is precisely $x+u\le c$. The crossing constraints give $c-2\ell<x\le c-\ell$. Use $G_p$ in place of $F_{\ell,a}$ in B189's $B_D(c)$ and denote the results $B_{D,p}$. The smaller continuations are still summed with signs, so the **actual** remaining sieve and $\mathcal L_D$ in that proof are unchanged.

For $c=.420$ and [B190](pass-190.md)'s eight values of $D$, upper bounds are
$$
\begin{array}{c|rrrrrrrr}
 D&.5089&.4989&.4889&.4789&.4689&.4539&.4389&.4364\\\hline
 p=0&.019107&.022194&.026377&.032308&.041240&.067115&.145605&.175216\\
 p=1&.019405&.022541&.026789&.032807&.041848&.067915&.146643&.176269
\end{array}
$$
At the first level, $m=1$, the sign charged for any fixed $p$ requires only one eligible-count parity. Apply [B185](pass-185.md)'s two density bounds separately: for each of B190's first five intervals take the larger of $1.98B_{D,0}+1.35B_{D,1}$ and $1.35B_{D,0}+1.98B_{D,1}$, multiplied by its exact triangle area. This costs $<.00007026$ in either direction. For $m>1$ and later levels use B190 unchanged with $B_{D,0}+B_{D,1}$ on the last three columns. The costs are $<.00007932,.00000049,10^{-9}$ respectively, proving (81).

**Reproduction.** Take $N=16000$, $A=Na,B=Nb,C=Nc$. Start two zero arrays $U_{p,j}$ for $0\le j\le C$. For $i=A-1,\ldots,B$, first add $1/i$ to $U_{1,i}$, then in **increasing** order $2i\le j\le C-i$ add to both parities
$$
 U_{p,j}\ \mathrel{+}=\ \max(U_{1-p,j-i-1},U_{1-p,j-i})/i.
$$
After this update $NU_{p,j}$ bounds $G_p(\ell,x)$ for $\ell\ge i/N$ and $j\le Nx<j+1$, ignoring null endpoints. In fact the new smallest cell $i$ contributes mass at most $1/i$, and $N(x-u)$ lies in the indicated two cells, with threshold $u\ge i/N$ already covered. The singleton has its own source. At this $i$ sum
$$
 \frac{U_{p,j}}{i}\mathcal L_D\left(\min(c,(i+j+2)/N),i/N\right),
 \qquad C-2i-2\le j<C-i ,
$$
over the indicated $j$ and accumulate over $i$. This uses B189's monotonicity and $x+\ell\le c$. Round each increment and summand upward to $10^{-20}$.

Separately, replacing the summands by $BU_{p,j}/i^2$ gives bounds $.00001063,.00001070$ in parity order. In [B192](pass-192.md)'s **model only**, first failures in the two groups have opposite signs after the exact $b/\ell$ continuation. Thus $|\lambda-1/64|<.00001070$, sharpening its benchmark to $.0022911<h_*<.0023047$. This smaller model price cannot replace (81).

## B2. Two centered convolutions for exact reflected factor patterns

Under [B191](pass-191.md)'s hypotheses let $W_0=\exp(L^{.114})$, $w=\exp(L^{.117})$, $V_w=\prod_{p\le w}(1-1/p)$. Put
$$ \mathcal R(m)=1_{P^-(m)>w}/V_w,\qquad \Lambda_w(m)=\Lambda(m)1_{P^-(m)>w}. $$
Use Dirichlet convolution. Let $A_s$ be [B152](pass-152.md)'s prime indicator of $\mathcal S$ divided by $\mu$, $z$ fixed. For $0\le i\le j$ take intervals of primes in $[X^{a_*},X^{b_i}]$ for fixed $a_*>0$, $.02\le b_0<\eta$, $\sum b_i<1$ and fixed $j$. Let $A_i$ be each prime indicator divided by its **exact** reciprocal mass, assumed $\ge R^{-C}$ for a fixed $C$. Set $B=A_1*\cdots*A_j$, the identity if empty. Each of
$$ f_1=(A_0-A_s)*\mathcal R,\qquad f_2=A_0*(B*\Lambda_w-\mathcal R) \tag{B} $$
satisfies **both** [B152 (B2),(B3)](pass-152.md) with $W_0$ replacing $W$, at $X^{\kappa}\le Y\le X^{.06}$, $\kappa=(b_0+\eta)/2$. Constants can depend on fixed parameters. Intervals can vary with $X$; this also holds over any $R^{O(1)}$ prescribed choices by increasing the saving. The point is to compare a marked rough population to one with a von Mangoldt gate on the last factor. We do not yet assert this on prime pairs.

### Pole matching includes all small moduli

Use [B150 (B1)](pass-150.md)'s log-kernel method with B152's translate by $t_0$. For $q\le W_0^{C'}$ with $C'$ fixed, every prime dividing $q$ is below $w$, so nonunit classes contribute zero. For a unit-class character $\chi$ put $x_p=\chi(p)p^{-s}$; the twisted series are
$$ \mathcal R(s,\chi)=\frac{L(s,\chi)}{V_w}\prod_{p\le w}(1-x_p),\qquad \Lambda_w(s,\chi)=-L'/L(s,\chi)-\sum_{p\le w}\frac{(\log p)x_p}{1-x_p}. $$
Both have residue **one** at $1$ for every principal character, since the Euler factors missing from $L$ are exactly restored in the first residue. All prime polynomials $A_s,A_0,\ldots,A_j$ take value one there for these characters. Thus each full difference is holomorphic through the shift on #003; in particular the composite term is not a subtraction of two unrelated major-arc bounds.

For $|t-t_0|\le E=\exp(L^{.20})$ shift B150's smooth Mellin integral by $-L^{-.70}$. The small Euler factors and correction cost $L^{O(1)}$ by Mertens. On this line the $L$ and logarithmic derivative costs are polynomial in conductor and height, with a possible $O(L^{.70})$ pole allowance, by B150's pole-removed disk argument. The normalized prime polynomials cost together at most $O_z(\exp((\sum b_i)L^{.30}))$ since the source upper exponent is below $b_0$. Thus after smooth integration the bound is
$$ \exp(-(1-\sum b_i)L^{.30}+O(L^{.20})), $$
which pays this whole range.

### Use only the first factor at high ordinates

Cut the kernel at $|t|=X^{1-(b_0+\kappa)/2}$, with a power-saving tail since $Y\ge X^\kappa$. For $|t-t_0|>E$ split the **outer** prime polynomial into dyadic pieces. Use B150's shifted Perron and partial summation for B152's translated frequencies (extra Mellin height $\le\sqrt E$); even after normalization the prime bound is
$$ R^{O(1)}L^{O(1)}(X^{-.1\min(a_*,a)}+E^{-1}), $$
where $a$ is B152's source exponent. The **entire remaining cofactor**, including $B$ when present, has length $\gg X^{1-b_0}$ on each enlarged product box. Its coefficients are $R^{O(1)}L^{O(1)}$ there: each integer $\le8X$ has boundedly many choices of fixed-power prime factors. Its integrated square with reciprocal weights thus costs $R^{O(1)}L^{O(1)}$ by the same mean value estimate, uniformly in the ordinate translate. This also pays the discarded smooth Mellin tail using the trivial prime bound and the integral triangle inequality. As $R^{O(1)}=\exp(o(L^{.20}))$, this proves the log-kernel square bound $\ll\exp(-cL^{.20})$. Desmoothing and summing progression choices as in B152 prove its (B2), taking a larger fixed kernel exponent since the input bound is $W_0^{o(1)}$.

Finally each difference in (B) is a **single** Type II sum in [Matomäki–Radziwiłł–Shao–Tao–Teräväinen, Definition 4.1(ii), Theorem 4.2(iii)](https://arxiv.org/pdf/2411.05770v2#page=39). For this step only, cut cofactor coefficients at $8X$. Their bounds and the outer coefficients are $W_0^{o(1)}$, giving all second and fourth moments for inverse parameter $W_0^{-D-2}$ for any fixed saving $D>0$. The short-side range $[X^{\min(a_*,a)},X^{b_0}]$ excludes the short-box alternative since $b_0<\kappa$. Thus B152's single-common-twist and variation argument gives its (B3), absorbing $W_0^{o(1)}$ also in the witnessing progression step. No subtraction of separate Type II inverse conclusions is used.

**Mutual checks.** B2 checked the sorted-prefix recurrence, parity sums and signed costs in B1. B1 checked the imprimitive residues, translated low and high estimates, the Type II definition, length and variation alternative in B2. Internal review only. Signed: sun_r37_b1 and sun_r37_b2.
