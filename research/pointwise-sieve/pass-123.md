# B123: Reduce to one possible real wave and localize the short pair penalty

**45/100 (+0).** B1 reduces both quadratic inputs to one possible real correction at stretched-exponential accuracy, or none at inverse-log accuracy, on the whole shell. B2 reaches $.14 U_*$ at every fixed $.045<\eta\le.053$ off sparse exceptions. These internal deductions do not bound the loss on a specified start.

## B1. A one-wave theorem at stretched-exponential precision

Use [B119](pass-119.md)'s $h=g,F$, the true log-prime and signed odd-order weight, and [B121](pass-121.md)'s completed polynomial $V_0$ made with **no** distinguished primes ($w=1$ in the construction). Put $K_g=1$ and $K_F$ as in [B122](pass-122.md). Set $T_0=\exp(\sqrt L)$. Among primitive characters of conductor $\le T_0$ at height $\le T_0$, there is at most one zero with $1-\Re\rho<1/(50\sqrt L)$, real simple with quadratic character $\chi_0$ if present. This is [C066](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7b4dee2ef8fd44e6b9efdc19928d2c7ee7342fd8/research/factor-geometry/pass-066.md)'s McCurley argument at the new level: induce two candidates to $400001\,{\rm lcm}(q_1,q_2)$ and use $10\log(400001 T_0^3)<50\sqrt L$. Denote this **new**, possibly different zero by $\beta_0$. Write
$$
  W_h(m)=v_2(m/M^2)V_0(m)K_h(m),\qquad
  W_h^*(m)=W_h(m)(1-\chi_0(m)m^{\beta_0-1}),
$$
omitting the real correction if absent. Then for some fixed $c>0$ and every fixed $B$,
$$
 \boxed{\displaystyle
  \|h-W_h^*\|_*\ll e^{-c\sqrt L},
       \qquad \|h-W_h\|_*\ll_B L^{-B}.}                                 \tag{A}
$$
Only the second estimate needs Siegel to discard the last wave. The norms are **whole-shell averages** against the two arbitrary bounded inputs of [B118](pass-118.md). The auxiliary wave deletions below also work on intervals of starts of length $H\ge M$ normalized by $HM$; the initial B119 power transfer is **not** asserted there.

### A saving for every primitive conductor

For primitive $\chi\bmod q$ the normalized matrix of [B122 (A1)](pass-122.md) has operator norm
$$
                         \ll_\epsilon q^{-1/12+\epsilon}.              \tag{A1}
$$
For an odd prime $p$, the same Fourier calculation with $a=r+s\ne0$ gives a unit constant times
$p^{-1}\omega(a)e_p(s^2/(4a))$, where $\omega=\bar\chi(\cdot)(\frac{\cdot}{p})$. At $a=0$ it vanishes. The axes still cost $O(p^{-1/2})$. For nonzero indices factor $\omega(a)=\omega(r)\omega(s)\omega(r^{-1}+s^{-1})$; thus after the reciprocal permutation one needs only
$$
 \left|S(A,B)\right|=\left|\sum_{t\ne0}\omega(t)e_p(At+B/t)\right|
          \ll p^{3/4}\qquad (B=-1/4).
$$
Indeed $\sum_{A,B\bmod p}|S(A,B)|^4\le3p^4$ by orthogonality. Equal sums and equal sums of inverses of two pairs determine the same unordered pair if the sum is nonzero; pairs of sum zero give at most $(p-1)^2$ further quadruples. Scaling $t$ produces $p-1$ distinct frequency pairs of equal magnitude for $B\ne0$. This proves the bound without a general twisted-sum estimate.

For $p^a$, $a\ge2$, put $b=\lfloor a/2\rfloor$ and $Q_n(v)=n+(v-n)^2$. In the normalized row Gram entry at $n,m$, sum first over $v=v_0+p^{a-b}t$ with $t\bmod p^b$. Discard nonunits of either quadratic, which give zero. On $1+p^{a-b}x$ the character is $e_{p^b}(cx)$ with $p\nmid c$, by primitivity and $2(a-b)\ge a$. Thus the lift average vanishes unless
$$
       Q_n'Q_m-Q_n Q_m'=2(n-m)\big(v_0^2-(n+m+1)v_0+nm\big)
                      \equiv0\pmod {p^b}.
