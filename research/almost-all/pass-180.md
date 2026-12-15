# A180: A stretched classical strip and a dual tangent-line bound

## A1. A two-sided stretched strip with every numerator, classically

Let $\eta=.01$, $L=\log Y$. Keep the entire [A179](pass-179.md) setup but take **any interval of denominators** inside
$$
       Y^{1/3}\exp(-L^\eta)<q\le Y^{1/3}\exp(L^\eta).
$$
Then, using neither #003 nor #384,
$$
 \boxed{\displaystyle
      \sum_D\mathcal T_D(f_{\rm strip})^4
                       \ll L^{.997+o(1)}=o(L).}                       \tag{1}
$$
This extends both ends beyond fixed logarithmic factors. It is not an extension by any fixed positive exponent or a bound on the full range below this strip.

The large-conductor argument of A179 has fixed power margins; the $Y^{o(1)}$ enlargement fits [A164](pass-164.md)'s density and repeated-lift reductions as in [A170](pass-170.md), including their use in [A165](pass-165.md). For $c\le Y^{.12}$ use [A177](pass-177.md), reserving A179 for $c>Y^{.12}$. There $X\ge Y^{2/3-o(1)}$ still gives $b>.654$ and its coefficient estimate is unchanged. **Include the principal wave too:** for the singleton in [A176](pass-176.md) the zeta pole adds $O(k(Lt))$, whose $m$th moment costs $O((\log L)/L)$. The zeta zeros are included at modulus one in the same density estimates and the local partial fraction upper has just the extra pole cost $O(1/(\sigma-1))$. Repeated slots are unchanged. For lift deletion use [A157](pass-157.md) at modulus one. This avoids a separate frequency taper for the principal wave.

### Charge the shorter of the two harmonic differences

Fix a retained character and write $A=A_\chi+Y^{-.005}$, $F,R_0,R_1,H(P)=1+\log p,p=P^-(P)$ as in [A175](pass-175.md) with the new endpoints divided by $c$. Its energy bound is now
$$
        \sum_{D,a,b}|F(P)|^2\ll A^2Y L^{-3+\eta+o(1)}
$$
by the reciprocal totient mass $O(L^{\eta+o(1)})$; the transfer still has power margins. Put $J_*=\exp((\log L)^3)$. For $p<Y^{.042}$ the paired bracket from [A166](pass-166.md) costs
$$
          L^{o(1)}\min(H(P),L^\eta):
$$
take the two differences at ratio $p$ or instead the two at ratio $R_1/R_0$. Delete $pmh\le R_0/J_*$ with arbitrary log savings as in A175. The remaining logarithmic width for $m$ at $h=1$, or for $h>1$ at fixed $m$, costs $O(H(P)+L^\eta)$; multiplying by the minimum costs $O(H(P)L^\eta)$. Thus (1b),(1d) there become
$$
 \begin{aligned}
 |F(P)|&\ll A L^{-1+\eta+o(1)}H(P)\Delta(\operatorname{rad}P),\\
 |F(P)|&\ll A L^{-2+\eta+o(1)}H(P)2^{\omega(P)}
 \quad\text{if }p<Y^{.042}\text{ and no divisor lies in }
                 (R_0/(pJ_*),R_1].
 \end{aligned}                                                       \tag{1a}
$$
For $p\ge Y^{.042}$ the first follows by the unpaired reciprocal sum at cost $L^{\eta+o(1)}$, as $H(P)\gg L$.

### On the economical edge, sieve the divisor as well as its host

Set $a_0=1/\log 2$, $b_0=a_0/2$ and $I=1-a_0+a_0\log a_0>.086$. We bound an exceptional set by $Y L^{-1-I+\eta+o(1)}$. First include outputs with $p\ge\exp(L^{.09})$ or at least $.001\log L$ distinct prime divisors above $Z=Y^{1/(\log L)^2}$, using A175's norm-plus-output sieve and factorial bound respectively.

Sort the remaining $\log p$ into $[G,2G)$, with $[0,2)$ at $G=1$. Put $T=e^G$ for $G>1$ and $T=1$ otherwise, $R=\log(L/G)$, and $w(n)=\#\{l\mid n:\ T\le l\le Z,\ l\text{ prime}\}$. Here $G\le L^{.09}$ and the reciprocal mass in this prime interval is $R+O(\log\log L)$. Require no output prime below $T$, costing $O(1/G)$ **in addition** to the norm sieve price $O(1/L)$.

