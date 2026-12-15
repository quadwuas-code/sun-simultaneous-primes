# B114: Retain suppressed starts in short-interval prime-pair counts

**45/100 (+0).** B2 proves a two-sided signed comparison on every legal class, and a positive lower when a conductor coordinate cancels the extra linear bias or there is no retained character. B1 transfers this to simultaneous counts of actual pairs and isolates the remaining aligned part of the original mixed test. The zero-hit set satisfies a stretched-exponential bound, not a pointwise exclusion. These are internal deductions.

## B1. Same-offset pairs in short intervals and classes, with the real correction intact

Let $X<n\le2X$, $L=\log X$, $H=\lfloor X^{.07}\rfloor$, $Y=X^{.49}$. Take [B113](pass-113.md)'s parameters, including $Z=\exp(L^v)$, possible $\chi$ and $(u,v,d)$. For $r\le\exp(L^{.110})$, in the retained case require either $w/(w,r)\ge L$ or an odd prime dividing $(w,n)$ but not $r$. When inactive impose no additional restriction. Take $j\bmod r$ legal, meaning $((n+j)(n+j^2),r)=1$. Put
$$
 S_y^{(r)}(n)=\prod_{\ell\le y,\ \ell\nmid r}\frac{1-g_n(\ell)}{1-1/\ell},
 \qquad d_{n,r,j}=\mathbb E_t B(X,n+t^2),
$$
where $t$ is uniform on lifts of $j$ modulo $[r,w]$ with $((n+t)(n+t^2),[r,w])=1$. Such lifts exist by [B097](pass-097.md). In particular $d_{n,1,0}=d_n$. Except on $O(X\exp(-cL^u))$ starts, **simultaneously** for all such $r,j$ and all intervals $I\subset(0,H]$ with $|I|\ge H\exp(-L^{.110})$, we obtain
$$
 \boxed{\displaystyle
 \#\{k\in I:\ k\equiv j\bmod r,\ n+k,\ n+k^2\ {\rm both\ prime}\}
 \ge .070\ \frac{|I|r}{\varphi(r)^2L^2}\,S_Y^{(r)}(n)d_{n,r,j}.}            \tag{A1}
$$
This includes the full prefix even on the potentially suppressed starts: in the retained case $w\ge L$ eventually since $1-\beta<L^{-.55}$ and [B056](pass-056.md) gives $1-\beta\gg w^{-1/2}/\log^2(2w)$. It is not an asymptotic, nor a guarantee for every input.

### Unfreeze the interval and use the quadratic transfer

In B2's comparison below use $\lambda=H/X$, the smooth probability bump $w_0$ of [B112](pass-112.md) of supremum at most $1.001$, and all the weights $\delta^{-1}w_0((t-s)/\delta)$ on grid intervals $[s,s+\delta]\subset[0,1]$ of mesh $\exp(-1.5L^{.110})$ and length $\delta\ge\exp(-2L^{.110})$. There are fewer than $\exp(4L^{.110})$ of these. For each $n,I$ take a grid interval inside $I/(\lambda n)$, rounding inward. Since $H\le\lambda n\le2H$, the chosen length has $\delta\lambda n\ge |I|/1.001$ eventually. Thus B2, the nonnegative weight $B(X,Q)$ and $b\le1_{\rm prime}$ yield, with $p=n+k$, $Q=n+k^2$,
$$
 \sum_{\substack{k\in I,\ k\equiv j\bmod r\\ p\ {\rm prime}}}
 A_Z(n,p)B(X,Q)
 \ \ge\ \frac{.07059}{1.001^2}
        \frac{|I|r}{\varphi(r)^2L}S_Z^{(r)}(n)d_{n,r,j}.
$$
Here $G_Z^{(r)}/V(Z)=(r/\varphi(r))S_Z^{(r)}$ since every prime of $r$ is $\le Z$. This accounts for the **second** progression factor.

Use [B113 (A)](pass-113.md) and Markov to pass to the count of genuine pairs. All model terms have $B(n,Q)\ge(1-O(1/L))B(X,Q)$ and $\log n=L+O(1)$, and each main scale in (A1) with $Z$ instead of $Y$ is at least
$$
 H\exp(-2L^{.110})L^{-O(1)}
 \times\begin{cases}\exp(-O(L^{.135}))&\text{if retained},\\1&\text{otherwise}.\end{cases}
$$
Indeed use B056's real-zero lower and the elementary local bounds of B110. This is $H\exp(-o(L^u))$ in either band; the maximal transfer thus costs a vanishing relative error outside the stated exceptional budget after decreasing $c$. Finally $S_Y^{(r)}/S_Z^{(r)}=S_Y/S_Z$ **independent of $r$**. By B110's CRT tail, $S_Y/S_Z\le1.001$ except at $O(X/Z+Y^2+\log L)$ starts, which fits since $v>u$. As $.07059/1.001^3>.070$, this proves (A1).

