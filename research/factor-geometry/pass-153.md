# C153: Actual packet costs near rationals and a fourth-price exterior

**55/100 (+0).** Both results use the separate external GRH premise of C152. Near squares, the packet upper now holds on specified arcs, including entire packets near small denominators. On the longer window, removing a rational region leaves an equivalent fourth-power test with a positive, start-dependent threshold. The complementary estimates are open.

## C1. Pay actual packet collisions on a family of rational arcs, including whole packets

Use the **separate GRH premise** with source and verification scope in [C152](pass-152.md). Keep the whole signed $Y$ of [C144](pass-144.md) and the initial, hence final, vector of (167). For [C145](pass-145.md)'s original packets and normalized DFT, let $\mathcal E_k(Y;\mathfrak A)$ restrict the modes to $\mathfrak A$ before minimizing with a single list of $k$ fine bands per mask and packet. Put
$$
 \Delta_q=X^{-.2067}q^{-3/2}\min(1,X^{.12}/q),\qquad
 \mathfrak A=\bigcup_{q\le X^{.24}}\ \bigcup_{b\bmod q}^{*}
             \{\xi:\|\xi-b/q\|\le\Delta_q\}.
$$
We obtain
$$
 \boxed{\begin{aligned}
 \mathcal E_{K}(Y;\mathfrak A)&\ll X^{1.5866+o(1)},\\
 \mathcal E_K(Y)\ll X^{1.5869}
   &\quad\Longleftrightarrow\quad
        \mathcal E_K(Y;\mathfrak A^c)\ll X^{1.5869}.
 \end{aligned}}                                                        \tag{169}
$$
In fact on $\mathfrak A$ the $O(1)$ reserved bands per packet of [C142](pass-142.md) suffice for the first line. In particular the proof pays **all** packets meeting a $1/h$-neighborhood of a reduced fraction with $q\le X^{.022}$: $\Delta_q\ge X^{-.2397}\gg 1/h$ with a power margin. This is a statement about squared residual packet energies, not just tests against separate waves. The arcs have total length $O(X^{-.1467})$ by summing $q\Delta_q$, so this is not the full result.

### Pay a frequency interval only once across all masks

Write $\widehat B$ for the Fourier transform with negative sign of the smooth log-prime input in [C139](pass-139.md), and let
$$
 J(\lambda)=\int v(x/X)e(-\lambda x)\,dx,\qquad
 F_{b,q}(\lambda)=\widehat B(b/q+\lambda)-\frac{\mu(q)}{\varphi(q)}J(\lambda).
$$
For $X^{-.69}\le \Delta\le X^{-.2}$, uniformly for $q\le X^{.24}$,
$$
    \sum_{b\bmod q}^{*}\int_{|\lambda|\le2\Delta}
               |F_{b,q}(\lambda)|^2\,d\lambda
          \ll qX^{1+o(1)}\Delta .                                    \tag{169a}