Include $w(P)\ge a_0R$ in the exceptional set. By [A168](pass-168.md)'s binomial argument with order $\lfloor(a_0-1)R\rfloor$ this costs $\ll Y L^{o(1)}e^{-IR}/(LG)$. Indeed the chosen products have size and number $Y^{o(1)}$ and are coprime to the excluded primes. For $w(P)<a_0R$, charge each divisor $m$ in the enlarged range $(R_0/(e^{2G}J_*),R_1]$ using $1\le b_0^{w(P)-a_0R}$. The number of such outputs per $m$ with $P^-(m)\ge T$ is
$$
 \ll\frac{Y L^{o(1)}}{m LG}\,b_0^{w(m)-a_0R}e^{(b_0-1)R}.
$$
In each integer dyad of this range we also have
$$
        \sum_{P^-(m)\ge T} b_0^{w(m)}/m
                     \ll G^{-1} L^{o(1)} e^{(b_0-1)R}.
$$
Both estimates follow by the same upper Bonferroni as A168, now with deletion probability one below $T$ and $1-b_0$ through $Z$ thereafter. On the plane exclude primes of $m$ from the expansion, keeping $b_0^{w(m)}$ explicitly; the omitted Euler prices cost $L^{o(1)}$. Use A168's independently thinned norm upper square, so even below $T$ the complete mean factors. Depth near $100\log L$ pays the factorial tail, and $Y^{.21}<m<Y^{.34}$ pays the mesh errors on integers and on the plane. The binomial count above uses this same prescription with only the full deletions below $T$. There are $O(G+L^\eta)$ dyads. Since $2(b_0-1)-a_0\log b_0=-I$ and $G^{-1}e^{-IR}\le L^{-I}$, these bounds give the claimed exceptional size after summing also over $G$.

### Tilt the complementary first moment, not a maximum of the divisor count

On the rest we can apply the second line of (1a). We have
$$
 2^{\omega(P)}\le L^{.001}(2/a_0)^{a_0R}a_0^{w(P)}.
$$
Sum $a_0^{w(P)}$ on $w(P)<a_0R$ by the positive binomial expansion through $\lfloor a_0R\rfloor$, then drop this restriction on each term. With the same norm sieve and exclusions below $T$, the total is $\ll Y L^{o(1)}e^{(a_0-1)R}/(LG)$. Since $H(P)\ll G$ and $a_0\log(2/a_0)+a_0-1=1-I$, (1a) costs $\ll AY L^{-2-I+\eta+.001+o(1)}$ in first moment there. On the exceptional set Cauchy with the energy gives the larger $AY L^{-2-I/2+\eta+o(1)}$.

Finally apply A175's least-prime weighted three-corner estimate and the first line of (1a) on the other three corners. The fourth sum costs
$$
             A^4 L^{1-I/2+4\eta+o(1)}\ll A^4 L^{.997+o(1)}.
$$
Sum by A177's coefficient estimate and the aggregate fourth-norm triangle inequality, restoring the same sharp cutoff and discarded-wave errors. This proves (1).

## A2. Count the rational tangent lines as well as the points

Classically, with the exact test and larger shift range of [A179 (2)](pass-179.md),
$$
 \boxed{\displaystyle X^{.503}\le P\le X^{.515+1.20\epsilon}:
       \qquad \text{normalized cost}\ll X^{-.0558+\epsilon+o(1)}.} \tag{2}
$$
We sharpen [A178 (2a)](pass-178.md)'s grid count to
$$
         \ll X^{o(1)}(J')^4 N^2\left(N^{-1/2}+(J')^{-2}\right)        \tag{2a}
$$
at the **same** tolerance $N^{-5/3}$. This time do not fix the common denominator $m=k_1+k_2=k_3+k_4$ throughout.

### Remove the nearly flat cases

Use A178's $t,u,f,G_0,U,p,w$ and $\zeta=C N^{-5/3}$. The small-slope calculation there with cutoff $N^{-1/2}$ instead of $N^{-1/3}$ costs $O(N^{1/2}\log N)$ per $m$ and detector tuple: $N^2\zeta\ll N^{1/3}$ still fits. On a remaining dyad $|w|\asymp q\gg N^{-1/2}$ use the same exact inverse with $|p|\le2|w|$. Here $N\zeta/q=o(1)$ so the last numerator still has at most one choice per branch.

