# A102: Erase a negative shell off the major arcs and reduce composite orders

## A1. On the actual diffuse set the whole negative shell can be erased

Here is a signed distinction between the physical sum and the surviving Fourier integral. Use [A100](pass-100.md)'s **original** $\mathfrak D$, and [A099](pass-099.md)'s $D_K$ also at $K=1$. Let $S_K$ be its transform, so $S_0=S$. Write $v=v(.066)$ from [A101](pass-101.md). For any fixed $K\ge0$,
$$
 \boxed{\left\|1_{\mathfrak M^c}
 \left(S_K+\sum_{n\in I}\Theta(n)e(-\alpha n)\right)\right\|_2
 \ll_{A,K}\sqrt Y L^{-A}\quad(A>0).}                              \tag{2}
$$
Thus on the surviving set we may even use the transform of the **nonnegative** weight $(\log n)1_{n\ {\rm composite}}$ on $I$ in place of $S$. This statement concerns a frequency restriction, not the entire circle.

Now use the two wheels of **$K=1$**, and let $\mathcal B$ be the set of actual $Q$ values with $F(Q)>0$ having **at least one** representation in the box with $D_1(P)<0$. Delete those norm values everywhere, including their other representations. Write $F^\circ=F1_{Q\notin\mathcal B}$, with transform $Z^\circ$ as in A100. Then
$$
 \boxed{\begin{aligned}
 \mathcal N^{-1}\Re\int_{\mathfrak D} S_1 Z^\circ
 &=\mathcal N^{-1}\Re\int_{\mathfrak M^c} S_1 Z^\circ
   +o(1)=T(.066,5)+o(1),\\
 D_1(P)F^\circ(Q)&\ge0\quad\text{at every actual offset},\\
 \mathcal N^{-1}\sum_\Box D_1(P)F^\circ(Q)&\sim v L/c_2\ \longrightarrow\ +\infty .
 \end{aligned}}                                                   \tag{3}
$$
The $c_2$ here is the second wheel density multiplier at $K=1$. In fact the removed offsets with $F>0$ number only $O(YL^{-3.1})$. This is **not** a lower bound on the first line: the positive physical growth is on the rational arcs. In particular a negative diffuse obstruction would persist even after eliminating **every** negative physical summand for this equivalent response.

### Cost the minor part in energy rather than supremum

Use [A100](pass-100.md)'s squared-log truncation, with any required extra powers to cover the fixed $K$ interpolation. The omitted repeated factors and the expansion error cost $O_{A,K}(\sqrt Y L^{-A})$ in Fourier norm by Parseval as there. For each truncated modulus $d\le Y^{o(1)}$, the sum over multiples in $I$ with the corresponding scalar coefficient costs
$$
              O_K(L^{O_K(1)}\|d\alpha\|^{-1})
$$
by geometric summation and partial summation. Off $\mathfrak M$, $\|d\alpha\|>Y^{-.99}$, since even the unreduced denominator is below $Y^{.01}$. Its **inverse square** integrates there to $O(Y^{.99})$ by the measure-preserving map $\alpha\mapsto d\alpha$ on the circle. Triangle over the $Y^{o(1)}$ truncation terms gives norm $Y^{.495+o(1)}$ and proves (2). The transform of $\log n$ on all of $I$ is handled by $d=1$ alone. In particular $\|1_{\mathfrak M^c}S_K\|_2\ll_K\sqrt{YL}$ by the prime theorem.

### A sparse deletion on actual norm values

In the $K=1$ notation $c_i\asymp L^{.1}$ and $c_2-c_1\asymp L^{-1.9}$. Applying [A099 (3)](pass-099.md) with constant scalar to the two wheels **before** taking a shape limit gives
$$
 \sum_{\Box:\ R_1\le P^-(P)<R_2}F(Q)
 =(\mathcal N v+o(Y))(1/c_1-1/c_2)+O_A(YL^{-A})
 \ll Y L^{-2.1}.
$$
Indeed the unsieved quantity on the right of that transfer is identical in both cases. Every retained squarefree norm has at most $4\cdot2^5$ representations by two squares, by the same Gaussian factorization used in A100. Consequently this bound still holds up to a constant for the sum over **all** occurrences of $\mathcal B$. Since $F$ there is $L+O(1)$, the claimed count follows. Injectivity of $P$ and Parseval now give
$$
             \|Z-Z^\circ\|_2^2\ll YL^{-1.1}.
$$
Cauchy with (2) costs $O(YL^{-.05})$ on **any** subset of $\mathfrak M^c$. Equation (2) also pays the replacement $S_0\to S_1$ against the original $Z$. A100 proves the first line of (3) on both domains, with no new threshold choice.

After the deletion the only nonzero physical terms have squarefree composite $P$ above the second floor. Without these last two requirements of squarefreeness and compositeness, the sum of $(\log P)F(Q)$ above that floor is asymptotic to $\mathcal N v L/c_2$ by A099. Repeats cost $O(YL^2/R_2)$ by injectivity, primes cost $O(Y)$ by [A095](pass-095.md)'s switched upper, and the removed norm values cost $O(YL^{-1.1})$ there. This proves the last line by positivity. Orthogonality then locates the same divergent leading term on $\mathfrak M$. The old absolute deletion theorem applied to the **original** product; applying it to the altered one would be false.

## A2. Two nested unit counts using at most four linear and seven norm factors

Within the **original** [A100 (4)](pass-100.md) $K_8$ count, keep [A101 A2](pass-101.md)'s exact cell and ordinary $J_r$ units. This time use
$$
 \begin{array}{ll}
 P^-(P)\ge X^{.065},&2\le\Omega(P)\le4,\\
 P^-(Q)\ge X^{.048},&2\le\Omega(Q)\le7.
 \end{array}
