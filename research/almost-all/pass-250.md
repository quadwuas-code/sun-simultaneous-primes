# A250: Signed inside translations and shifted energies with varying marks

## A1. A signed inside translation lowers the cap to 21.5

Under [A248 (1)](pass-248.md)'s **same** classical hypothetical exact match with $\Delta\le48$, at most three outer competitors with multiplicity and all other conditions, one may take
$$
                \boxed{f(v)=\min(8+(25/8)\log v,21.5).}             \tag{1}
$$
The auxiliary $e=1$ fourth trace supremum remains $\gg\log Y'$ on a set of scales of measure $\gg1$, with the moving strip and both $.0005$ floors. No #003 or #384. Neither zero hypothesis is established.

### Kill the first-order error, including at a boundary atom

[A249](pass-249.md) handles the original long laws. Put $h=10^{-6}$ and let $U_h$ be the law of the sum of two independent uniforms on $[0,h]$. For each atom shift toward the interior using the signed law
$$
                    (150 U_h-U_{150h})/149
$$
or its reflection, retaining the rotation at the projected frequency as in [A235](pass-235.md). For [A220](pass-220.md)'s split atoms apply the **same** signed translation to both members after splitting. There is room since $300h+\pi/10^6<.025$. The law has mass one, zero first moment, absolute mass at most $M=1.014$, and half its second absolute moment at most
$$
        B=\frac7{12}\frac{150+150^2}{149}h^2<8.88\cdot10^{-11}.
$$
In the limiting strip at fixed cutoffs a rotated order with maximum absolute relative frequency $F$ among its entries has second derivative bounded by $(F+75)^2$ at each strip coordinate. Its integrated change is therefore at most $B(F+75)^2$. Charge omitted terms and any separately bounded orders by $M$ times their unsigned prices, and divide the whole test by $M$ at the end.

### Compact masks

In [A246](pass-246.md) sharpen the three subtracted kernels using $K(t)=\min_{v=500,575}v/(v^2+t^2)$. For an interior match at $0,U$, respectively, use these three distance bounds in the two [A224](pass-224.md) boxes:
$$
 (350,840,1350),\ (350,1190,1043);\qquad
 (325,635,1035),\ (635,960,500).
$$
Indeed $U>307$ in the first box, $U>535$ in the second. By A246 the near short price is below $.0068$ in every case using $\lambda(B_{\rm old}-\sum K)$ plus $.00165$ in the first box only, with [A244](pass-244.md)'s budget $B_{\rm old}$. For an endpoint match use $(840,1190,2190)$ at $-V$ or $(1043,1350,2190)$ at $W$, in either box. Thus before the endpoint gain the near price is at most $.02334-4.137\sum K<.0204$.

With $z=e^{-.325(21.5)}$, the full short coefficient against each leading partner is therefore at most
$$
 \max\{.0068+28.65z,\ (.0204+28.65z)e^{-.325(1.13)}\}<.03326
$$
by A249. Hence the omitted cost before $M$ is at most
$$
 .03326(2+2e^{-.65(1.13)})+.000281(2+2e^{-.32(1.13)})+.00248<.102 .
$$
[A225](pass-225.md)'s masks leave $.114-.00002-.102M-16(1425)^2 B>.0076$ before division.

### Triple and split masks

In [A248](pass-248.md)'s remaining middle-best tests a fourth entry $W$, if present, loses at least $2.10$ by [A222](pass-222.md): $W-U>1200$ also in the $W\ge10^9$ case. Thus the unsigned omitted price is below
$$
 .05174(1+2e^{-.65}+e^{-.65(2.10)})
 +.000281(1+2e^{-.32}+e^{-.32(2.10)})+.00248<.123.
$$
For a single uniform use A235's ordinary replacement at cost $16(2h/.05)$, fitting beside $.851+.123+.0061+.00004$. For [A215](pass-215.md)'s discrete masks alone or [A219](pass-219.md)'s discrete case $W\ge10^9$, the total cost is below
$$
 .851+M(.123+3(.0008)+.000004+6(.000002))+9(2075)^2B<.985,
