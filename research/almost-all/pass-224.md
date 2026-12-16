# A224: Central strip averaging and localized curvature bins

## A1. Average the central strip phase before bounding each order

Continue [A223](pass-223.md). The classical conditional [A215 (1)](pass-215.md) lower follows unless $s<.6$ and either
$$
 \boxed{U\le350,\ V\le840,\ W\le1350\quad\text{or}\quad
        U\le635,\ V\le325,\ W\le1035.}                             \tag{1}
$$
This uses the full moving strip, including its intercept and both original floors.

### Complex Taylor estimate

Take a closed cube of side $h$ with lower corner $(u,v,w)$ in $(U,V,W)$. Let $f=(-v-h/2,0,u+h/2,w+h/2)$, $R=(h/2,0,h/2,h/2)$; let $l$ be lower bounds on the four excesses. Project on $p=1$ or $2$ as in A223. For radii $a,b=.025-a$ write $F(z)=\operatorname{sinc}(az)\operatorname{sinc}(bz)$ and $M_2=(a^2+b^2)/3$. For each nonspecial order $(i,j)\ne(p,p)$ put $A=497/1500$, $B=1-A$,
$$
\begin{aligned}
 y_0&=Af_i+Bf_j-f_p,\qquad z=\lfloor y_0+.5\rfloor,\qquad G=|f_i-f_j|,\\
 d&=AR_i+BR_j+R_p-2R_p(A1_{i=p}+B1_{j=p}),\\
 D&=(d+|y_0-z|)^2+(.002)^2(G+1_{i\ne j}(R_i+R_j))^2/3,\\
 m&=.329 l_i+.666 l_j,\qquad c=e^{-m},\qquad x=.00105\max(0,G-R_i-R_j).
\end{aligned}
$$
Take $H=\max(\operatorname{sinc} x,.32)$ for $x<3.14$ and $1/x$ otherwise. With $n=z+\theta$ the cost per order is at most, up to $o(1)$,
$$
 |F(n)|\min(c,cH+.00088)+|F'(n)|\sqrt{Dc^2+.13534}
             +\tfrac12 M_2(De^{-.975m}+.571).                      \tag{1a}
$$

Indeed at strip coordinate $r\in[-1,1]$ the scale slopes use $A+.002r,B-.002r$. Their real frequency error $e$ from $n$ has mean square $\le D$ by the uniform second moment of $r$; $d$ accounts for the repeated projected index. Their damping slope $\lambda\ge m$ is dominated by the damping exponent at center scale $1.025$, by [A215](pass-215.md). Taylor-expand $F(n+e+i\lambda)$ to first order. Cauchy bounds the linear term as displayed since $\sup t^2e^{-2t}<.13534$ over $t\ge0$. The second derivative has modulus $\le M_2 e^{.025\lambda}$ on the segment, and $\sup t^2e^{-.975t}<.571$, giving the last term.

Only the constant Taylor term needs strip cancellation. At the center scale the short-slot coefficient of $r$ is $b_*=.00205-(\log c_{\rm cond})/(6\log Y)\in[.00105,.00155]$, where $c_{\rm cond}$ denotes [A190](pass-190.md)'s conductor parameter. Freezing its damping at $r=0$ costs at most $.00155/(2\cdot .329\exp(1))<.00088$: along the segment the damping exponent dominates $.329$ times the absolute excess difference. The remaining phase gives a sinc at absolute argument at least $x$, bounded by $H$ by monotonicity to $\pi$ and the elementary tail. The trivial cost $c$ is also available. No division by a possibly vanishing mixed frequency occurs.

### Reproduction

