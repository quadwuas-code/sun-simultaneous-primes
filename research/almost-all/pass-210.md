# A210: Bounded outer frequencies and adaptive local sample bands

## A1. A compact remaining strip for both outer frequencies

Classically retain [Council 205](handoff-205.md)'s exact hypothetical match, $\Delta\le48$, actual moving strip, both floors and at most two competitive outer zeros counting multiplicities. In addition to [A207](pass-207.md) and [A209](pass-209.md), the [A195 (1)](pass-195.md) positive-measure trace lower follows **unless** the ordered outer moduli $T_1\le T_2$ satisfy
$$
       144<T_1<5000,\qquad T_2<50000000.                              \tag{1}
$$
The upper cutoff is large, not an exhausted interval test. As before take $J$, then $R_0$ large enough for A205 (enlarge beyond the cutoff) and assume both competitors through $R_0$; reserve $R_*$ for distant pairs. By A209 assume outer deficits below $75$. Normalize by $e^{-Dy}$ as in [A208](pass-208.md), whose above-curve budget is $<.20$ for four entries and $<.296$ for three.

For clarity in A209's Case 3 the degree-18 remainder $h(1.8)^{19}I_{19}/19!<10^{-9}$ is for the three-zero calculation at $h=.00575$. For the preceding pair at $h=.012$ use $|h(d-iz)|<1.1$ instead, giving remainder below $1.3\cdot10^{-13}$.

### Both moduli at least 5000

Choose the group containing a best wave as in A208. Opposed outer waves with a best outer entry are already covered by [A206](pass-206.md). Otherwise choose either the central group or the like-signed outer group as applicable. First consider a singleton or group gap $g\le240$. Use A208's rotation and take $y=y_0+S$, now with **three** independent uniforms of radius $.002$ in $S$. The group's averaged modulus exceeds $.60$ for some $y_0\in[1.006,1.044]$.

Indeed for a singleton or deficit difference at least six A208 already gives $>.83$. Otherwise $g>123$ by A207. Repeat A209's central grid with $t=g$ extending the index to $0\le i<5850$ and using $y_0=1.006+.038k/8$, $0\le k\le8$. The two minimum maxima for $i<1050$ and $i\ge1050$ are respectively in $(.66838,.66840)$ and $(.80879,.80882)$. Use exactly A209's numerical allowances. At upper gaps $G=144,240$ subtract respectively the following total interpolation, width and symmetric-shift cost:
$$
 .0105+(5/3)G\cdot.00005+10^{-6}(G^2+6)+.000002(.56G^2+72).
$$
The last factor uses $\operatorname{Var}(S)=.000004$ and [A203](pass-203.md).

Each mixed term between groups has absolute slope at least $1350$ if the unchosen wave occupies the short slot, $2950$ if long, by $.329(5000-144)-240$ and $2(5000-144)/3-240$. Their total cost is at most $4(500/1350)^3+4(500/2950)^3$ by A206. The four or fewer pure unchosen orders have slopes at least $4800$, except for opposed mixed orders. Without that exception the total including the between-group terms is $<.228$. For opposed frequencies take the larger in modulus in the long slot in one order: this slope is at least $5000/3-144>1500$. In the other order use A208's width cost $1000/(T_1+T_2)\le.1$. Thus even here the total is $<.363$, sufficient since three entries with opposed competitors mean the chosen group is a singleton.

### A like-signed best outer group with larger gap

For $240<g\le600$ use A209's tilted average, rotating $78$ beyond the best frequency **away from the other outer wave**. The best self term gives $>.711$. The other outer orders have absolute slopes at least $156.96,238,318$, costing $<.199,.031,.023$. For the first two bounds extend A209's $W$ grid to the indicated lower endpoints: the maxima are below $.19731,.03008$. All remaining slopes exceed $.329(5000-144)-600-78>900$, for total cost $\le12/(.01475\cdot.01025\cdot900^2)<.099$.

For $g>600$ the farther outer wave if best is covered by A206. Otherwise rotate at the nearer best frequency with A206's two full-interval uniforms. The other three pure outer orders cost $<.16$ as in A208. Pure central terms and terms mixing a central entry with the best have slopes above $4855,1590$ respectively. For each central entry the two orders mixing it with the farther outer entry have slopes differing by at least $(5600-144)/3$. At short slope $1/3$ one has absolute value at least $909$; the two slopes move farther apart as the short slope decreases, so this same order retains the bound. Use A208's width estimate on its reverse. Thus the remaining cost is at most
$$
 4(80/4855)^2+4(80/1590)^2+2(80/909)^2+2000/5456<.394.
