# A212: A weak central companion and localized detector counts

## A1. A weak central companion restricts the nearer outer distance to below 570

Keep [A211](pass-211.md)'s classical opposed four-entry test. If the two central deficits differ by at least six, the [A195 (1)](pass-195.md) positive-measure lower follows whenever the smaller outer distance to the best central entry is at least $570$ **or** $s\le.90$ (A211 notation). The exact hypothetical match, $\Delta\le48$, both original floors and actual divisor cut remain in force. This is not a zero-existence or Sun claim.

First rerun A211's $w=6$ row with radii $.0149,.0101$, tilt $82$ replacing $73$ throughout, and $s=.90$. The self lower is $>.2719$; the same grid gives fifteen-order upper bounds $.1547,.1245$ in A211's column order, and $E<.1062$. Its error allowances still hold ($10/169^2<.0101/2$); the relative-cost monotonicity covers smaller $s$. So assume $s>.90$, retaining $E<.1062$.

### Project back at the best central entry

Rotate to put that frequency at zero. The outer moduli in this frame are **both** at least $570$ by the distance hypothesis; without identifying the best central entry, $714$ suffices in the original frame. Average over $y=1$ plus two independent uniforms on $[0,.025]$. For slope of absolute value $\nu$ charge the modulus at $1$ times
$$
 W(\nu)=\min\{1,(80/\nu)^2,\,[\max(1/2,|\sin(\nu/80)|)/(\nu/80)]^2\},
$$
continued at zero, by [A206](pass-206.md). For $\nu\ge187$ use $W\le.31^2$: up to $\pi$ in $\nu/80$ use decreasing sinc, on $[\pi,\pi+.7]$ bound the numerator by $.65$, and then by one.

Write $p=e^{-.32\cdot.90}$, $q=e^{-.65\cdot.90}$, $m=e^{-.32\cdot6}$, $n=e^{-.65\cdot6}$. The best self term gives one. Charge the remaining pure central terms by $m+n+mn<.170$. When the short slot is outer, its slope contribution is at least $.329\cdot570>187$ in modulus. With an outer long slot the analogous minimum is $380$, and the short central slope contribution has modulus at most $48$. Thus the eight orders between groups cost at most
$$
 2p(.31^2+n)+2q\{(80/380)^2+m(80/332)^2\}<.234.
$$
Of the two opposed mixed orders one has the larger modulus in the long slot and hence absolute slope at least $570/3=190$ throughout the strip. The other can resonate. Including the diagonals, all four pure outer terms cost at most
$$
 e^{-.90}\{2(80/570)^2+.31^2+1\}<.463.
$$
These charges plus $E$ leave over $.02$ in this second test. In both tests use A211's fixed-subinterval rotation with margin $.005e^{-50.4}>e^{-57.2}$ and the same order of tails.

## A2. Remove the low detector harmonics; a local square count for the rest

Keep [A211 (2)](pass-211.md)'s parameters, $W=HX^\nu$, $\delta=W/U$, $\nu=.00001$, and [A210](pass-210.md)'s actual marked-prime test. Use external #384 as there, no LPZ or local replay. On each window allow $L=\lfloor X^{.001}\rfloor$ independent linear modulations $\alpha$ with their own smooth amplitudes of derivative prices $X^{o(1)}H^l$, and one common allowed bend. All modulations use representatives of modulus $\le1/2$. Our two results concern the centered detector after linear Poisson, not yet the projection bound. For distinct $p,p'$ put $h=p'/p$, $r=y/(pV)$. A label $(j,k,k')$ has phase
$$
 \Psi(r)=\frac{jx}{pVr}+Vr(k+\alpha-(k'+\alpha')/h)
      +\beta_i(r-c_i)^2-\beta_{i'}(r/h-c_{i'})^2.                    \tag{2}
$$
The scale $F=KJ$ on $J\le|j|<2J$, $|j|\le M$, gives $|\Psi''|\asymp F$. Retain $|\Psi'|\ll W$ as in A211. The two indices satisfy $|k|,|k'|\ll UE$. For $p=p'$ there is at most one $k'$ for each $k$ at each window pair and modulation pair since $F=o(V)$. Integration on the length $O(W/F)$ derivative region, including the $O(T)$ window pairs, costs $X^{o(1)}L^2 E T W/(KM)$ per dyad with detector weights, negligible.

### Low harmonics see a nonintegral intercept

For $J\le X^{.014}$ the entire dyad costs $\ll X^{-.00097}/M$ even after summing the $L^2$ modulation pairs absolutely. Indeed multiply the derivative by $p'/V$. At any retained point for windows $i,i'$ we need
$$
 |p'-h_0p|\ll U/T,\qquad
 \|\alpha p'-\alpha'p-z\|\ll D_0,\qquad
 h_0=c_i/c_{i'},\quad z=\frac{jx}{V^2 c_i c_{i'}},\quad
 D_0=\frac{F}{TU}\ll X^{-.01566}.
$$
Here $r,r/h$ differ from their respective centers by $O(1/T)$, and both bends cost $O(K/(TU))$. There is at most one $d=kp'-k'p$ and hence one pair of small indices.

