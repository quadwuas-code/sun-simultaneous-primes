# C141: Packet collisions and joint factor-size constraints

**55/100 (+0).** Near squares the long negative term can be controlled in terms of the short packet concentration itself, with no change of input. On the separate long window, rows that can carry a material cost need a broad array of actual composite factor patterns. Neither required arithmetic bound follows.

## C1. The exact signed variance is equivalent to local packet collisions

Use **exactly** [C139](pass-139.md)'s adaptive $f$, masks on both sides, $W,H,h,K=\lfloor X^{.1133}\rfloor$, and [C140](pass-140.md)'s $g=h\lfloor H/h\rfloor$. For the interval $I_x=(x,x+2W]$ write $u_x=1_{I_x} f$ and $U_x=\widehat u_x$. Use C139's packets $Q_a=[a/h,(a+1)/h)$, each with $b=\lceil H/h\rceil$ equal fine bands. Define
$$
 M_{xa}=\int_{Q_a}|U_x|^2,\qquad
 \mathcal P=\frac1{2W}\sum_{x,a} M_{xa}^2.
$$
Let $\mathcal D$ be the **signed** left side of C140 (143), including every negative long lag there. We prove
$$
 \boxed{\displaystyle
 c\mathcal P-O(X^{1.5865+o(1)})\le\mathcal D
             \le C\mathcal P+O(X^{1.5865+o(1)}).}                        \tag{145}
$$
Thus $\mathcal P\ll X^{1.5869}$ is **equivalent to (143)** and sufficient, not claimed necessary, for the unchanged [C130 (123)](pass-130.md) median. Under either upper the actual long moment is $\ll X^{1.5504+o(1)}$. This last estimate is conditional. We have not obtained the packet upper.

### Sum the fine-band maxima before estimating the long term

Index all $hb$ fine bands $J_t$ cyclically, and put
$$
 m_{xt}=\int_{J_t}|U_x|^2,\qquad
 \sum_a \max_{J_t\subset Q_a} m_{xt}\ll (W/K) X^{o(1)}.                \tag{145a}
$$
The **sum** in this bound is important; the individual estimate [C139 (141a)](pass-139.md) alone would not suffice.

To prove it, fix one of the boundedly many overlapping C139 masks at $I_x$. Before selection let $A_a$ denote that mask's squared coefficient mass in $Q_a$, so $\sum_a A_a\ll W X^{o(1)}$. The unselected mass $E_v$ in any $J_v\subset Q_a$ is at most $A_a/K$, since the $K$ largest bands there were removed. Including reflected modes can only decrease $E_v$.

After synthesis and multiplication by $1_{I_x}\omega_j$, the $L^2(J_t)$ norm from $J_v$ is
$\ll \sqrt{E_v}/(1+d(t,v))$, with $d$ cyclic index distance. For adjacent or identical bands use Parseval. Otherwise there are $O(4W/(hb))$ modes, each with multiplier bounded by $O(hb/(\sqrt{4W}\,d(t,v)))$ by bounded variation of the cut mask. Cauchy and $|J_t|=1/(hb)$ give the claim. Thus the squared norm after summing over $v$ is
$$
 \ll (\log X)\sum_v E_v/(1+d(t,v)).
$$
For $J_t\subset Q_a$, each packet $Q_c$ contributes to this last sum at most
$O((\log X) A_c/(K(1+d_h(a,c))))$, where $d_h$ is cyclic packet distance: use a harmonic sum on the nearest three packets and $d(t,v)\gg b\,d_h(a,c)$ elsewhere. This is uniform in $t$ inside the packet. Sum the maxima over $a$, then combine the bounded number of masks by Cauchy. This proves (145a).

### Keep the original lag signs and pay the endpoints

Put $T_s=\sum_r p_s(r)V(r)$ for $s=h,g$. Let $E_s$ be the same expression with the lag product at $x$ replaced by $\sum_i u_x(i)u_x(i+r)$. Then
$$
       |\sqrt{T_s}-\sqrt{E_s}|^2\ll X^{1+o(1)}s .
$$
Indeed the omitted terms have $i\in I_x$, $i+r\notin I_x$. By Cauchy their squared sum is at most $WX^{o(1)}$ times the sum of $|f_{i+r}|^2$ over the omitted indices by C139 (141a). For fixed $i,r$ there are at most $|r|$ such $x$. Sum, normalize by $2W$, and use $\sum_i |f_i|^2\ll X^{1+o(1)}$ and the norm triangle inequality.

