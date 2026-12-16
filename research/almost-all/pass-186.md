# A186: Smooth conductors and sharp triple packets

## A1. Remove the smooth conductors even at full width

Retain [Council 185](handoff-185.md)'s exact A1 setup with $L=\log Y$, $l=\log L$. For every fixed $J>0$ there is $\kappa_J>0$ for which, on **any list** of primitive characters in $Y^{.003}<c\le Y^{.006}$ satisfying
$$
              P^+(c)\le \exp(\kappa_J L/\log l),
$$
all lifts and the **whole** assigned denominator interval give classically
$$
                  \boxed{\sum_D\mathcal T_D^4\ll_J L/l^J.} \tag{1}
$$
This is an upper bound on the **largest prime**, not the conductor. No #003 or #384 is used here.

Use [Banks and Shparlinski, Corollary 3.5 and Lemma 3.6](https://arxiv.org/pdf/2009.06800#page=12), with their $q=c$, $\tau=5$, $T=c^5$ and $c^\flat=P^+(c)^{1000}+\exp(C\log c/\log\log c)$, $C$ absolute. Let $\eta_-,\eta_+$ be the minimum and maximum of their $\eta(t)$ over $|t|\le3T$. Both are $\asymp L^{-1/2}l^{-3/4}$. Throughout $\Re s>1-\eta_-$ we may take
$$
 M=\eta_-^{-1}(c^\flat)^{\eta_+},\qquad
 \Theta=\eta_-^{-1}\log M\asymp\log c^\flat
$$
for that height range, since $\log c^\flat\gg L/l$. Lemma 3.6 condition (3.5) holds: its left side is $O(L^{1/2}l^{7/4})=o(\Theta)$. Thus every nonreal zero of each primitive character through $Y^{.0125}<T$ satisfies
$$
 L(1-\beta)\ge L/(400\Theta)\gg (\log l)/\kappa_J
$$
for sufficiently large $Y$, with absolute implied constant. The possible real zero is **not** discarded.

Use [A181](pass-181.md)'s height split, paying $|t|\le L^B$ by its low-height estimate. Above that cutoff repeat [A184](pass-184.md)'s high part: the geometric bin sum of [A176](pass-176.md) starts at $j\gg(\log l)/\kappa_J$ for nonreal zeros, while the zero-ordinate kernels give arbitrary log savings by choosing $B$ large. Hence $\sum_\chi L\sup_{e,s}|C^{\rm high}_{e,\chi}(s)|\ll l^{-K}$ for any prescribed fixed $K$, by first choosing $\kappa_J$ sufficiently small. A184 (1a),(1b) apply to the full interval without summing narrow strips. Choose $K$ after their fixed losses, restore the sharp data as there, and obtain (1). This leaves conductors with a large prime divisor.

## A2. Sharp triple packets pay sparse frequencies and almost every detector translate

Use [Council 185](handoff-185.md)'s exact $F_3$ and [A174](pass-174.md)'s $P,Q,G$. In this section use just RH from the external [#384 premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), with no local replay and no pair-correlation conjecture. Set $R=KM$. For each [A169](pass-169.md) packet, including the moving carrier, we have
$$
 \int_{B/4}^{5B}|P_{F_3}(y)|^2\,dy/y\ll X^{o(1)}/D.                 \tag{2}
$$
Consequently at **every** $x$ the contribution to $Q_G(F_3)$ of any $D X^{-.0003}$ or fewer detector frequencies (including zero if desired) is $\ll X^{-.0002}/M$, by the coefficient bound $1/M$. For the **whole** detector, among $X/R$-separated $x\in[X,2X]$ at most
$$
                  X^{.0002+o(1)}M/D                                \tag{2a}
$$
have $Q_G(F_3)>X^{-.0001}/M$. Count separately per packet; the number of packets is logarithmic. Neither estimate rules out even one bad translate.

### Keep the actual sharp primes

For $t=\xi+Yv$, $v\in\operatorname{supp} w$, we have $Y\ll t\ll T_0$. Let $s=1/2+it$, $Z(s)=\sum_{V_*<p\le T} p^{-s}$ with primes and [A183](pass-183.md)'s exact limits. Then $Z(s),Z'(s)\ll X^{o(1)}$. To detail the endpoint issue, use a smooth weight equal to one up to $u$ and zero beyond $u+1/3$ at each upper half-integer $u=\lfloor T\rfloor+1/2$ or $\lfloor V_*\rfloor+1/2$, with a smooth lower cutoff below one. On dyads $p\asymp U$ of this partition the weight in log coordinates has Fourier transform $\ll_A(1+|v|)^{-1}(1+|v|/U)^{-A}$ by integration by parts; factors $p^{-1/2}$ and $1/\log p$ can be included at cost $O(U^{-1/2})$. Apply [A170 (2b)](pass-170.md) with a fixed enlarged smooth dyad and frequency $-t+v$, using only modulus one. Its pole is negligible for $|v|\le t/2$ by smooth decay; outside use $U\ll T\ll t X^{-.3}$ and the transform tail. Prime powers of exponent at least two cost only a log power after normalization. This gives the asserted bounds, also at $2s,3s$ by absolute summation there.

The Dirichlet sum for $2\log n$ on all products of three **distinct** primes from the interval, without product cuts, is exactly
$$
        -\tfrac13\frac{d}{ds}\{Z(s)^3-3Z(s)Z(2s)+2Z(3s)\}.
$$
Call it $Z_3(s)$. Restoring products beyond the packet's original range costs arbitrarily little for $B/4\le y\le5B$ by Schwartz decay; inside it no smaller prime can occur. The extended $P$ equals
$$
       \frac1{2\pi\sqrt B}\int w((t-\xi)/Y)Z_3(1/2+it)y^{it}\,dt .
$$
Plancherel on the whole log line proves (2), without removing the carrier.

### Count full-detector exceptions

Write $z=\log(x/X)$ and $f(u)=1_{[1/4,5]}(e^u)|P_{F_3}(Be^u)|^2$. Then $\|f\|_1+\|f\|_2^2\ll X^{o(1)}/D$ by (2) and A174's trivial pointwise estimate. On the support of $\psi(e^v)$ we have
$$
 M\psi(e^v)G(Ke^v)
    \ll K^{-1}\sum_{a\ge1}\phi(a/K)W_R(v-\log(a/K)),
 \qquad W_R(v)=\frac{R}{1+R^2v^2},
$$
where $\phi$ is fixed smooth, nonnegative, compactly supported away from zero and at least one on $[.4,4]$. Indeed take the nearest integer to $Ke^v$ and use the geometric sum. Convolve this majorant with $f$ at $z$. As in [A166 (2b)](pass-166.md), the continuous lattice term is $O(\|f\|_1)$, and the error has squared $L^2$ norm $\ll K^{-1}X^{o(1)}/D$: use the same RH Mellin bound against $\widehat W_R(t)=\pi e^{-|t|/R}$. The whole positive majorant remains comparable throughout $|z'-z|\le1/(5R)$ by the denominator in $W_R$. At each exceptional center its convolution with $f$ therefore stays $\gg X^{-.0001}$ on a disjoint interval of that length. Subtracting the negligible continuous term and dividing the squared norm by $X^{-.0002}/R$ proves (2a).

**Mutual checks.** A2 checked the conductor and height limits, the two extrema of the zero-free parameters, low ordinates and bin transfer. A1 checked the sharp prime transform, triple identity, packet normalization, positive lattice majorant and separated-center count. Internal checks only. Signed: sun_r36_a1 and sun_r36_a2.

**Milestone 50/100 (+0).** A1 removes smooth conductors but not the remaining high waves. A2 estimates the full square off a sparse set of translates, not at every translate. Neither proves a prime pair for every start.