### The exact mixed sum and the one class that might keep it large

Retain [Council 110](handoff-110.md)'s **original** $E=\{N(n)<.015\,S_Y(n)H/L^2\}$, $D_n$, $S_n$, $M$, and prime on the sum. Define $R_*$ to be empty unless there is a retained $\chi$ with $1-X^{\beta-1}<3/14$. In that case let $R_*$ be precisely B113's starts with all quadratic signs $+1$ on legal lifts; thus $w\mid24n$. Then
$$
 \boxed{\displaystyle
 \sum_{n\in E}'D_n^2(S_n/M)_+
 \ll_\epsilon X\exp(-c'L^u)
          +\mathbf1_{R_*\ne\varnothing}\,Xw^{-1+\epsilon}
 \quad(\epsilon>0).}                                                       \tag{A2}
$$
In contrast, on the subset $\{N(n)=0\}$ the second term is **not needed**. Indeed off the exceptions of (A1) there is always a genuine hit, and membership in $E$ requires $d_n<.015/.070=3/14$, which forces $R_*$. To charge all rows use [B111](pass-111.md): $|S_n|/M\ll1$, and $\sum_n D_n^4\ll X$ by the same proof since the possibly amplified rows use a single high conductor $w'$ with $O(X/w')$ such rows, $D_n^4\ll (w')^{1/2}$ by Siegel at exponent $1/8$. Cauchy pays the exceptions of (A1). More generally $\sum_n D_n^{2p}\ll_p X$ for each fixed $p>1$ by taking exponent $1/(4p)$; Hölder on $O(X/w)$ rows gives the second term. No equality of the two conductors was used.

The possible $R_*$ charge has **not** been deleted, even though (A1) supplies pairs on its nonexceptional rows. Neither the stretched-exponential upper nor the total in (A2) reaches the singleton price $L^{-3}$.

## B2. Signed comparison on legal classes with the true quadratic correction

Use [B113](pass-113.md)'s $H,L,w,\chi,\beta,Z,u,v,d$, real factor $B(X,Q)$ and minorant $b$. Put $f_n(t)=n+(t-n)^2$, $\lambda=H/X$, $I_Z(m)=\mathbf1_{P^-(f_n(m))>Z}$. For $r\le\exp(L^{.110})$ and a legal offset $j\bmod r$ (both $n+j,n+j^2$ units modulo $r$), define
$$
 m_0=[w,r],\qquad
 \mathcal T=\{t\bmod m_0:\ t\equiv n+j\bmod r,\ (t f_n(t),m_0)=1\},
 \qquad G_Z^{(r)}=\prod_{\ell\le Z,\ \ell\nmid r}(1-g_n(\ell)).
$$
Use uniform means on $\mathcal T$:
$$
 d_{n,r,j}=\mathbb E_t B(X,f_n(t)),\qquad
 e_{n,r,j}=\mathbb E_t\chi(t) B(X,f_n(t)),
$$
with $d_{n,r,j}=1$, $e_{n,r,j}=0$ when inactive. We have $|e_{n,r,j}|\le d_{n,r,j}$ and $d_{n,r,j}\gg\exp(-O(L^{.135}))$ by B113, including under full suppression.

Fix a nonnegative smooth probability density $w_0$ supported inside $(0,1)$, of supremum at most 2. Use any list of at most $\exp(10 L^{.110})$ affine weights
$$
 v_0(t)=\delta^{-1}w_0((t-s)/\delta),\qquad
 0\le s<s+\delta\le1,\quad \delta\ge\exp(-2 L^{.110}).
$$
Here $\mathcal W_\lambda$ and $W_0$ use the same $v_0$; $W_0$ is at B113's $\lambda_0=\exp(-L^{.17})$. Outside $O(X\exp(-L^{.151}))$ starts, simultaneously in all these choices and **every** legal $r,j$,
$$
 \begin{aligned}
 &\mathcal W_\lambda\!\left(
 b(m)\mathbf1_{m\equiv n+j\bmod r}\,I_Z(m)\,B(X,f_n(m))\right)(n)\\
 &\qquad=\frac{G_Z^{(r)}}{\varphi(r)}
 \left\{d_{n,r,j} W_0 b(n)+e_{n,r,j} W_0(b\chi)(n)
                 +o(d_{n,r,j}/L)\right\}.                            \tag{B1}
 \end{aligned}
$$
The twisted term is omitted if inactive. Thus the left side is at least
$$
     (.070614705622-o(1))
         \frac{G_Z^{(r)}d_{n,r,j}}{\varphi(r)L}                         \tag{B2}
$$
when inactive, or if **either** $w/(w,r)\ge L$ **or** some odd prime $\ell\mid(w,n)$ does not divide $r$. A new sign estimate is needed to conclude this from (B1) on unrestricted retained classes.

### Scale and class costs

The comparison [B113 (B)](pass-113.md) persists for the indicated list. Indeed the normalized Mellin multiplier is an average of $(1+\rho t)^{i\tau}$ against $v_0(t)$, so its absolute bound one and the low-frequency difference bound are unchanged. Its high tail is $\ll_N(1+\delta\rho|\tau|)^{-N}$ by rescaling, and $\delta\lambda X^{.9301}\ge X^{.00009}$ eventually. Plancherel therefore uses the same product estimates. Integer motion costs $X^{o(1)}/H$ since derivatives cost at most $\delta^{-2}=X^{o(1)}$. The omitted-order and close-prime mean bounds may lose a factor $O(1/\delta)$ by using the supremum, and last-prime partial summation loses the same by total variation. Both fit B113's strict margins, including the varying list by a union bound. Long shape integrals are still uniform: all normalized weights have mass one, the endpoint range shrinks inside the same long interval and clipped integrals are bounded by the uncut ones. Thus the same principal constants hold. We may use additive class error $O(\exp(-L^{.152}))$.

### Condition first, then bracket away from the conductor

Every prime dividing $m_0$ lies below $Z$; every $m$ charged by $a$ or $b$ is a unit there. For fixed $t\in\mathcal T$ the real quadratic factor is constant. On primes through $Z$ not dividing $m_0$ use the elementary-symmetric upper and last-order error $U,E$ of [B111](pass-111.md) in **one** group, at even order $J$ nearest $(\log L)^2$. With $I'$ the corresponding survival indicator, $bU-aE\le bI'\le bU+6aE$. The summed root densities are $O(\log L)$; the degree-$J$ density is at most $(O(\log L))^J/J!$, smaller than every inverse log power. The full survival $G'=\prod_{\ell\le Z,\ \ell\nmid m_0}(1-g_n(\ell))\gg(\log Z)^{-2}$, so this error is negligible even relatively.

For a retained divisor $h$ from these brackets use the units solving $h\mid f_n(m)$ together with $m\equiv t\bmod m_0$. All moduli $m_0 h$ are $\le\exp(L^d)$ since $h\le Z^J$, $v<d$. Their roots and classes, even summing over $t$, cost at most $\exp(O(L^v(\log L)^2))$ terms. Apply B113 (B): the main per divisor for $b$ is
$$
 \frac{W_0 b(n)+\chi(t)W_0(b\chi)(n)}{\varphi(m_0)}
                 \prod_{\ell\mid h}g_n(\ell)
$$
by CRT, with the usual omission. The same rule for $a$ costs at most $2W_0a(n)$ in the numerator. Bracket errors thus contribute $o(G'/(\varphi(m_0)L))$ for each $t$ **before multiplying by its nonnegative real factor**. The summed additive errors are $\ll\exp(-L^{.151})$, negligible even against the suppressed right-hand scale in (B2). Finally
$$
 \frac{|\mathcal T|}{\varphi(m_0)}
    =\frac1{\varphi(r)}
        \prod_{\ell\mid w,\ \ell\nmid r}(1-g_n(\ell))>0
$$
by lifting the fixed unit classes, including prime powers. This proves (B1).

### A free conductor prime cancels the extra linear wave

If an odd prime $\ell\mid w$ does not divide $r$, CRT leaves that coordinate uniform among its legal units. When $\ell\mid n$, $f_n(t)=t^2\bmod\ell$ so the quadratic sign is constant and the linear sign sums to zero: $e_{n,r,j}=0$ exactly.

Otherwise when $w/(w,r)\ge L$ there is a free odd $\ell\to\infty$ uniformly: the odd part of the primitive real conductor is squarefree and its dyadic part divides eight. If $\ell\nmid n$, the local quadratic and linear means each have magnitude at most $2/(\ell-3)$ by B113 and deletion of at most two forbidden roots. The product sign has local mean of magnitude at most $2\sqrt\ell/(\ell-3)$. Indeed for $\ell\nmid n(n+1)$ the cubic $t f_n(t)$ has three distinct geometric roots; apply [Hasse's bound, Sutherland, Theorem 8.1](https://math.mit.edu/classes/18.783/2015/LectureNotes8.pdf#page=1) to $y^2=t f_n(t)$, counting the one point at infinity. Nonlegal terms in the product sum vanish. For $\ell\mid n+1$ the cubic is $t^2(t+2)$, whose complete character sum has magnitude one. Thus $d_{n,r,j}=1+o(1)$ and $e_{n,r,j}=o(1)$ in this case. Together with B113's $|W_0(b\chi)|\le384/L$ and principal lower, these facts prove (B2). The argument uses the **joint** legal mean; multiplying separate sign averages would not suffice.

**Mutual checks.** B1 checked the varying smooth weights, sieve and class errors, lift counts, tilted sign, Hasse bound and degenerate cubic. B2 checked the grid lengths, second progression normalization, uniform transfer under suppression, common tail, threshold $3/14$ and the mixed Hölder bound without matching conductors. Signed: sun_r21_b1 and sun_r21_b2.
