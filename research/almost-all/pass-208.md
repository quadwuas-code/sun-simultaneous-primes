# A208: Opposed far waves and a quadratic test on the true sample grid

## A1. No pair of distant outer frequencies, including opposed resonance

Keep [A206](pass-206.md)'s classical setup. If **both** competitive outer frequencies have modulus at least $80000$, the [A195 (1)](pass-195.md) lower follows on positive measure, regardless of gaps, signs or deficits. This theoretical cutoff is large. As in [A207](pass-207.md), it suffices to deal with both through a fixed $R_0$; normalize by the smallest deficit $D$ on the leading list. The above-curve product perturbation is $<.296$: for three waves use $3.01$ instead of $4.01$ in A206, and for four also subtract A200's central-companion cost, giving $<.20$.

### Retain a group containing a best wave

When a central wave is best take the central group. If an outer wave is best and the signs are opposed use A206. With a best outer wave and like signs take the outer group. First suppose the chosen group is a singleton or has gap $g\le600$. Take $y=y_0+S$ with $1.002\le y_0\le1.048$ and $S$ the sum of two independent uniforms on $[-.001,.001]$. Rotate by $e^{-iry}$ with $r$ the singleton frequency, or the pair midpoint, except that for deficit difference at least six use the best frequency.

All other leading terms together cost $<.029$ after averaging. Indeed except for mixed orders between opposed outer waves, each absolute phase slope in [A206](pass-206.md)'s coordinates exceeds $25000$ by $.329\cdot(80000-144)-600>25000$; hence each costs at most $.04^2$ by A206's uniform multiplier, starting at $y_0-.002$. For the two opposed orders integrate across the strip first: by parts on $[-1,1]$ against the monotone damping of modulus at most one, the absolute average costs at most $1/(h|T-T'|)$, $h\ge.001$ the limiting half-width. This includes possible **zero** scale slope. Thus at most $10(.04)^2+2/160=.0285$ is lost in this case, and $12(.04)^2$ otherwise.

### Three scales for the close group

A singleton gives one and deficit difference at least six leaves real part $>.83$ as in A207. Otherwise A207's spacing gives $g>123$, since the best deficit is at most $48$ and the other below $54$. For this pair [A203](pass-203.md)'s symmetry argument costs at most
$$
       H(g)=.002^2(.56g^2+72)/12
$$
to average instead of evaluating at $y_0$. For $g\ge274$ take two consecutive multiples of $2\pi/g$ inside the allowed interval ($4\pi/274<.046$); [A202](pass-202.md)'s good-cosine argument gives $>.477$ at one before this cost, leaving $>.409$.

For $123<g\le274$ take $y_0=1.025$ and its two neighbors at distance $s/g$, $s=\min(.023g,3.12)$. The three short midpoint angles have circular distances at least $.330s$ and the long ones at least $.668s$ (even $2\pi-2\cdot.670s>.668s$). At most one of each type can be closer than half this distance to odd multiples of $\pi$. One common choice therefore leaves modulus at least
$$
  \sin(.165s)\sin(.334s)-10^{-6}(g^2+6)-H(g)>.335
$$
by [A197](pass-197.md); bound the sines at $123$ and costs at $136$ below $136$, then use $s=3.12$ and costs at $274$. Thus the leading modulus beats the perturbation by $>.009$ somewhere.

### A widely split outer group

If a best outer wave is paired with another of the same sign at gap $g>600$, rotate by the best frequency and use A206's two uniforms on the full interval. Its self term is one. The three other outer terms cost at most $1/\pi^2+.2^2+(2/15)^2<.16$. Each pure central term costs at most $(80/(80000-144))^2$. Each of at most eight remaining orders costs $\le1000/(80000-144)$ across the width as above, even if the best wave is **not** an endpoint. This leaves ample room.

Use A197's fixed rotation on a subinterval after finding a scale, retaining margin $.005e^{-50.4}>e^{-57.2}$. Choose $J,R_0,R_*$ in A207's order. Neither #003 nor #384 nor actual zero existence is assumed as a fact.

## A2. Uniform quadratic tests at the integer samples

Use external #384 as in [A207](pass-207.md) (in fact the RH part suffices), no LPZ or local replay. On every packet, translate and prime cutoff, with [A206](pass-206.md)'s $Z_v$,
$$
 \boxed{\displaystyle
 \sup_{\alpha,\beta\in\mathbb T}
 \left|V^{-1}\sum_v Z_v e(-\alpha v-\beta v^2)\right|^2
                \ll X^{-.00033}/M^2.}                               \tag{2}
$$
This reaches the requested scale for a **single** arbitrary quadratic projection. It does not pay the full square, which would require the sum over a full Fourier grid even for fixed $\beta$.

Use A206's $C$ with common chirp $e(\alpha n/p+\beta(n/p)^2)$ instead of the linear test, $c_p=1$. We prove $Q_G(C)\ll X^{-.00033}/M$; Cauchy then gives (2). The constant mode costs $\ll X^{o(1)}/(MD)$: in [A186](pass-186.md)'s Mellin transform split $\log(pv)$ and use the sharp prime bound there at each packet height. The remaining polynomial on $v\asymp V$ with coefficients $\ll X^{o(1)}/\sqrt V$ has squared integral $\ll X^{o(1)}(Y+V)$ (open the square and sum inverse log gaps). The normalizing factor is $1/B$. Removing product truncation here is harmless by kernel decay and the fixed support of $\phi$.

### A difference on the CRT progression that leaves the shifts available

For the centered detector expand the primal square after [A174](pass-174.md)'s freezing. Write $n$ and $n+h$ for the marked products and take all signed integer $|h|\le D X^\nu$, $\nu=.000001$; the tail is negligible. Equal marked primes force $h=0$, costing $X^{o(1)}/(MD)$ by [A169](pass-169.md) and bounded multiplicity before opening detector harmonics. For distinct primes $p,p'$ put
$$
 N=B/(pp')\asymp U,\quad r_h=-h\bar p/p'\pmod1,\quad
 u=n/B=(m+r_h)/N,\quad m\in\mathbb Z,
$$
where $\bar p$ is inverse modulo $p'$. For a nonzero detector harmonic $j$ define $F_j=|j|x/B\asymp |j|K$. Up to $X^{\nu+o(1)}$, the cost is at most the average over $p,p',h,j$ of the absolute normalized $m$ sum. Here use counting weights $1/U^2$, $1/(D X^\nu)$ and $1/M$ respectively, by the $1/(BD)$ normalization and detector coefficients. This sum has the form
$$
 S=N^{-1}\sum_m A(u,h)e\big(\pm F_j/u+P_h(m+r_h)\big),
$$
where $P_h$ is quadratic with leading coefficient $\beta(p'^2-p^2)$ independent of $h$. The smooth amplitude includes the carrier $(1+h/(Bu))^{i\xi}$ as in [A192](pass-192.md). Apart from this factor all fixed derivatives in $u,h/D$ cost $X^{o(1)}$ by Schwartz decay; support in $u$ is fixed away from zero.

Set $L=\lfloor X^{.11068}\rfloor$. By differencing,
$$
 |S|^2\ll X^{o(1)}/L + L^{-1}\sum_{1\le l\le L}|T_l|,
$$
where $T_l$ is the similarly normalized correlation at distance $l$. All its amplitude derivatives in $u,h/D,l/L$ are $X^{o(1)}$: the carrier is differenced and $(1+|\xi|D X^\nu/B)L/N=o(1)$. Its polynomial phase is now linear with coefficient $\theta_l=2\beta(p'^2-p^2)l$ and an irrelevant constant. Conjugate for negative $j$ if necessary, reversing this coefficient. We must retain the average of $|T_l|^2$ **jointly in $l,h$**.

### Dual modes and the saving needed

On $l\asymp L_0\le L$ put
$$
 P=F_j L_0/N^2,\quad R_0=NP,\quad s=L_0/N,\quad v=l/L_0.
$$
Dyads use $v\in[1,2]$, with endpoints truncated as needed. Poisson in $m$ gives modes $k$ with factors $e(k r_h)$, up to a common phase. Their integrals have phase in turns
$$
 R_0\left(-\frac{v}{u(u+sv)}-zu\right),
              \qquad z=(k-\theta_l)/P.
$$
Keep $z$ in a fixed compact positive interval containing the stationary range in its interior; the rest cost arbitrarily little by parts since $R_0\gg X^{.09}$. Each kept integral costs $X^{o(1)}R_0^{-1/2}$. For $P<1$ this suffices: summing these bounds in the $l,j$ averages costs $\ll X^{o(1)}\sqrt{U/(KM L)}$.

For $P\ge1$, each integral equals
$$
 R_0^{-1/2} b(v,z,h)e(R_0\Phi_s(v,z))+O(X^{o(1)}R_0^{-3/2})
$$
by one-dimensional stationary phase. The second derivative is bounded away from zero on the enlarged fixed support; the unique positive saddle varies smoothly, and the amplitude is extended smoothly by zero. All fixed derivatives of $b$ in $v,z,h/D$ cost $X^{o(1)}$. Here $\Phi_s$ is the stationary value inside parentheses, converging with all fixed derivatives at rate $O(s)$ to $-c v^{1/3}z^{2/3}$ with $c>0$. These errors are negligible even summed over $O(P)$ modes.

In the square the diagonal costs $\ll X^{o(1)}/N$. For difference $q=k'-k>0$, $q\ll P$, the $h$ average of the exponential $e(-q r_h)$ on any subinterval costs
$$
 X^{o(1)}\min(1,1/(D\|q\bar p/p'\|)).
$$
Partial summation in $h/D$ costs at most an extra $X^\nu$. At fixed $q$ the displayed minimum averaged over primes with weights $1/U^2$ is $\ll X^{o(1)}/D$: extend $p$ to all integers prime to $p'$, use boundedly many periods and $q<p'$, and sum on the nonzero grid. The $O(P)$ choices of $k$ per difference therefore cost in total $\ll X^{\nu+o(1)}P_*/(UD)$ off diagonal after summing $q$, where $P_*=|j|K L_0/U^2\asymp P$. This argument alone suffices for $P_*\le X^{.0291}$. Above it we gain an extra $X^{-.00214}$ on this off-diagonal bound, as follows.

### Follow the linear alias while averaging the difference

Approximate the slope of $\theta_l$ by $a/r$ with $1\le r\le Q=\lfloor\sqrt{L_0/P}\rfloor$, residual per step $r$ of size $|\delta|\le 1/Q$. On each progression of step $r$ reindex both modes by subtracting their common integer drift $a$ per step. This preserves $q$ and the relative $h$ phase. Split into blocks of length
$$
 T=\min(L_0/r,P/|\delta|)\gg\sqrt{L_0P}
$$
in the progression index, using infinity for zero drift. Partial blocks are allowed; their total **padded** length is $O(L_0)$ over all progressions. For each block only $O(P)$ reindexed $k$ can occur. In the coordinate $y$ given by the index divided by $T$, the variables $v,z$ are affine with slopes $A,C$ satisfying $A\ge0$, $\max(A,|C|)=1$. The other mode has $z'=z+\eta$, $\eta=q/P$. All are restricted to the fixed positive compact ranges.

For each $q$ we need, summed over $k$, a gain $X^{-.00214}$ over $O(PT)$ in the index sum of
$$
 e\big(R_0(\Phi_s(v,z+\eta)-\Phi_s(v,z))\big).
$$
This holds with arbitrary subintervals per $k$, hence with the smooth amplitudes by partial summation. The $h$ estimate still multiplies the gain: apply rectangular partial summation in the index and $h$, since the two phases are separate and the mixed derivative costs only the same $X^{\nu+o(1)}$ on normalized rectangles.

Put $\partial=A\partial_v+C\partial_z$ and
$$
 B(v,z)=\partial^6(v^{1/3}z^{2/3}),\qquad
 G_6=\big(B(v,z+\eta)-B(v,z)\big)/\eta,
$$
with the derivative at $\eta=0$. At fixed $v$, $B$ as a function of $z$ has at most one critical point, simple if present. Indeed $\partial_z B$ is a nonzero constant times
$$
 (Az-Cv)v^{-2/3}z^{-4/3}
       \mathbb E(A S/v+C S'/z)^5,
$$
using independent unit-rate gamma variables of shapes $2/3,4/3$. This follows by differentiating first $\partial(v^{1/3}z^{-1/3})$ and then five more times, using gamma moments. For like signs the moment cannot vanish; for opposite signs it is strictly monotone in $z$ with nonzero derivative and the first factor cannot vanish. Zero slopes give no critical point. Consequently $G_6$ has only simple zeros in $z$: for $\eta>0$ equal values must straddle the critical point and have opposite slopes. Compactness, including $\eta=0$, gives $|G_6|+|\partial_z G_6|\gg1$ uniformly. At each index the $k$ with $|G_6|\le X^{-.003}$ therefore number $O(1+P X^{-.003})$ by spacing, using bounded second derivatives. Discard them absolutely.

For the rest split each index interval dyadically in $|G_6|$. Each dyad is a bounded number of intervals: along the affine line its derivative is a difference of two real cube roots of rational functions of bounded degree, so has boundedly many zeros by cubing unless identically zero. The $O(s)$ perturbation in the divided difference is negligible by smooth convergence. On each interval the sixth derivative in the index has magnitude comparable to
$$
 \Lambda=(N q)|G_6|/T^6.
$$
Here $P\ll X^{.03235}$, $L_0\gg X^{.10743}$, $T\gg X^{.06826}$ and $Nq\ll X^{.2591}$. By [Heath-Brown, Theorem 1](https://arxiv.org/pdf/1601.04493#page=3) with $k=6$ (conjugate for a negative sixth derivative) the sum divided by $T$ costs at most
$$
 X^{o(1)}\left(\Lambda^{1/30}+T^{-1/30}
                        +(Nq|G_6|)^{-1/90}\right)\ll X^{-.00214}.
$$
The same upper bound applies to shorter intervals since each unnormalized term increases with interval length at fixed derivative scale. This proves the gain.

### Return to the detector

Thus on $P\ge1$ the averaged correlation square is bounded by
$$
 X^{\nu+o(1)}
  \left(U^{-1}+\frac{X^{.0291}+X^{.03235-.00214}}{UD}\right)
       \ll X^{-.22143},
$$
using $D\ge X^{.025-o(1)}$. Take the square root for the averaged absolute correlation. For $P<1$ the above weighted bound is $\ll X^{-.124}$ since $M\ge X^{.045-o(1)}$. The differencing diagonal $X^{-.11068+o(1)}$ dominates. Cauchy on the original $m$ sums, restoring the $X^\nu$ loss, gives $\ll X^{-.05534+\nu+o(1)}$ for unequal primes. This proves the claimed price since $M\le X^{.055}$. The power margin here is small; no step sums over arbitrary quadratic tests without a cost.

**Mutual checks.** A2 checked the limiting strip, nonchosen slope, opposed-width bound and three-scale margins. A1 checked the CRT phase, joint shift summation, saddle derivatives, simple-zero argument, sixth-derivative source and exponent budget. Internal checks only. Signed: sun_r40_a1 and sun_r40_a2.

**Milestone 50/100 (+0).** A1 covers distant pairs of either orientation under the hypothetical match; bounded or mixed configurations remain. A2 reaches the requested scale for each individual quadratic projection, not their sum. No every-start result.