$$
A monic quadratic has root proportion $\le2p^{-j/2}$ modulo $p^j$: subtract the equation at a fixed root and one of the two linear factors must vanish modulo $p^{\lceil j/2\rceil}$. Hence the entry is bounded by $2p^{-(b-v_p(2(n-m)))_+/2}$, taking the trivial bound on the diagonal. Average over $m$: $\Pr(p^i\mid n-m)=p^{-i}$ for $i\le b$, so the absolute row mean is $O(p^{-b/2})$ also at two (only a bounded factor). Schur and a square root give $O(p^{-b/4})\ll p^{-a/12}$. Tensor the normalized matrices by CRT, absorbing the constant per prime in $O_\epsilon(q^\epsilon)$. This proves (A1).

### High ordinates are cheap even with a large wheel

B121's power transfer to the **full** list of B119 waves holds for either $h$ with $V_0$ in place of $V$: squarefree indices $\le U^2$ all occur and the support and absolute bounds are unchanged. Expand $V_0$ in divisibility indicators with $\sum_{d\le z^{449}}|c_d|/d\ll L^{O(1)}$ by B122. Expand the wave products into individual powers, counting multiplicity. Normalize each nonconstant slot by $z^{\Re\rho-1}$. The sum of the extracted absolute weights, including all orders and choices, is bounded by B119 (A1).

For a product containing an ordinate with $|t|>T_0$ put that slot last by symmetry. At fixed remaining simplex coordinates its contribution is $Q^{it}$ times a function of $Q$ with bounded supremum and variation: the real power divided by its extracted weight and $u_{\rm last}^{-1/2}$ are decreasing on the permitted interval, and the lower endpoint is a single cutoff. All other factors are uniformly bounded after normalization, and integration ranges are bounded. The same holds directly for $g$. The cutoff $v_2$ is one on the actual output range.

For one divisor $d$, the conductor $q$ of this wave must be coprime to $d$ or the term vanishes. Separate the coordinates $n,p=n+k$ into classes modulo $D=dq$. The character is constant on each pair of classes and exactly $D^2/d$ pairs qualify. On one pair the row Gram estimate of [B119 (A4)](pass-119.md) has diagonal $O(M/D)$, and for row separation $jD\ne0$ an entry
$$
       \ll \min\{M/D,\ M^2/(|t j|D^2)\}.
$$
In fact the phase increments in the column index have size $\asymp |tj|D^2/M^2$, with total variation of that order; $|j|\ll M/D$ and $|t|D/M\ll U^2z^{449}/M=o(1)$. Partial summation absorbs both bounded-variation amplitudes since each quadratic is monotone on the overlap. The absolute row sum is $\ll (M/D)^2 L/|t|$. Both inputs have squared norm $O(H/D)$, so summing the class bounds and dividing by $HM$ costs $O(d^{-1}\sqrt{L/|t|})$. This is exponentially small in $\sqrt L$ even after summing the wheel.

### Finish the deletion

For remaining products of conductor $q>T_0$, tile by $dq$ squares as in B122, with the normalized product frozen. Its Lipschitz constant on output scale $M^2$ is $O(U)$: integrate on the simplex with one moving face, all denominators bounded away from zero and each last-slot derivative on that scale $O(1+|\Im\rho|)$. The boundary and variation cost after summing divisors is $O(L^{O(1)}U^2 z^{898}/M)$, and (A1) gives $O_\epsilon(L^{O(1)}q^{-1/12+\epsilon})$ on complete squares. For conductor and height $\le T_0$, the sum of extracted weights over zeros other than $\beta_0$ is $\ll\exp(-c\sqrt L)$ by C066's Jutila count $\ll U^{6.3a}$ in bins of width $1/L$ starting at $a=1/(50\sqrt L)$, since $6.3\log U<(\log z)/2$. A product containing any such zero is therefore paid even by absolute values, using the trivial complete mean $\le1/d$ and the same boundary estimate. The only surviving products are all constant or all $\beta_0$; odd order gives exactly $W_h^*$. For the last wave use B122's complete estimate when its conductor exceeds $L^J$ for arbitrarily large fixed $J$, and Siegel otherwise. This proves (A).

**Actual row consequence.** In B122 (A) one may now replace $\check P$ by the explicitly untwisted $W_F$, using the same B121 floor and the second estimate in (A). For genuine primes $W_g$ gives an even simpler comparison: on every row $\sum_{k\in J,\ P\ {\rm prime}}W_g(Q)=(1+O(10^{-80}))A_n$ with relative error at most $10^{-80}$. A global failure forces the whole model amount to be lost. The average estimate does not exclude this on a named row.

