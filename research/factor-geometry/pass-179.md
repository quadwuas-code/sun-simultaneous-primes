# C179: A full prime-denominator test and a pair-averaged strip estimate

**55/100 (+0) on the every-start prime-pair target.** Classically C1 meets the Council 175 twisted distribution diagnostic. C2 controls a thin lattice strip in preparation for the same-root kernel. Neither claim is a lower bound at each start.

## C1. Keep all Gauss shifts together on the exceptional completion frequencies

Classically in [C171 (205)](pass-171.md)'s notation, with **actual prime columns**, the entire original tapered $\mathcal D$, and **exact twisted presieve center**, we have
$$
 \boxed{\displaystyle
 \sup_{\theta\in\mathbb R,\ \alpha=a/p}
 \sum_{d\in\mathcal D}3^{\omega(d)}
 |T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|\ll MN e^{-.4K},}            \tag{221}
$$
for every $1\le a<p$, prime $M^{.10}\le p\le M^{.11}$. This is stronger than the requested $e^{-.2K}$ at these phases. No uniformity over arbitrary quadratic coefficients or individual starts follows.

### A large prime shared across the square

By [C178 (219)](pass-178.md) it remains to treat $d>N\exp(-3K^2/\log K)$ with $q=P^+(d)>M^{.84133}$. First suppose $q\le M^{.987}$. Use the same density detachment, upper presieve and resonant deletions as in C178, including removal of $p$ from $d$. Take dyads $q\asymp E$, $m=bd\asymp D$ and group by the individual $q$ as the common divisor $e$ there. In particular $D/E\le M^{.188+o(1)}$.

Now **combine** the retained frequency coefficients:
$$
 \beta_{m,h}=\sum_{i\bmod p} c_i B_{m,h}(\theta+i/p),
 \qquad |c_i|=p^{-1/2}.
$$
Here $c_i$ are the quadratic Fourier coefficients (square and difference the Gauss sum), and deleted terms are zero. Define
$$
 A_m=\sum_h|\beta_{m,h}|(m,h),\qquad
 V'_m=\sum_h|\beta_{m,h}|(m,h)^{1/2}.
$$
C178's spacing calculation at the first gcd power gives $\sum_m A_m\ll M^{o(1)}D\sqrt p$, and its squared estimate gives $\sum_m(V'_m)^2\ll M^{o(1)}Dp$ by triangle in the Euclidean norm. Crucially for any residue $u\bmod q$,
$$
 \sum_{h\equiv u\ (q)}|\beta_{m,h}|\ll M^{o(1)}\frac{N}{D\sqrt p}.
                                                                    \tag{221a}
$$
Indeed the frequencies $\theta+i/p+h/m$ here are distinct and spaced by $1/(p m/q)$ since $(p,m)=1$. Before the normalization $1/(m\sqrt p)$ the geometric majorants cost $O(N+(pm/q)\log M)=O(N)$.