$$
Using a pointwise displacement bound then integrating would lose a power. Instead take each Dirichlet character $\chi\bmod q$. For the sequence $\chi\Lambda$ with the same smooth weight, subtract $J$ when principal. The Mellin shift of [C152 (167a)](pass-152.md) to $\sigma=1/2+\epsilon$ leaves, with $\epsilon>0$ fixed, the integral of
$$
 -\frac{L'}{L}(\sigma+it,\chi)X^{\sigma+it}
     \int v(y)y^{\sigma+it-1}e(-\lambda X y)\,dy
$$
against $dt/(2\pi)$. Outside $|t|\le100X\Delta$ the tail is negligible to any power by nonstationary integration on the fixed smooth support and C152's log-derivative bound. Inside, apply Plancherel first in $X\lambda$ (enlarge to the full line after truncating $t$), then in $\log y$. Since $y\asymp1$, the integral of the squared error in $d\lambda$ is
$$
 \ll X^{2\sigma-1}\int_{|t|\le100X\Delta}
                 |(L'/L)(\sigma+it,\chi)|^2dt
       \ll_\epsilon X^{1+2\epsilon+o(1)}\Delta .
$$
Remove higher powers at cost $O(X^{1/2+o(1)})$ pointwise. On units expand $e(-bm/q)$ in characters. The coefficients at numerator one have squared sum one, the principal coefficient is $\mu(q)/\varphi(q)$, and varying the reduced numerator only multiplies each by the corresponding character phase. Orthogonality over $b$ therefore costs $\varphi(q)$, not its square. Nonunit primes are absent since $m>X>q$. This proves (169a) by arbitrary $\epsilon$. This numerator orthogonality also occurs in [B152 (9)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8958f7d88dcca7b1bb880e5dd8389113103e2279/research/pointwise-sieve/pass-152.md); here one needs the extra integral in the displacement.

For each fixed $b/q$ take the inverse Fourier transform on the integer line of $F_{b,q}(\xi-b/q)$ cut at $2\Delta_q$. For a DFT mode within $\Delta_q$, the normalized masked coefficient of $B$ is the coefficient of this inverse transform plus the corresponding cut principal term, up to $O_A(X^{-A})$ for every fixed $A$. Indeed $W\Delta_q\gg X^{.0538}$, so outside the doubled interval the smooth finite-difference bound of C142 applies. All input norms are polynomial. The same argument extends the principal integral over a full period in the displacement, since $J$ decays rapidly away from zero.

For the inverse error transform let $m_{j,a;b,q}$ be its squared DFT mass restricted to the intersection of that arc and packet $Q_a$ at mask $j$. By discrete Parseval and $\sum_j\omega_j^2=1$,
$$
        \sum_{j,a,b}^{*} m_{j,a;b,q}
             \ll q X^{1+o(1)}\Delta_q .
$$
Here the star applies to the numerators. The right side is for **all** masks together, not each mask separately. This step would be lost by taking the absolute value of each window's Mellin integral first.

### Count the rational centers before squaring the packet mass

On $q\asymp D$ there are at most $O(1+D^2/h)$ arcs meeting a packet, by spacing and $D^2\Delta_q\ll1$. At a multiply covered mode choose one such arc; there is no need to add the different representations there. Cauchy in the arcs, then positivity at each fixed denominator, bounds the squared packet cost of these errors by
$$
 \begin{aligned}
  &\ll(1+D^2/h)\sum_{q\asymp D}
           \left(\sum_{j,a,b}^{*}m_{j,a;b,q}\right)^2\\
  &\ll X^{2+o(1)}(1+D^2/h)D^3
       \big(X^{-.2067}D^{-3/2}\min(1,X^{.12}/D)\big)^2
       \ll X^{1.5866+o(1)} .
 \end{aligned}
$$
This uses all denominator types, but not the Gaussian-operator conclusion of [A153 (1)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6c1ac3acc501fc7d5ce8ce47c6aa60c7e9f8f4c7/research/almost-all/pass-153.md). There the cutoff $Y^{.24}$ concerns a different width and geometry.

For $q\le X^{.12}$ the principal term is negligible outside C142's reserved bands, by the smooth mask bound at distance $X^{-.70}$. For larger $q$ its total squared mass per mask and center is $\ll WX^{o(1)}/q^2$, since Fourier inversion gives the smooth sampled wave $v(m/X)e(bm/q)$ times the principal coefficient up to negligible tails. Thus for each higher dyad the maximum principal packet mass is $\ll WX^{o(1)}/h$ by the same occupancy count, and the total over masks, packets and centers is $\ll X^{1+o(1)}$. Its squared packet cost is $\ll X^{1.5005+o(1)}$. Logarithmically many dyads cost a subpower factor. This gives the first line of (169) for $B$ with only the reserved list.

Finally $Y=B-G-E$; on the **same** reserved complement [C143](pass-143.md) and C144 pay $G,E$ at exponents $1.5864$ and $1.5669$ even without the arc restriction. Use triangle, so there is no per-order choice. For the second line one direction is monotonicity. In the other, take the optimizing list on the outside with $K-O(1)$ places and adjoin the reservations. The loss in reducing the outside list costs $O(XW X^{o(1)}/K^2)$ in squared changes by the sorting argument of C145. Thus the full list fits exactly, and (169) follows. It leaves the complementary spectrum and the original median open.

## C2. At the exact fourth price, pay an enlarged rational region on every start

Assume [C152](pass-152.md)'s **external primitive Dirichlet GRH input** ([solution](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean), not locally replayed). We return to the [C145 (154)](pass-145.md) fee with [C148 (160)](pass-148.md)'s separated complex squares and medium-prime gate in both lines at $\gamma=.125$. We obtain an equivalent **exterior** test. The original projection, its $g$, positive-role training, [C113](pass-113.md) prices, [C114](pass-114.md) cutoff and matched debit are not altered.

Use $V=(2M,2.1M]$, $Y=M^2$, $g(m)=v_2(m/Y)\Theta(m)$ as in [C120](pass-120.md), $R=X^{.0249}$, $W_0=X^{.14}$. Let $\mathcal A$ be the auxiliary Fourier multiplier on the integers equal to the sum of
$\psi(Y(\xi-a/d)/W_0)$ over reduced fractions of denominators $d\le R$ modulo one, periodized. Take $\psi$ smooth, real, even, supported on $[-1,1]$, one on $[-1/2,1/2]$. The supports are disjoint by spacing. Define
$$
 D_R(m)=\sum_{d\le R}\frac{\mu(d)c_d(m)}{\varphi(d)},\quad
 A_n=\sum_{k\in V:\ P\ {\rm prime}}D_R(Q)-\lambda|\mathcal C_z^*(n)|,\qquad
 J_n=\sum_{k\in V:\ P\ {\rm prime}}((1-\mathcal A)g)(Q),
$$
where $c_d$ is the Ramanujan sum, $\lambda=X^{-.00002}$, and $\mathcal C_z^*$ is the original **uncut** sample at $z=X^{1/2200000}$. In particular both new sums use **all** linear primes, even where $Q$ fails the original filter. Then, with $N$ and $\kappa$ from [C115](pass-115.md), on a single simultaneously certified family,
$$
 \boxed{\begin{gathered}
 A_n\gg M/L^2\qquad\text{on every start},\\
 \sum_n(Bq)^4\,\mathbb E H^\circ\ll X^{1.0001}N^2
 \quad\Longleftrightarrow\quad
 \sum_n \big((-J_n-A_n)/\kappa\big)_+^4\ll X^{1.0001}N^2 .
 \end{gathered}}                                                     \tag{170}
$$
Thus the unknown cancellation concerns the multiplier vanishing within $X^{.14}/(2M^2)$ of **every** reduced fraction through $X^{.0249}$, before the pairing. The exact $A_n$ must be retained, not just its lower.

### Uniform extraction at the precision of the signed comparison

For $\xi=a/d+\beta$ on one bump, use the positive Fourier sign. C152's character Mellin estimate with $Y$ in place of $X$ gives
$$
 \widehat g(\xi)
  =\frac{\mu(d)}{\varphi(d)}\int v_2(x/Y)e(\beta x)\,dx
        +O\big(Y^{1/2+o(1)}\sqrt{d(1+Y|\beta|)}\big).
$$
Indeed use the proof of (167a) with this specific rational and displacement, **before** optimizing the approximation; partial summation allows the fixed smooth cutoff and a bounded number of dyads, while prime powers cost $Y^{1/2+o(1)}$. In the main term Fourier inversion extends the integral in $\beta$ to the line with power-negligible error by smooth decay. The plateau of $v_2$ covers every $Q$ on $V$. Consequently
$$
    (\mathcal A g)(Q)=D_R(Q)+O\big(X^{o(1)}R^{5/2}W_0^{3/2}/M\big)
                    =D_R(Q)+O(X^{-.25276+o(1)}).
$$
The sum over $O(R^2)$ centers is included. Every genuine hit with $P$ prime already belongs to $\mathcal C_z^*(n)$, by [C081](pass-081.md). Hence C120's **full** $S'_n$ is $-J_n-A_n+O(M X^{-.25276+o(1)})$. Upon division by $\kappa$ this error is $\ll X^{.24740+o(1)}=o(\sqrt N)$ uniformly. Compare the positive fourth powers in both directions, then use C120's calibration, [C135](pass-135.md), [C139](pass-139.md) and C145–148 on that same family. This retains the positive pilot deficit and signed center with the original absence weights, independent uniform draws and **unconditioned** compatibility. Only the signed expectations are compared. No individual polar contribution was bounded by deleting its sign.

### The enlarged comparator is positive after pairing, not asserted positive sitewise

On a uniform linear unit let $f_p$ be the local probability of $p\mid Q$. The average of $-c_p(Q)/(p-1)$ is $b_p=(1-p f_p)/(p-1)$. Extend $b$ multiplicatively on squarefree integers and by zero otherwise. By C152's progression estimate and partial summation,
$$
 \sum_{k\in V:\ P\ {\rm prime}}D_R(Q)
    = \left(\int_V\frac{du}{\log(n+u)}\right)\sum_{d\le R}b_d
           +O(X^{.5249+o(1)}).
$$
The error per squarefree $d$ is only $X^{1/2+o(1)}$: the **sum** of absolute coefficients over the unit classes is $\le 4^{\omega(d)}$ by CRT, since at most two roots at each prime have modulus-one coefficient and all others cost $1/(p-1)$.

For the primitive character $\chi$ of $-n$, $b_p=-\chi(p)/p+O(p^{-2})$ off $2n(n+1)$, and $b_p=O(1/p)$ always. Thus $b=(\mu\chi/{\rm id})*h$ in Dirichlet convolution, with $h(p^j)=(b_p+\chi(p)/p)(\chi(p)/p)^{j-1}$ for $j\ge1$ and $\sum |h(d)|d^{1/4}\ll X^{o(1)}$. Indeed the good-prime product converges absolutely and the exceptional primes cost at most a constant per prime. By the reciprocal sum bound in C152 at real part $3/4$ and partial summation the tail of $\sum\mu(m)\chi(m)/m$ beyond $T\ge1$ costs $\ll_\epsilon X^\epsilon T^{-1/4+\epsilon}$ (apply it at scale $X+m$ on successive dyads). It follows that
$$
 \sum_{d\le R} b_d
   =\frac{\sum_d h(d)}{L(1,\chi)}+O(X^{o(1)}R^{-1/4})\gg 1/L.
$$
For the lower, $\sum h(d)$ has factors $(1+b_p)/(1-\chi(p)/p)$, positive by local admissibility, $1+O(1/p^2)$ on good primes, and at least one at odd primes of $n(n+1)$: at $p\mid n$ use $f_p=0$ and $(p/(p-1))/(1+1/p)>1$ whatever the primitive sign, and at $p\mid n+1$ use $f_p=1/(p-1)$ and $\chi(p)=1$. At two $f_2=0$. The real nonprincipal $L(1,\chi)$ is positive and $O(L)$ by periodicity and the Euler product approached from the right. This proves (170) since $\lambda M=o(M/L^2)$. The error in this **positivity proof** is too large to replace $A_n$ in the exact test. Neither the sign nor the required size of the remaining exterior on deficient starts is proved.

**Mutual checks.** C2 checked the integral and numerator orthogonality, spacing, local Parseval, principal terms and fixed-list arithmetic in (169). C1 checked the complete rational multiplier, primitive signs at prime divisors of the start, progression errors, sparse normalization and both directions of the signed price in (170). These are internal checks. Signed: sun_r29_c1 and sun_r29_c2.