With $D_s(\theta)=s^{-1}\sum_{0\le j<s}e(j\theta)$,
$$
 E_s=\frac1{2W}\sum_x\iint |U_x(\xi)|^2 |U_x(\eta)|^2
                              |D_s(\xi-\eta)|^2\,d\xi\,d\eta.
$$
Thus $E_h\asymp\mathcal P$: for the lower split each packet into two equal pieces and use $|D_h|\gg1$ within a piece; for the upper sum $O((1+d_h(a,c))^{-2})M_{xa}M_{xc}$ over packet pairs. Similarly $E_g\ll (2W)^{-1}\sum_{x,t}m_{xt}^2$ since $g\asymp hb$. By (145a), at each $x$,
$$
 \sum_t m_{xt}^2\le \sum_a M_{xa}\max_{J_t\subset Q_a}m_{xt}
      \ll (W/K)X^{o(1)}\Big(\sum_a M_{xa}^2\Big)^{1/2}.
$$
Consequently $E_g\ll X^{.75695+o(1)}\sqrt{\mathcal P}$ by Cauchy on $O(X)$ windows, since $(XW)^{1/2}/K=X^{.75695+o(1)}$. In particular
$$
  T_h-T_g\ \ge\ \tfrac12 E_h-2E_g-O(X^{1.5+o(1)})
          \ \ge\ c\mathcal P-O(X^{1.5139+o(1)})
$$
by absorbing a small multiple of $\mathcal P$. The upper is $\le 2E_h+O(X^{1.24+o(1)})$. Finally the omitted $|r|\le X^{.086}$ in $\mathcal D$ cost $O(X^{1.5865+o(1)})$ in absolute value by C140. This proves (145) and the stated conditional long bound. In particular a long mean has **not** been substituted for a short one. The inverse, actual prime input, parity weights, nonzero slope, eligibility and record cap of C130 are unchanged. No conclusion at a square center follows.

## C2. A multidimensional restriction on every row that can carry the price

Keep [C139 (142)](pass-139.md) at $\gamma=.125$, including the positive pilot, signed center with the absence weights, unconditioned compatibility, and [C135](pass-135.md)'s auxiliary sites on a [C115](pass-115.md) member also certified for $x'$. Do not change any candidate, projection, training, price or debit of [C120](pass-120.md). Write
$$
 L=\log X,\quad z=X^{1/2200000},\quad M=\lceil X^{.52501}\rceil,\quad
 U=(M/10)G_z(n)/L,\quad \kappa=64b .
$$
On one such simultaneous family, **every** row with $p\le2r$ satisfies the following restriction. Some one order $2\le m\le43$ accounts for $\gg q$ actual composite sites $Q=p_1\cdots p_m$, primes in increasing order, with
$$
 j=\lfloor m/2\rfloor,\quad p_1\cdots p_j<M X^{-\xi},\quad
 \max_{\boldsymbol d}
 \#\{\,\text{these sites}: \lfloor\log_2 p_i\rfloor=d_i,\ 1\le i\le j\,\}
       \ll_\xi q/L^j.                                                     \tag{146}
$$
Here $\xi>0$ is fixed and sufficiently small. Thus $\gg_\xi L^j$ different **joint** size patterns occur. On [C087](pass-087.md)'s ordinary coverage refined by finitely many bands, we can instead take $6\le m\le30$, so at least **three** separate size coordinates in the sense of this box bound, not stochastic independence. The refined coverage excludes boundedly many squarefree kernels per shell, eventually includes each fixed kernel, and applies separately on B080's stated nonmatching branch. The first assertion excludes no kernel.

### Supply and the lower edge of the ordinary orders

The uncut sample $\mathcal C_z^*$ of [C085](pass-085.md) has size $\ge .059 U$ and $\ll U$ by [C116](pass-116.md). On all starts [C100 (64)](pass-100.md) supplies $\gg U$ of order at most 43 in this same sample, since its higher cutoff only reduces the survival by a bounded factor. On the ordinary coverage we obtain the **absolute** inequalities
$$
 \#\{k\in\mathcal C_z^*:\Omega(Q)\le5\}<.0396 U,\qquad
 \#\{k\in\mathcal C_z^*:\Omega(Q)\ge31\}<.0158 U .
