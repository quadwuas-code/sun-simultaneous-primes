# A215: Two competitive outer entries and an adaptive local spectrum

## A1. The trace lower survives both competitive outer entries, either sign

Under the **classical conditional** [Council 210](handoff-210.md) setup keep the exact primitive-character match of [A190](pass-190.md), $\Delta=L(1-\beta)\le48$, $L=\log Y$, the specified conductor, height and cutoff conditions for $Y'=e^{yL}$, $1\le y\le1.05$, and at most two competitive outer entries counting multiplicities in [A200 (1)](pass-200.md) for sufficiently large fixed $J,R_*$. Then on a set of $y$ of measure $\gg1$
$$
 \boxed{\displaystyle
 \sup_{\text{allowed interval},\ |u|\le(\log\log Y')^C}
        \sum_D\mathcal T_D^4\gg\log Y'.}                              \tag{1}
$$
This is the $e=1$ auxiliary trace with both original $.0005$ floors and the actual moving divisor strip. No #003 or #384. The match is **not** asserted, nor would this lower bound refute the upstream signed estimate or Sun's conjecture. [A213](pass-213.md) resolves the assigned four-entry test by excluding a second central entry. Here we also close the three-entry case that remains possible.

### Which terms are compared

Use [A196](pass-196.md)'s signed scalar $m_A(y)/m_1(y)$. Within its bounded-frequency part divide additionally by $e^{-Dy+i\tau_* y}$, where $D\le48$ is the smallest retained leading deficit, $\tau_*$ a corresponding frequency. Thus the best self term is **one**. In [A214](pass-214.md)'s remaining middle-best case the $.1217$ is an upper bound on the other, above-curve product perturbation **in these normalized units**, not the trace target.

For clarity one can dispense with the earlier large A205 traversal. Take $J$ large for [A197](pass-197.md)'s $d>J$ error, then a fixed $R_-$ large for A200 when no competitor occurs through $R_-$. Take $R_0$ much larger, then $R_*$ sufficiently large last. If just one competitor occurs through $R_0$ and it lies through $R_-$, keep the short list through $R_-$ and use $R_0$ for the distant-pair cutoff. If two occur through $R_0$, keep that leading list and use $R_*$ for distant pairs. In each case up to that cutoff all remaining nonleading entries are above the A200 curve. We may further drop either or both competitive entries of deficit at least $75$ for a combined cost below $.0012$: in the short and long slots their additions have moduli at most $2e^{-8.64},2e^{-17.55}$ and each other slot including above-curve errors is bounded by $3.1$. With at most one competitor left, a best entry is an endpoint; use A214's first row omitting nonexistent terms (or just the match). With both left apply A214. All these comparisons leave fixed margin except the case below. They need only the small envelope and Gaussian calculations in A211, A213 and A214.

### Opposed relative to the best, not necessarily to the match

Rotate the middle frequency to zero and conjugate if necessary. Write the relative frequencies as $0,U,-V$ with $U\ge V>265$, $U+V>800$. Each endpoint has excess deficit greater than one. At fixed strip coordinate $-1\le r\le1$ put
$$
 a=497/1500,\quad b=1-a,\quad A=a+.002r,\quad
 x=Ay-(5+r)q/6,\quad q=\log c/L.
$$
As in [A211](pass-211.md), the actual short and long lengths are $x,y-x$ up to uniform $o(1)$ for fixed cutoffs. For every ordered pair its phase slope in $y$ is the combination of its relative frequencies with weights $A,1-A$; the damping rate $\lambda$ is the same combination of its excess deficits. We always average the **same** $y$ distribution over the entire strip.

* For $V\ge570$ use [A212](pass-212.md)'s two uniforms at the middle. The other eight orders together cost at most
$$
 2e^{-.32}(.31)^2+2e^{-.65}(80/380)^2
    +e^{-1}\{2(80/570)^2+1+.31^2\}<.604.
$$
* For $V<570,\ U\ge2000$ use one uniform on $[1,1.05]$, hence the starting modulus times $40/|\nu|$ at slope $\nu\ne0$. The two opposed mixed orders have absolute slopes at least $.329\cdot2000-.671\cdot570>275$. The total costs at most
$$
 40(e^{-.32}/.329+e^{-.65}/.666+e^{-1})(1/265+1/2000)
                      +80e^{-1}/275<.682.
$$

### An interval certificate with nine positive averages

For the rest, cover $(U,V)$ by closed unit squares of half-integer centers $(u,v)$ with $265.5\le v<570$, $\max(v,799-v)\le u<2000$. Use $y=1.025+t$ with a symmetric probability law on $|t|\le.025$, $m=\mathbb E|t|$, $f(z)=\mathbb E\cos(zt)$. Define
$$
 z=(au,bu,u,av,bv,v,au-bv,bu-av),\qquad
 w=(.720,.514,.368,.720,.514,.368,.368,.368).
$$
The following bound for the **entire square**, with both mixed orders even at zero slope, is what the code tests:
$$
 \left|\text{mean of the eight other orders}\right|
 \le \sum_{i=1}^8 w_i |f(z_i)| + (5+.002(u+v+1))m+o(1).             \tag{1a}
$$
Indeed at $1.025$ the two slot lengths dominate their slopes. Each modulus is therefore at most $e^{-\lambda}$ and bounded by the corresponding $w_i$, since $A>.329$ and $1-A\ge2/3$. Freezing only the damping in $t$ costs at most $m\sup_{\lambda\ge0}\lambda e^{-.975\lambda}<.378m$ per order. Keep the arbitrary complex phase at $1.025$; now only $f$ of the slope enters. Its Lipschitz constant is at most $m$. The unit square contributes at most $.5m\sum w_i=1.97m$ by convexity of each slope (sign changes do not matter). Replacing $A$ by $a$ costs at most $.001m(.720+.514+2\cdot.368)(U+V)$ using the mean of $|r|$ over $[-1,1]$. Combining proves (1a). In particular, no oscillation across the actual short slot was discarded when bounding the variation in $y$.

The empty list below means the continuous uniform law on $[-.025,.025]$. Each other list gives alternating radius in thousandths and integer weight, normalized by its own weight sum and split equally between signs. The following standalone JavaScript checks every square. Only the displayed masks are needed; no optimizer is part of the test.

```javascript
const {abs,max,min,floor}=Math
function sn(x){
 let n=floor(x*.6366197723675814+.5),a=x-n*1.5707963267948966,b=-a*a;
 let m=(n&1)?14:15,v=1;
 for(let i=m;i>1;i-=2)v=1+b*v/(i*(i-1));
 return ((n&2)?-v:v)*((n&1)?1:a)
}
function cs(x){return sn(1.5707963267948966+x)}
const masks=[
 [],
 [3,3,4,444,13,163,14,239,25,151],
 [0,206,12,117,13,244,20,28,25,406],
 [0,124,10,112,11,76,17,37,18,247,25,404],
 [0,70,7,199,8,14,17,360,18,24,25,334],
 [3,309,4,52,12,40,13,361,25,238],
 [5,124,6,159,16,197,17,220,19,8,25,291],
 [0,185,9,255,10,15,16,40,17,212,25,294],
 [3,140,4,278,13,308,14,96,25,178]
]
const a=497/1500,b=1-a,w=[.720,.514,.368,.720,.514,.368,.368,.368]
let N=0,M=0,where,counts=Array(9).fill(0)
for(let v=265.5;v<570;v++)
 for(let u=max(v,799-v);u<2000;u++){
  let z=[a*u,b*u,u,a*v,b*v,v,a*u-b*v,b*u-a*v],best=Infinity,k
  for(let j=0;j<masks.length;j++){
   let h=masks[j],s=0,m=0,mass=0
   for(let i=0;i<h.length;i+=2){m+=h[i]*h[i+1];mass+=h[i+1]}
   m=j ? .001*m/mass : .0125
   s=(5+.002*(u+v+1))*m
   for(let l=0;l<8;l++){
    let val=0
    if(!j){let x=.025*z[l];val=x?sn(x)/x:1}
    else{
     for(let i=0;i<h.length;i+=2)val+=h[i+1]*cs(.001*h[i]*z[l])
     val/=mass
    }
    s+=w[l]*abs(val)
    if(s>=best)break
   }
   if(s<best){best=s;k=j}
  }
  N++;counts[k]++
  if(best>M){M=best;where=[u,v]}
 }
console.log([N,M,where,counts])
```

The loop checked **464,725** squares. The maximum over squares of the minimum right side (before $o(1)$) was between $.85028$ and $.85029$, at $(513.5,285.5)$. The early break discards a candidate only after nonnegative terms already reach the current best. Mask winner counts are not needed. This is an internal numerical certificate, not a proof-assistant replay.

For rounding, the loop centers are exact dyadics. The [A205](pass-205.md) reduced sine and cosine routines above have arguments below $55$, so the same Taylor and range-reduction allowances apply; errors in the slope inputs before multiplication by a radius are below $10^{-10}$ in round-to-nearest binary64 (at most four operations on numbers below $4000$). At small sinc arguments the reduced sine has its argument as a factor and $\operatorname{sinc}$ is $1/2$-Lipschitz, including at zero. In the discrete masks no weight exceeds $500$ and every weight sum is exact. Even $10^{-7}$ absolute error per normalized trigonometric mean and $10^{-6}$ for the additional arithmetic together cost less than $.00001$ in (1a). Taking the upper bound $.851$ leaves $.027$ after A214's $.1217$ above-curve charge.

### Back to the actual trace

The averaged best self term equals one, so some scale has normalized leading modulus above the perturbation by a fixed margin. In the earlier A214 cases the smallest displayed margin before the optional $.0012$ omission is also above $.015$. Use A197's bounded derivative on the **leading** list and a single rotation on a subinterval of length bounded below, retaining $.005e^{-50.4}>e^{-57.2}$ in $m_A/m_1$ after bounded errors. The length depends only on already fixed cutoffs, not the next distant-pair cutoff. Apply A196's integration by parts to all pairs beyond that next cutoff on this subinterval, after undoing normalization. With A197's remaining tails and sieve gap this yields (1) on positive measure. Nothing here treats three or more competitive outer entries.

## A2. The assigned adaptive union, with a stronger saving

Use [A210 (2)](pass-210.md)'s setup, external #384 (RH suffices), no LPZ or local replay. Keep $\gamma=\xi$, $T=X^{.123}$, $H=X^{.1958}$. On each window choose **one** allowed bend and an arbitrary union $I_i$ of up to $L$ disjoint intervals of at most $H/T$ residues on its own grid. Then for $1\le L\le X^{.0017}$, uniformly in every original packet, translate, cutoff and all these choices, writing $r=v/V$,
$$
 \boxed{\displaystyle
 \sum_i\frac{V}{W_i}\sum_{a\in I_i}
 \left|V^{-1}\sum_v\chi_i(r)Z_v^{(\xi)}
                  e(-av/W_i-\beta_i(r-c_i)^2)\right|^2
     \ll L X^{-.00206}/M^2.}                                        \tag{2}
$$
This gives $X^{-.00106}/M^2$ at the assigned $L=\lfloor X^{.001}\rfloor$ and still $X^{-.00036}/M^2$ at the larger endpoint. It does **not** pay the full grid: order $V/H=X^{.25753\ldots}$ bands would be needed.

### Recover the low harmonics in the same ratio square

Retain [A214](pass-214.md)'s energy $\mathcal E$ rather than replacing it by an upper bound. For smooth components of the specified derivative prices, the stronger version needed is
$$
            M Q_G(C)\ll X^{o(1)}L X^{-.00207}\mathcal E+X^{-.020}. \tag{2a}
$$
Indeed the local count [A212 (2a)](pass-212.md) and [A213 (2)](pass-213.md) also hold for **all** dyads $J\ge1$. We still have $\lambda=W/F\le X^{-.12419}=o(1/T)$, $F/(VP)=o(1/H)$ and $F/(UH)=o(b\delta)$ in their notation. The moving inverse count, excess determinant and sample-cell thickening therefore apply unchanged. In the thin count the integrated geometric minimum was already capped by $J$, the slope count has no lower restriction on $J$, and the first-moment price uses only $J\le M$. All these bounds are for a fixed pair of modulation indices and do not depend on $L$.

In [A214 (2a)](pass-214.md) the sole use of $J>X^{.014}$ is to make a crude bend difference $O(K)$ negligible compared with $bF$. But in each square the windows and bend coefficients are identical across both labels. The short-slot bend cancels and the other second derivatives differ only by $2\beta_{i'}(h_1^{-2}-h_2^{-2})=O(K/H)$ since both ratios lie in the **same** ratio cell. This is $o(bF)$ even for $J=1$. Hence (2a) here follows by A214's ratio expansion and joint energy sum over all dyads, rather than using the separate low-harmonic estimate. The constant term costs $X^{o(1)}L^2/D$ after multiplication by $M$, with $D\ge X^{.025-o(1)}$; the equal-prime cost is $X^{o(1)}L^2 E T W/K$ by A212, and the Poisson errors are smaller. All fit $X^{-.020}$ at the larger $L$.

### Return the projected energy to the right side

Take [A209](pass-209.md)'s split $Z^{(\xi)}=Z'+Z''$ with $\|Z'\|_\infty\ll X^{o(1)}/M$ and $V^{-1}\sum|Z''|^2\ll X^{o(1)}/U$. On grid $i$ put
$$
 z_i(v)=\chi_i(r)e(-\beta_i(r-c_i)^2)Z'_v,\qquad
 \widehat z_i(a)=W_i^{-1}\sum_{v\bmod W_i}z_i(v)e(-av/W_i).
$$
The support injects into residues. Write $I_{is}$ for each component of $I_i$ beginning at $a_{is}$. Let $P_0$ be $M^2$ times the left side of (2) for $Z'$, so
$$
          P_0=M^2\sum_i (W_i/V)\sum_{a\in I_i}|\widehat z_i(a)|^2.
$$
In A214 use $\alpha_{is}=a_{is}/W_i\pmod1$ and
$$
 b_{is}(r)=M\chi_i(r)\sum_{0\le l<|I_{is}|}
               \widehat z_i(a_{is}+l)e(lVr/W_i).
$$
A209's convolution argument bounds each fixed derivative of order $j$ by $X^{o(1)}H^j$, since $lV/W_i\ll H$. Moreover $\mathcal E\ll P_0$: use Parseval on a whole period $W_i/V$ containing the support of $\chi_i$ for each interior polynomial and its first two derivatives, and the exterior derivative prices $O_j(T^j)$. Sum using disjointness. The test $B_v$ of A214 satisfies $M V^{-1}\sum_v Z'_v\overline{B_v}=P_0$ by orthogonality with the common bend. Removing $Z''$ in the pairing costs $X^{o(1)}ML/\sqrt U$ after scaling, by the individual supremum bounds and bounded overlap.

Cauchy against $Q_G(F_{\rm bal})\ll X^{o(1)}/M$ as in A214 now gives
$$
        P_0^2\ll X^{o(1)}\big(L X^{-.00207}P_0+X^{-.020}\big).
$$
This yields $P_0\ll L X^{-.00206}$. Restore $Z''$ in (2) by grid contraction and bounded overlap, costing $X^{o(1)}/U$ in normalized square before triangle. The conclusion includes choices made after seeing the actual samples. It gives neither an estimate for all bands together nor the full rationally shifted test of [A203](pass-203.md).

**Mutual checks.** A2 independently replayed all 464,725 squares in the opposite loop order without early breaks, obtaining the same maximum and location, and checked slope interpolation, tails, rotation and the normalized transfer. A1 checked the low-harmonic common-bend cancellation, error exponents, derivative Parseval sum, adjoint normalization and restoration of discarded samples. Internal checks only. Signed: sun_r41_a1 and sun_r41_a2.

**Milestone 50/100 (+0).** Both [Council 210](handoff-210.md) tests are met. A1 proves a conditional auxiliary lower, not existence of the match. A2 controls more than the assigned adaptive bands on the actual samples, still not all their spectral energy. Neither establishes simultaneous primes for every start.
