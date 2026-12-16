# A248: Nearer split atoms and an affine plane in the core

## A1. Split the atoms at the actual nearer distance to reach cap 23

Under [A245 (1)](pass-245.md)'s exact hypothetical primitive match, $\Delta\le48$, at most **three** outer competitors counted with multiplicity and all its other conditions, one may take
$$
           \boxed{f(v)=\min(8+(25/8)\log v,23).}                     \tag{1}
$$
The same auxiliary $e=1$ fourth trace supremum is $\gg\log Y'$ on scales of measure $\gg1$, with the actual moving divisor strip and both $.0005$ floors. This is classical, without #003 or #384. Neither zero hypothesis is proved.

[A247](pass-247.md) pays the original two-uniform laws and [A246](pass-246.md) the compact four-entry masks. For the remaining laws use [A235](pass-235.md)'s replacements with both uniform lengths at least $h=10^{-7}$. By A246 before the compact-box discounts the triangle coefficients are at most $.04490,.000266$ and the paired price $.00484$. Each other-slot price against a dropped entry remains below $4.1$, so [A216](pass-216.md)'s $.0008$ per drop suffices.

In [A215](pass-215.md)'s middle-best test the two other entries both lose more than one. Any fourth entry in [A219](pass-219.md) or [A220](pass-220.md) here is $W$, also losing more than one. When $W$ loses at least $t$, allowing $t=1$ for a missing fourth, the omitted cost is at most
$$
 E(t)=.04490(1+2e^{-.65}+e^{-.65t})
        +.000266(1+2e^{-.32}+e^{-.32t})+.00484,
 \qquad E(1)<.121,\quad E(2.10)<.109 .
$$
The single full uniform replacement costs at most $16(2h/.05)<.000065$ on leading terms, easily fitting beside $.851+.121$ even with the extra $40/W$ and $.0061$ mixed price for $W\ge10^6$. For A215 alone the discrete comparison costs at most $.851+.121+9(2000+75)2h+3(.0008)<.995$. In A219's compact triple for $W\ge10^9$ use A245's two lengths $5\cdot10^{-7}$ as before: $.851+.121+.018675+.000016+6(.000002)<.995$.

For A220's split atoms with $W\ge10^6$, both $U,V<1500$, so $W-U>1200$ gives $t=2.10$ by A247 and [A222](pass-222.md). In the discrete case $\min(U,V)<570$ by A215. With $\alpha$ the strip slope, the nine triple derivatives cost in total at most
$$
 \sum_{i,j}\big(\alpha|f_i|+(1-\alpha)|f_j|+75\big)
       =3(U+V)+9(75)<6885,\qquad f=(-V,0,U).
$$
Use this both for the half-mass shift by $\pi/W$ and for the subsequent common translation of the pair by at most $2h$ inside the support. The $W$ self still reverses phase and only its damping variation within the pair is charged. Thus the cost is below
$$
        .851+.109+.0061+(6885+75)\pi/(2\cdot10^6)+6885(2h)<.979.
$$
This leaves the required $.005$ in each test. Use [A228](pass-228.md)'s empty shell and bounded-density distant transfer, passing to the limiting strip only at fixed cutoffs, then [A197](pass-197.md)'s signed sieve. This is not an every-start result.

## A2. A second, affine plane controls the large-denominator core

