# C161: Arithmetic smoothing of prime columns and a comparator test

**55/100 (+0).** The column estimate below uses the separate external Dirichlet GRH input. It reaches the council precision after averaging along short progressions, not on individual columns. The comparator difference is controlled against balanced bilinear weights, not against primes by that estimate. The original signed fourth price remains open.

## C1. Local maximal column error after progression averaging

Assume [handoff 160](handoff-160.md)'s separate **#384 premise**, not a local replay. Use its $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, any interval $\mathcal P\subset(X,3X]$ of at most $2M$ integers, and [C159](pass-159.md)'s product $\mathfrak C(P)$. Put
$$
 E(P;I)=\sum_{k\in I}\Theta(P+k(k-1))-|I|\mathfrak C(P).
$$
For any $1\le D,H_0\le M$,
$$
 \boxed{\displaystyle
 \sum_{P\in\mathcal P}
   \max_{\substack{I\subset V\ {\rm interval}\\1\le d\le D,\ H\ge H_0,\ dH\le M}}
       \left|\frac1H\sum_{j=1}^H E(P+dj;I)\right|^2
       \ll X^{o(1)}M^3D/H_0 .}                                        \tag{185}
$$
The parameters inside the maximum are integral and an empty maximum is zero. For instance, $D=X^{.20}$, $H_0=X^{.22}$ gain more than the requested $X^{-.011}$, with $I,d,H$ chosen per column. The average is **inside** the absolute value. No such saving is obtained here at $H_0=1$.

### Match the residue before maximizing

Write $Y=M^2$, $Q=P+k(k-1)$ and $u_d(m)=d\,1_{(m,d)=1}/\varphi(d)$. First, for each $dJ\le 4M$,
$$
 \sum_{3Y\le m\le 6Y}
   \left|\sum_{1\le j\le J}(\Theta(m+dj)-u_d(m))\right|^2
                       \ll X^{o(1)}YJ .                              \tag{185a}
$$
Indeed, with $Z=dJ$, the squared discrepancy summed over $m$ in a slightly enlarged shell and all **unit** classes $b\bmod d$,
$$
 \sum_m\sum_b^*\left|\sum_{\substack{m<l\le m+Z\\l\equiv b\bmod d}}\Theta(l)
                             -Z/\varphi(d)\right|^2,
$$
is $\ll X^{o(1)}YZ$. Use the character step of [C153 (169a)](pass-153.md) at scale $Y$, with a smooth cutoff identically one on the needed integers, subtracting that same sampled cutoff in the principal case. For each character the integrated square near zero of width $\Delta\ge 1/Z$ up to $1/2$ costs $\ll Y\Delta X^{o(1)}$ as in [C159 (181b)](pass-159.md): the Mellin cutoff $Y^{o(1)}(1+Y\Delta)$ is polynomial, higher prime powers cost $Y^{1/2+o(1)}$ pointwise, and Poisson summation gives the principal comparison. Multiply by the squared interval kernel $\ll\min(Z^2,\|\xi\|^{-2})$, sum dyadically and use Parseval. The class sum takes an average over characters.

Partition $m$ into full blocks of $d$ consecutive integers, extending the endpoints. Freeze each discrepancy vector at a point of minimal squared norm in its block. Each coordinate changes by $O(\log X)$ over that block by moving the two endpoints. Retaining only the coordinate $b=m\bmod d$ now costs at most twice the full sum divided by $d$, plus $O(Y\log^2 X)$. On nonunits the expression in (185a) vanishes since $m>d$. This proves (185a).

Decompose prefixes $[1,H]$ with $T\le H<2T$ into binary intervals. At each level, the sum of lengths of the disjoint intervals used across all prefixes is $O(T)$. For each translated interval use (185a) after translating $m$ by a multiple of $d$. The shell allows this for $m=Q$ since $4Y-O(M)\le Q\le4.41Y+3X$ and the shifts are $O(M)$. For fixed $k$ the possible $Q$ form an interval; for different $k\in V$ these intervals are disjoint since consecutive gaps differ by $2k>4M$. Thus Cauchy on the selected $k$ and on the binary levels gives a squared cost $\ll X^{o(1)}MY/T$ after dividing by $H^2$. Sum over dyadic $T$ and then $d\le D$.

