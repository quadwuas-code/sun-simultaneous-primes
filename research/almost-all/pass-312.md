# A312: A signed clipped center and the common-divisor transport barrier

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A311](pass-311.md). Separate classical comparisons; no new prescribed start.

## A1. Exact center of the clipped legal prefix, with the true composite return

Keep [A311 (311.1)](pass-311.md)'s guards, $m=m_7$, $\mathcal T$, $a_k$ and all signs. Pick $0\le\eta\le\epsilon$ once and write $r=\log m-(1-\eta)U$. For each $E\in\mathcal T$ put $e=\log E$, so $0<r<e$ since $m\le E D_0^4$. Let $L_{9,\eta}$ mean the part with $mf\le R e^{-\eta U}$, i.e. $\log h\ge r$. At $\eta=0$ this includes the full legal prefix, not its off-level counterpart.

For $\eta=0$ use $S_m=1,\ B_m=1$. For $\eta>0$ one may instead take [A286](pass-286.md)'s normalized survivor square $S_m$ through $e^{.1\eta U}$ at radius $e^{.49\eta U}$, omitting the seven marks, with denominator $B_m\ge1$ and complete mean $1/B_m$. Evaluate it on $p'=x/(mf)$ when $mf\mid x$. It equals one for every actual prime $p'$ since $p'\ge X/R>Z$. Let $\mathcal C_\eta$ be the sum, over the same geometrically admissible squarefree $m$ and primes $Z/D_0<f\le Z$ with that cut, of $a_k K_9(Z/f) S_m(p')$ on **all** $mf\mid x$ with composite $p'$. Do not impose the original arity on this return.

With $u_+=\max(u,0)$ put
$$
 F_E(r)=-\sum_{d\mid E}\mu(d)(r-\log d)_+ .
$$
Then
$$
 L_{9,\eta}=-\frac{I}{\log Z}\sum_m\frac{g_m}{B_m}\sum_{E\in\mathcal T}F_E(r)
                       -\mathcal C_\eta+o(M_n).                       \tag{312.1}
$$
Indeed the unrestricted square costs moduli at most $mf e^{.98\eta U}\le R$ with divisor-power grouping. Apply [A280](pass-280.md)'s extension of (277.1). For each triple the resulting prime-$f$ sum equals
$$
 \int_r^e\frac{-A_{\exp(v)}(E)}{\log Z-v}\,dv+O(e^{-c\sqrt{L/\ell^2}})
     =-\frac{F_E(r)}{\log Z}+O(U^2/L^2)
$$
by [A278](pass-278.md)'s law on the exact bands, since $F_E(e)=0$. Endpoints cost at most $O(X^{-.49})$ if isolated. There are boundedly many triples at each $m$; $\sum_m g_m\ll(\log\ell)^7$ by Mertens and $g_p\le2/(p-1)$ on the seven small prime slots. Hence the errors fit $o(M_n)$ by $G(z)\gg L^{-1.90}$ from A280.

The prefix derivative $-A_{\exp(v)}(E)$ is symmetric about $e/2$ away from breakpoints (complement divisors of the odd triple). Its negative support is at the two ends, its positive support between them by [A291](pass-291.md). Thus $F_E(r)\le0$ up to $e/2$ and $\ge0$ after it. In particular for $\log m\ge(1.125-\epsilon/2-\eta)U$ the entire center is nonpositive. On the other side a triple with $r<\log a$, $a=P^-(E)$, has $F_E(r)=-r$: the cut cannot simply inherit the unclipped cancellation of [A292](pass-292.md). The signed composite term, genuine complementary range $mf>R e^{-\eta U}$ and total $.005M_n$ test remain open. No two choices of $\eta$ give additive credit.

## A2. Reflected roots do not remove the occupancy barrier; a real ramified slice is negligible

Keep [A311](pass-311.md)'s original layers, $\mathcal H$, $E$, signs, boxes and both true linear labels. For this upper on possible matches, **remove** the requirement of matching $l\bmod pqr$, and even allow different tags on the two rows. Use $x,y$ on $n$ and $x',y'$ on $n'=n-\delta$, so the offsets shift by $\delta\ne0$. Write $d=(xy,x'y')$. For fixed $0\le\alpha<.52497$ and $\beta>\alpha+.00004$, the mass of adverse layers with $d_E(n)\le X^\alpha$ having **any** such opposite genuine site with $d\ge X^\beta$ is $o(D)$.

Indeed a prime dividing both $n+j^2$ and $n-\delta+(j+c)^2$ divides
$$
 R(c)=(c^2-\delta)^2+4nc^2,
$$
by subtracting and squaring $2cj\equiv\delta-c^2$. Thus $d$ divides $R(\delta)R(\delta-h)R(\delta+h)$ since $xy$ is squarefree by [A291](pass-291.md). Each factor is a positive integer of polynomial size, **including** $c=0$ since $\delta\ne0$. For fixed $n,n',h$ there are $X^{o(1)}$ divisors. At any squarefree $d$ the old test $d\mid xy$ has at most $4^{\omega(d)}$ root classes. The full upper is therefore
$$
 \ll\#E\,H X^{\alpha+o(1)}(1+M X^{-\beta})=o(D)
$$
by [A271](pass-271.md). In particular A311's $\alpha=.00194$ still works with fixed $p,q,r$ even across different roots; $\alpha=.00193$ works with **only** $p$ fixed. This does not cover an unrestricted small-gcd match. Nor can $v$ from A311 transfer to $x'$: $x'=p'd'u'$ on at least one [A291](pass-291.md) mark since $c(k')<0$, with $p'd'\le X^{.540}$ and $u'\le Z<v$.

**Local check on the genuine moving labels.** At a marked odd prime $s\mid n+j^2$, put $P=n+j,\ \Delta=1-4P$. Then $4(j^2-j+P)=(2j-1)^2-\Delta$. If $s\nmid\Delta$ the derivative is a unit; otherwise the sole root satisfies $2j=1\bmod s$. For $v_s(\Delta)=1$ every lift has exact valuation one; for $v_s(\Delta)\ge2$ all lifts violate the required squarefreeness. Ramification implies $s\mid4n+1$. Thus the absolute mass on which $p$ or $t$ is ramified costs at most
$$
 \#E\,H X^{o(1)}(1+M X^{-.00198})=o(D):
$$
for each row count only divisors of $4n+1$ and the original roots, using [A286](pass-286.md) and $t>Y/z^2$. This is a payment on the original mass itself. Do **not** extend it to $q,r$ at their smaller scale, discard their exact valuation-one lifts, or count matches twice. The remaining $\Xi\le.0000248D+2\mathcal E$ signed test, including all unpaired terms and any actual removed mass with its sign, stays open.

**Mutual checks.** A2 checked A1's prefix integration, complementary signs, survivor support and log error. A1 checked A2's resultant, exponents, discriminant and ramified-site bound. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.