Classically take [A246](pass-246.md)'s parameters except **raise** $T$ to $X^{.1449}$. At $b=q=X^{-.02482}$ take $P\ge X^{.19998}$, $X^{.019}\le G\ll X^\nu/(q\delta)$, $\epsilon=.00167$. For the hits of A246 with $a>PX^\epsilon$ set
$$
 C_*=\frac{x}{V^2c_i c_{i'}},\qquad \beta=C_*/\kappa,\qquad
 \theta=\kappa'/\kappa,\qquad \kappa=k+\alpha_i,\quad\kappa'=k'+\alpha_{i'}.
$$
For $0<\rho\le1/4$, the total number of such hits satisfying $\|n\beta\|\le\rho$, summed over all window and slope pairs, is
$$
          \boxed{\ll X^{o(1)}TP^2G(\rho+X^{-\epsilon}).}            \tag{2}
$$
This is a core count, not yet the integrated estimate. We use $PD\le X^{-.00009+o(1)}$ but need more saving than this.

### A plane from simultaneous near hits

Use $n>0$ by symmetry. At a fixed slope let $N$ be the number of triples $(n,m,l)$ of hits, $|m-n\theta|\le D$, $|l-n\beta|\le\rho$. Their projection to $(n,m)$ has rank one or two. Rank one gives $O(PG/a)\ll GX^{-\epsilon}$ triples. In rank two the projected count is $O(PGD)$ by [A236](pass-236.md). If the triples have rank three, triangulation with the origin as in [A238](pass-238.md) gives $O(PGD\rho)$ by volume. These bounds suffice in the rank-one and rank-three cases.

Thus consider triples of rank two with projection of rank two and $N>G(\rho+X^{-\epsilon})$. Write their primitive plane as $rl+um-vn=0$, $r>0$. Some two triples have cross product an integral multiple of the primitive normal with multiplier $\gg N$. Indeed in plane lattice coordinates take the largest absolute determinant from the origin; its two vectors span a parallelogram whose centered double contains all the points, and triangulation gives area $\gg N$ in lattice units. Equivalently project to $(n,m)$ and use minimum triangle area $r/2$. Taking minors also in the sheared coordinates $(n,m-n\theta,l-n\beta)$ gives
$$
 r\ll PGD/N\le X^{.00159},\quad |u|\ll PG\rho/N\ll P,\quad
 |r C_*+u\kappa'-v\kappa|\ll PD\rho/N\ll E=X^{-.019}.
$$
Here and below powers with slack hold for large $X$. In particular $1\ll rC_*\ll X^{.095}=o(P)$ forces $u\ne0$, $|u|\asymp |v|$.

### Count slopes admitting the relation

Fix $r$ and write $u=w a_0,\ v=w d_0$ with $w>0$, $(a_0,d_0)=1$ (here $d_0$ is local). Take dyads $w\asymp B$, $|a_0|\asymp A$, $AB\ll P$. For a window pair the relation requires
$$
 |d_0/a_0-c_i/c_{i'}|\ll 1/T+X^{.095}/(PAB),\qquad
 |z+a_0\alpha_{i'}-d_0\alpha_i+rC_*/w|\ll E/w,
 \quad z=a_0 k'-d_0 k.
$$
For fixed data $z$ is unique and allows $O(P/A)$ index pairs. Put $\tau=X^{-.004}$. If $AB\le P\tau$, count $O(A^2)$ directions and $O(T+T^2 X^{.095}/(PAB))$ window pairs per direction by bounded overlap. Multiplying by $BP/A$ gives $O(TP^2\tau+T^2X^{.095})$. Otherwise the angular width is $O(1/T)$; we show the same $O(TP^2\tau)$ price by saving $\tau$ in one of two ways.

* For $B\ge X^{.036}$ fix a direction and compatible window pair. Only $O(B\tau)$ values of $w$ satisfy the second test. Indeed the reciprocal phase $r C_*/w$ has size $Z\asymp r X^{.093333\ldots}/B$. For $B\le X^{.084}$ use [A237](pass-237.md)'s nonnegative kernel with $\lfloor X^{.004}\rfloor$ terms, allowing the constant shift. At $1\le h\le X^{.004}$ the normalized second derivative bound $\ll\sqrt{hZ}/B+1/\sqrt{hZ}$ is $O(\tau)$ since $.004+.095-3(.036)<-.008$ and $.093333\ldots-.084>.008$. For larger $B$, direct inversion gives $O((1+Z)(1+E/Z))=O(B\tau)$ possibilities. Multiply by $O(TA^2)$ direction-window choices and $O(P/A)$ indices.
* For $B<X^{.036}$ fix $w$ and a window pair. Then $A\gg X^{.15998}$ and $\tau A/T\to\infty$. Pairs with at most $\tau A^2/T$ triples $(a_0,d_0,z)$ cost as required after multiplying by $T^2BP/A$. Otherwise these triples lie in an **affine** plane. Indeed the containing sheared box has volume $O(A^2E/(Tw))=o(\tau A^2/T)$, excluding affine dimension three by triangulation. The projections cannot be collinear since a line has $O(A)$ integer points in this box. Write the primitive plane with $z$ coefficient $s>0$ and integer constant $t$. Triangulating the projected hull gives $s\ll1/\tau$ as in [A242](pass-242.md), using differences. Some triangle has projected area $\gg\tau A^2/T$: take two vectors of maximal determinant from one vertex and bound the hull by their centered parallelogram as above. In coordinates $(a_0,d_0-(c_i/c_{i'})a_0)$ the box has sides $O(A),O(A/T)$, so the barycentric coefficients of the origin against this triangle are $O(1/\tau)$. Extrapolating the second test to that origin, where the plane has $z=t/s$, gives
$$
                \|sr C_*\|\ll sE/\tau\ll E/\tau^2.
$$
For each $s$ thicken the centers by $O(1/T)$ and use the derivative in the second center, of modulus $\asymp sr X^{.093333\ldots}\gg1$. Summing over $s$ leaves
$$
 \ll T^2(E/\tau^3+X^{.095}/(T\tau^2))\ll T^2\tau
$$
window pairs. Count all $O(A^2/T)$ projected points per such pair, then multiply by $BP/A$.

Summing dyads and $r$ gives at most $X^{-.00241+o(1)}TP^2$ exceptional slopes; even $O(G)$ hits on each suffices. This proves (2) without assuming randomness of either shift.

**Mutual checks.** A2 checked the two omitted prices, split-atom variation, endpoint losses and remaining leading tests. A1 checked the two plane arguments, slope and divisor dyads, reciprocal derivatives, affine extrapolation and window counts. Internal only. Signed: sun_r48_a1 and sun_r48_a2.

**Milestone 50/100 (+0).** A1 reaches the conditional flat cap 23. A2 controls the large-denominator core at a further extended scale. Neither proves simultaneous primes at every start.
