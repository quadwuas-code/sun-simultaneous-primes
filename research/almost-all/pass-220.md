# A220: A conditional resonance test and a classical projection bound

## A1. A finite three-tilt test and a split-atom cutoff

Continue [A219 (1)](pass-219.md)'s classical conditional four-entry test, with both original floors and the actual strip. In its remaining opposed resonance the [A215 (1)](pass-215.md) lower follows unless
$$
                         U,V<1500,\qquad W<10^6.                       \tag{1}
$$
Thus only a smaller box remains, not a complete exhaustion.

### The two nearer distances

Take the two uniforms of [A217](pass-217.md) with $a=.015,b=.010$ and project at the best wave, adding $\theta=0,50,-50$ in turn. For a closed box put $f=(-V,0,U,W)$ as intervals, $l=(1,0,0,1)$. For the fifteen nonself orders $(i,j)\ne(1,1)$, index from zero, let $m$ be the distance to zero of the range
$$
               \theta+A f_i+(1-A) f_j,\qquad 494/1500\le A\le500/1500,
$$
and $d$ the distance between the two frequency intervals. Use the hull of endpoint evaluations, by separate affinity. The total cost is bounded by
$$
 C_\theta=\sum_{ij}\min\left(
   e^{-.9(.329l_i+.666l_j)} H(m),
   \frac{1000}{\max(1,d)} e^{-.32l_i-.65l_j}\right)+o(1).
$$
Here $H(m)$ is A219's unbounded envelope if $m\ge74$, and one otherwise: at small slopes bound trivially since each slot length exceeds $.9$ times its slope coefficient. The second choice is A219's strip antiderivative when $d\ge1$, otherwise a trivial bound. The orderwise choice is valid because both estimates bound the same double average.

Use the consecutive intervals in these lists:
$$
\begin{array}{c|l}
U,V&265,310,400,500,650,800,1000,1200,1500,2000,2500,3000,4000,5000,7000,9000\\
W&780,1000,1300,1600,2000,2500,3000,4000,5000,7000,10000,10^9 .
\end{array}
$$
Writing $u,v,w$ for lower endpoints, skip if $\max(u,v)<1500$ or $u+225\ge W_{\rm upper}$, and replace $w$ by $\max(w,u+225)$. In **1113** boxes the minimum over boxes of
$$
      \max_\theta\{\operatorname{sinc}(a\theta)
               \operatorname{sinc}(b\theta)-C_\theta-.106\}
$$
before $o(1)$ exceeds $.083$. For replay: at $74\le m<3000$ take all tenth cells starting at $\lfloor10m\rfloor/10$ through $2999.9$, evaluate A217's product at cell midpoints and add $.00064$. Include the tail $1/(ab\max(m,3000)^2)$ whenever $m\ge74$. The Lipschitz constant is at most $(a+b)/2$ as in A217. Use rational endpoints for comparisons; its trigonometric and exponential allowances apply unchanged. The minimum is about $.08414$ on $[500,650]\times[1500,2000]\times[780,1000]$, tilt $50$. The $.106$ charges A219's omitted product.

### The far endpoint

Now let $W\ge10^6$, $U,V<1500$. All six mixed orders involving $W$ together cost at most $6000/(W-1500)+o(1)<.0061$ by the antiderivative. For $s\le1$ use A219's projection at $U$: the $W$ self costs below $.000001$ by the two uniforms, leaving more than $.2466-.1409-.089-.0061-.000001>.010$. For $s>1$ use A215 on the triple. Its continuous averages, including the empty mask, cost below $.851$, with the $W$ self at most $40/W$.

For A215's discrete masks, replace each scale by an equal pair at that scale and a point $\pi/W$ away inside the interval. The $W$ self reverses phase; damping variation costs at most $75\pi/(2W)$. The nine triple orders change in total by at most $9(1500+75)\pi/(2W)$, by the derivative at fixed strip coordinate. The combined cost of these changes is below $.0225$. Thus $1-.851-.106-.0061-.0225>.014$. This cancellation uses the same scale distribution across the moving strip and does not assume constant damping. Apply [A216](pass-216.md)'s final rotation and tail order as before. No existence of an exact match or implication for every Sun input is claimed.

## A2. The projected bound itself needs no prime zero premise

Keep the original detector, packets, windows and $L\le X^{.004}$ from [A216](pass-216.md). For any real $|\sigma|\le2$ replace $e(\rho p)$ in $Z_v$ by arbitrary complex $c_p$ of modulus at most one, common across $v$ but otherwise allowed to depend on the row. Write $\mathcal P(c,\sigma)$ for the resulting projected energy. **Classically**, without #003 or #384,
$$
             \boxed{\mathcal P(c,\sigma)\ll L X^{-.00457}.}             \tag{2}
$$
In particular [A219 (2)](pass-219.md)'s weighted estimate for the original phases holds unconditionally, even for any $B_*$ in the [A203](pass-203.md) denominator range. The price still grows with $B_*$; this does not pay that full range. Nor does it remove external hypotheses from A203's equivalence.

### Count the zero detector harmonic by the slope of the actual packet

The only external step in [A216](pass-216.md)'s proof and the subsequent improvements was its constant-mode estimate for $\mathcal Q_1$. In that proof use $\overline{c_p}$ in the adjoint. After linear Poisson these constants do not affect any centered estimate. We claim directly
$$
                \mathcal Q_1\ll L^2 X^{-.02498}.                     \tag{2a}