$$
since the distant self costs at most $(2/(hW))^2$ per component and the three drops allow for [A216](pass-216.md).

For A220's split atoms the six mixed orders involving $W$ now cost at most $3000(e^{-.325(2.10)}+e^{-.65(2.10)})/(10^6-1500)<.0023$ per component by the strip antiderivative. The self still reverses phase within each translated pair. Use A248's derivative sum **before** the signed translation for the half-mass split. The margin before division exceeds
$$
 1-.851-6885\pi/(2\cdot10^6)-M(.123+.0023+75\pi/(2\cdot10^6))
                  -9(1575)^2B>.009.
$$
All margins exceed $.005$ after normalization. Apply A248's empty shell, bounded-density distant transfer and signed sieve as before. No fourth competitor or every-start result follows.

## A2. Both shifted energies, even for slowly varying marks

Take the actual rows, packets, translates, prime cutoffs and original grids of [A245 (2)](pass-245.md). Classically, without #003 or #384, use
$$
 H=X^{.2016},\qquad L=\lfloor X^{.001}\rfloor,\qquad
 T=X^{.1432}\ \text{or}\ X^{.1449}.
$$
Allow independent $1\le T_i\le T$, $|\sigma_i|\le2$ and real phases $|\Phi_i''|\ll HT$, $|\Phi_i^{(j)}|\ll_j H^j$ for $j\ge3$, with arbitrary linear part. In the row $Z_{iv}$ at $r_{iv}=(v+\sigma_i)/V$ allow unit-bounded prime marks $c_{ip}(r_{iv})$ chosen separately per window and prime. They may be constant as assigned, or satisfy either smooth derivative prices $\ll_j X^{.1458j}$ for all fixed $j$ or a Lipschitz bound $\ll X^{.1434}$ in $r$. With the same union $I_i$ of up to $L$ disjoint bands of length at most $H/T_i$,
$$
 \boxed{\displaystyle M^2\sum_i\frac V{W_i}\sum_{\ell\in I_i}
 \left|V^{-1}\sum_v\chi_i(r_{iv})Z_{iv}
    e(-\ell v/W_i-\Phi_i(r_{iv}))\right|^2
       \ll L X^{-.00473}.}                                          \tag{2}
$$

### Smooth marks and the distinct-prime square

Use [A245](pass-245.md)'s good-sample adjoint for a single band index. The same unshifted full detector controls all marked rows since their absolute bound uses only $|c_{ip}|\le1$. Split the **tests** as in [A240](pass-240.md) at length $1/T$, after constructing them with the actual shifts and original grids. Subtract the tangents, putting a slope $a$ into the modulation by $a/V$ on integer $v$ and keeping the constant $a\sigma_i/V$. The remainder has first derivative $O(H)$; period Parseval and the product rule still give summed derivative energy $\ll P_0$, the one-index good energy. Pay bounded Cauchy over colors in the positive adjoint norm before Poisson.

In [A216](pass-216.md)'s real column at $m=p(v+\sigma_i)$ freeze the mark at $r=y/(pV)$. Its new derivative price $X^{.1458}<H$ fits the same pointwise linearization error $O(X^{-.10})$. The kernel neighborhood still has thickness $o(1/T)$, so only boundedly many pieces meet it. The Poisson factor is $\overline{c_{ip}(r)}e(-(k+\alpha)\sigma_i)$, with the carrier cancellation unchanged. [A231](pass-231.md)'s zero detector bound $X^{-.02498}$ holds since $P\gg T$, $H<W$. For equal primes and nonzero harmonics [A232](pass-232.md)'s phase separation holds within each color, with $|c_{ip}(r)|^2$ in the amplitude at derivative prices below $H$.

For distinct primes keep **both marks in the label amplitude** at $r,r/h$, $h=p'/p$, not in [A214 (2b)](pass-214.md)'s Fourier expansion of the second test. Shorten the smooth sample cells to
$$
 \lambda=\min(W/F,X^{-.1458}),\qquad q=X^{-.02482},\quad Q=X^{-.01054}.