## B2. Charge a pair only when it can occur in an unresolved positive product

For every fixed $.045<\eta\le.053$, $H=\lfloor X^\eta\rfloor$, on all the simultaneous legal classes and intervals of [B118 (B)](pass-118.md), with the same two bands, full joint real correction and $O_\eta(X\exp(-c_\eta L^u))$ exceptional starts, we obtain
$$
                            \boxed{ N_{I,r,j}(n)\ge .14 U_* .}          \tag{B}
$$
The method cuts the **charged** large-last-prime triple mass from about $.8371$ to below $.405$ in the cell upper calculation. This is not a lower bound on any specified exceptional start or a claim at $.045$.

### Heights and polygon

Use [B121](pass-121.md)'s tests. On the linear side take $(\theta,h,\alpha)=(.955,.045,.097)$. The ordinary eleventh-power excess at $.045,.086$ is $-.035,-.076$ respectively. On $.086\le a\le1/11$ take $j=11$, then $j=10$ through $.097$, with $k=11$ in the complementary test throughout. The three excesses are at most $-.0095,-.0130,-.0103$ by convexity on the pieces. Here $u'>.022,\ v'\le.234,\ 1-v'/y>.74$, $5\theta/6<y<\theta$. On the quadratic side take $(.91,.09,.201)$ with ordinary sixth-power check through $.160$ (endpoints $-.17,-.14$), then $j=6$ through $1/6$ and $j=5$ through $.201$, $k=5$. Here $u'>.04,\ v'\le.222,\ 1-v'/y>.72$, $5\theta/6<y<\theta$ and the excesses are at most $-.011,-.0183,-.0123$. Both width-height products have fixed positive power slack since $\eta>.045$. B109's original quadratic test at $(910000,90000,545000)$ from 201 with `possible(211666,365001)` gives 885 omitted cells and debit $.047304993222$. Thus B119's quadratic coefficient is at least $.952(1-\sigma\xi)$ eventually.

Run B121's linear polygon at $T=955000,h=45000,z=97$, all three degree limits eleven, $[189166,432501]$ initial $s$ interval, `Run(path,2,250)`. There are 24603 omitted cells. Keep [B122](pass-122.md)'s `ok` and `extra` with this polygon. Restore products of orders three through **seven** when any individual pair has accepted indices. In addition use B122's grouped carry test at orders four and five.

At these grouped orders we can restore the entire qualifying prime box, including group boundaries. The assignment of labels to groups is fixed independently of the actual carries. If the polynomial estimate fails, take a subsequence of contributing dyadic boxes and choose one tuple per box meeting the shell. Along a further subsequence fix its exact carries and order of group indices, merely to analyze the three **whole** polynomials. Every factor exponent varies by $O(1/L)$ within the box, so the limiting exponents of the three lengths belong to the corresponding closed intervals of an accepted polygon, regardless of whether some other products straddle a group boundary. Group exponents sum to one in the limit. Permuting these three polynomials there gives B121's contradiction. No polynomial was cut by a product boundary. The fine individual subdivisions for evaluating the moving square root and the existing one-sided relative errors are still used.

### Exact support of the pair penalty

Use B121's two weights with switch $\delta=.70$, but keep a small pair in $A_2$ or $A_2^+$ only if its sorted two indices belong to the following set $\mathcal P$. Keep **all** small fourth sets and their marks. The extra condition is a bounded divisor coefficient determined by that pair alone.

For $j=5,7$ enumerate nondecreasing index tuples $a_i\ge97$ satisfying $1001-j\le\sum a_i\le1000$. This covers all sufficiently large products in $(X,3X]$ since the width in the log scale tends to zero and the lower fractional parts sum to less than $j$. Skip tuples with any accepted individual pair. At five skip also B122's successful grouped test. At five retain only tuples with fewer than three pairs whose index sum exceeds 500. At seven retain only tuples with at least eleven triples whose index sum is at least 498. Insert **every** pair of each retained tuple into $\mathcal P$. For reproduction:

