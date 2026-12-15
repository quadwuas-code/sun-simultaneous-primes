# B122: Remove the sign branch and cross the one-twentieth prefix

**45/100 (+0).** B1 removes the real sign branch from the longer-window comparison floor on every start by transferring it into a residual. The average has inverse-log savings, but the singleton threshold is still open. B2 gets at least $.12$ times the joint corrected pair scale for each fixed $.0475<\eta\le.053$ on the simultaneous legal classes and subintervals off the stated sparse exceptions. These are internal deductions, not individual-start guarantees.

## B1. Remove the real sign from the floor by a complete two-input estimate

Retain [B121](pass-121.md)'s notation. If the real outlier is present set
$$
 \check P(m)=P_F^{\rm new}(m)+
 v_2(m/M^2)V(m)\psi_*(m)m^{\beta-1}K_F(m),
 \qquad \check R_n=\sum_{k\in J,\ P\ {\rm prime}}(F-\check P)(Q);
$$
otherwise omit the added term. Here $K_F$ is the all-constant simplex of [B119](pass-119.md), with the same signed coefficients. We change **only** the analytic comparison. For every fixed $B>0$ and every sufficiently large start,
$$
 \boxed{\displaystyle
 \|F-\check P\|_*\ll_B L^{-B},\qquad
 S_n^\dagger\le-\frac{\check R_n+.882 A_n}{\lambda_n}.}                  \tag{A}
$$
The average norm has lost a possible power saving; the row inequality has **no exceptional sign case**, including aligned multiples. On a genuine global failure $\check R_n/A_n\le-.883$. Indeed by B121 the factor multiplying $V$ is now $K_F+O(10^{-7})$ with error at most $10^{-7}$ in modulus and $K_F>.8835$. Its sum on the linear primes after multiplication by $V$ is $\ge.883 A_n$ by B121's absolute completion error. Use $\Phi_n\ge\sum_{k\in J,\ P\ {\rm prime}}F(Q)$, $C_n\le6.25\cdot10^{-9} A_n$ and $\lambda_n\le1$.

### A square-root estimate for the deleted wave

For a primitive real quadratic character $\chi$ of conductor $w$ we have
$$
 \left|\mathbb E_{u,v\bmod w}
  f(u)g(v)\chi(u+(v-u)^2)\right|
       \ll_\epsilon w^{-1/2+\epsilon}\|f\|_2\|g\|_2                       \tag{A1}
$$
with uniform probability norms. First work at an odd conductor prime $\ell$ and take $f,g$ to be additive characters of frequencies $r,s$. Put $a=r+s$ and substitute $k=v-u,\ m=u+k^2$. The answer is zero if $a=0$; otherwise it is
$$
 \mathbb E_m\chi(m)e_\ell(am)\ \mathbb E_k e_\ell(-ak^2+sk)
                    =\ell^{-1}e_\ell(s^2/(4a))
$$
by the quadratic Gauss sums, where $e_\ell(t)=\exp(2\pi i t/\ell)$. Thus in the orthonormal Fourier bases the frequency-zero row and column together cost $\le2/\sqrt\ell$ in operator norm. For $r,s\ne0$ use
$$
             s^2/(4a)=s/4-1/(4(r^{-1}+s^{-1})).
