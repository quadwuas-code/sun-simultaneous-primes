# B291: The first conductor sliver is empty; the first true strip has a unique cofactor

**R53 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 290](handoff-290.md). Distinct classical scopes; no cross-credit.

## B1. The proposed small-$\pi$ sliver has no eligible conductor

Work on [B282 (197)](pass-282.md) in the exact [B280 (193)](pass-280.md) union and retain [B279 (191)](pass-279.md). This is the original smooth whole cell, including AP-bad names of the stated profiles. Use $q=h_o/\ell=SP$ as in B272, $P$ its rough part, $\rho=\log_X q$, $\pi=\log_X P$. Keep [B269](pass-269.md)'s original modulus deletions; restoring sparse character labels does **not** restore those moduli.

There is a support constraint not used in setting the test. If $B_g\ne0$, take any contributing original modulus $d_0 e$ in [B266 (167)](pass-266.md) with the [B268 (171)](pass-268.md) weights; $d_0$ is the original rough mark, not the later common gcd $d$. We have $q\mid g\mid d_0e$ since $h\mid tg$ with $t$ dyadic, and $P\mid d_0$. Now
\[
 (d_0 e)/q\le X^{.6484-.6482}=X^{.0002}.
\]
Any extra prime of $d_0$ exceeds $X^{.0464}$, impossible. Thus **$d_0=P$ for every such extension**, and $S\mid e$. In particular
\[
                   2\rho-\pi=\log_X(PS^2)\le .8508.              \tag{212}
\]
On the proposed $\pi\le .444$ even $2(.6482)-.444=.8524$ contradicts (212). This is deletion, not cancellation or a gain on an existing eigenvector. The single prime and pair in the proposed box alike have zero support; even the diagonal and rough-collision lists there are empty.

**Where to resume.** There is a strict refinement at the tiny-block cutoff $X^\epsilon$. Since $S\ge X^{.6482-.502}$, some non-tiny sieve prime is present. For the last non-tiny prime $p_j$ of the full contributing list, [B275](pass-275.md)'s both-parity bound gives $E_jp_j\le X^{\theta(\pi)}/P$, with $p_j\ge X^\epsilon$ and $E_j$ the entire non-tiny product. Write $\tau=\log_X\prod_{p\mid S,\ p<X^\epsilon}p<.0004$. Therefore
\[
 \rho\le\min(.648,.425+\pi/2)+\tau-\epsilon,\qquad
 \pi>.4456+2\epsilon,\qquad \rho<.6484-\epsilon .
\]
The first replacement band to test is the actual intersection with $\pi\le .446$ subject to this moving floor, not a claim that any eligible block exists at every scale. Here $y=.2216+4(.64841-\rho)$; by (191) a singleton $P>X^{2y}$ or exactly two rough primes each $>X^y$ can remain. A further rough factor would take $\pi$ beyond $.4432+.0464$. The former retains the prime-mark upper and the latter the two-prime-mark lower weights; neither sign can be stipulated for $B_g$. A nonzero extension alone need not give $B_g\ne0$ or a prescribed unresolved name.

Use [B290 (210)](pass-290.md) with the unchanged $t=.0683$, $\log_X Z\ge.3577$ and $\pi\le.446$: $\sigma\ge(.3577-.223)/2=.06735$, so the available bound on this replacement band can miss by $.00095$ before the final square root. This does not estimate the true signed projection. No credit transfers to the [XR021 §1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-021.md) or [XR022 §2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md) strict high subcells or to their mixed upper.

## B2. Exact finite signed return on the first beyond-depth strip

Keep [B290 (211)](pass-290.md) on each **actual** significant low-true ($T_I\le.020LV_D$), $.8905$-good fixed-kernel or ordinary-profile bin. Write $w_I(k)$ for precisely the old normalized nonnegative coefficient of $\Theta(P)$ in $\mathcal L_I$, including the original taper, interval and dyadic class, before the roughness test. Use $P=n+k$, $Q=n+k^2$, $L=\log X$, $\Theta(m)=1_{m\ {\rm prime}}\log m$. No new row eligibility or independence is inferred.

Take squarefree $e$ rough through $X^{.0464}$ with $.8905<h=\log_X e\le.8907$, $\Omega(e)\in\{2,3\}$. Put
\[
 \mathcal P(e)=\{p\mid e:\ p\ {\rm prime},\ .504<\log_X(e/p)\le.540\},
 \quad
 A_e(q)=\sum_{p\in\mathcal P(e)}
 \begin{cases}-\log(eq),&\Omega(e)=2,\\
 +\log(pq),&\Omega(e)=3 .
 \end{cases}
\]
For every $0\le k_0<e$ with $k_0^2+n\equiv0\bmod e$, $(n+k_0,e)=1$, take $k=k_0+ej\in I$, $q=(k_0^2+n)/e+2k_0j+ej^2$. Then the signed part of $C$ assigned in [Council 290](handoff-290.md) is exactly
\[
 C_S=\frac{1}{LV_D}\sum_{e,k_0,j}w_I(k)\Theta(P)
           \frac{\Theta(q)}{\log q}\, A_e(q).
\]
Indeed $v=e/p$ is the original mark. Each selected $p$ has $.3505<\log_Xp<.3867$, while $\log_X q=2-h+o(1)$, so a genuine $q$ exceeds $e$ and is uniquely largest. Consequently $Q=eq$ is squarefree and rough; $p$ is automatically the least prime of $r=pq$, exceeds $X^{.889}/v$, and satisfies the prime-mark $.129$ survivor. Conversely every original strip occurrence returns the unique $q,e,k_0,j$ and its own $p$. The unit restriction loses nothing since a prime $P>e$ cannot share a factor. There are only $O(1+X^{.0095})$ possible $j$ per root on this physical interval, not extra AP depth.

**Multiplicity and sign.** Three eligible $p$ would force $h>3(.3505)$. For $\Omega(e)=2$ at most one is eligible since the complementary mark itself exceeds $X^{.504}$. A twofold positive occurrence is possible in exponent geometry only with two eligible primes and the remaining factor of exponent in $(.1173,.1895)$, by subtracting one eligible factor from a mark. Count both, with their own logs. Opposite signs cannot meet on the same $Q$ in this strip: they require different arities of its unique $e$. This does not bound their signed sum across sites. The requested $.00001$ price remains open; $W_I/(LV_D)=Y-C_4^e-C_S-C_{\rm rem}$ still uses the literal $C_S$, with no separate high payment or mixed return.

**Mutual checks.** B2 checked the original mark support, tiny-block floor and replacement band. B1 checked the finite strip identity, genuine primality, normalization, multiplicities and sign separation. Internal checks only. Signed: sun_r53_b1 and sun_r53_b2.
