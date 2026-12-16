# A211: Damped endpoint projection and multiplicity at a localized resonance

## A1. The better opposed outer entry must lose more than half a unit

In [Council 210](handoff-210.md)'s classical opposed four-entry test, let $D$ be the best of all four deficits. With $\Delta\le48$ and the exact match, the positive-measure [A195 (1)](pass-195.md) lower follows if the better outer deficit is at most $D+.50$, extending [A209](pass-209.md)'s $.10$. No assertion of existence, external #003 or #384, or conclusion against Sun or the upstream signed sum.

By A209 take both outer deficits below $75$ and write $s$ for the better outer deficit minus $D$, so $.10<s\le.50$ and the best wave is central. Conjugate if necessary so the better outer wave is the right endpoint $T$. Order entries by distance from $T$. Let $w=0$ when the central deficit difference is below six, $w=6$ otherwise.

* If $w=6$, distance lower bounds are $d=(0,295,347,642)$ by A209. For $w=0$ use $d=(0,330,453,748)$. Indeed the central gap exceeds $123$ by [A207](pass-207.md) since the companion deficit is at most $54$. The nearer central entry and $T$ have gap greater than $330$: otherwise center A207 (1) at that central entry with $h=.0053$, polynomial parameter one. The budget is below $.009742$, whereas for $(u,v)=(48,54)$ or $(54,48)$
$$
       F_h(u,0)+F_h(v,144)+F_h(49,330)>.009763.
$$
Use A209's degree-18 integral expansion with $|h(d'-iz)|<1.8$ for these input deficits $d'$. Its monotonicity argument still works since $1-a^2/2+a^4/12-a^6/120>.011$ at $a=1.749=h\cdot330$.
* Corresponding lower bounds on excess deficits are $l=(s,0,w,s)$ or $(s,w,0,s)$. Keep the two choices separate through the sum.

### Charge damping before taking the frequency envelope

Use A209's uniform shifts at $y=1.025$, now of radii $a=.0145,b=.0105$, and rotate $73$ beyond $T$, normalizing by $e^{-Dy}$. The endpoint self mean has modulus at least
$$
      e^{-1.025s}\operatorname{sinc}(73a)\operatorname{sinc}(73b).
$$
At each strip coordinate the other orders have absolute slope $\nu\ge m_{ij}=73+.329d_i+2d_j/3$ and damping rate $\lambda\ge n_{ij}=.329l_i+2l_j/3$. The lengths at $1.025$ dominate their slopes: the short length is $1.025(497/1500+.002u)-(5+u)q/6$ for $|u|\le1$, $q=\log c/\log Y\le.006$, and the long length is complementary. Thus the unaveraged modulus there is at most $e^{-\lambda}$. Spend only $e^{-.10\lambda}$ on the two complex sinc factors. Indeed $\sinh^2(r\lambda)\le(10r)^2(e^{.10\lambda}-1)$ for $r=a,b$ by A209 with $\lambda$ replaced by $.10\lambda$. Each order costs at most
$$
 e^{-.90 n_{ij}}\sup_{\nu\ge m_{ij}}
    \prod_{r=a,b}\max\{|\operatorname{sinc}(r\nu)|,10/\nu\}.
$$
For omitted waves take $p_*,q_*$ in [A200](pass-200.md), using
$B_1=.01199-1/178-\min_{u\in\{130,k\}}u/(u^2+144^2)$
where $k=184$ if $w=0$, $217$ otherwise. Their product perturbation costs at most
$$
 E=p_*(1+e^{-.65w}+2e^{-.65s})+q_*(1+e^{-.32w}+2e^{-.32s})+p_*q_*.
$$
Relative to the self lower all these costs are nondecreasing in $s$, since their decay rates are below $1.025$. At $s=.50$ the self lower exceeds $.4463$. Here are upper bounds:

| $w$ | Other fifteen orders, $l_1=0$ | Other fifteen, $l_2=0$ | $E$ |
|---:|---:|---:|---:|
| 0 | .2711 | .2711 | .1603 |
| 6 | .2291 | .1789 | .1220 |

To reproduce: for each $(i,j)\ne(0,0)$ start the supremum bound at $1/(ab\cdot2000^2)$. Maximize also over $\nu=(k+1/2)/100$ for $\lfloor100m_{ij}\rfloor\le k<200000$, adding $.000064$ to the product on the grid; then multiply by the displayed damping and sum. As in A209 the Lipschitz bound is $.0125$ ($10/169^2<b/2$). For numerical errors use [A205](pass-205.md)'s reduced sine on arguments below $30$, and for exponentials $e^{-x}$ here, $0\le x\le6$, sum the Taylor series through degree 16 at $-x/16$ then square four times. Absolute error below $10^{-7}$ per cost suffices. Internal numerical checks only.