$$
Thus mark derivatives cost $O_j(\lambda^{-j})$, $F\lambda\le W$, $\lambda T\le1$ and
$$
 qW\lambda\gg X^{.00340+o(1)},\qquad
 (\lambda\sqrt F)^{-1}\le X^{o(1)}u,\quad u=X^{-.01411}
$$
since $X^{.32}\le F\le X^{.375+o(1)}$. The high-cell square before binning is still $\ll X^{-.02005+o(1)}$ by A231. Shortening does not repeat the incidence cost: integrate each absolute majorant over the whole window using bounded cell overlap.

Use [A247 (2)](pass-247.md) and [A249 (2)](pass-249.md) respectively. At the core $b=q$ the integrated excess over $Cb^2d_0$ is $\ll X^{o(1)}E_0$, $E_0=X^{-.02498}$, also paying the first shell at $q$. At $b=X^{-y}>q$ it is $\ll X^{o(1)}(E_0+bX^{-e(y)})$ with $y/2+e(y)\ge.01089$ in both cases. Apply [A244](pass-244.md)'s single coarse Cauchy loss. The smooth cutoff and amplitude bounds allow repeated parts on derivative-separated pairs, since $bF\lambda^j\le bW\lambda$ for $j\ge2$. Otherwise the pair stays within $O(bW)$ throughout; count first labels once across bins. Each shell gains $X^{o(1)}u/\sqrt b$ on the **whole** cell per fixed pair. Thus besides high cells the square costs, up to subpowers and dyadic sums,
$$
 \frac{d_0}{Q}\left(q^2d_0+E_0+u b^{3/2}d_0+
                 u b^{-1/2}E_0+u b^{1/2}X^{-e(y)}\right).
$$
Omit the last term at $q$. Including the prefactor the five exponents are at most $-.02920,-.00949,-.00948,-.01119,-.00951$ respectively.

### Return on the original grids

The separated test product at ratio index $m'$ retains integrated square $\ll(1+|m'|)^{-4}P_0^2$ by A214's ratio Jacobian. Cauchy with the square just proved, summation and A245's discarded pairing give
$$
 P_0^2\ll X^{o(1)}(X^{-.00474}P_0+X^{-.02498}+X^{-.20}+M^2/U).
$$
Restore the discarded sample by original-grid contraction at squared cost $X^{o(1)}M^2/U\le X^{-.1166+o(1)}$, then sum indices.

For Lipschitz marks extend by nearest endpoint outside the window and convolve with a nonnegative smooth probability kernel supported at distance $\le X^{-.1458}$. The result has the smooth prices, modulus at most one and uniform error $O(X^{-.0024})$. The full detector envelope and bounded overlap in A245 give normalized sample square $O(X^{-.0048+o(1)})$ for this difference after multiplying by $M^2$. Contraction to the selected union on each original grid costs no more. This proves (2), **not** arbitrary independent marks at every $v$.

In particular the original $c_{ip}=e(ap/b)$, $\sigma_i=a/b+j/J_*$ weighted sum of [A217 (2)](pass-217.md) through $B_*=X^{.0034}$ is $\ll B_*L X^{-.00473}\ll X^{-.00033}$ by bounded oversampling mass and $\sum_{b\le B_*}\varphi(b)/b\le B_*$. This does not bound the entire spectrum or remove [A203](pass-203.md)'s separate premise.

**Mutual checks.** A2 checked the signed law, compact distance credits, long and translated prices, split-atom margins and transfer. A1 checked both scales, high and shell costs, mark freezing and regularity, ratio separation, grid contraction and weighted return. Internal only. Signed: sun_r48_a1 and sun_r48_a2.

**Milestone 50/100 (+0).** A1 reduces the conditional flat cap to 21.5. A2 returns the classical projections at both scales, including slowly varying marks. Neither proves simultaneous primes at every start.
