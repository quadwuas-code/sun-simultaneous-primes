# B058: Pointwise negative-sign transfer and genuine high-half pairs in matching classes

**45/100 (+0).** The results require a possible real Page zero, whose occurrence is not asserted. We obtain a pointwise upper for the linear semiprime contribution on negative linear classes, and a separate positive-fraction theorem for actual prime pairs on two negative signs. No pointwise prime lower or solution of the conjecture.

## B1. On every input, prime transfer for a nonstarved negative linear sign

Keep [B056](pass-056.md)'s possible character and a legal $(a,b)$ with $\chi(p_0)=-1$. Write $S_{n,b},T_{n,b}$ for [B055](pass-055.md)'s sums restricted to $k\equiv b\bmod w$, and $S_n^-,T_n^-$ for the sums over the negative linear classes. For **each** $n\equiv a\bmod w$ in the shell,
$$
 0\le S_{n,b}-T_{n,b}<6.325(1-t)\frac n{2\varphi(w)}V_n^{(w)}(Y^{.10}),\qquad
 S_n^--T_n^-<3.163(1-t)H_n.
$$
Hence a failure with $S_n\ge Y/L^K$ and $1-t=o(L^{-K})$ must have $S_n^-=o(S_n)$: the **whole** negative linear sample would have to starve, regardless of the sign of $Q$ or whether $w\mid n$. This does not force the sample to be nonstarved.

**Restricted actual semiprime switch.** Let $B$ count $U-P$ in this progression before testing $Q$. The two-prime AP integral in [B057](pass-057.md), now unweighted on $3n/2<p\le 2n$, gives
$$
 B=(\log9+o(1))(1-t)n/(2\varphi(w)L).
$$
For squarefree $d\le Y^{.499}$ coprime to $w$, the count with $d\mid Q$ has main term $B f_d(n)$ with summed absolute errors $O_{A,C}(B/L^A)$ even with $\tau(d)^C$ weights. To see this, apply [B054](pass-054.md)'s primitive replacement to the class-restricted coefficients. Actual nonunits and imprimitive costs are still $Y^{.90+o(1)}$. Discard $\tau(d)>\exp(L^{.32})$ using the trivial root bound $\tau(d)(4Y/d+1)$, the analogous main estimate and fixed divisor moments, saving $\exp(-L^{.32})$ up to log powers. For nonprincipal primitive conductors $e\le\exp(L^{.34})$ the same AP calculation modulo $ew$ as in B057 gives zero main term by averaging the twist on the independent unit classes mod $e$; the $Y\exp(-c\sqrt L)$ errors absorb all class sums and harmonic costs. For $e\asymp F$ above that cutoff split the two prime variables into at most $w$ allowed pairs of classes. [B054](pass-054.md)'s bilinear large sieve after summing over multiples costs at most
$$
 Y w\exp(O_C(L^{.32}))(1/F+Y^{-.05}+F/\sqrt Y)
$$
per dyadic block including the truncated weights. This suffices by B056's class-number lower. No assumption on short character sums at the kernel of $n$ is needed.

Apply the upper Selberg square at radius $Y^{.2495}$ sifting $Q$ below $Y^{.10}$ away from $w$. The normalizer times $V_n^{(w)}(Y^{.10})$ is $\ge F_2(2.495)-o(1)=.6948135379-o(1)$ by [B020](pass-020.md)'s two-copy grid (index 49); omitting primes can only raise that probability. Use $\Theta(Q)\le(2+o(1))L$ and $2\log9/.6948135379<6.325$. Finally the legal $b$ number $\varphi(w)\prod_{s\mid w}(1-f_s(n))$ over prime $s$; half up to $o(1)$ proportion have negative linear sign by [C055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9b6961207d9cb59a8b994e8704734e94b0a63877/research/factor-geometry/pass-055.md)'s largest conductor prime argument. This proves the second bound.

## B2. Actual high-half pairs on the two negative signs

Assume [B056](pass-056.md)'s possible Page character $w\le\exp(L^{.30})$, $t\ge.999$ (not known to occur). In **each** legal progression pair $(a,b)$ with $\chi(p_0)=\chi(Q_0)=-1$, the genuine simultaneous-prime mass satisfies
$$
 \sum_{n\equiv a,\ k\equiv b\bmod w} P(p)\Theta(Q)>.0092\,(1+t^2)Z_{a,b}.
$$
More than **one in 300** inputs $n\equiv a\bmod w$ have $\gg Y/(wL^2)$ such genuine offsets each, for this $b$. There is no claim the successful inputs coincide across different $b$. In particular this result is not about $w\mid n$: that would force $\chi(Q_0)=+1$.

**Pay even factorizations cheaply.** Use [B048](pass-048.md)'s credit with $c=.10,y=.28$ in [B056](pass-056.md)'s genuine distribution; its lower is $.34510$ in units $(1+t^2) Z_{a,b}$. Subtract the B048 triple and four-factor debit and even the full semiprime count of the rough parent, upper-sieving each by [B057](pass-057.md) through $.999$. For the latter use $M_2=\log9$ by integrating $1/(u(1-u))$ from $.10$ to $.50$; it is full price rather than half. Here $\eta_3=1+t$ but $\eta_2=\eta_4=1-t$. Total cost in the same units is at most
$$
 \frac{.2}{.56145\cdot.999}\frac{(.88045+.05882)(1+t)+(.00208+2\log9)(1-t)}{1+t^2}+o(1)<.33588,
$$
using the decreasing ratio on this range. Only prime $p$ can remain. This proves the first bound without transferring a sign from a distinct offset.

**Distinct inputs.** Apply [B050](pass-050.md)'s transfer to this count with $W=w$. Its two-floor cap still holds: $W=Y^{o(1)}$, $\log W=o(L)$, the omitted primes lie below every fixed power and affect the auxiliary mean by $o(1)$; $Y^{2r+o(1)}$ and the $O(\sqrt Y\log Y)$ exceptional inputs are negligible even in the progression. The CRT product estimate there is unchanged: its eighth-moment rounding error $O(Y^{-.2}W(\log\log Y)^8)$ still saves a power. For each fixed $z$, the displayed simultaneous-prime bound also holds on adjoining the missing primes through $z$ to $w$ and on each fixed macroscopic subinterval of inputs, with the refined $Z$ of B050: the extra modulus is bounded in terms of $z$, the Page character is still evaluated only modulo $w$, the product sign averages use its induced character, and the same mesh boundaries and piecewise linear $J(p)$ estimates apply. Hence for $C_n$ now counting these genuine pairs we have
$$
 \liminf\ \mathbb E_{n\equiv a\bmod w} C_n/L_n\ge .0092(1+.999^2)/2
$$
with **B050**'s local $L_n$. Since $(.0092(1+.999^2)/2-.00001)(.4999-.10)>1/300$, the same cap, tail truncation and absolute lower step of B050 prove the assertion.

By [C055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9b6961207d9cb59a8b994e8704734e94b0a63877/research/factor-geometry/pass-055.md), every class $a$ with $A_w\ne1$ admits such a $b$ eventually: if the largest odd conductor prime does not divide $a$, all four sign pairs occur locally and one can prescribe arbitrary legal lifts elsewhere. If it divides $a$, the quadratic sign is fixed there and the linear sign balances independently, while $B_w\ne1$ ensures an available negative quadratic sign. This does not treat $A_w=1$ or give a witness for a specified input.

Joint B1/B2 signoff.