Run separately on $[S,S']=[0,.2],[.2,.4],[.4,.6],[.6,.8],[.8,75]$ for $s$. Start with $h=160$, corners $u,v=280,440,\ldots<1500$, $w=820,980,\ldots<3750$. At each call:

1. Skip for $u\ge1500$ or $v\ge1500$, $w\ge3750$, $u+v+2h\le860$, $w+v+2h\le1340$ or $w+h-u\le244$. Take $l=(E(v,v+h),0,S,E(w-u-h,w+h-u))$, where $E(g,g')$ uses [A222](pass-222.md)'s table at $g$ (use the higher-gap row on equality), but $1.70$ for $g'\le300$ and $1.13$ for $g<300<g'$. Raise $l_2$ to at least $2$ when $u+h\le307$, at least $6$ when $u+h\le303$. Skip for $l_2>S'$ by [A221](pass-221.md).
2. Use $p=1$ and, if $S'\le1$, also $p=2$. For each take $1000a=12.5,14.5,15.5,17.5,19.5$ and $\theta=-80,-60,\ldots,80$. Skip if **any** $F(\theta)\exp(-1.025 S'1_{p=2})$ minus the sum of (1a) exceeds $.114$.
3. Otherwise bisect each edge and recurse on all eight children, or record the cube if $h=5$.

In row order the total calls were $89688,62496,36432,24560,19856$ and recorded cubes $25798,8556,679,0,0$. For $u\le v$ the componentwise maxima of recorded upper corners were $(350,840,1350)$; otherwise $(635,325,1035)$. For replay round $z$ by exact rational arithmetic. Use A215's sine and cosine routine with arguments below $112$ (quadrant integer below $74$ in magnitude); evaluate $\operatorname{sinc}' t=(\cos t-\operatorname{sinc}t)/t$ off zero and $0$ at zero, nonzero divisors at least $.0055$. Use A217's exponentials. Absolute errors even $10^{-6}$ per order are harmless for accepted cubes: subtract [A219](pass-219.md)'s $.106$ omitted bound and use [A216](pass-216.md)'s final rotation then distant cutoff. This leaves the two compact cases, not an assertion of a match.

## A2. Use the joint strip before returning the energy

Keep [A222 (2)](pass-222.md)'s classical shifted projections with arbitrary unit-bounded prime marks common across $v$. We obtain
$$
                \boxed{\mathcal P(c,\sigma)\ll L X^{-.00666}.}       \tag{2}
$$
Thus at $L=\lfloor X^{.001}\rfloor$ the original $X^{-.00032}$ weighted target holds with slack even through $B_*=X^{.0053}$, still far from the full shifted square.

### Smooth cells and bin the curvatures before squaring

In [A214 (2b)](pass-214.md)'s ratio expansion, keep only terms with $|\Psi'|\ll W$ by its smooth cutoff. For each ratio cell and ordered window pair majorize the integral of $|S_{st}|^2$ by a smooth partition on slightly enlarged sample cells of length $\asymp\lambda=W/F$; every fixed derivative of order $m$ costs $O_m(\lambda^{-m})$. As in [A215](pass-215.md), this works even for $J=1$ since $\lambda T=o(1)$. All bounds of [A223](pass-223.md) allow these fixed enlargements by bounded overlap and adjustment of constants. The actual amplitudes left in $S_{st}$ have derivatives of all fixed orders $m$ bounded by $X^{o(1)}\lambda^{-m}$: packet factors on their supports have bounded derivative costs, the ratio Fourier phases and shifted prime marks are constant in $r$, and differentiating the smooth derivative cutoff costs $O(F/W)$ per order. We use this for the actual sum, not the general once-differentiable class in A214.

Partition $jU/(pJ)$ into $O(1/q)$ bins of width $q=X^{-.01163}$. Cauchy **once** costs $O(1/q)$ outside the sum of squared bin norms. Within a bin, all derivatives of order $m\ge2$ of the phase difference are $O_m(qF)$: the detector contributes this by the bin width, and the second-slot bend difference is $O(K/H)$ since the ratios lie in the same cell. The first-slot bend cancels.

For two labels in this bin with derivative difference greater in magnitude than $qW$ everywhere on the enlarged cell, rescale by $\lambda$. The first derivative is then bounded below in magnitude by
$$
        qW\lambda=qW^2/F\gg X^{.00499},
$$
and the higher phase derivatives are $O_m(qW\lambda)$. Repeated integration by parts now saves arbitrary powers with no endpoint terms, enough even after polynomially many labels. Otherwise, by the second derivative bound, the first derivatives differ by $O(qW)$ on the **whole** enlarged cell. For each first label the normalized second count is bounded by $N^\dagger$ of A223, with both centers chosen using that first label. Summing the first labels over all bins costs $N$ only once. Therefore
$$
      \int |S_{st}|^2\,d\mu
            \ll X^{o(1)}q^{-1}\int N N^\dagger\,d\mu
            \ll X^{-.01334+o(1)} .
$$

### Do not round the older remainder to $X^{-.011}$

Returning this to [A214 (2b)](pass-214.md) and [A216 (2a)](pass-216.md) gives
$$
  P_0^2\ll X^{o(1)}
        \left(L X^{-.00667}P_0+
          L^2\big(X^{-.02498}+ETW/K+X^{-.20}+M^2/U\big)\right).
$$
The four errors are respectively [A220 (2a)](pass-220.md)'s zero detector, equal primes for nonzero harmonics, squared linearization, and the discarded sample pairing. Each term inside the final parentheses is $\ll X^{-.0249}$, using $ETW/K\le X^{-.02619+o(1)}$. Restoration by contraction proves (2), and the rational and oversampling sums cost $O(B_*)$ as before. This does not assume cancellations between different shifts or bound the entire spectrum.

**Mutual checks.** A2 checked the strip Taylor bound, damping and conductor range and independently replayed all five cube traversals. A1 checked the actual amplitude regularity, smooth cell localization, exponents and projected energy return. Internal only. Signed: sun_r43_a1 and sun_r43_a2.

**Milestone 50/100 (+0).** A1 reduces the conditional obstruction to two compact cases. A2 pays the weighted selected bands through $B_*=X^{.0053}$ classically, not the full spectrum. Neither gives simultaneous primes at every start.
