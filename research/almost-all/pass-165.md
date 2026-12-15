# A165: Sparse Mellin heights and the limits of short-average tests

## A1. Extend the sharp moving band to .325 classically

For the precise [Council 160](handoff-160.md) A1 test write $\mathfrak B_\theta$ for the band $Y^{.26}<q\le Y^\theta$ with **all** reduced numerators and radius $Y^{-.988}$. Keep the original signed $f$, sharp product box, both norm floors $.0005$ and all original dyads. We obtain
$$
 \boxed{\displaystyle
    \sup_D\mathcal T_D(f_{\mathfrak B_{.325}})\ll Y^{-.0000008},
    \qquad \sum_D\mathcal T_D(f_{\mathfrak B_{.325}})^4=o(\log Y).}   \tag{1}
$$
This uses **neither #003 nor #384**. Separately, assuming the external [#003 strip including modulus one](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) as in A158, the same conclusion with a positive power depending on $\theta$ holds for **each fixed** $.26<\theta<1/3$. We did not replay Lean. We also quantify a moving ceiling under that strip input below. None of these statements reaches $\theta=1/3$.

### Restrict the heights, not just the characters

By [A164](pass-164.md) it suffices to consider a clipped dyad $q\asymp Q$ above $Y^{.315}$. Write
$$
 V=Y^{.012},\quad b=.000016,\quad R=Y^{.00004},\quad
 \delta=Y^{-.0002}.
$$
Apply A164's reduction with the same prime cutoffs, but the smooth output cutoff $\psi$ on $(1.1,1.8]$ now has transition width $\delta$, normalized squared error $O(\delta)$, and derivatives $O_j(\delta^{-j})$, within A159's allowances. In particular we use the **smoothed** retained waves; taking the projected cutoff error rather than restoring it inside these waves also fits the budget. Include modulus one when counting zeros with $\beta>1-.00001$, $|\gamma|\le Y^{.015}$, by the same density estimate. Take $E$ to be the union of radius-$R$ intervals at both signs of those ordinates and at zero, intersected with $|t|\le Y^{.014}$. Then
$$
        |E|\ll Y^b R=Y^{.000056}.
$$

In [A159](pass-159.md)'s inverse Mellin representation we can discard **all** $t\notin E$, even for the retained characters, at normalized squared arc cost $\ll Y^{-.0000025}$. Here and below this cost means squared arc integral divided by $Y$. To check it, use A164's same slot moment with exponent $p_i=2/a_i\ge2$, on this smaller integration domain. Repeated slots, the size term and zeros with $\beta\le1-.00001$ obey the same bounds as in A164, which counted such zeros over all conductors. For the principal character the pole adds a term $\ll(1+|t|)^{-1}$ to A159 (1b), by bounded variation. For the remaining zeros and pole, bound $M_i^{\beta-1}\le1$. For each character the sum of their kernels outside $E$ is $\ll Y^b/R<1$. By Cauchy the integral of its square summed over the characters is
$$
 \ll Y^{2b}\int_{|t|\ge R}\frac{dt}{(1+|t|)^2}\ll Y^{-.000008},
$$
so this also pays the $p_i$th powers. A159's product and Plancherel steps, now restricted by the **same height set** in the product, give the stated error after the induced-character summation. Beyond $Y^{.014}$ the earlier Mellin tails still apply.

### Keep the sharp real-frequency interval up to a paid edge

Fix a surviving ordinary character of conductor $c$ and $q=cr$ with $(r,c)=1$ and $r$ squarefree. With $\gamma_q(v)$ as in [A160](pass-160.md), the retained normalized coefficient takes the form
$$
 \gamma_q(v)/Y=\int_E p_q(t)\widehat g_t(v)\,dt,\qquad
 g_t(s)=\psi(s)s^{-1+it},\qquad |p_q(t)|\ll Y^{o(1)}/\sqrt r .        \tag{1a}
$$
Use the sign of $t$ corresponding to this inverse transform; $E$ is symmetric. Indeed for $w=dl$ of [A158](pass-158.md), $X=Y/w$, the slot products divided by $X$ are $Y^{o(1)}$ pointwise by their lengths, including the dyadic summation. Mellin inversion in $s=n/X$ produces $\widehat g_t(v)$, with $X^{\pm it}$ and constants absorbed in $p_q$. The normalized induced factor is at most
$$
 \frac{\sqrt{\varphi(q)}\sqrt c}{\varphi(q/d)}\frac{X}{Y}
       \ll Y^{o(1)}/(l\sqrt r),
