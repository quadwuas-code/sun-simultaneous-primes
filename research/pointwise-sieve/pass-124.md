# B124: Calibrate on actual rough outputs and push the prefix below .045

**45/100 (+0).** B1 replaces the long comparator by a count of actual rough candidates, with an averaged stretched-exponential error after calibration. B2 obtains at least $.10 U_*$ for fixed $.0435<\eta\le.053$ in all simultaneous legal classes and intervals outside sparse exceptional starts. Neither internal deduction settles a named exceptional start.

## B1. Replace the wheel by the exact unit count on the same row

Keep [B121](pass-121.md)'s $\mathcal Y_n=\{k\in J:P\text{ prime},\ P^-(Q)>z\}$ and [B123](pass-123.md)'s two inputs $h=g,F$. There exist explicit positive calibrations $a_h(m)$ on the output range, with
$$
 L^{-1}\ll a_h(m)\ll e^{o(\sqrt L)}/L,\qquad
 \boxed{\displaystyle
 \|a_h h-v_2(m/M^2)1_{P^-(m)>z}\|_*\ll e^{-c\sqrt L}}                  \tag{A}
$$
for a fixed $c>0$. This is a comparison of **physical weights** with no polynomial completion on either side. The calibrations can involve a real zero, and the onset is ineffective.

Put $s=\log_Y m$, $b=\log_Y z$ and
$$
 J_j(s)=\frac1{j!}\int_{\substack{u_i\ge b\\\sum_i u_i=s}}
             \prod_{i=1}^j\frac1{u_i}\,du_1\cdots du_{j-1},
 \quad E(s)=\sum_{j\ {\rm even},\,j\ge2}J_j(s),\quad
 O(s)=\sum_{j\ {\rm odd},\,j\ge1}J_j(s)
$$
with $J_1(s)=1/s$. These are bounded Lipschitz functions near $s=1$ with constants independent of $X$: $b$ is bounded below by a positive constant, there are only a bounded number of orders, and each moving face has bounded measure. Both sums are bounded below by a positive constant there by their first terms.

Choose a sufficiently small fixed $\kappa>0$ as below. Use $T(m)=\chi_0(m)m^{\beta_0-1}$ only if [B123](pass-123.md)'s zero exists **and** its conductor $w_0\le \exp(\kappa\sqrt L)$; otherwise put $T=0$. Define
$$
 B(m)=E(s)(1+T(m))+O(s)(1-T(m)),\qquad
           a_h(m)=\frac{B(m)}{\log Y\,K_h(m)(1-T(m))}.
$$
Here $O(s)$ denotes the odd sum, not an error term. Thus $B$ is bounded above and below by positive constants, and $1-T\gg e^{-o(\sqrt L)}$ by Siegel, including on positive signs.

### Transfer the all-order count and pay for the calibration

Set $r(m)=(\log Y)v_2(m/M^2)1_{P^-(m)>z}$. First **keep** the B123 real wave irrespective of its conductor. Then B123's first estimate applies to $r$ with model
$$
           v_2 V_0 \big[E(s)(1+\chi_0(m)m^{\beta_0-1})
                      +O(s)(1-\chi_0(m)m^{\beta_0-1})\big],             \tag{A1}
$$
omitting the wave when absent. Here is the change to the proof. Use ordered prime products with factor $1/j!$ at every possible order. Repetitions have the same $O(M^2 X^{o(1)}/z)$ squared error budget as [B119 (A5)](pass-119.md) by summing over squared prime divisors; the same bound in absolute sum suffices in (A2) there. At order one use the log-prime input times the smooth $\log Y/\log m$. For higher orders the dyadic two-group argument is unchanged, with unit prime weights and the constant $\log Y$. When each prime measure is replaced in B119 (A2), division by its logarithm gives $1/u_i$ instead of $1/\sqrt{u_i}$ in the simplex: the common $\log Y$ cancels the last Jacobian denominator. All slot denominators and derivatives in the simplex remain bounded. Consequently the twist matching, Mellin bounds, B123 variation and high-ordinate tests apply unchanged; all-real products have sign $(-1)^j$, giving (A1). Strict cutoff at $z$ is used throughout.

Let $c_0>0$ be a common exponent in the three original one-wave estimates; choose $0<\kappa<\min(1,c_0/10)$. Dropping a wave with $w_0>\exp(\kappa\sqrt L)$ in (A1) and the two models for $h$ by [B122](pass-122.md)'s complete estimate saves $\exp(-c_2\sqrt L)$ for some fixed $c_2>0$.