$$
All these margins survive the above-curve charge.

### Just one very distant frequency

Let $T_1<5000$ and $T_2\ge50000000$. If the distant wave is best use A206. Otherwise temporarily omit it and use A201 through [A205](pass-205.md)'s bounded leading calculation on the remaining group, with those same allowances for any further weak omissions and above-curve errors. This gives margin $>.002$ up to $o(1)$ somewhere at $y_0$ before returning the distant wave; the internal A205 certificate is used here.

Rotate by $e^{-iry}$ with $r=t/2$ for signed central companion frequency $t$, zero if absent. Average $y_0$ with one point in the interval at distance $\pi/|\tau_2-r|$ where $|\tau_2|=T_2$. The distant self phases cancel except for damping. The bounded leading product has derivative at most $3(5000+216)+9\cdot87$: at fixed strip coordinate sum absolute rotated slopes by convexity over at most three entries and bound each damping rate by $87$. Include also the distant self damping and at most six mixed terms by A208's width estimate. Total loss is below
$$
 \frac{(3(5000+216)+9\cdot87+87)\pi}{2(50000000-72)}
                 +\frac{6000}{50000000-5000}<.00065.
$$
These comparisons on the affine limiting strip have uniform $o(1)$ errors for fixed $R_0$. Thus in every case a fixed-interval rotation as in A197 retains $.00125e^{-50.4}>e^{-57.2}$ after perturbation, choosing $R_*$ last. No zero existence, all-start guarantee or failure of an upstream signed estimate follows.

## A2. Independent local bands on every part of the same sample grid

Use [A209](pass-209.md)'s external #384 (RH suffices), no LPZ or local replay. Keep every packet, translate and prime threshold. Write $Z_v^{(\gamma)}$ as there with $|\gamma|\le T_0$; take $\gamma=\xi$ for the assigned samples. Choose
$$
   1\le T\le X^{.1315},\qquad T\le H\le X^{.1958},
                    \qquad TH\le X^{.3189}.
$$
On the fixed positive partner range take smooth real windows $\chi_i$ with supports in intervals centered at $c_i$ of length $\asymp 1/T$, bounded overlap of those intervals, and derivatives $O_j(T^j)$. Take integers $W_i\asymp V/T$ exceeding the corresponding support diameters in $v$. On each window independently choose:

* an interval $I_i$ of at most $H/T$ consecutive residues modulo $W_i$;
* a quadratic coefficient $|\beta_i|\le cK$ for a sufficiently small fixed $c>0$.

Then, writing $r=v/V$,
$$
 \boxed{\displaystyle
 \sum_i\frac{V}{W_i}\sum_{a\in I_i}
 \left|V^{-1}\sum_v\chi_i(r)Z_v^{(\gamma)}
                  e(-av/W_i-\beta_i(r-c_i)^2)\right|^2
     \ll X^{-.0004}/M^2 .}                                           \tag{2}
$$
This includes choosing the best band and bend **after** seeing each part of the row. For instance with $T=X^{.123}, H=X^{.1958}$ we can follow $\asymp X^{.0728}$ consecutive local Fourier coefficients separately in each of order $X^{.123}$ windows. If $\sum_i\chi_i^2=1$ over the support, taking the *whole* grids instead would give exactly the requested square by Parseval. We have no bound of this strength for all their bands together.

### Do not sum a global stationary bound once per window

We first show [A209 (2a)](pass-209.md) with its test replaced by
$$
       \sum_i b_i(r)e(\alpha_i v+\beta_i(r-c_i)^2)
$$
for arbitrary $\alpha_i\in[-1/2,1/2]$ and smooth $b_i$ on the indicated intervals with $b_i^{(j)}\ll_j X^{o(1)}H^j$ for each fixed $j$, extended smoothly by zero. This remains one common bounded-up-to-$X^{o(1)}$ partner test across primes. Thus the constant mode in $Q_G(C)$ costs $X^{o(1)}/(MD)$ by [A208](pass-208.md).

In A209's linear Poisson calculation sum over $i$ and keep the modulations $e(\alpha_i n/p)$ exact. Freeze $b_i$ and the quadratic factor at $y/(pV)$; the latter adds at most $O(K D X^{.001}/B)$ to the error on $|n-y|\le D X^{.001}$. Only boundedly many windows meet either endpoint per marked divisor, and the absolute kernel row sum with marked multiplicity is bounded. Keep A209's shifted argument of $w$ and the same $|k|\ll UE$, $E=T_0/B$. The total pointwise error is $\ll X^{-.29}$, harmless in the square by A174's trivial bound for the original column packet. In the centered square the powers of $y$ still cancel.