$$
The zero being counted here is the **zero detector harmonic**, not a zero packet frequency. In A216's adjoint the kernel carrier cancels already before linearization:
$$
             (y/m)^{i\xi}r_v^{i\xi}=(y/(pV))^{i\xi}.
$$
Thus the packet remains $w(2\pi y\kappa/(pY))$ with no carrier displacement, even for a shifted row. In [A169](pass-169.md)'s definition the central packet is supported inside $[1/8,7/8]$, the telescoping packets inside $[1,4]$ or $[-4,-1]$. These support statements use only the definition, not a relation to zeta zeros.

Work at one pair of modulation indices, summing all window pairs. In the Poisson expression of A216 put $\kappa=k+\alpha_{is}$, $\kappa'=k'+\alpha_{i't}$, $h=p'/p$, $\theta=\kappa'/\kappa$. The two support factors $w$ require $|\kappa|,|\kappa'|\asymp P=UY/B$, with $X^{.1716}\ll P\le UE$. Thus $k=0$ with $|\alpha_{is}|\le1/2$ and all near-zero $\kappa$ are absent by support; likewise in the second slot. In $r=y/(pV)$ the linear phase has slope $V(\kappa-\kappa'/h)$. The common carrier cancels and the bends can now be included in the amplitude: on their supports their first phase derivatives are $O(K/T)$ and their second phase derivatives $O(K)$. All amplitude derivatives of order $l$ cost $\ll_l X^{.197l+o(1)}$ since $K/T=X^{.197}$, $H=X^{.1958}$.

Thus by parts at threshold $W_0=X^{.1971}$ only
$$
   |\kappa p'-\kappa' p|\ll\delta_0=W_0/U,\qquad
                 |\theta-c_i/c_{i'}|\ll 1/T
$$
matter. Indeed $p'/V\asymp1/U$ and the second condition follows by window overlap and the first. Each surviving integral costs $X^{o(1)}/(TU^2)$ by length and the two prime factors. There is no derivative of the detector to pay in this term.

For fixed windows and indices enlarge to all integers $p,p'$ in fixed multiples of $U$, also covering equal primes. Smooth-majorize the $p$ range and the strip $|p'-\theta p|\ll\delta_0/P$. Poisson summation in $p'$ and $p$ bounds their number, up to negligible errors, by
$$
 \ll \frac{U\delta_0}P
     \sum_{\substack{|n|\le P X^\nu/\delta_0\\
                      \|n\theta\|\le X^\nu/U}}1,\qquad \nu=.00001.
$$
This is [A213](pass-213.md)'s slope count without any nonzero detector index, not a use of the oscillatory geometric sum there. In **each** block of at most $P$ consecutive $n$ the displayed sum, summed over $i,i',k,k'$ with the second condition, is $\ll X^{o(1)}TP^2$. Indeed for each of $O(T^2)$ window pairs there are $O(P)$ choices of $k$ and $O(1+P/T)$ of $k'$ by the slope restriction. Since $P\gg T$, a first hit per index pair costs at most the asserted bound. This explicitly includes $n=0$ in the block containing it; equal primes were not removed either. For every further hit take its difference $1\le m\le P$ from the first and reduce the nearest numerator over $m$ to $d/a$, $m=ga$. Then
$$
   |a(k'+\alpha_{i't})-d(k+\alpha_{is})|\ll P X^\nu/(gU)=o(1).
$$
There are $O(T)$ eligible window pairs per reduced ratio by bounded overlap. For each the integer determinant is fixed if present, so there are $O(P/a)$ index pairs. Sum over $g\le P/a$, $O(a)$ choices of $d$ and all $a\le P$.

There are $O(X^\nu/\delta_0)$ blocks. Multiplication by the Poisson prefactor and integral price gives $\ll X^{\nu+o(1)}P/U\ll X^{-.02498}$ per modulation pair. This proves (2a) after the same squared-error transfer as A216. In [A216 (2a)](pass-216.md), $L^2X^{-.02498}$ still fits $X^{-.011}$; all nonconstant weights, the row split and projection return use only classical estimates, in particular [A174](pass-174.md)'s elementary $Q_G(F_{\rm bal})\ll X^{o(1)}/M$. Applying A219 now proves (2).

At this linear-in-$L$ price, one may simply sum $L$ applications of the $L=1$ result. The **sum of individual band energies** therefore permits a different allowed bend for each band and no restriction on their number, with the displayed factor $L$. This does not assert their joint orthogonality when the bends differ.

For example, retaining one common bend per window, take a smooth square partition $\sum_i\chi_i^2=1$ on the sample support. In the $b\le X^{.001}$ part of A203's weighted square, deleting the best $\lfloor X^{.0032}\rfloor$ bands on every window and row, with its own allowed common bend there, loses only $O(X^{-.00037}/M^2)$ by (2) and Parseval. Thus if this part alone exceeds $X^{-.00032}/M^2$, at least half its mass remains off those bands for large $X$. Nothing here prevents such diffuse mass or bounds the entire grid.

**Mutual checks.** A2 independently replayed all 1113 boxes, the minimum margin and the split-atom and far-slot charges. A1 checked the demodulated support, carrier cancellation, all zero and repeated slope indices, block count, projection return and premise boundary. Internal checks only. Signed: sun_r42_a1 and sun_r42_a2.

**Milestone 50/100 (+0).** A1 further confines the conditional opposed resonance, without exhausting it. A2 proves the adaptive projection bound without a zero premise, not the full shifted square. Neither establishes simultaneous primes for every start.