### Keep the conditional mean of the translated Euler products

The two main terms match. Put $B_d(P)$ equal to the product of just the local factors of $\mathfrak C(P)$ at $p\mid d$, including $2\,1_{P\ {\rm odd}}$ only if $2\mid d$. Complete periods in $k$ give
$$
 \sum_{k\in I}u_d(P+k(k-1))=|I|B_d(P)+O(dX^{o(1)}).
$$
At odd primes count the roots of the quadratic; at two use that $k(k-1)$ is even. Also,
$$
 \frac1H\sum_{j=1}^H\mathfrak C(P+dj)=B_d(P)+O(H^{-1/2}X^{o(1)}).
$$
To see this, truncate the [C159](pass-159.md) squarefree expansion at $q\le H$ with the uniform reciprocal tail there. Terms $q\mid d$ survive unchanged, the missing ones costing $\ll \tau(d)X^{o(1)}/H$. Otherwise on $q'=q/(q,d)>1$ the $j$-dependence is a translated primitive quadratic character at the odd primes, with the alternating sign at two when $2\mid q'$. Its complete mean is zero and its incomplete sum is $\ll\sqrt{q'}\log(2q')$ by the finite Gauss expansion and the geometric sum. Summing with coefficients $1/\varphi(q)$ and dividing by $H$ proves the comparison. Since $d\le M/H$, both main-term errors fit (185), completing the proof.

## C2. A balanced bilinear estimate for the exact comparator difference

Use the same external #384 premise, $R=X^{.0249}$, $R\le S\le X^{.030}$ and the exact window of [handoff 160](handoff-160.md). For fixed $n$ let $w_p(P)=-c_p(n+(P-n)^2)/(p-1)$ and $b_p$ its unit mean as in [C153](pass-153.md). Set $h_p=(w_p-b_p)1_{p\nmid P}$, and extend $h_f$ and $b_f$ by squarefree products and zero otherwise. Put
$$
 D(P)=\sum_{R<d\le S}\left(\prod_{p\mid d}(b_p+h_p(P))-b_d\right)\mu^2(d).