First discard $|U''|\le N^{-2/3}/q=:\eta$. This is $o(1)$. For distinct sums $S\ne R$ of [A179](pass-179.md) use the full derivative there, $\gg |S-R|/q^4$. This costs $O(1+N\eta q^4/|S-R|)$ choices of $k_1$, which fits (2a) by the same harmonic sum. For equal sums at most $O((J')^2(1+\eta J'))$ tuples remain by A179; now use $O(1+Nq)$ choices by the slope condition. This fits since $\eta q=N^{-2/3}$. The inverse calculations only require nonzero slopes and $|p|\asymp |w|$ in this case.

On each remaining interval $I$ of $t$ sort $|U''|\asymp R_*$; by A178 there are $O(1)$ components per dyad, of length $O(q)$, with $|U'|\le2$. Thus
$$
 N^{-2/3}\ll qR_*\ll1,\qquad
 |k_3/m-U(k_1/m)|\ll\sigma,\qquad
 \sigma=\zeta/q.
$$
We show that the number of rational points here, **with multiplicity** for $m\asymp N$, is $\ll X^{o(1)}N^{3/2}$ per detector tuple and interval.

### Divide the graph into short tangent boxes

Put $d=\sqrt{\sigma/R_*}$, $P_*=q/d$. Thus $N^{-5/6}\ll d\ll N^{-1/2}$, $P_*\gg1$. Cover $I$ by $O(P_*)$ consecutive cells of length $d$, clipping the last. In each cell group the integer vectors $(m,k_1,k_3)$ by the dimension of their joint linear span. If three-dimensional, their count is $O(N^3 d\sigma)$ by volume: after a determinant-one shear subtract the center and the tangent line in homogeneous coordinates, leaving sides $O(N),O(Nd),O(N\sigma)$. Indeed triangulate their convex hull together with zero, using all points as vertices of the subdivision; each full tetrahedron has volume at least $1/6$. The total is $O(N^3 q\sigma)=O(N^{4/3})$.

In dimension one each cell has one rational point. At primitive denominator $\asymp H$ there are $O(H^2)$ possible points since $H\sigma=o(1)$ determines the last numerator, and each has $O(N/H)$ lifts. Summing $\min(P_*,H^2)N/H$ dyadically gives $O(N\sqrt{P_*})\ll N^{3/2}$.

In dimension two the points in a cell lie on a rational line of primitive integer height $H$ (maximum absolute coefficient). Let $\tau$ be their Euclidean diameter in the $(t,u)$ plane. The number of vectors in that cell is
$$
                       O(N^2\tau/H).
$$
Indeed the hull with zero lies in the triangle on the two extremal rays truncated at the maximal denominator. Its area is $O(N^2\tau)$ and every nondegenerate lattice triangle in that plane has area at least $H/2$ by its integer cross product. Triangulate as before. For $\tau\ll \sigma$ this suffices, since $P_*\sigma=\zeta/d\ll N^{-5/6}$. Otherwise sort in dyads of $\tau\asymp d\theta$ with $\theta\ll1$, and of height $H$. Both lists have logarithmic length by rational spacing and the cross product bound $H\ll N^2$.

### The dual curve of tangent lines

For $\tau$ larger than a sufficiently large constant times $\sigma$ each line has bounded slope $v$ and intercept $b$ since $|U'|\le2$; thus $v,b$ have a common integer denominator $\asymp H$. Each line can occur in only $O(1)$ cells: $|U(t)-vt-b|\ll\sigma$ has at most two component intervals of length $O(d)$ by the second derivative bound from below. The two extremal points have horizontal separation $\asymp\tau$. Thus somewhere between them $|U'-v|\ll \sigma/\tau$ by the mean-value theorem. Extend $U$ quadratically at each end with its endpoint second derivative. With $U'(t_v)=v$ and $W(v)=U(t_v)-vt_v$ we get
$$
 v\ \text{in an interval of length}\ O(V_*),\quad
 V_*=qR_*+\sigma/\tau,\qquad
 |b-W(v)|\ll \Sigma:=\sigma/\theta^2,\qquad |W''|\asymp1/R_* .
$$
Indeed the distance from the mean-value point to $t_v$ is $O(\sigma/(\tau R_*))$; the chord error at the former is $O(\sigma+R_*d^2)$ and the extra tangent error $O(\sigma^2/(\tau^2 R_*))$.

The number of these lines is
$$
 \ll (H^3 V_*+H^2)\Sigma+
        H^{5/3}V_* R_*^{-1/3}+H+H^{3/2}\sqrt{R_*}.                   \tag{2b}