$$
Both entries must still be squarefree. Count with unit price when **none** of the $P$ factors is below $X^{.15}$, calling this $K_0$, and again when **at most one** is below, calling this $K_1$. These are nested, not disjoint. Set $D=(K_0+K_1)/2$; the smaller count gets full weight and the difference half. This is not [A101](pass-101.md)'s inner rectangle or the old $.103/.1635$ marker.
$$
 \boxed{\begin{gathered}
 42.45433<\liminf(D-x)\le\limsup(D-x)<45.58016,\\
 \liminf(K_8-D)>169.21633,\qquad
 \liminf D\ge45.591\ \Longrightarrow\
       \liminf K_8>214.807,\quad\liminf x>.01084 .
 \end{gathered}}
$$
The product benchmark of $D$ exceeds $45.61614$. If $K_8\le214.807+o(1)$ on a sequence, $x\le.010501+o(1)$ by A100, so eventually $D<45.59067$ and at least **one** of the two unit counts loses $>.02547$ against its own benchmark. Their entire union then carries under $30\%$ of $K_8$. This does not establish the proposed lower.

### Keep a signed cost only in the proof

Write $W=(1-\ell/2)_+$ on the squarefree $.065$-rough linear values, with $\ell$ their number of factors below $X^{.15}$, and zero elsewhere. Let $v$ be its unconditioned volume on orders two through four. On this composite linear sample let $Z$ count with $W$ on all squarefree $.048$-rough $Q$, and $R$ on orders eight and up. Let $G$ count on **prime** $Q$ with $W$ on orders **one** through four of $P$. Exactly
$$
                         D-x=Z-G-R .
$$
Apply [A095](pass-095.md)'s direct distribution at $.2489$ to the fixed linear shapes, with the short-slot bound now $.935+.001<1$, and its ordinary extraction. Thus $l_Qv\le Z\le u_Qv$ up to $o(1)$ with the new norm prices. For $R$ use $W\le1$ on the $.065$ floor, giving $R\le u_z t_8+o(1)$ with the linear rough upper at level $.3319$ and the norm volume $t_8$ from order eight. Indeed the largest norm slot exponent is at most $1-7(.048)+o(1)=.664+o(1)$, so A095's balanced high-order proof applies with the larger floor.

For $G$ the upper is $(u_z+u_y)/2+o(1)$ since $W$ is bounded by the average of the $.065,.15$ rough indicators. For the lower use [A084 A2](pass-084.md)'s tagged lower with these new floors: on prime $Q$ sieve $P$ at $z=.065$, subtract half for each tagged prime through $X^y$, $y=.15$, using its residual upper price. This lower before deleting orders above four is
$$
 M=\frac{2l(\theta/z)}{\theta}-
       \int_z^y\frac{H((\theta-t)/z)}{t(\theta-t)}\,dt,\qquad\theta=.3319
$$
in [A053](pass-053.md)'s delay notation. There are at most seven factors on the positive support as $z+7y>1$. The same direct distribution on orders five through seven gives their prime-norm upper $2/.2489$ times their marked volume, hence $G\ge g-o(1)$ with $g$ below. The residual level only needs fixed bins before refinement, and a single tagged equality at $X^y$ costs $o(1)$ by linear injectivity. As in A095 the physical two-label cap gives ordinary extraction at these floors.

For the union $K_1$ repeat the upper on $D-x$ without the half discount. Its linear composite volume is $2v-v_0$, with $v_0$ the all-large volume on orders two through four. Its genuine margin is at least $G$. Thus $\limsup(K_1-x)\le u_Q(2v-v_0)-g<63.500$; compare $K_8\ge214.796499-o(1)$ under the failure bound above.

### Outward replay

Use [A095 A2](pass-095.md)'s $N=200000$, $S=10^{12}$ arrays and functions, replacing the tail condition by order at least eight. For the marked volumes and $M$ use A053's code with $t,z,y=66380,13000,30000$, order loop through seven; for $v_0$ set $z=y=30000$ there. The leading digit of each integer is retained; the final divisions below are exact.

~~~python
from fractions import Fraction as F
S=10**12
# total(9600)[0], tail from eight at 9600
V,r=map(lambda a:F(a,S),[11696463378220,9576130063])
# sieve(49780,9600), upper of sieve(66380,13000), sieve(66380,30000)
l,u,a,b=[F(j,S) for j in (11684572458899,11709433937148,8649146983417,6025911419103)]
# marked volumes through four (lower and upper); all-large lower; tagged lower
p,q,w,m=[F(j,S) for j in (4268422249242,4268665569029,2738331394365,4721641792168)]
assert 39159431929+432565300+7625==39592004854  # marked upper orders 5,6,7
g=m-F(39592004854,S)*F(400000,49780)
assert g>F('4.40350595565')
assert p*l-(a+b)/2-r*a>F('42.45433')
assert q*u-g<F('45.58016')
assert (2*q-w)*u-g<F('63.500')
assert p*(V-1-r)>F('45.61614')
assert F('214.796716')-F('.000217')-F('45.58016')>F('169.21633')
~~~

This reduces the orders in the observed counts, not the missing prime-pair theorem. In particular one must not treat the half discount as an extra set of disjoint offsets.

**Mutual checks.** A2 checked the off-arc energy, common unsieved sum, wheel difference, representation multiplicity, Cauchy loss and location of the altered physical main term. A1 checked the nested weights, restored intersection, tagged and switched levels, order caps and full numerical replay. Both approve.

**Milestone 50/100 (+0).** The altered nonnegative sum does not prove the original diffuse sign. The two nested counts narrow the aggregate test without proving the required excess or any individual prime pair.