$$
On actual primes $P=n+k$ the extension is exact: $A_{n,S}-A_{n,R}$ equals $\sum_{k\in V:P\ {\rm prime}}D(P)$ up to $O(M X^{-.006+o(1)})$ by C153's tail. For arbitrary coefficients bounded by one supported on dyads $u\asymp U$, $v\asymp T$, $UT\asymp X$ and $X^{.48}\le U,T\le X^{.52}$, we get uniformly in the start and cutoff
$$
 \boxed{\displaystyle\left|\sum_{uv-n\in V}a_u b'_v D(uv)\right|\ll M X^{-.0002}.}\tag{186}
$$
This is only a balanced Type II estimate, not a replacement of the prime indicator by such a convolution.

Expand $d=ef$ to get $D(P)=\sum_{1<f\le S}h_f(P)\sum_{R<ef\le S,(e,f)=1}b_e$. For $f\le X^{.020}$ the inner sum is $\ll X^{-.0049/4+o(1)}$ by C153's reciprocal bound, omitting primes of $f$ by deleting those local factors in its convolution ($O(1)$ per deleted prime in the absolute weighted product). For larger $f$ it is $\ll X^{o(1)}$ by absolute values. We have $\sum_{f\le S}|h_f(P)|\le X^{o(1)}$ by the divisor bound on the positive integer $n+(P-n)^2\ll X^2$ and $|h_p(P)|\ll 1_{p\mid n+(P-n)^2}+1/p$. Hence retain just large $f$, calling their sum $D_1$.

Average the whole summand with both indices translated independently by $s,t\in[1,\lfloor X^{.002}\rfloor]$. Replace the window by the same nonnegative smooth weight $\Phi(u,v)$ for all shifts: smooth its endpoints at scale $W=M X^{-.001}$ in $uv-n$ and multiply by fixed smooth enlarged dyad cutoffs equal to one on all contributing sites. The shift in the product is $O(X^{.522})=o(W)$; by the divisor bound the total endpoint cost is $\ll WX^{o(1)}$. At each $u,v$ take Cauchy twice on $s,t$ to remove $a_{u+s},b'_{v+t}$, then average via Holder over $\Phi$ of total mass $O(M)$. Thus the fourth power of the normalized sum after replacement is bounded up to a constant by
$$
 \mathbb E_{s,s',t,t'}\frac1M\sum_{u,v}\Phi(u,v)
   \prod_{i\in\{s,s'\},\,j\in\{t,t'\}}D_1((u+i)(v+j)),
$$
counting repetitions. Equal shift pairs cost $O(X^{-.002+o(1)})$ by the pointwise bound.

Expand the four remaining factors. For each list of four $f$'s put $l$ their lcm, $l\le X^{.12}$. Each Fourier coefficient on $(\mathbb Z/l)^2$, **normalized** by $l^2$, of the product of the four $h_f$'s is $\ll X^{o(1)}/l$: at any prime of $l$ one factor has absolute average $O(1/p)$ over the two coordinates, since it vanishes off the units and the product on units is uniform. At frequency zero a prime in just one factor gives zero. If $p\nmid(s-s')(t-t')$ and it occurs twice or more, the local average is $O(1/p^2)$. Indeed two prescribed nonzero products at distinct corners give $O(1)$ solutions: on adjacent corners subtract, and on opposite ones eliminate a variable to get a nonzero quadratic. Each product has at most two root choices; the remaining $O(1/p)$ parts obey the same paired estimate. There are divisor-many lists per $l$, so the zero modes in total cost
$$
 X^{o(1)}\sum_{l>X^{.020}}\frac{(l,(s-s')(t-t'))}{l^2}\ll X^{-.020+o(1)}
$$
by expanding the gcd over divisors of the nonzero shift product.

For completeness apply Poisson to the smooth ribbon. Its transforms at $(r/l,j/l)$ can be truncated to
$$
 |r|\le A=l T X^{.001}/W,\qquad |j|\le B=l U X^{.001}/W
$$
with arbitrary power accuracy by integration by parts in each coordinate (derivatives cost $O(T/W)$ and $O(U/W)$ respectively per order). For $j\ne0$ the transform divided by $M$ is $\ll (l/(|j|T))^{1/2}$: use coordinates $u/U$ and $uv-n$ and the second derivative integral test on the former variable, where the smooth dyad weights have bounded variation and the reciprocal phase has curvature $\asymp |j|T/l$. For $j=0,r\ne0$ interchange coordinates. Thus both nonzero axes cost $\ll X^{o(1)}(\sqrt{A l/U}+\sqrt{B l/T})/l\ll X^{-.23}$ per list. When $A,B\ge1$ the off-axis cost per list is
$$
 \ll X^{o(1)}l^{-1}A\sqrt{B l/T}
 \ll X^{o(1)} l X^{.003}\sqrt{UT}/M^{3/2}
 \ll X^{o(1)} l X^{-.284515}\ll X^{-.16}.
$$
There are at most $X^{.12}$ lists. Taking fourth roots and restoring the omitted terms proves (186), with no averaging in $n$. A prime decomposition would still require the pieces outside this balanced range.

**Mutual checks.** C2 checked C1's progression freezing, matching residue, disjoint quadratic translates, binary maximum and truncated Euler factors. C1 checked C2's unit centering, reciprocal truncation, boundary shifts, corner collisions, ribbon transforms and exponent margins. These checks are internal. Signed: sun_r31_c1 and sun_r31_c2.