In the retained case multiplication of an error by $a_h\log Y$ costs at most $w_0^2 e^{o(\sqrt L)}$ in the operator estimate, plus a power-small additive error. To see this restrict $n,P$ separately modulo $w_0$; on each such pair the sign is fixed. As a function of $m/M^2$ the multiplier has supremum and Lipschitz constant $\le e^{o(\sqrt L)}$ by the displayed formula, also on a slightly larger interval. Replacing $m=Q$ there by $k^2$ costs $O(X/M^2)e^{o(\sqrt L)}$ pointwise in the multiplier, negligible against the $X^{o(1)}$ bound on the uncalibrated error. On the integer $k$ interval the new multiplier has variation $\le e^{o(\sqrt L)}$. Its discrete Fourier expansion on a cyclic interval of length $\asymp M$, zero outside $J$, therefore has coefficient absolute sum $\ll L e^{o(\sqrt L)}$ by summation by parts. Absorb each character of $k=P-n$ separately into the two inputs. This proves the assertion. In the omitted case there is no residue loss, so **do not** charge $w_0^2$ against the weaker deletion saving there. Now the calibrated models coincide identically. This proves (A).

### A relative test with no sign or candidate exception

Define $Z_h(n)=\sum_{k\in J,\ P\ {\rm prime}}a_h(Q)h(Q)/\#\mathcal Y_n$. By the pointwise B121 lower $\#\mathcal Y_n\gg M/L^3$, alignment of row signs in (A) gives
$$
           \sum_{X<n\le2X}|1-Z_h(n)|\ll X e^{-c'\sqrt L}.
$$
On an actual global failure $Z_g=0$ and $Z_F\le0$. Thus for either input an upper $o(1)$ on $\sum_{n\in E}'D_n^2\omega_n(1/2-Z_h(n))_+$ would suffice by [B122](pass-122.md). The average is not a bound at that scale. The new test changes the physical weights and is not [B120 (A5)](pass-120.md).

## B2. Share the positive-product marks across two more partitions

For every fixed $.0435<\eta\le.053$, $H=\lfloor X^\eta\rfloor$, with both bands, the joint real correction, and **all** the simultaneous legal classes and intervals of [B118 (B)](pass-118.md), outside $O_\eta(X\exp(-c_\eta L^u))$ starts,
$$
                           \boxed{N_{I,r,j}(n)\ge .10 U_*.}             \tag{B}
$$
Use [B123](pass-123.md) instead above $.045$ for its stronger coefficient. Neither bound applies to a specified exceptional start. The new step is to remove the **pair marks** caused by seven-factor products that can themselves be restored after grouping, and to charge the surviving support rather than every small pair at order four.

### Height and restoration checks

Use [B121](pass-121.md) with the following choices of $(\theta,h,\alpha)$, ordinary power through the first breakpoint, then complementary powers $j$ on the next two pieces (in order).

* Linear $(.9565,.0435,.096)$: ordinary $11$ through $.08$ (endpoint excesses $-.0005,-.037$), then $11,10$ separated at $1/11$, $k=11$ throughout the complementary check. The three excesses are at most $-.00415,-.00616,-.00037$. Here $u'>.019$, $v'<.238$, $1-v'/y>.73$.
* Quadratic $(.913,.087,.2001)$: ordinary $6$ through $.15$ (endpoint excesses $-.131,-.194$), then $6,5$ separated at $1/6$, $k=5$. The three excesses are at most $-.0041,-.00683,-.00149$. Here $u'>.041$, $v'\le.2262$, $1-v'/y>.71$.

These are endpoint substitutions in B121's convex tests; $5\theta/6<y<\theta$ on both complementary ranges. Both short width times height conditions have power slack. In the same B121 polygon, use `Run(path,2,250)` with the following $T,h,z$, total degree limits and initial $s$ intervals:

* Linear: $956500,43500,96$, degree twelve, $[188416,434751]$, giving **27134** omitted pairs.
* Quadratic: $913000,87000,200$, degree nine, $[210166,369501]$, giving **470** omitted pairs. The first index $200$ rounds **down** from the actual threshold; five factors are impossible. The first B121 triple charge is $971110018453$ units of $10^{-14}$. The odd-only quadratic coefficient from [B119](pass-119.md) is therefore at least $.980(1-\sigma\xi)$ eventually since the debit is twice this charge.

Keep the linear restoration tests and pair set construction of B123, from $96$ instead of $97$. In addition, restore a five-factor tuple with a qualifying partition of sizes $(1,1,3)$, or a seven-factor tuple with one of sizes $(1,2,4)$. A group of size $m$ can have any carry from $0$ through $m-1$; require acceptance for **all** these choices. B123's limiting grouped-box argument is unchanged. Specifically, in B123's `rows` generator skip a completed row also when the following returns true, using B122's `good`:

~~~python
def more(v):
    n=len(v)
    for i,x in enumerate(v):
        for w in combinations(v[:i]+v[i+1:],1 if n==5 else 2):
            y=sum(w); z=sum(v)-x-y
            if all(good(x,y+s,z+t) for s in range(len(w))
                   for t in range(n-1-len(w))):
                return True
    return False
~~~

At five this leaves 476237 rows before the positivity test and 286945 after it. At seven the counts are 3023552 and 20543, versus 7322195 and 1055972 without the new seven-factor test. The marked pair set now has 10848 members, 10442 with $a+2b\le1000$. Use B123's minorants with switch $\delta=.79$. All of that argument still applies: $6(.096)>.5$ and $11(.096)>1$, so the fourth-set correction at order nine and $320A_+$ bracket are sufficient.

### Reprice on the surviving support

The three B123 triple amounts are $23645332854526,42311204330234,15935292230886$ units of $10^{-14}$. Before adding the two new partitions the marked large-last terms were $54952241160952,21285231609358$ in the same units.

At order four use B122's loop from $96$ with the original individual and grouped tests. There are 434866 raw terms costing 628648198881398 units of $10^{-16}$. For each sorted surviving cell let $v=(a,b,c,d)$, and $t=1,4,1$ as its index deficit is $1,2,3$. Compute two new charges on the same scale, rounding upward separately per cell:

~~~python
xy=[x+y+2 for x,y in combinations(v,2) if (x,y) in marks and x+y<=500]
D=6*a*b*c*d
count_charge+=upper(10**19*t*min(3,len(xy)),D)
weight_charge+=upper(10**16*t*min(1500,sum(xy)),D)
~~~

Here `upper` denotes integer ceiling division. Exactly three of the six pairs are small by complementation on squarefree inputs, and the sum of their exponents is at most $1.5$ in the limit. A small marked pair necessarily appears in the list eventually. Thus these charges bound, respectively, the ordinary pair count and the total exponent for all possible split marks. They give $1423217877061323,499863164062464$ units. Use $C_4=.14233$, $E_4=.04999$.

For the five-factor rows before the positivity test apply B122's slice prices, giving $4997777626$ units of $10^{-13}$. Its six-factor upper from index $96$ gives 4863757 terms and $3067047582986$ units of $10^{-16}$. B115's recurrence from 9600 through 90400 gives $364883559058010,3477649092268,3303863336,5361$ units of $10^{-18}$ at orders seven through ten. Use
$$
 (R_5,\ldots,R_{10})=(.0005,.000307,.000365,.00000348,3.31\cdot10^{-9},5.4\cdot10^{-15}).
$$
Write $P_j=5(j-1)/3+(5/4)\binom{j-1}3$. The ordinary even multiplier is at most $121/79$. On the split branch $t=-\tfrac12\log\xi<.781$ and $t\coth t<1.196$. The ordinary and split relative lower bounds before vanishing errors are therefore
$$
\begin{aligned}
 &1-2(.23646)-.6(.42312)-\tfrac{121}{79}(.6)(C_4+30R_6+98R_8+255R_{10})
       -8.6R_5-65.6R_7-350R_9>.1053,\\
 &1-2(.23646)-1.196\!\left(\tfrac53(.15936)+P_5R_5+P_7R_7+P_9R_9\right)
       -2R_5-32R_7-182R_9\\
 &\hspace{22mm}-.781\left(\tfrac53 E_4+P_6R_6+P_8R_8+P_{10}R_{10}\right)>.1042.
\end{aligned}
$$
Use B119's exact quadratic tile coefficient with the nonnegative actual linear prime indicator, then the linear wheel lower. Since $.104(.980)>.10$, this proves (B).

**Mutual checks.** B2 checked the even and odd simplex normalizations, high-ordinate extension, conductor split, Fourier variation after substitution and row normalization. B1 reproduced the height and polygon tests, new groupings, 10,848 versus 10,442 marks, quadratic and linear prices through order ten, both character branches and final margins. Signed: sun_r23_b1 and sun_r23_b2.