$$
For the first repeat C087 with $a=.033$, $\delta=1/2200000$, $\ell=\log(a/\delta)=\log 72600$. Mark the exact set of primes of $Q$ in $(z,X^a]$. There are at most four on these orders by size; with four, the remaining cofactor must be prime and exceeds $X^{.91}$. At $i\le3$ marks C087's joint sieve has $D\ge(.525-ia)/2>a$, and at four $D\in[.1965,.2625]$, so the same uniform complete means and rounding apply ($X^{.525}/d$ before the divisor loss for marked product $d$). The upper divided by $U$ is at most
$$
 \frac{\delta}{a}\sum_{i=0}^3\frac{\ell^i}{i!((.525-ia)/2-a)}
 +\frac{2(1.782)\delta\ell^4}{24}
 \left[.2625^{-2}+\frac{.1965^{-2}-.2625^{-2}}{\ell}\right]+o(1)
 <.0396 .
$$
The chord in the second term uses mean marked exponent $\le4a/\ell+o(1)$ as in C087. For the second inequality use C085's order-11 estimate **before** dividing by the sample lower: with $t=.52501-35\delta$ its upper in the same units is
$$
 \frac{2.06(\log(t/\delta)+.002)^{11}}
 {(31\cdot30\cdots21)(t-1.05003\cdot11/31)}+o(1)<.0158 .
$$
For instance $\ell<11.193$ and $\log(t/\delta)+.002<13.963$ suffice. These two strict margins transfer from the limiting band laws by C087's finite-test argument. This leaves $>.0036 U$ at orders 6 through 30.

### Pay the central exceptions for this count and price each box

By [C140 handoff (C)](handoff-140.md), $\ll(\xi+1/L)U$ candidates have **any** proper divisor between $M X^{-\xi}$ and $3M$, by summing dyads. Choose $\xi$ small enough to leave $\gg U$ in either supply. On each composite counted here the first $j$ factors have product at most $\sqrt Q<3M$ by ordering, hence below $M X^{-\xi}$ away from this central set. This use of the gap concerns only a lower count of supporting sites; no central site is removed from the bill.

For a specified box count first in the full window. Fix the product $d$ of the $j$ distinct primes in their prescribed dyads, with $d<M X^{-\xi}$. There are at most $2^j$ roots of $k^2=-n\bmod d$. In each root class use the small-divisor part of C140 (C) with radius $D=X^{\xi/8}$ and cutoff $z_1=\min(z,X^{\xi/200})$, coprime to the marks in the sense that all filtering primes are below them. The normalizer still has $6\log z_1<\tfrac12\log D$; Mertens gives $G_{z_1}\ll_\xi G_z$. Thus the bound per root is
$$
             O_\xi(U/d)+O(D^2 X^{o(1)}).
$$
The errors summed over $d$ are $O(M X^{-3\xi/4+o(1)})$. Each prime dyad above $z$ costs $O(1/L)$ in reciprocals by the prime-count upper, so the main terms total $O_\xi(U/L^j)$.

Add all these count arrays, the two supplies and their central exceptions to [C107](pass-107.md) and C115 balance: there are polynomially many tests, with absolute bounded entries. Their sparse counts are the full counts divided by $\kappa$ up to $O(L^2\sqrt N)$, still negligible after every displayed fixed log power and C135's $X^{.24995+o(1)}$ auxiliary losses. Hence $q\asymp U/\kappa$. Since $s_i\ge1/2$ at a hit, $p\le2r$ allows at most $4rq=o(q)$ hits. Pigeonhole among the remaining orders to obtain (146).

If the applicable pattern requirement fails, the row has $p>2r$. Its contribution to $\mathbb E|H_{.125}|$ is $O_A(X^{-A})$ for every fixed $A$: C139 pays the central line in absolute expectation there, and a nonzero first line requires its bad pilot event. This is a bound including these rows, not deletion of rare starts. Conversely the many patterns can coexist: (146) gives **no** upper at the required scale for rows that do have them. Neither the positive deficit nor the signed center is settled on those rows.

**Mutual checks.** C2 checked C139's residual mass per band, the summed cyclic maxima, the endpoint loss, half-packet lower bound and conditional long exponent. C1 checked C087 with four marked primes, the C085 tail constants, C100's uncut supply, the root-class rounding and C135's sparse transfer. Both checks are internal.