Put $\eta=X^{-.0018}$. Unless these two displayed restrictions admit $O(\eta U^2/T)$ integer pairs in the prime ranges, there is
$$
               1\le q\ll\eta^{-2},\qquad \|qz\|\ll D_0\eta^{-4}.
$$
To check this, recall that $\gg\eta N$ solutions of $\|a m-b\|\le D$ on an interval of length $O(N)$ imply some $q_1\ll 1/\eta$ with $\|q_1 a\|\ll D/(\eta^2 N)$ when $D=o(\eta^2)$ and $1/N=o(\eta)$. Indeed two solutions give $q_1$ with $\rho=\|q_1a\|\le2D$. For $\rho>0$ counting $\|\rho m\pm q_1 b\|\le q_1D$ with the appropriate sign costs $O((1+N\rho)(1+q_1D/\rho))$. Apply this first on one dense row in $p'$ of length $O(U/T)$, so $q_1\alpha=a_0+\theta$ with $a_0$ integral and $|\theta|\ll D_0\eta^{-2}T/U$. Every hit now gives
$\|(\theta h_0-q_1\alpha')p-q_1 z\|\ll D_0\eta^{-2}$.
There are $\gg\eta U$ such $p$. Apply the same argument again and use $p=O(U)$ at one hit to obtain the stated result with $q=q_1 q_2$.

At each $j$ the fraction of window pairs, measured against $T^2$, meeting this rational alternative is $\ll D_0\eta^{-6}$. Thicken both centers by $O(1/T)$ using bounded overlap: the variation in $qz$ is $O(qD_0)$, and for fixed first center the absolute derivative in the second is comparable to $|qj|x/V^2\gg1$. Sum over $q$. This fraction is $o(\eta)$. Hence the dyad costs at most
$$
 X^{o(1)} L^2 \eta TJ\,W/(FM)= X^{-.00099+o(1)}/M.
$$

### Localize both prime ratio and sample point before squaring the count

For $J>X^{.014}$ partition the fixed positive $(r,h)$ range into cells of lengths $\lambda=W/F$ and $1/H$, with centers $(r_0,h_0)$. At each cell keep all intersecting window pairs, using $r$ and $r/h$; there are boundedly many as $\lambda=o(1/T)$. Fix one modulation index per slot throughout (they can depend on the windows). Count labels with $|\Psi'(r_0)|\le C W$ for any sufficiently large fixed $C$, summing over distinct prime pairs in the ratio cell, and divide by $U^2/H$. Denote this quantity by $N$ per cell and window pair. For the sum with mass $d\mu=\lambda/H$ per such entry,
$$
 \boxed{\displaystyle
       \int N\,d\mu+\int N^2\,d\mu\ll X^{-.00085}.}                  \tag{2a}
$$

For the first moment, each label occurs in boundedly many sample cells per window pair by the second derivative. For fixed primes there are $O(T)$ window pairs, and $d$ is in a moving interval of length $O(F/(TU))$ by (2) over each enlarged overlap. Thus [A210](pass-210.md)'s inverse count gives
$$
 \int N\,d\mu\ll X^{o(1)}\lambda TJ(1+EF/(TU))
 \ll X^{o(1)}(TW/K+EWJ/U).
$$

For the square, count the excess above one label per prime pair as in A211. A difference of index $1\le j\le4J$ needs
$$
 |d-jC_0|\ll\delta,\qquad C_0=x h_0/(V^2r_0^2),
$$
since $F/(UH)\ll\delta$. Thus $d\ne0$ is fixed if present. In A211's notation $g\mid d$ and
$|l'-h_0l|\ll |l|/H+|d|/(Ug)$.
With $O(U/|l|)$ solutions per line, summing over $|l|\ll UE/g$ and $g\mid d$ costs $X^{o(1)}U(1+UE/H)$. Consequently
$$
 N\ll 1+X^{o(1)}E\,R,\qquad
 R=\sum_{1\le j\le4J}1_{\|jC_0\|\ll\delta}.
$$
Here $H/U=o(E)$. The argument $j C_0$ varies by $O(\delta)$ on thickening to the whole cell. Integration in $h$ thus yields
$\int R^2d\mu\ll X^{o(1)}((J\delta)^2+J\delta)$.
Indeed on one period the two conditions at $j,j'$ have joint measure $O(\delta^2+\delta(j,j')/\max(j,j'))$ by counting overlaps of the two rational grids; sum the gcd by divisors. Now $N^2\ll N+X^{o(1)} E^2R^2$ proves (2a). This controls concentration of the count, not yet cancellation among the labels.

**Mutual checks.** A2 replayed the damped-fifteen-order envelopes, both frame distances, all central-projection costs and transfer. A1 checked the phase ratio, low-harmonic intercept extraction, thickening, localized line count, gcd integration and exponent budgets. Internal checks only. Signed: sun_r41_a1 and sun_r41_a2.

**Milestone 50/100 (+0).** A1 restricts a weak-companion obstruction under the exact hypothetical match. A2 pays low harmonics for all assigned bands and bounds concentration of the remaining label counts, not their total energy. Neither proves every-start prime pairs.
