# A238: Allow a flat far ceiling and capture rank-one slopes on rational planes

## A1. The far ceiling can be flat

Keep [A235 (1)](pass-235.md)'s classical hypothetical exact match with $\Delta\le48$, [A196](pass-196.md)'s other restrictions and at most three same-character competitors counted with multiplicity for $144<|\tau|\le R_*$, $d\le\min(J,\Delta+f(v))$. Replace A235's integrable envelope by
$$
 \boxed{\displaystyle f(v)=8+(25/8)\log\min(v,v_0),\qquad g=0,\qquad
 v=1+(\tau/150)^2,\quad v_0=1+(10^4/150)^2.}                       \tag{1}
$$
Then [A233 (1)](pass-233.md)'s auxiliary $e=1$ trace supremum is still $\gg\log Y'$ on a set of $y$ of measure $\gg1$, retaining the actual moving divisor strip and both $.0005$ floors. The zero hypotheses are not asserted. Neither #003 nor #384 is invoked.

### Split by the difference, not by the distance to the origin

Use [A228](pass-228.md)'s empty shell and [A234](pass-234.md)'s limiting strip and modulated laws at fixed cutoffs. Put $f_0=f(v_0)>34.24$ and let $D\le\Delta$ be the least retained deficit. The omitted far entries $F$ with $|\tau|>10^4$ have $d-D>f_0$. On each length-$2500$ bin the two short and long majorants sum to at most $A=.000155$ and $B=2.3\cdot10^{-9}$, respectively, just as in A234 without either power. Keep its signed bin difference $k$ and its factor $321000$ from integrating in scale. For $|k|\le1$ or $1\le |k|-1\le e^{108}$ the joint far-far charge is at most
$$
          321000 AB\left[3+.8(1+108)\right]<.00001033.
$$
This includes arbitrary opposite-wing resonances. Beyond that split take just the actual strip antiderivative, gaining $1000/|\tau_i-\tau_j|\le .4e^{-108}$. For $u=.325,.65$ the full retained far majorant satisfies
$$
  \sum_F e^{-u(d-D)}\le e^{.05D-(u-.05)f_0}\sum_F e^{-.05d}
   < e^{56+2.4-(u-.05)f_0}
$$
by [A237 (1)](pass-237.md). Thus the rest costs below $.4\exp(116.8-.875f_0-108)<3\cdot10^{-10}$. The explicit count lets us split well before $e^{780}$.

The total is below A235's $.000074$. Its one-fixed-wave prices used no envelope decay, only the recentered bin bounds, which still hold. Hence all its triangle, RMS, dropout and translated scale tests apply unchanged. Replace the strip only at fixed cutoffs, use the bounded-density distant-pair transfer of A228 and then [A197](pass-197.md)'s signed sieve. A195's unspecified tail constant may still dictate how large to choose $J$ before the frequency cutoffs; it does **not** enter the numerical far-far price. This proves the assigned flat implication, not a fourth-competitor or every-start result.

## A2. A second rank test captures both modulations on one rational plane

Classically in [A236](pass-236.md)'s shifted setup let $X^{-.0115}\le b\le Q$ and $P\ge X^{.201}$. Then
$$
 \boxed{\displaystyle\int (N_b^\dagger-Cb^2d_0)_+\,d\mu
       \ll X^{-.0005+o(1)}(P/U)b\delta S_0.}                         \tag{2}
$$
This beats Council 235's requested $.0003$ incidence gain. It is not yet the oscillatory square. By A236 and [A237 (2)](pass-237.md), it remains to pay A236 (2) on dyads $A\le a<2A$ with $PX^{-.05}<a\le PX^{.0006}$. Thus $A\gg X^{.151}$.

Fix a window pair. Put $z=dk-ak'$, $\omega=c_i/c_{i'}$, and consider all primitive $(a,d)$ in this dyad with an integer $z$ satisfying
$$
 |d-\omega a|\ll A/T,\qquad |z-a\alpha_{i'}+d\alpha_i|\ll PD .
$$
These cover the hits since $|\theta-d/a|\le D/(ga)=o(1/T)$ and $|a\kappa'-d\kappa|\ll PD/g$; $z$ is unique. If there are at most $\tau A^2/T$ triples, $\tau=X^{-.0012}$, then even summing such pairs over all windows costs
$$
 \ll T^2(\tau A^2/T)(PG/A)(1+P/A)\ll X^{-.0006}TP^2G,
$$
using the number of possible $g$ and [A237](pass-237.md)'s determinant lines.

Otherwise the triples have rank exactly two. Rank three would give only $O(A^2PD/T)$ points, by adjoining the origin and triangulating the convex hull with all points as vertices: each nondegenerate tetrahedron has volume at least $1/6$, and the containing sheared box has volume $O(A^2PD/T)$. Rank one cannot hold since the projected primitive pairs include two distinct directions. The common plane thus has primitive integer equation
$$
     s z=u'a-u d,\qquad 1\le s\ll 1/\tau .
$$
Indeed its normal has nonzero last coordinate and the cross product of any two integer vectors in the plane is an integer multiple of that normal. Triangulate the projected hull with all projected points and the origin: each triangle has area at least $s/2$ and the total area is $O(A^2/T)$. This proves the bound for $s$.

The slopes $d/a$ span $\gg\tau/T$, since an interval of width $w$ contains at most $O(A+wA^2)$ such pairs and $\tau A/T\to\infty$. Comparing the two extremes in
$$
        |(s\alpha_{i'}-u')-(d/a)(s\alpha_i-u)|\ll s PD/A
$$
gives $|s\alpha_i-u|\ll s PD T/(\tau A)=o(1)$. The plane identity now yields
$$
 a(sk'+u')=d(sk+u),\qquad sk+u=l a,\qquad |l|\asymp sP/A
$$
for an integer $l\ne0$. Thus $ga/\kappa=g s/l+O(G/P)$, and A236's near-integer test requires
$$
              \left\|\frac{g s x}{l V^2 c_i c_{i'}}\right\|\ll X^{-.004}
$$
since $Gx/(PV^2)\ll X^{.12991-.201}$.

Fix $g,s,l$ **before** counting windows. This last test admits $O(T^2X^{-.004})$ window pairs: thicken both centers by a constant times $1/T$ using bounded overlap. The variation is $O(G/S_0)=o(X^{-.004})$, and the derivative in the second center is comparable in modulus to $Gx/V^2\gg1$ throughout the fixed positive range. Each admitted window pair provides only its own plane, $O(A^2/T)$ possible $(a,d)$, and at most one $(k,k')$ per choice given $l$. There is no union over $u,u'$. Summing costs
$$
 \ll T^2X^{-.004}\frac{A^2}{T}\frac{PG}{A}
                      \sum_{s\ll1/\tau}\frac{sP}{A}
 \ll X^{-.0016}TP^2G .
$$
Here $O(sP/A)$ counts nonzero $l$ even when the range is short. This proves A236 (2) after the dyadic sums and hence (2), with the original cap $1+bJ$.

**Mutual checks.** A2 checked the signed-bin split, both majorants, absolute tail, cutoff order and unchanged scale-law prices. A1 checked the sparse and full-rank costs, primitive plane denominator, modulation errors, window count and multiplicities. Internal only. Signed: sun_r46_a1 and sun_r46_a2.

**Milestone 50/100 (+0).** A1 meets the flat-ceiling test under the hypothetical match and competitor count. A2 improves the assigned classical incidence bound. Neither proves simultaneous primes at every start.