The margin exceeds $.014$ before uniform negligible errors. Apply [A197](pass-197.md)'s single rotation on a fixed subinterval, retaining $.005e^{-50.4}>e^{-57.2}$ at both original norm floors. As in A209 choose $J$, then a large $R_0$ for the bounded leading calculation, then $R_*$ for distant pairs. The actual moving divisor interval has not been changed.

## A2. A second local resonance is rare, even at a prescribed point

Keep [A210 (2)](pass-210.md) with the Council 210 parameters, $\gamma=\xi$, $T=X^{.123}$ and $H=X^{.1958}$, external #384 (no LPZ or local replay). The following count itself is elementary. Write $\nu=.00001$, $E=T_0/B$, $\delta=HX^\nu/U$. Fix **any** $r\asymp1$ on the positive support. For distinct primes $p,p'$ consider one choice of windows at $r,r'=pr/p'$ and one band in each. Count triples $(j,k,k')$ in A210's centered calculation satisfying $0<|j|\le M$, $|k|,|k'|\ll UE$ and absolute phase derivative in $u$ at $u=pr/U$ at most $HX^\nu$. Denote this count by $N_{pp'}$, taking zero for missing windows. Even when the pair of bands and windows is chosen separately at each prime pair,
$$
 U^{-2}\sum_{p\ne p'}(N_{pp'}-1)_+\ll X^{-.00085}.                 \tag{2}
$$
The first possible resonance is not charged. The cutoff in derivative is natural: $KM\ll H^2$ and the amplitudes cost $O(X^{o(1)}H^l)$ in fixed derivative order $l$, so smooth removal of larger derivatives costs arbitrary powers by parts.

Subtract a fixed label from each other one. The modulations and bends disappear. Equal detector indices would give $kp'-k'p=0$ in the difference, forcing both small indices zero by primality. Reversing signs if needed, it suffices with bounded multiplicity to count differences
$$
 d=kp'-k'p=A p'/p+O(\delta),\quad A=jx/(V^2 r^2),\quad 1\le j\le2M,
 \qquad |k|,|k'|\ll UE.                                             \tag{2a}
$$
Here multiplication of the derivative by $pp'/B$ gives the displayed ratio, not a product of the primes. We have $X^{.093}\ll A\ll X^{.14834}$, so $d\asymp A=o(U)$ and $k,k'$ are nonzero of comparable modulus. Write $k=g l,k'=g l'$ with $g$ their positive gcd; then $g\mid d$ and
$$
 d=A l'/l+O(\delta+A^2/(U|k|)).
$$
For fixed $k,k',d$ the integer line has $O(U/|l|)$ choices of $(p,p')$. Thus $|k|\le X^{.11}$ costs at most $X^{o(1)}U(X^{.11}+A^2/U)$ for fixed $j$: sum the possible integers $d$ with this error, using $\sum_{|k'|\ll|k|}(k,k')\ll |k|X^{o(1)}$.

Above that cutoff the error is $O(\delta)$, hence $d$ is unique when present. At fixed $g,l$ there are $O(A/g)$ possible integers $d/g$, and each allows $O(1+\delta|l|/A)$ possible $l'$. Summing with the line count costs
$$
 \ll \sum_{g\ll A}\sum_{1\le |l|\ll UE/g}
       \frac{U}{|l|}\frac{A}{g}(1+\delta|l|/A)
 \ll X^{o(1)}U(A+\delta UE).
$$
Summation over $j$ and division by $U^2$ prove (2), since $M E\delta=X^{-.0008566\ldots+o(1)}$. This does not cover distinct band choices within a difference, and does not by itself bound their total projected energy.

**Mutual checks.** A2 independently replayed the Gaussian masses and ordered-pair envelopes and checked the damping, tilt and true-strip transfer. A1 checked derivative rescaling, the gcd line count, the small-index cutoff and the summed exponents. Internal checks only. Signed: sun_r41_a1 and sun_r41_a2.

**Milestone 50/100 (+0).** A1 restricts opposed outer competitors under a hypothetical match. A2 limits repeated local resonances within one choice of bands, not all choices together. Neither establishes prime pairs for every start.