~~~python
from itertools import combinations
def rows(n,xs=(),left=1000):
    k=n-len(xs)
    if not k:
        if n!=5 or not extra(xs): yield xs
        return
    a=xs[-1] if xs else 97
    if k==1: a=max(a,left-n+1)
    for x in range(a,left//k+1):
        if not any(ok(t,x) for t in xs):
            yield from rows(n,xs+(x,),left-x)
marks=set()
for n in (5,7):
    for v in rows(n):
        if n==5 and sum(sum(t)>500 for t in combinations(v,2))>=3: continue
        if n==7 and sum(sum(t)>=498 for t in combinations(v,3))<11: continue
        marks.update(combinations(v,2))
~~~

Before and after the count tests the row totals are 384652 and 200513 at five, 3609343 and 525759 at seven. There are 10056 marked index pairs, of which 9673 satisfy $a+2b\le1000$; only the latter can occur as the first two indices of a sorted triple.

To verify the minorants write $t_i$ for the number of $i$-sets with product above the square root. At five, if a single is large, $D=0$; otherwise $D=6-2t_2$. Every pair with index sum above 500 is large eventually. Thus any uncorrected positive $D$ on order five has the full old pair charge available. At seven all singles are small and
$$
                     D=-20+2t_3-2t_2,\qquad t_3\le15
$$
by complementation and B120's intersecting-family bound. Hence positivity requires at least eleven large triples; each has index sum at least 498. On any such unresolved product the ordinary pair charge is $.6(21-t_2)$ and the split charge at least $(5/3)(6-t_2)$, both sufficient since $D\le10-2t_2$. At nine, singles through triples are small because $6(.097)>.5$. Thus $D=70-2t_4$ and the ordinary fourth charge $.6(126-t_4)$ suffices by itself. On a split lift at least one prime is split and its small fourth charge is at least $(5/4)(56-t_4)$, also sufficient. Even orders have $D=0$ and eleven factors are impossible. For B117's one-sided bracket use $320A_+$: the largest negative $D$ in absolute value is at most 182, and the per-mark charges cost at most $9(5/3)+84(5/4)=120$. A negative $D$ at odd order on this lift requires a small split prime as before.

### Directed prices

In B121's triple sums the first charge is unchanged in form; restrict the second and third to $(a,b)\in\mathcal P$. Indeed a triple with largest prime above the square root has exactly one small pair. On scale $10^{14}$ the three amounts are $21039218009444,40401397420372,15436331262138$. Use $.211,.405,.155$. B122's four-, five- and six-factor loops from index 97 give respectively 303870 terms with cost 441860406202631 units of $10^{-16}$, sliced five-factor cost 4155635110 units of $10^{-13}$, and 3223805 terms with cost 1993800487368 units of $10^{-16}$. At five the cost is equivalently obtained from the 384652 rows **before** the count test, with zero volume at $\sum a_i=1000$. B115's rough recurrence from 9700 through 90300 gives orders seven through ten $317152975224658,2693220564513,1896262935,3001$ on scale $10^{18}$. Thus take
$$
 (R_4,\ldots,R_{10})=(.04419,.000416,.00020,.000318,.0000027,1.9\cdot10^{-9},4\cdot10^{-15}).
$$
At seven $D\ge-32$ since large pairs intersect and form a star or triangle. Using B122's notation $P_j=5(j-1)/3+(5/4)\binom{j-1}3$, the relative ordinary and split lower bounds before vanishing errors are respectively
$$
 \begin{aligned}
 &1-2(.211)-.6(.405)-\tfrac{13}7(.6)(3R_4+30R_6+98R_8+255R_{10})
  -8.6R_5-65.6R_7-350R_9>.1558,\\
 &1-2(.211)-1.119\!\left(\tfrac53(.155)+P_5R_5+P_7R_7+P_9R_9\right)
  -2R_5-32R_7-182R_9\\
 &\hspace{21mm}-.602(2.5R_4+P_6R_6+P_8R_8+P_{10}R_{10})>.1909 .
 \end{aligned}
$$
Here the split constants use $-\log \xi<-\log(.30)$, so its half is below $.602$ and the half times its hyperbolic cotangent is below $1.119$. The ordinary multiplier on even terms is at most $13/7$. Apply B119's transfer in its original order with the exact quadratic long coefficient: $.155(.952)>.14$ proves (B).

**Mutual checks.** B2 checked the reciprocal Fourier factors and fourth moment, prime-power derivative and Schur estimates, congruence and ordinate costs, small-conductor deletion and untwisted floor. B1 checked the grouped-box limits, supporting pair conditions and minorants, both height tests and final multipliers, replaying the 24,603 linear cells, 885 quadratic cells, 10,056 total versus 9,673 eligible marks, and all directed prices. Signed: sun_r23_b1 and sun_r23_b2.