$$
For $H\Sigma$ bounded below use direct counting. Otherwise at each denominator $l\asymp H$ count integers $a$ on the slope interval with $\|lW(a/l)\|\ll H\Sigma$. If $HR_*\le1$, the trivial bound summed over $l$ is $O(H^2V_*+H)$, sufficient. Else use A178's normalized geometric square at length
$$
        J_0\asymp \min((HR_*)^{1/3},(H\Sigma)^{-1})
$$
with sufficiently small constant, using length one when necessary. The constant mode costs $O((HV_*+1)/J_0)$ per denominator. At frequencies $1\le j<J_0$ the second derivative has size $\asymp j/(HR_*)$. A178's second derivative estimate, averaged with coefficients $O(1/J_0)$, costs
$$
 \ll (HV_*+1)\sqrt{J_0/(HR_*)}+\sqrt{HR_*/J_0}.
$$
Summing gives (2b).

### Check the line costs

After dividing by $N^2$, each term $E$ in (2b) costs $\ll\tau\min(P_*,E)/H$. The $H$ and $H^{3/2}\sqrt{R_*}$ terms cost at most
$$
          O(d+dP_*^{1/3}R_*^{1/3})=O(d+\zeta^{1/3}).
$$
For the other terms use $\min(P_*,CH^\nu)/H\le P_*^{1-1/\nu}C^{1/\nu}$. The three costs are bounded respectively by
$$
 \begin{aligned}
 \tau P_*^{2/3}(V_*\Sigma)^{1/3}
      &\ll \zeta^{1/2} q^{1/2} R_*^{1/6}+\zeta^{2/3},\\
 \tau (P_*\Sigma)^{1/2}
      &\ll (d\zeta)^{1/2},\\
 \tau P_*^{2/5}(V_*R_*^{-1/3})^{3/5}
      &\ll \zeta^{3/10}q^{7/10}R_*^{1/10}+
               \zeta^{3/5}(qR_*)^{-1/5}.
 \end{aligned}
$$
All are $O(N^{-1/2})$ because $N^{-2/3}\ll qR_*\ll1$, $q\ll1$. This proves the rational point estimate and (2a).

### Back to the original carrier

For $g\le X^{.0245}$ apply [A177](pass-177.md) as in A179, now with $N\le X^{.212}$ and $F/N^{5/3}\ge X^{.011}$. For $g>X^{.0245}$ **fix $h$** instead of sampling in it. Here $F/N^{5/3}\ge X^{.052}$ and $R'=P/g\ge X^{.4479}$. The same fourth integral in the linear twist and Poisson in $\ell$ still work, but leave the carrier in the $s$ integral. Its derivatives in the phase cost $O(X^{.031})$, so repeated integration by parts still kills every tuple outside (2a). Inside (2a) bound the integral absolutely. A177's stationary errors remain negligible. The cost before averaging over $h$ in this second case is per $g\mid h$; in the first case the usual $1/g$ factor is present after averaging. Both therefore cost in total, up to $X^{.00001+o(1)}$ including the shift enlargement,
$$
 (KM)^{1/8}(P/B)^{5/8}+(KM)^{1/4}(P/B)^{3/4}M^{-1/2}.
$$
Indeed insert $N^{-1/8}+(J')^{-1/2}$ in place of the bracket in A179. The respective exponents before this extra cost are $-.05625+.625\epsilon$ and $-.0575+1.15\epsilon$. This proves (2).

Thus [A174](pass-174.md)'s $T$ can be $X^{.2575+.60\epsilon}$ ($B/T^2\ge X^{.153}$), and [A176](pass-176.md) permits $X^{.257+.60\epsilon}$ in the **actual signed** rough unmarked convolution without changing $Q_G$ by more than $o(\delta e^{-9\lambda})$. This is a classical deletion inside the square, not its requested bound on the separate [#384 premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211). We did not replay Lean or assume LPZ.

**Mutual checks.** A2 checked the principal pole, two harmonic differences, the two sieves and tilted count. A1 checked the rank split, dual line count, cost interpolation, fixed-shift alternative and cutoff margins. Signed: sun_r34_a1 and sun_r34_a2.

**Milestone 50/100 (+0).** The classical projection now reaches a two-sided stretched strip with every numerator. A2 removes more signed complements, not the unresolved square. Neither proves an every-start pair.