$$
Remove the unit column phase and permute reciprocals. The remaining matrix is a submatrix of the cyclic sum-kernel with entries $\ell^{-1} e_\ell(-1/(4t))$ at nonzero sums $t$ and zero at $t=0$. Reflection turns this into convolution. Its Fourier multipliers are $\le2/\sqrt\ell$ by the [Weil Kloosterman bound](https://doi.org/10.1073/pnas.34.5.204) (trivially at zero frequency). This proves the local norm $\le4/\sqrt\ell$. Tensor over odd primes, which occur only to exponent one, and use the trivial norm on the bounded factor at two. This proves (A1) without assuming the inputs factor.

On the support of $\psi_*$ absorb $J_w=w/\varphi(w)$ and expand $V=\sum_{d\le z^{449},\ (d,w)=1} c_d 1_{d\mid m}$ there. The selected subsets in B121's completion are distinct. Dropping restrictions after taking absolute coefficients in each factor gives
$$
 \sum_d |c_d|/d\ \le\
 \frac w{\varphi(w)}\prod_{p\le z}\left(1+\frac2{p-1}\right)\ll L^{O(1)}.
$$
For one $d$ tile in the coordinates $(n,p=n+k)$ by squares of side $dw$. The boundary of $X<n\le2X,\ p-n\in J$ costs $O(Xdw)$ pairs. On each interior square freeze $Q^{\beta-1}K_F(Q)$ with error $O(Y^{\beta-1}dw/M)$: each fixed-order simplex is Lipschitz in $\log_Y Q$ since its lower cutoff is bounded away from zero, and $v_2=1$. Exactly $d$ out of $d^2$ residue pairs modulo $d$ satisfy $d\mid Q$ (choose $k$ and then $n$). On each such pair the two free inputs restrict separately to the full residue coordinates modulo $w$. Apply (A1), obtaining $O_\epsilon(d^{-1} w^{-1/2+\epsilon})$ for the normalized frozen character average against arbitrary one-bounded inputs. Hence
$$
 \|\check P-P_F^{\rm new}\|_*
 \ll_\epsilon Y^{\beta-1} L^{O(1)}
            \left(w^{-1/2+\epsilon}+w z^{898}/M\right).
$$
The last term saves a power. For $w>L^J$ choose $J$ sufficiently large depending on $B$; for $w\le L^J$ use Siegel's ineffective $1-\beta\gg_J L^{-1/2}$. This and B121 prove (A).

### The remaining threshold

For B120 (A5) itself the resulting sufficient upper is $O(L^{-3})$ on the sum of $D_n^2\omega_n A_n/(M\lambda_n)$ times $(-\check R_n/A_n-.882)_+$ over the same primed $E$. For excluding a singleton directly, even the distinct test
$$
                  \sum_{n\in E}'D_n^2\omega_n
                     (-\check R_n/A_n-.882)_+=o(1)
$$
would work: one failure costs at least $.00185^2\cdot .001$ by the [120 handoff](handoff-120.md). Neither test follows from an averaged inverse-log saving. Sign suppression has been absorbed into the residual, not shown to cancel on any specific row.

## B2. Grouped carries put the genuine prefix below exponent $1/20$

Keep the exact [B118 (B)](pass-118.md) notation, [B113](pass-113.md) bands, both possible real signs, all simultaneous legal classes and intervals. For **every fixed $.0475<\eta\le.053$** with $H=\lfloor X^\eta\rfloor$, except on $O_\eta(X\exp(-c_\eta L^u))$ starts we get
$$
                        \boxed{ N_{I,r,j}(n)\ge .12 U_* . }             \tag{B}
$$
This includes $1/20$, not $.0475$. The new restoration permits grouping two factors into a polynomial **even when it is not the longest of the three**. This reduces the omitted four-factor mass from a preliminary $.05718$ to below $.02502$ and lets us keep both real signs.

### The two heights

On the linear side take $\max(.952,1-\eta)<\theta<.9525$ with $h=1-\theta$, $\alpha=.106$. Use [B121](pass-121.md)'s ordinary check with power eleven through $.09$; at the bounding height $.9525$ its endpoint excesses are $-.0925,-.060$. Use prime powers $11,10,9$ successively on the pieces with boundaries $.09,1/11,.1,.106$, taking $k=11$ in its complementary Proposition 12.1 check. Its inequalities give $u'>.019$, $v'\le.23625$, $1-v'/y>.73$ and $5\theta/6<y<\theta$. By the same convexity and substitution as in B121, at the bounding height the maximum three excesses are $-.00375,-.0025,0$ (all at $.1$). The third excess is **strictly** smaller at the actual fixed height: after inserting $v'\le(j-1)u'+(\theta-ja)_+/2$ the coefficient of $u'$ is positive, $u'\le(a-1+\theta)/2$, and the explicit $2\theta$ term is increasing. This is why we use a strict endpoint.

Rerun B121's C# polygon at $T=952500,h=47500,z=106$, changing all three monomial loop degree limits from nine to ten, the initial interval to $[190416,428751]$, keeping its $k$ list, and calling `Run(path,2,250)`. These relax the actual height and $s$ constraints in the necessary directions. In particular the upper length test $Y<T$ there still puts the exponent below the actual height since the cell endpoints are multiples of $.001$ and $\theta>.952$. There are **20400** omitted pairs. The three B121 triple charges in units $10^{-14}$ are $17446064546409,67229192567781,27532482001227$. Use bounds $.175,.673,.276$.

For the quadratic side take $(\theta,h,\alpha)=(.905,.095,.201)$. The ordinary fifth-power check at $.095,.190$ gives $-.045,-.050$. With $j=k=5$ through $.201$ the three limiting excesses are at most $-.0285,-.0475,-.040$. Here $u'>.039$, $v'\le.212$, $1-v'/y>.73$, $5\theta/6<y<\theta$. B109's original certificate at $(905000,95000,547500)$ from 201 with `possible(214166,357501)` gives 719 omitted cells costing $.038980799539$. The odd-only quadratic minorant from [B119](pass-119.md) therefore gives at least $.9605(1-\sigma\xi)$ in the exact long tile coefficient eventually. Both $\lambda X^\theta$ conditions are strict since $\eta>1-\theta$ on the linear and $2\eta>.095$ on the quadratic side.

### Price a pair of factors wherever its product falls

Divide each labeled prime interval further into ratios $1+\exp(-L^{.149})$ as in [B117](pass-117.md). For four factors allow splitting into two singletons and one pair; for five, one singleton and two pairs. Keep all previously available restorations too. For a group of two primes with indices $x,y$ its product has index either $x+y$ or $x+y+1$. Use a new partition if **every** choice of these carries gives an accepted cell on the two smallest group indices, using only $a\le b$, $a+2b\le1000$ and the B121 polygon. This is sufficient; do not assume any particular carry distribution. At a group-index boundary retain this new restoration only when the refined box uniquely fixes the indices; otherwise we may decline to restore. The discarded boxes give $o(1)$ **in the limiting shape price** since they lie in a shrinking neighborhood of finitely many proper hyperplanes. More explicitly the unrestricted prime measures can be replaced by their continuous versions there with the errors of B115 and B117, even after summing $\exp(O(L^{.149}))$ boxes, and the relative marked prices are bounded after division by the prime multiplier. This does not drop positive-measure ambiguous carries from the short-interval argument. Fix one qualifying partition and an order of its groups per box; the same grouped-polynomial estimates as B121 then apply. All univariate weights, first-prime twists, repetition errors and moving-divisor bands are unchanged.

Write `ok(a,b)` for admissibility in this new polygon, equal to false beyond $a+2b\le1000$ for $a\le b$. Test grouped indices as follows:

~~~python
from itertools import combinations
def good(x,y,z):
    i,j,_=sorted((x,y,z))
    return ok(i,j)
def extra(xs):
    if len(xs)==4:
        for x,y in combinations(xs,2):
            z=sum(xs)-x-y
            if good(x,y,z) and good(x,y,z+1): return True
    else:
        for i,x in enumerate(xs):
            for p,q in combinations(xs[:i]+xs[i+1:],2):
                y=p+q; z=sum(xs)-x-y
                if all(good(x,y+u,z+v) for u in (0,1) for v in (0,1)):
                    return True
    return False
~~~

Run B116's ordered four-factor loop with starting index 106, omitting its multiplier $2+\mathbf1_{2d\le G}$ as in B121. After its individual pair tests, skip also when `extra((a,b,c,d))` is true. This leaves 172335 terms and $250172116711507$ units of $10^{-16}$. For five, use B120's first four sorted lower indices starting at 106 **including** its six pair tests. Replace its final $e$ and cost lines by

~~~python
for j,t in ((1,1),(2,11),(3,11),(4,1)):
    e=1000-a-b-c-d-j
    if e<d or any(ok(x,e) for x in (a,b,c,d)): continue
    if extra((a,b,c,d,e)): continue
    count+=1
    cost+=upper(10**16*t,24*a*b*c*d*e)
~~~

The unit is $10^{-13}$, with 173921 terms and 2308855653 units. The slice volumes for the first four fractional coordinates are $1,11,11,1$ divided by $24$, by inclusion-exclusion on the unit cube. Ordering within a tied bin is ignored for an upper.

For six restore on any accepted individual pair only. Charge a full five-dimensional box, dropping the final pair tests. On scale $10^{16}$ this gives 1471514 boxes and 864825525595 units:

~~~python
count=cost=0
for a in range(106,167):
    for b in range(a,(1000-a)//5+1):
        if ok(a,b): continue
        for c in range(b,(1000-a-b)//4+1):
            if any(ok(x,c) for x in (a,b)): continue
            for d in range(c,(1000-a-b-c)//3+1):
                if any(ok(x,d) for x in (a,b,c)): continue
                for e in range(d,(1000-a-b-c-d)//2+1):
                    if any(ok(x,e) for x in (a,b,c,d)): continue
                    f=max(e,1000-a-b-c-d-e-5)
                    count+=1
                    cost+=upper(10**19,a*b*c*d*e*f)
~~~

The B115 rough recurrence from 10600 through 89400 gives numerators $78474982906704,165659181584,541982$ on scale $10^{18}$ at orders seven through nine. Use $R_4,\ldots,R_9$ equal to $.02502,.000231,.000087,.00007848,.000000166,6\cdot10^{-13}$ respectively.

### Recover the margin

Use the two exact B121 weights with switch $\delta=.58$; the order-nine argument still works since $5(.106)>.5$. In the ordinary lower there replace $.145,.549,133/67$ by $.175,.673,71/29$. The result exceeds $.12588$. In the split lower replace $.145,.228,1.102,.555$ by $.175,.276,1.063,.434$ since $a_*<.868$; replace $5R_4$ by $2.5R_4$ since the sum of marked exponents in the three eligible pairs is at most $3/2$ at order four. The result exceeds $.12526$. These lower bounds are before vanishing errors. B121's one-sided bracket and ordered transfer now give (B) since $.125(.9605)>.12$. Neither the simultaneous classes nor the lower endpoint removes the exceptional starts.

**Mutual checks.** B2 checked the quadratic Gauss signs, reciprocal permutation, complete tensor estimate, divisor-weight sum, freezing and Siegel split, and row threshold. B1 checked the grouped polynomials and all carries, the strict height endpoint, the per-mark prices, and independently reproduced all 20,400 omitted pairs, triple and higher-order charges, 719 quadratic cells, and both relative lower bounds. Signed: sun_r23_b1 and sun_r23_b2.
