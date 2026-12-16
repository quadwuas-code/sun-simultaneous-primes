# B226: Multiplier heights and a four-distinct-primes curvature test

**R44 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [Handoff 225](handoff-225.md). Both estimates are classical, with separate notation. Neither uses the external #003 strip or proves the prime triple estimate.

## B1. Remove low-height multiplier pairs inside the square

Classically take the exact [Council 225](handoff-225.md) B1 scope, with $s=\lfloor X^{.3328}\rfloor$ and [B225](pass-225.md)'s moving coefficients. Put $P=X^{.0097}R^2$. In $|G_B(x)|^2$ keep only the ordered pairs $t,u$ with $\max(t,u)/(t,u)\le P$, writing $U(x)$ for this part. Then
$$
 \boxed{\displaystyle\sum_{r,d}\sum_x^*|U(x)|^2
 \ll T(sB)^2\big(D+s^2 P^2\big) X^{o(1)}.}                 \tag{116}
$$
This is inside $T(sB)^2R^4 X^{.68515}$ since $.6656+2(.0097)=.6850$ and $D\ll X^{.6851}$. In particular the **whole** target holds for $R\ge X^{.0051}$ (bounded dyadic constants absorbed). At smaller $R$ the norm triangle leaves only high-height pairs on **both** sides, without charging the mixed terms separately.

For a fixed pair let $A_{tu}(z)$ be its weighted histogram of $ta-ub\equiv z\pmod d$, including both root weights with the second conjugated and $\beta_t\overline{\beta_u}$. On CRT coordinates let $\Pi=\prod_{p\mid d}(1-\mathbb E_p)$, each mean averaging the $p$ coordinate only. The exact Gram entry against a second pair $v,w$ on unit frequencies is
$$
 d\langle\Pi A_{tu},\Pi A_{vw}\rangle
 =\sum_{z,z'} A_{tu}(z)\overline{A_{vw}(z')}
                \sum_{e\mid(d,z-z')}e\mu(d/e)
$$
with counting inner product linear in the first slot, by additive orthogonality. Thus for the residual pairs the projection must stay **before** absolute values. On the sparse part we may instead bound the squared norm of the entire projected sum by its unprojected counterpart. There are $O(BP)$ allowed pairs by summing $O(j)$ primitive pairs of height $j$ with $O(B/j)$ dilations. By [B224 (113)](pass-224.md) the absolute coincidence cost is $\ll TD(sB)^2 X^{o(1)}$ since $B^2\ll s$. For every other quadruple, [B216](pass-216.md)'s nonzero eliminant permits subpower choices of $d$ for fixed starts and multipliers. This costs $\ll T s^4 (BP)^2 X^{o(1)}$, proving (116). The argument also permits any common list of $O(BP)$ ordered pairs with moving subpower weights. It does not bound the dense projected remainder.

## B2. The full moving-curvature problem reduces to distinct labels

Keep [B225](pass-225.md)'s $H=\lfloor X^{.280}\rfloor$, $Y=5H$, $M_\alpha$ and anchors. Let $\mathcal T$ run over consecutive $H^2$-tiles of $[X,2X)$, truncating the last, and write
$$
 \mathcal M=\sum_{\mathcal T}\sup_{\alpha\in\mathbb R}
       \sum_{x\in\mathcal T+[-3H,3H]} M_\alpha(x)^4
$$
on those anchors. For $v=(0,a,b,a+b)$ set
$$
 C_4(m;a,b)=\sum_{\substack{p_1,\dots,p_4\in\mathcal P\\\text{all distinct}}}
       \prod_{i=1}^4(1_{p_i\mid m+v_i}-1/p_i)
$$
with [B224](pass-224.md)'s prime range. A prime on the shift sum below means $ab(a-b)(a+b)\ne0$ and $|a|+|b|<Y$. Then
$$
 \boxed{\displaystyle
 \mathcal M\ll X^{o(1)}\left[XY^3+Y\sum_{\mathcal T}\sup_\alpha
 \left|\sum_{a,b}'(Y-|a|-|b|)e(2\alpha ab)
                     \sum_{m\in\mathcal T}C_4(m;a,b)\right|\right].}       \tag{B}
$$
This keeps **one arbitrary curvature per tile**, not a common prescribed list. The two opposite pairs are centered at $m+(a+b)/2$, with displacements $(a+b)/2$ and $(a-b)/2$, including half-integers.

Expand the interval and slope together at logarithmic Fourier cost on $\mathbb Z/(2Y)\mathbb Z$ (geometric sum). Majorize the fourth power of the maximum by the sum of fourth powers of the full transforms over the $2Y$ grid slopes. Orthogonality then imposes $h_1+h_2=h_3+h_4$ exactly; write the four offsets as $h,h+a+b,h+a,h+b$. Their quadratic difference is $2ab$. For fixed $a,b$ there are $(Y-|a|-|b|)_+$ choices of $h$. Shift $x+h=m$ back to the original tile with $O(Y)$ endpoints per choice, costing $\ll (X/H^2)Y^5 X^{o(1)}$ overall since $C$ is subpower. The $O(Y)$ degenerate shift pairs cost $\ll XY^3 X^{o(1)}$ as well.

On the remaining shifts, a repeated prime label $p>2Y$ in $j$ positions can divide at most one of the corresponding integers. Hence the product of their **absolute** centered factors has mean $\ll p^{-j}$ modulo $p$. A tuple with repetitions has at most three distinct primes, so the joint period is at most $X^{.870}<X$. Drop all phases and sum over the full union of tiles; CRT gives cost $\ll X\prod_p p^{-j_p}$ per tuple. Summing the repeated labels saves $X^{-.281+o(1)}$ by $\sum_{p>X^{.281}}p^{-2}\ll X^{-.281}$, proving (B). This argument cannot be applied to four distinct labels: even the smallest such period exceeds $X^{1.124}$. A bound $\ll X^{1-.0002-\epsilon}Y^3$ for the sum of tile suprema in (B), for some fixed $\epsilon>0$, would suffice; that signed bound remains open.

**Mutual checks.** B2 checked the unit projection, primitive heights, coincidence and nonzero counts, and the large-$R$ cutoff. B1 checked the exact slope orthogonality, centered pairs, endpoint losses and repeated-label CRT bound. Internal review only. Signed: sun_r44_b1 and sun_r44_b2.