$$
and there are only divisor losses. The formula includes the principal term. Restrict further to $|t|\le100 V$: for larger $|t|$ and $|v|\le V$ the phase derivative $t/s-2\pi v$ has size $\gg |t|$, so repeated integration by parts gives arbitrary power savings since $\delta^{-1}\ll V^{1/2}$.

Replace $1_{[-V,V]}(v)$ by a smooth inside cutoff $\omega$ with transitions of width $V\delta$, bounded variation and derivatives $O_j((V\delta)^{-j})$. Near these edges $|\widehat g_t(v)|\ll V^{-1/2}$ uniformly. For $|t|\le V$ integrate by parts once using bounded variation; otherwise the phase derivative is monotone with slope of magnitude $\gg V$. The part where the derivative is $\le\sqrt V$ in modulus has length $O(V^{-1/2})$, and one integration by parts handles the rest. Hence by (1a) and orthogonality the **total** normalized squared cost is
$$
 \ll Y^{b+o(1)} |E|^2\delta\sum_{r\le 2Q}1/r
       \ll Y^{-.000072+o(1)}.                                       \tag{1b}
$$
Let $K$ be the inverse Fourier transform of $\omega$. We have $\|K\|_1\ll\log Y$ and negligible absolute integral to arbitrary power outside $|z|\le Y^{.00001}/(V\delta)$: use $O(\min(V,1/|z|))$ and integrate by parts repeatedly in the transitions. Thus the scalar on the inverse numerator wave at $s=P(ab')/Y$ for Gaussian vertices $a,b'$ is
$$
            \int_E p_q(t)\int K(z)g_t(s-z)\,dz\,dt .                  \tag{1c}
$$
From here $E$ denotes the further restriction to $|t|\le100V$.

### A thin physical taper without a displacement loss

All preceding errors transfer to the sharp normalized Hilbert-Schmidt estimate by injectivity and the divisor bound. Apply [A161 (1)](pass-161.md) to the **combined** new arc data, of bounded normalized squared mass, to impose both unit cuts and retain the $Y^{o(1)}$ Hilbert-Schmidt bound. We need a wider physical taper than A161's and justify it separately.

The new entries with the unit cuts have size $\ll Y^{.000072+o(1)}$ on the box. Indeed the inverse wave at $P$ has magnitude $\ll Y^{o(1)}(r,P)/\sqrt r$ by CRT and the Ramanujan sum. Combine (1a), (1c) with
$$
 \sum_{r\le 2Q}(r,P)/r\ll Y^{o(1)}
$$
by summing over divisors of the positive integer $P\ll Y$. Then sum over at most $O(Y^b)$ characters. This also justifies truncating $z$ as above.

In the usual scaled product coordinates
$$
 u=a/\sqrt D,\quad v=b'/\sqrt{Y/D},\quad uv=x+iy,\quad
 s=y^2+x/\sqrt Y
$$
(use $b'$ for the long vertex), taper the box inside at width $\delta$ in each of $x,y,s$, as in [A153](pass-153.md). The boundary has $O(\delta Y)$ product lattice points by the interval conditions and $y$ bounded away from zero, hence at most $\delta Y^{1+o(1)}$ vertex pairs by the divisor bound. The normalized Hilbert-Schmidt error is $\ll Y^{.000072+o(1)}\sqrt\delta=Y^{-.000028+o(1)}$.

### On the full annuli the oscillation is mainly angular

Use polar coordinates $uv=e^\lambda(\cos\phi+i\sin\phi)$ and write $\Theta$ for the product of the three tapers. For fixed $t,z$ in (1c) with the indicated truncation of $z$, remove the **separated** factor $e^{2it\lambda}$ from $\Theta g_t(s-z)$. The remaining multiplier has an absolutely convergent double Fourier series in $\lambda,\phi$ of coefficient sum
$$
                   \ll (Y^{.00021}V)^{1/2}=Y^{.006105}.              \tag{1d}
$$
Here $\lambda$ is restricted to a fixed bounded interval, extended periodically with a smooth compact cutoff equal to one on the vertex range. On the support $s-z$ and $y^2$ stay bounded below. The phase left after separation is
$$
 t\left(\log(\sin^2\phi)+
           \log\left(1+\frac{x/\sqrt Y-z}{y^2}\right)\right).
$$
Every derivative involving $\lambda$ costs $O_j(V(|z|+Y^{-1/2}))=O_j(Y^{.00021})$ on the phase; angular derivatives alone cost $O_j(V)$. Amplitude derivatives cost $O_j(\delta^{-j})$. Thus derivatives of orders $i,j$ in the two variables on the multiplier are $O_{i,j}(Y^{.00021i}V^j)$. Use the derivative bounds up to one derivative in each variable, including the mixed derivative. This gives (1d) by Cauchy and Parseval with weights $(1+(m/Y^{.00021})^2)(1+(n/V)^2)$, whose reciprocal sum is $O(Y^{.00021}V)$. Each Fourier mode separates into unitary factors on the individual vertices because log radii and angles add.

Now use [A163 (1c)](pass-163.md) on **whole** squares enclosing the annuli, $ST\asymp\sqrt Y$, $S\gg Y^{.12}$, $T\gg Y^{.25}$. Use short vectors supported on the annulus, in particular zero at the origin, so the nonzero-product divisor count applies. The fourth moment in (1a) there can only improve: the product square has side $O(S^2)$ instead of $O(S^2Y^{.0125})$. Thus $B\ll Q^{-1/4}Y^{.00625}+Q^{1/4}/S\ll Y^{-.038}$ for $.315<\log_Y Q\le.325$, and
$$
             \sqrt Q/T+Q^{3/2}/(ST)\ll Y^{-.0125}.
$$
After the divisor sums, the operator norm divided by $\sqrt Y$ costs $Y^{-.00625+o(1)}$ times the scalar square norm. For fixed character and $t$ that norm is $Y^{o(1)}$ by (1a). The actual annuli and norm floors are compressions. Sum the separated modes, integrate (1c) and sum the characters, giving normalized operator price
$$
           \ll Y^{-.00625+.006105+.000056+.000016+o(1)}
              =Y^{-.000073+o(1)}.
$$
Interpolate with Hilbert-Schmidt, add back the errors, dyads, [A164 (1)](pass-164.md) and normalization by $(\log Y)^2$. This proves (1).

### Separate fixed-strip corollary

Under the stated #003 premise there are **no** listed zeros including for modulus one, so only the principal wave and the pole interval remain. For fixed $.325<\theta<1/3$ put $\rho=(1/3-\theta)/100$, take $R=Y^\rho$ and $\delta=Y^{-4\rho}$. The discarded pole tail in each slot moment costs $O(Y^{-\rho})$ by the same kernel argument, so A164 still gives some power saving (decrease its slot saving to $\min(.000004,\rho/2)$). The cost in (1b) is now $Y^{-2\rho+o(1)}$; the boundary in Hilbert-Schmidt costs $Y^{-\rho+o(1)}$. In (1d) both derivative scales may be $Y^{4\rho}$ because $|t|\le Y^\rho$, at Fourier cost $Y^{4\rho}$. The frozen estimate saves $Y^{(1-3\theta)/4-o(1)}=Y^{75\rho-o(1)}$ in operator norm, more than the $Y^{5\rho}$ total Fourier and height cost. This proves the fixed-exponent claim.

**Quantitative version under #003.** For every fixed $A_0>0$ there is a fixed $A>0$ such that the same test up to
$$
                q\le Y^{1/3}/L^A,\qquad L=\log Y,
$$
has $\sup_D\mathcal T_D\ll_{A_0} L^{-A_0}$. This requires tracking the subpower losses; simply inserting a moving exponent above is insufficient.

Take $R=L^M$, $\delta=L^{-10M}$, $A=20M$ with $M$ a sufficiently large fixed constant. Below $C$ denotes changing absolute constants **independent of $M$**; implicit constants can depend on $M$. Write $d(n)$ for the divisor function. We use
$$
 \sum_{n\le 3Y} d(n)^j\ll_j Y L^{C_j},\qquad
 \sum_{n\le 3Y} d(n)^j/n\ll_j L^{C_j}
$$
for each fixed integer $j$, by the Euler product for the second (the local factor is $1+2^j/p+O_j(1/p^2)$) and domination for the first. On the original vertices a fixed product has **bounded** Gaussian multiplicity: its norm $\ll Y$ has only primes $\ge Y^{.0005}$, thus a bounded total number of prime factors with multiplicity. Gaussian factorization and the four units give the bound. In the sharp box injectivity of $P$ therefore transfers the squared arc errors with constant cost, not an unspecified subpower.

* Use A164 on the original input first: omitted characters and repeated lifts still cost fixed powers. Smooth the principal part only, with the same prime cutoffs and output transition $\delta$, at squared cost $O(\delta+Y^{-.005})$. In (1a) only $r=q$ squarefree occurs. Each normalized prime slot is $O(1)$ trivially, with $O(L^C)$ dyadic tuples. In A159's slot moments for this single character, nontrivial zeros, size and repeated slots still cost fixed powers by A164; the pole costs $O(1/R)$ outside $[-R,R]$ by bounded variation. Thus by the same product and Plancherel argument each normalized $S_w/X$ has squared tail cost $\ll L^C/R$ before induction. There are at most $d(q)^2$ induced terms, each with normalized factor $\ll L^C/\sqrt q$ by the displayed induced bound and $q/\varphi(q)\ll L^C$. Hence the total normalized squared loss is $\ll L^C/R$ by the divisor moments, and on the retained heights $|p_q(t)|\ll L^C d(q)^C/\sqrt q$.
* Apply A161's unit comparison to this combined approximation, with fixed power loss in the error. In (1c) we may now simply use $g_t(s)$, without convolution: the omitted $|v|>V$ Fourier tail of $g_t$ is negligible to any power by repeated integration by parts, as $|t|\le R$ and $\delta^{-1}$ are polylogarithmic. This replacement costs a negligible error even after summing the polynomially many frequencies. On the product box the resulting entries are bounded by
$$
      L^C R\sum_{q\le Y^{1/3}}d(q)^C(q,P)/q
              \ll L^C R\,d(P)^C
$$
by writing $(q,P)\le\sum_{l\mid(q,P)}l$, $d(lm)\le d(l)d(m)$ and the divisor moments. By Cauchy, injectivity and bounded multiplicity, the normalized **squared** Hilbert-Schmidt cost on the $O(\delta Y)$ boundary sites is $\ll L^C R^2\sqrt\delta$. The whole tapered matrix has bounded normalized Hilbert-Schmidt norm by the same transfer from the normalized arc mass and the paid errors.
* The frozen proof of A163 needs only the first price in (1a) there since $u=1$, namely $Q^{-1}+S^{-1}$. Its local subpower losses are bounded by $d(q)^C$: products of fixed constants per prime in A157 and A162, and the divisor count in A163 (1b). The short second moment and lattice neighbor bound use absolute constants; the shortest-length dyads cost $O(L)$, and after Cauchy over $d_2$ each $q$ occurs at most $d(q)$ times. Thus on the whole annuli the normalized operator price at fixed $t$ is at most
$$
 L^C\left(Q^{-1}+S^{-1}+
         \left(\sqrt Q/T+Q^{3/2}/\sqrt Y\right)^{1/2}\right)
        \left(\sum_{q\asymp Q} d(q)^C |p_q(t)|^2\right)^{1/2}
       \ll L^{C-3A/4}
$$
by the indicated ceiling, divisor moments and $Q>Y^{.325}$ (lower dyads are already paid). The separated multiplier as in (1d) costs $O(\delta^{-1})$, now with both derivative scales $\delta^{-1}$, and the height integral costs $O(R)$. Thus the resulting operator price is $\ll L^{C+11M-3A/4}=L^{C-4M}$.

Interpolation and restoration of errors, dyad sums and $L^2$ cost prove the quantitative statement on taking $M$ large enough. Even this leaves an upper strip: the full square product gives $Q^{3/2}/\sqrt Y=1$ at the endpoint. There is no all-start result.

## A2. One unweighted zero test, or a global exceptional-set test

Take **exactly** [Council 160](handoff-160.md)'s A2 diagnostic with genuine $\Lambda$ and all its physical restrictions, denoting the normalized inner sum by $D(n)$ as in [A161](pass-161.md). Write $B=X^{.68}$, $J=\lceil X^{.625+\epsilon}\rceil$, $\lambda=L^{.2}$, $\tau=J/X$, $T_0=X^{.655}\exp(3\lambda)$. Under #384 use the [Languasco–Perelli–Zaccagnini extended pair correlation, pp. 1, 3, 5](https://arxiv.org/pdf/1311.0597) in its nonnegative form
$$
 F(U,T,\tau)=\tau^{-1}\int_{\mathbb R}e^{-2|v|/\tau}
  \left|\sum_{|\gamma|\le T}(Ue^v)^{i\gamma}\right|^2dv,
$$
using ordinates of zeta zeros with multiplicity. A sufficient **extra** hypothesis for the diagnostic is that for each integer $X\le x\le2X$, at just **one** height $T\in[T_0,2T_0]$ (allowed to depend on $x$),
$$
   \boxed{\displaystyle K^{-1}\sum_{K\le a\le2K}F(x/a,T,\tau)
                         \ll B e^{-3\lambda}.}                         \tag{2}
$$
The cited **Conjecture** implies this since $x/a\asymp B$, $\tau\ge T^{-1+.1}$ and its predicted size $O(TL)$ would save $X^{.025-o(1)}$ relative to $B$. This is not their proved asymptotic. We use neither a full equivalence with prime variance nor an assumption on weighted zeros.

### A failure forces many simultaneous large values

Tile the starts by intervals $\mathcal Q=(x,x+J']$ with $J\le J'\le2J$. If the first tile has $x=\lfloor X\rfloor<X$, use $\lceil X\rceil$ in place of $x$ in every log center and $F$-argument for that tile: the log shift is $O(1/X)=o(\tau)$ throughout. Put $V_a=\mathbb E_{n\in\mathcal Q}|G(n/a)|^2$. A161's freezing estimate and Cauchy in $a$ give
$$
  \mathbb E_{\mathcal Q}|D|^2\ll X^{-.012+o(1)}+L^3 K^{-1}\sum_{K\le a\le2K}V_a
$$
since $|A(a)|$ is at most the divisor function, with mean square $O(L^3)$ by counting pairs of divisors via their gcd. For **every** $T\in[T_0,2T_0]$,
$$
       V_a\ll B^{-1}F(x/a,T,\tau)+L^4 e^{-6\lambda}.                  \tag{2a}
$$
Indeed on $y\asymp B$ the truncated explicit formula for $\psi$ gives
$$
 G(y)=-\frac1h\int_0^h(y+t)^{-1/2}\sum_{|\gamma|\le T}(y+t)^{i\gamma}\,dt
       +O((B/T+1)L^2/h).
$$
This uses the usual endpoint error $O((B/T+1)L^2)$, allowing integer endpoints; changing a nearby admissible height by one costs $O(\sqrt B L/T)$ by the unit zero count. Average the square by Cauchy in $t$. The sum over $n$ can be replaced exactly by integration over $x+1\le u<x+J'+1$ using $y=u/a$, since $G(u/a)$ is constant on each integer unit cell. For fixed $t$ change to $v=\log((y+t)/(x/a))$; then $|v|\ll\tau$ and the normalized measure is $\ll dv/\tau$. This proves (2a).

Thus (2) suffices. Conversely if the original normalized square exceeds $e^{-\lambda}$, some tile has that property. Since $V_a\ll L^2$, at least $K e^{-2\lambda}$ of the **same** centers must have $F(x/a,T,\tau)\ge B e^{-2\lambda}$ at **every** height in the displayed range: take the $V_a\ge e^{-3\lambda/2}$. The plain global square bound only gives $O(T L^3/(K\tau))=X^{.710-\epsilon+o(1)}$ on the left of (2). Indeed log centers are spaced $\gg1/K\gg\tau$, so the exponential windows have bounded overlap with negligible tails outside a fixed enlarged interval. The squared zero sum on that interval costs $O(TL^3)$ by the unit-height count and geometric integral Gram bound.

### A different sufficient input without #384

Each tile sees only $O(J)$ distinct $b=\lfloor n/a\rfloor$ in $[B/3,3B]$. The ranges are disjoint for distinct $a$ by the spacing in A163, and each $b$ occurs $O(K)$ times. Hence $K^{-1}\sum V_a\ll J^{-1}\sum_{b\text{ seen}}|G(b)|^2$. It suffices to have $\le X^{.625+o(1)}$ integers in the **whole** cofactor range with $|G(b)|> e^{-\lambda}$: use $G\ll L$ on those and $J\ge X^{.625+\epsilon}$. A global bound $\sum_b|G(b)|^{22/5}\le B h^{-11/5} X^{o(1)}$ would do since $.68-.025(11/5)=.625$.

For example [Montgomery–Soundararajan, Theorem 3 and the relaxation after it, p. 5](https://arxiv.org/pdf/math/0409258#page=5) give a separate **conditional** route. Assume their uniform prime-tuple error through order six and shifts at most $h$, up to $\lceil3B\rceil$, is $O(X^{.625})$ in place of (20). Their relaxed sixth-moment estimate applies since $\log(3B)\ll h\le(3B)^{1/6}$ and $X^{.625}\gg B^{1/2+.01}$. After division by $h^6$ it gives $\sum_{b\le3B}|G(b)|^6\ll B h^{-3} L^3+X^{.625}$, also enough by Markov. Neither extra input is claimed. These reductions retain the original offset interval, congruence and weight; even the diagnostic itself would not pay the full signed residual.

**Mutual checks.** A2 checked the common height restriction, pole and zero tails, induction, edge and boundary costs, polar derivative scales, full-square synthesis, and the principal-only logarithmic loss accounting. A1 checked the LPZ conjectural range and normalization, explicit formula, all-height obstruction, cofactor multiplicities and both global moment exponents against the stated hypotheses. Signed: sun_r31_a1 and sun_r31_a2.

**Milestone 50/100 (+0).** A1 leaves the top denominator strip even under #003. A2 has sufficient conditions, not their proofs. Neither argument resolves every start.