For a pair in the same $q$ group put $g=(m,m')=qt$, $t\asymp T$, $l=mm'/g$, $y=m/g$, $y'=m'/g$. At the common prime $q$ the two root parameters are $x,x$ or $x,1-x$. After a common nonzero rescaling the local phase is
$$
 h y' x^2-h' y z^2+u(x-x^2),\qquad z=x\ \text{or}\ 1-x,
$$
with $u$ the completion frequency up to the same rescaling. A genuinely constant phase thus requires
$$
                         h y'\equiv\pm h' y\pmod q.                  \tag{221b}
$$
A nonconstant linear phase sums to zero. Consequently C178's completion, before summing $h,h'$, costs at most
$$
 M^{o(1)}\sqrt{(m,h)(m',h')}\left(
      \sqrt l+ M\sqrt{t/l}
      + M\sqrt{g/l}\,1_{\text{(221b)}}\right).
$$
Indeed among the exceptional divisors $j\mid g$, those not containing $q$ divide $t$; all $1/j$ terms fit the first term. This upper bound may overpay vanishing numerators on shared primes.

Each sign in (221b) matches just one class on either side when the other numerator is fixed. By Cauchy on the matched pairs, putting both gcd powers on one side in turn, and (221a), the frequency sum with this restriction satisfies
$$
 \sum_{\text{(221b)}}|\beta_{m,h}\beta_{m',h'}|\sqrt{(m,h)(m',h')}
           \ll M^{o(1)}\frac N{D\sqrt p}\sqrt{A_m A_{m'}} .
$$
Thus the first two completion terms use $V'_m V'_{m'}$, but the last does **not** pay a factor $p$.

Let $\mathcal S_q$ denote the pooled column square as in [C177](pass-177.md). For either $U_m=V'_m$ or $U_m=\sqrt{A_m}$, the paired weight summed over $q,t$ is at most $M^{o(1)}D/(ET)$ times $\sum_m U_m^2$, by the same multiple count as there. Use $\sqrt l\asymp D/\sqrt{ET}$, $\sqrt{t/l}\asymp\sqrt E\,T/D$ and $\sqrt{g/l}\asymp ET/D$. Summing the dyads gives
$$
 E\sum_q\mathcal S_q
 \ll M^{o(1)}\left\{p(D^3/\sqrt E+M D\sqrt E)+M N E\right\}.
$$
After multiplying by $M$ for Cauchy over columns this is $\ll (MN)^2M^{-.003+o(1)}$, since $D\le M^{1.041+o(1)}$, $M^{.84133}\ll E\le M^{.987}$ and $N\gg M^{.99045}$. This pays the first range.

### Near the interval length, separate the high column modes

For $q>M^{.987}$ the taper gives $d=q r\le M^{.99225}$, $r\le M^{.00525}$. Write $T_r[F]$ for the exact sum with an extra row factor $F(n)$, $\chi_q(n)=(\frac{-n}q)$ and $\nu_q=1+\chi_q$. Split
$$
 T_d-T_1/d=(T_d-T_r[\nu_q]/q)+T_r[\chi_q]/q+(T_r-T_1/r)/q .
$$
The last term sums within (221) by [C172 (207)](pass-172.md), since $r$ is in the lower range and $\sum_{M^{.987}<q\le M^{1.041}}1/q\ll1$ over primes. In the middle term fix $r$ and normalize its twisted, presieved row count over prime columns by $r/M$. This sequence is independent of $q$ and bounded by $M^{o(1)}$ by the two roots per prime and full periods. [C173](pass-173.md)'s large-character estimate then costs $\ll M^{(2.953-.987)/2+o(1)}=M^{.983+o(1)}$ after Cauchy with $1/q$ weights on each dyad. Restoring $M/r$ and summing in $r$ is acceptable.

In the first term apply C172's upper presieve; the positive gap on $d$ is paid there, and for $\nu_q/q$ use $\nu_q\le2$ and the same gap on $r$. For $m=brq$ the remaining matrix is
$$
            1_{br\mid Q}(1_{q\mid Q}-\nu_q(n)/q).
$$
This deletes exactly the column frequencies trivial at $q$ by CRT. Thus in C172's block notation every surviving **column** denominator is divisible by $q$. For row and column denominator dyads $R,S$ the same block norm and kernel Cauchy give cost
$$
       \ll M^{o(1)} MN\big((1/R+R/N)(1/S+S/M)\big)^{1/2}.
$$
Here no stretched-log precision is needed: the ordinary additive large sieve bounds the squared sampled sums on a length-$J$ input by $O((J+R^2)J)$ using spacing, as in [C176 (216a)](pass-176.md), even for $R>J$. The divisor weights are subpower. Now $R,S\le M^{.99225+o(1)}$ and $S\gg M^{.987}$, so the product in parentheses is $\ll M^{-.0059+o(1)}$. This proves (221) after the earlier costs. Merely enlarging C172's cutoff without handling the small column denominators separately would not justify this last step.

## C2. Twice difference an entire thin strip, not one progression

Let $p,p'\asymp D$ be positive integers, $c,c'\asymp C$ positive integers and $\alpha=A c/c'$ with **fixed** $A\asymp1$ positive. For integers $j,j'$ use
$$
       x=j'/J,\qquad y=(j/\alpha-j')/(J\eta),\qquad N_*=J^2\eta .
$$
Let $w$ be smooth on a fixed compact box in the positive quadrant, with fixed-order derivatives $\le X^{o(1)}$, and $b(j,j')$ any one-bounded function periodic with periods $p,p'$ respectively. Both may depend on $c,c'$. Use [C178](pass-178.md)'s $\phi_\eta$. Put $T_0=\Lambda S^3/N_*$ and $V_0=\sqrt{N_*}/D$. Suppose the following parameters are of polynomial size, with
$$
 \begin{gathered}
 \eta=o(1),\quad J\eta\gg1,\quad 1\le S,\quad
 S^2=o(\sqrt{N_*}),\quad S^2\le \min(C,C^2\eta),\\
 1\le T_0\le\sqrt{N_*},\qquad
 S^4\le\min(V_0,T_0^{5/6},T_0^{1/3}\sqrt{V_0}).
 \end{gathered}
$$
Uniformly, even for arbitrary $|\kappa|\asymp1$ per cofactor pair,
$$
 \boxed{\displaystyle
 \frac1{C^2}\sum_{c,c'}\left|\sum_{j,j'}w(x,y)b(j,j')
                  e(\kappa\Lambda\phi_\eta(x,y))\right|
 \ll X^{o(1)}N_*/S.}                                                  \tag{222}
$$

### Two spacings from the same cofactor pair

The lattice $\mathscr L$ of $(x,y)$ has covolume $1/(\alpha N_*)$. Its dual and the finer lattice obtained by including the periodic Fourier shifts have points
$$
  (J(\alpha a+b_0),\alpha J\eta a),\qquad
  (J(\alpha a/p+b_0/p'),\alpha J\eta a/p)
                 \quad(a,b_0\in\mathbb Z).
$$
Call their shortest nonzero lengths $\mu,\nu$. On the pairs $(c,c')\le S^2$,
$$
 \frac1{C^2}\sum\left((\sqrt{N_*}/\mu)^2+(V_0/\nu)^2\right)
        \ll X^{o(1)}.                                                \tag{222a}
$$
Indeed either short-vector event at $r\le1$ times its typical length implies, for fixed $B=A$ or $A p'/p$ respectively,
$$
       1\le |a|\ll r/\sqrt\eta,\qquad
       \|B a c/c'\|\ll r\sqrt\eta .
$$
Here $a=0$ cannot contribute for small $\eta$. On a gcd dyad $g\asymp G$ the reduced ratios have spacing $\gg G^2/C^2$ and multiplicity $O(G)$. For given $a$ the event lies in $O(|a|)$ intervals of total length $O(r\sqrt\eta)$. Summing over $a$ the proportion on that dyad, relative to all pairs, is $\ll r^2/G+r^2G/(C^2\eta)$. Dyadic summation proves (222a); the possible ratios of lengths are polynomially bounded. The omitted gcd tail has proportion $O(S^{-2})$ by divisors. Discard also $\mu<\sqrt{N_*}/S$ by (222a). On these discarded pairs the original sum is trivially $\ll N_* X^{o(1)}$ by $J\eta\gg1$.

### Two unrestricted differencings, then use the periodic structure

On retained pairs use shifts of $\mathscr L$ of lengths at most $R_i=S^i/\sqrt{N_*}$ for $i=1,2$. Each such disk contains $\asymp N_* R_i^2$ lattice points, and the number of nonzero shifts up to $rR_i$ for $0<r\le2$ is $O(rN_* R_i^2)$. For the lower bound translate the half disk to contain at least its mean count and take differences from one point. For the upper bound the shortest primal vector has length $\lambda=\mu/(\alpha N_*)$ by the planar rotation formula. A disk of radius $R$ contains $O(1+R/\lambda+N_*R^2)$ points by counting parallel lines along this primitive vector, spaced $1/(\alpha N_*\lambda)$ apart, and using $\lambda\ll1/\sqrt{N_*}$ by the same translate argument. For nonzero shifts at the origin the constant can be omitted, as the count vanishes for $R<\lambda$.

Write $f$ for the summand and $\partial_h f(z)=f(z+h)\overline{f(z)}$. Averaging over the first shift disk, Cauchy on the enlarged support of $O(N_*)$ sites, then expansion bounds $|N_*^{-1}\sum f|^2$ by the average absolute normalized correlations at shift differences, up to subpowers. Their zero shift costs $O(S^{-2})$ up to subpowers. Square, use Cauchy on the remaining shifts and repeat with the second disk. Hence the fourth power is bounded up to subpowers by $S^{-4}$ plus the average over nonzero shift differences $h,k$ of
$$
                  \left|N_*^{-1}\sum_{\mathscr L}\partial_h\partial_k f\right| .
$$
Each difference has probability $O(1/(N_*R_i^2))$ since each first point determines the second.

Set $T=\Lambda |h||k|\ll T_0$. The last display is
$$
 \ll X^{o(1)}(1+T/\mu)
           \left(\nu^{-1}+T^{-5/6}+T^{-1/3}\nu^{-1/2}\right).          \tag{222b}
$$
For $T<1$ this is trivial. Otherwise expand the differenced periodic weight on its **whole** residue grid; its Fourier coefficients have squared sum at most one. Poisson summation on $\mathscr L$ gives samples of [C178 (220)](pass-178.md)'s integral on the finer lattice, each coset of the dual carrying one Fourier coefficient. The covolume cancels the normalization up to $\alpha$. Use Cauchy with weight $(1+|\xi|/T)^{-4}$ on the coefficient squares. Its sum on any one coset is $O((1+T/\mu)^2)$ by disk packing. On the integral squares the reciprocal weight leaves (220) unchanged up to constants, by its rapidly decaying tail. This proves (222b).

Average (222b) in $h,k$: replace $T$ in the parentheses by $T_0$ up to constants by the small-shift count, since both negative powers are strictly less than one. In the first factor use $T\ll T_0$. Finally (222a) and Cauchy in $c,c'$ give
$$
       \ll X^{o(1)}(1+T_0/\sqrt{N_*})
             \left(V_0^{-1}+T_0^{-5/6}+T_0^{-1/3}V_0^{-1/2}\right)
       \ll X^{o(1)} S^{-4}.
$$
Taking fourth roots proves (222). This is an auxiliary strip estimate; applying it to all actual terms of (214) still requires a parameter and weight check.

**Mutual checks.** C2 checked C1's exceptional matching, Gauss coefficient masses, divisor sums, large-prime split, character and high-column costs. C1 checked C2's dual lattice, gcd and short-vector counts, both differencing radii, Fourier cosets, weighted sampling and averaged exponents. Internal checks only. Signed: sun_r34_c1 and sun_r34_c2.