For fixed $p,p'$ there are $O(T)$ ordered pairs of windows meeting in the variable $u=y/B$: the arguments are $uU/p,uU/p'$ and the intervals are comparable in size with bounded overlap. For harmonic $j\ne0$ put $F=K|j|$. Each such pair contributes integrals with phase
$$
 \frac{jx}{Bu}+B(\lambda-\lambda')u
       +\beta_i(uU/p-c_i)^2-\beta_{i'}(uU/p'-c_{i'})^2,\quad
 \lambda=(k+\alpha_i)/p,\quad\lambda'=(k'+\alpha_{i'})/p'.
$$
Its second derivative has modulus $\asymp F$ by the choice of $c$. Higher derivatives are $O_l(F)$. Let $H'=\max(H,X^{.031})$ to include the derivatives of $w$. A209's integration by parts costs $X^{o(1)}(F^{-1/2}+H'/F)$ per integral, before the factors $1/(pp')$ and detector weight.

On the intersection, of length $O(1/T)$, the derivative varies by $O(F/T)$. Hence at a fixed point of the intersection retain only derivatives of modulus $\ll F/T$ with a sufficiently large constant. The rest cost arbitrarily little by parts: $TH'/F\ll X^{-.0011}$ and $T^2/F\ll X^{-.057}$ control amplitude and phase losses. For $p\ne p'$ this confines $d=kp'-k'p$ to a moving interval of length $O(F/(TU))$. Enumerate the $O(T)$ intersections separately for each $p,p'$ and pad with empty entries. For each index and fixed $p$, [A206](pass-206.md)'s inverse count over $p'$ costs $X^{o(1)}U(1+EF/(TU))$. It uses only the common $|k|\ll UE$ and permits the center to depend on both primes and both chosen windows. For $p=p'$ even overlapping windows with different modulations allow at most one $k'$ per $k$ since $F/T=o(B/p)$. These add $O(T E)$ to the count after the factors $1/(pp')$.

Summing with detector weights $\le1/M$ now costs at most, with $R=KM$,
$$
 X^{o(1)}\left(\frac T{\sqrt R}+\frac{TH'}R+
                 \frac{E\sqrt R}{U}+\frac{EH'}U\right)
                      \ll X^{-.0008}/M.
$$
Indeed multiplying by $M$, the first two exponents are at most $-.001,-.0011$ and the last two at most $-.00916,-.000866\ldots$. Cauchy against $Q_G(F_{\rm bal})$ gives the test bound $X^{-.0004}/M$ with slack. The stationary interval restriction before the inverse count is essential here.

### Sum the local energies before charging the error rows

Use A209's split $Z^{(\gamma)}=Z'+Z''$. On each grid project
$$
             \chi_i(r)e(-\beta_i(r-c_i)^2)Z'_v
$$
onto $I_i$, multiply by $M\chi_i(r)$ and restore the quadratic phase. Sum these tests. Each is admissible after demodulating its first grid frequency as in A209: the absolute convolution kernel sum costs a logarithm, and each derivative costs $O((H/T)V/W_i)=O(H)$, also enough for the exterior window. On the sample support the resulting test has supremum $X^{o(1)}$ by bounded overlap. Thus removing $Z''$ in its pairing costs $X^{o(1)}/\sqrt U$ **once**, not once per grid. Orthogonal projection identifies the remaining pairing with $M$ times (2)'s left side for $Z'$. Restoring $Z''$ in (2) costs $O(X^{o(1)}/U)$ in normalized square before triangle, by contraction and bounded overlap. This proves (2) with the actual detector and signed prime column.

**Mutual checks.** A2 replayed the two angular grids and checked mixed orders, large-gap tilt, distant self cancellation and the remaining transfer margin. A1 checked local Poisson freezing, overlapping equal-prime windows, the moving inverse count, four exponent prices and summed projection. Internal checks only. Signed: sun_r40_a1 and sun_r40_a2.

**Milestone 50/100 (+0).** A1 leaves a bounded but unverified outer-frequency region under the hypothetical match. A2 controls independently chosen bands in every local window, not the full diffuse spectrum. Neither establishes prime pairs for every start.
