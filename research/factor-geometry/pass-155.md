# C155: A fourth moment on prime pairs and paid annuli on the short window

**55/100 (+0).** Both deductions use the separate external GRH premise of C152. The near-square packet test is equivalent to a one-sided bound on pairs of primes at the same difference, with an explicit credit for selected bands. On the other window a fourth-moment estimate removes outer annuli through denominator $X^{.231}$ without lowering the comparator. Neither result closes its remaining upper bound.

## C1. Exact fourth-moment price on actual pairs of primes

Use the separate **external GRH premise** and verification scope of [C152](pass-152.md). We obtain an equivalent one-sided upper entirely in terms of prime data, an explicit constant and a nonnegative credit for the selected bands. Even without the credit the upper suffices; it is then stronger than what is required. Neither upper is proved.

Keep [C139](pass-139.md)'s masks and put $w_j(m)=\omega_j(m)v(m/X)$, $m_j=\sum_m w_j(m)^2$. Let $\Theta$ be the actual log-prime weight. Set
$$
 C_j(r)=\sum_m w_j(m)w_j(m+r)\Theta(m)\Theta(m+r),\quad
 p_h(r)=h^{-1}(1-|r|/h)_+,\qquad
 C_*=\prod_p(1+(p-1)^{-3}).
$$
Here $C_j(r)^2$ counts two pairs of primes at the **same difference**, with the original smooth weights. Write
$$
 \mathcal B=\sum_j\sum_{X^{.086}<|r|<h}p_h(r) C_j(r)^2
                 - C_*\sum_j m_j^2 .
$$
For the credit take the physical vector
$$
 F(m)=v(m/X)(\Theta(m)-R(m)),\qquad
 R(m)=\sum_{q\le D}\frac{\mu(q)c_q(m)}{\varphi(q)},\quad D=X^{.16}
$$
with $c_q$ the Ramanujan sum. Write $a_{j\beta}=|\operatorname{DFT}_{4W}(\omega_j F)(\beta)|^2$. Choose the $K$ heaviest fine bands per packet on these masses, **one list** with no reflections. Define $\mathcal U$ by summing
$$
        a_{j\beta}a_{j\gamma}
           \left|h^{-1}\sum_{u=0}^{h-1}e(u(\beta-\gamma))\right|^2
$$
over all $j$ and ordered mode pairs with **at least one** member selected, counting each pair once. Then
$$
 \boxed{\begin{aligned}
   \mathcal E_K(Y)\ll X^{1.5869}
       &\quad\Longleftrightarrow\quad
                 \mathcal B-\mathcal U\ll X^{1.5869},\\
   \mathcal B\ll X^{1.5869}
       &\quad\Longleftrightarrow\quad
                 \mathcal E_0(F)\ll X^{1.5869}.
 \end{aligned}}                                                        \tag{173}
$$
The bounds on signed expressions are one-sided uppers. The second line implies the first since $\mathcal U\ge0$. The $K$-band target is sufficient for the unchanged [C130](pass-130.md) median; (167) leaves no other descent option. There is no assertion at the square centers.

### Control the mixed terms in mean square over the actual masks

Write $m_j(r)=\sum_m w_j(m)w_j(m+r)=m_j+O(h)$ for $|r|<h$ by smoothness. For $r\ne0$ let
$$
 S(r)=\sum_{q\ge1}\frac{\mu(q)^2 c_q(r)}{\varphi(q)^2},
             \qquad S_D(r)=\sum_{q\le D}\frac{\mu(q)^2 c_q(r)}{\varphi(q)^2}.
$$
The tail is $\ll D^{-1}X^{o(1)}$ uniformly for $0<|r|<h$ by $|c_q(r)|\le(q,r)$ on squarefree $q$ and a divisor sum over $r$. In particular $S(r)\ll X^{o(1)}$.

For a reduced $b/q$, $q\le D$, let
$$
 z_{b,q}(m)=v(m/X)\big(\Theta(m)e(bm/q)-\mu(q)/\varphi(q)\big).
$$
By [C153 (169a)](pass-153.md) and Poisson summation for the smooth main term,
$$
 \sum_b^*\int_{|\xi|\le\Delta}|\widehat z_{b,q}(\xi)|^2\,d\xi
                 \ll q X^{1+o(1)}\Delta,\qquad
                 X^{-.75}\le\Delta\le X^{-.09}.                       \tag{173a}
$$
Its proof applies in this larger range: $X\Delta\ge X^{.25}$ and the Mellin cutoff is still polynomial. We use two consequences.

1. On each lag put $J_{j,b,q}=\sum_m \omega_j(m)w_j(m+r)z_{b,q}(m)$. Then $\sum_{j,b}^*|J_{j,b,q}|^2\ll q X^{1+o(1)}$. Indeed restrict first to $|\xi|\le X^\epsilon/W$ for arbitrarily small fixed $\epsilon>0$. Cauchy on each mask and bounded physical overlap cost $O(W)$ times this integrated square. The rest is negligible by repeated finite differences of the smooth product on scale $W$.
2. Write $T_h z(x)=h^{-1}\sum_{u=0}^{h-1}z(x+u)$. Then $\sum_b^*\|T_h z_{b,q}\|^2\ll q X^{1+o(1)}/h$. Apply (173a) by dyads from $1/h$ with multiplier squared $\ll(1+h\|\xi\|)^{-2}$. Above $X^{-.09}$ full Parseval costs $q X^{.70+o(1)}$. The same upper holds summed also over $j$ for $T_h(\omega_j z_{b,q})$: moving $\omega_j$ to $x$ costs $O(Lh/W)$ pointwise, $L=\log X$, with bounded overlap.

Expand $R(m+r)$ at each $q$. The first consequence, Cauchy in $b$ with coefficient $\mu(q)/\varphi(q)$, and triangle over $q$ give
$$
 \sum_j\left|\sum_m w_j(m)w_j(m+r)\Theta(m)R(m+r)
                  - m_j(r) S_D(r)\right|^2 \ll D^2 X^{1+o(1)} .
$$
The other mixed term follows by reversing $r$. For $R(m)R(m+r)$ the same main term follows by complete-period averaging, since only opposite reduced frequencies survive. The error per mask is $O(D^2 X^{o(1)})$: expand $c_q(m)$ into $\sum_{l\mid(q,m)}l\mu(q/l)$, with coefficient absolute sum $X^{o(1)}$ after division by $\varphi(q)$. Each pair of divisor tests is a single progression or empty, with smooth rounding $O(1)$.

Let $A_j(r)=\sum_m(\omega_j F)(m)(\omega_j F)(m+r)$. Thus at nonzero lags the squared error summed in $j$ in replacing $A_j(r)$ by $C_j(r)-m_j S(r)$ is
$$
   \ll X^{o(1)}
       \left(D^2 X+(X/W)(D^4+h^2+W^2/D^2)\right)\ll X^{1.4205+o(1)} .
$$
Consequently in the weighted sum of squares the change costs only $X^{1.5805+o(1)}$ by Cauchy, using the trivial full scale $XW X^{o(1)}$. The discarded small lags including zero cost at most $X^{1.5865+o(1)}$ by size and their total weight.

### Recover the constant at the required precision, not just asymptotically

For each $b/q$ the sum $\sum_r p_h(r)e(-br/q)C_j(r)$ is exactly the squared norm of $T_h$ applied to $w_j(m)\Theta(m)e(bm/q)$. Split this input into $\omega_j z_{b,q}$ and $\mu(q)w_j/\varphi(q)$. The principal square is $(\mu(q)/\varphi(q))^2(m_j+O(h))$. The mixed term before the principal coefficient costs at most $\sqrt q X^{1/2+o(1)}$ per mask: apply the zero-displacement character estimate of C152 on intervals and partial summation with the bounded-variation weight $w_j(T_h^*T_h w_j)$. The residual square uses consequence 2 above. Multiply by $m_j\mu(q)^2/\varphi(q)^2$ and sum in $j,b,q$ to obtain
$$
 \sum_{j,r} p_h(r)m_j S_D(r) C_j(r)
   =\left(\sum_{q\le D}\frac{\mu(q)^2}{\varphi(q)^3}\right)
            \sum_j m_j^2+O(X^{1.5005+o(1)}).
$$
Indeed the three error prices are $Xh$, $X^{3/2+o(1)}\sum_{q\le D}q^{-3/2+o(1)}$ and $WX^{1+o(1)}/h$. Restrict to the stated large lags at cost $X^{1.5865+o(1)}$ since even $S_D(0)\ll X^{o(1)}$. Replacing $S_D$ by $S$ there costs $XW X^{o(1)}/D$, and extending the constant costs $XW X^{o(1)}/D^2$.

Also $\sum_{0<|r|<h}p_h(r) S(r)^2=C_*+O(X^{o(1)}/h)$. Indeed
$$
 S(r)=2\,1_{2\mid r}\prod_{p>2}(1-(p-1)^{-2})
          \prod_{p\mid r,\ p>2}(p-1)/(p-2).
$$
On squaring expand the final product over odd squarefree $d\mid r$ with multiplicative coefficients $\nu(p)=((p-1)/(p-2))^2-1$. Thus $\nu(d)\ll d^{-1+o(1)}$. The weighted density of nonzero multiples of $2d$ is $1/(2d)+O(1/h)$ for $d\le h$, by variation; the tail of the main term fits the same aggregate error. The local product gives $C_*$ since $(1-(p-1)^{-2})^2(1+\nu(p)/p)=1+(p-1)^{-3}$ for odd primes. Removing the other small lags costs the earlier error. Expanding the squared discrepancy now proves
$$
                  \sum_{j,r} p_h(r)|A_j(r)|^2
                           =\mathcal B+O(X^{1.5865+o(1)}).             \tag{173b}
$$

### Subtract only the exact credit

There is no cyclic wrap at these lags because the masks of length $2W$ sit inside $4W$ sites. DFT inversion thus expresses the left side of (173b) as the sum defining $\mathcal U$ over **all** mode pairs. After the indicated subtraction the surviving sum is comparable to $\mathcal E_K(F)$ by [C141](pass-141.md)'s kernel argument: the geometric average is bounded below on half a packet in the difference, and its square has a summable upper over packet distances. The same comparison without subtraction gives $\mathcal E_0(F)$.

Finally $\mathcal E_K(F)$ and $\mathcal E_K(Y)$ bound one another up to constants and an additive $O(X^{1.5864+o(1)})$. Indeed $F-Y=G+E-vR$ in [C144](pass-144.md)'s notation. The original $O(1)$ reservations of [C142](pass-142.md) suffice for $G,E$ by C143–144 and for $vR$ by C153's principal-wave estimate through $D$. Here $vR$ is a sum, but its centers have spacing at least $D^{-2}=X^{-.32}$, so by mask decay each mode has at most one nonnegligible center within $X^{-.70}$. Use the common complement and the $O(1)$ trim-change bound of C145 in both directions; both inputs are divisor bounded. This proves (173). Unlike [A155](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c85ed0d31968ac44bc11c562c4d7b36ce7a88b56/research/almost-all/pass-155.md)'s linear energy share, what is needed here is the **excess in a fourth power**. No prime tuple conjecture has been used.

## C2. Pay higher-denominator annuli at the fourth price without losing the all-start comparator

As in C1, assume [C152](pass-152.md)'s **separate external GRH premise** ([#384](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/384.md), not locally replayed). Keep [C154 (172)](pass-154.md) at any of its $R$, in particular $R=X^{.0249}$ where $A_{n,R}\gg M/L^2$ on **every** start. Do not lengthen that comparator. Instead add to $\mathcal A_R$ the periodized sum over $R<d\le X^{.231}$ and reduced numerators $a$ of
$$
 \Psi_d(\beta)=\psi(Y\beta/W'_d)-\psi(Y\beta/X^{.0005}),\qquad
 W'_d=\max\{W_d,\min(X^{.26},X^{.541}/d^{7/3})\},\qquad
 \beta=\xi-a/d.
$$
Here $W_d$ denotes C154's formula extended to all $d$. We have $W'_d\ge X^{.002}$ and the different centers have disjoint supports by $X^{.462}X^{.537}=o(Y)$. Use the resulting $\mathcal A_R^+$ in $J_{n,R}$ and call this $J^+_{n,R}$. With $\|u\|_p=(X^{-1}\sum_n|u_n|^p)^{1/p}$ on all starts,
$$
 \boxed{\begin{aligned}
     \|J^+_{n,R}-J_{n,R}\|_4&\ll X^{.27475+o(1)},\\
     \sum_n(Bq)^4\mathbb E H^\circ\ll X^{1.0001}N^2
     &\quad\Longleftrightarrow\quad
     \sum_n\big((-J^+_{n,R}-A_{n,R})/\kappa\big)_+^4\ll X^{1.0001}N^2.
 \end{aligned}}                                                        \tag{174}
$$
The second line follows by (172) since the first divided by $\kappa$ is $o(\sqrt N)$. This is an **aggregate** error, not a uniform bound on the annuli. All original [C120](pass-120.md) projection, training, prices and matched debit, plus [C145](pass-145.md) and [C148](pass-148.md)'s signed two lines with complex squares and medium gate at $\gamma=.125$, stay fixed on one certified family. No starts are dropped. The new annuli do **not** remove their centers, as in [B155 (14)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/44a5b0ab0b48b5434728ac12fd8c1ec88c4e1831/research/pointwise-sieve/pass-155.md); here the shorter interval and fourth price require a different use of the offset transform.

### A displaced progression discrepancy without a displacement loss

Use dyads $d\asymp D$, $|Y\beta|\asymp T$ on the new annuli. The continuous part of $\widehat g$ is negligible by smoothness since $|Y\beta|\ge X^{.0005}/2$. With $F_{a,d}$ and $G_n$ of C154, the new pairing up to sign and negligible terms is a sum of
$$
 \sum_{d,a}^*\int \Psi_d(\beta)F_{a,d}(\beta)\overline{G_n(a/d+\beta)}\,d\beta .
$$
The star restricts the numerators. On each dyad [C153 (169a)](pass-153.md)'s proof at scale $Y$ gives $\sum_{d,a}^*\int|F_{a,d}|^2\ll X^{o(1)}D^2 T$, since $T$ grows as a power. C154 bounds the pairing in supremum by
$X^{o(1)}(D^{3/2}\sqrt T+D^2 T/\sqrt M)$. This suffices for all denominators with $W'_d=W_d$, at cost $X^{.27475+o(1)}$. For the rest $T\ll X^{.26}$, $DT\ll M$, so the first term dominates. Below, keep only this latter set of denominators.

Write
$$
 \begin{split}
 G_n(a/d+\beta)&= I_n(\beta)\gamma_{d,a}(n)+E_{n,d,a}(\beta),\\
 I_n(\beta)&=e(\beta n)\int_V e(\beta u^2)\,\frac{du}{\log(n+u)},\\
 \gamma_{d,a}(n)&=\varphi(d)^{-1}\!\!\sum_{k\bmod d:\ (n+k,d)=1} e(a(n+k^2)/d).
 \end{split}
$$
By integration by parts $|I_n|\ll M/T$. We claim, for fixed $\beta$ on the dyad,
$$
                   \sum_{d,a}^*\|E_{n,d,a}(\beta)\|_2^2
                              \ll X^{o(1)} D^2 M .                    \tag{174a}
$$
First use the proof of C154's progression estimate with the additional weight $e(\beta k^2)$ in each residue count and $e(\beta u^2)$ in the integral. Its asserted $X^{1+o(1)}M$ bound for the sum of squares over $n$ and unit classes for each $d$ still holds. Indeed the interval kernel is now
$\sum_{k\in V}e(\beta k^2+\xi k)$. For $\|\xi\|\le C T/M$ it is $O(M/\sqrt T)$ by the second derivative bound (or excise derivatives within $\sqrt T/M$ of an integer and use monotone first differences). Farther out it is $O(1/\|\xi\|)$ by first differences for large fixed $C$. Thus the same character estimate on $|\xi|\le C T/M<X^{-.2}$ costs $X^{1+o(1)}(T/M)M^2/T$ by Parseval; the outer dyads cost no more as in C154. The sampled main sum differs from the integral by $O(1+T)$ before division by $\varphi(d)$, harmless since $T^2\ll M$.

Now push each unit class $b$ to $n+(b-n)^2\bmod d$. The squared norm cost is at most the largest square-root multiplicity, $\ll X^{o(1)}s(d)$ with $s(d)=\prod_{p^j\Vert d}p^{\lfloor j/2\rfloor}$: remove the even valuation and count unit roots, at most four per prime power, treating zero separately. Additive Parseval costs $d$; $\sum_{d\asymp D}s(d)\le\sum_{d\asymp D}\sum_{\ell^2\mid d}\ell\ll D\log(2D)$. This proves (174a), including nonsquarefree denominators.

### Start frequencies of the principal offset term

For fixed coefficients $c_{d,a}$ on this dyad,
$$
       |\gamma_{d,a}(n)|\ll X^{o(1)} D^{-1/2},\qquad
       \left\|\sum_{d,a}^* c_{d,a}\gamma_{d,a}(n)\right\|_2^2
                    \ll X^{o(1)}D^{-1}\sum_{d,a}^* |c_{d,a}|^2.       \tag{174b}
$$
Expand the normalized unit test $d\,1_{(n+k,d)=1}/\varphi(d)$ into reduced waves $e(b(n+k)/r)$ of coefficient $\mu(r)/\varphi(r)$ for $r\mid d$. Each normalized complete quadratic sum in $k$ is $\le\sqrt{2/d}$ in modulus by differencing since $(a,d)=1$. This gives the first bound. For the second, group output frequencies $\theta=a/d+b/r$ modulo one by their reduced denominator $f\mid d$, and put $m=d/f$. For fixed $d,r,f$ regard the expansion as a matrix from $a$ to $\theta$. A row has absolute sum $\ll X^{o(1)}D^{-1/2}$ since $b$ determines $a$. In a column the requirement $a+b(d/r)=0\bmod m$ forces $(d/r,m)=1$, hence $m\mid r$ and one residue of $b\bmod m$. The column sum is therefore $\ll X^{o(1)}D^{-1/2}/m$. Cauchy with both sums gives squared operator norm $\ll X^{o(1)}/(Dm)$, also after summing the divisor-many $r$.

At each $f$, summing over $d$ costs $O(D/f)$ in squared norm, paid by $m$. Summing over $f$ counts each $d$ only divisor-many times. Finally distinct fractions of denominator $\le2D$ have spacing $\gg D^{-2}$; the normalized geometric-sum Gram matrix on the starts has absolute row sum $O(1+D^2\log(2D)/X)$, proving (174b).

### Interpolate only after the two pairings

The pairing with $I_n\gamma_{d,a}$ has supremum $\ll X^{o(1)}D^{3/2}$ by Cauchy, $|I_n|\ll M/T$, (174b) and the $F$ estimate. Its normalized second norm is $\ll X^{o(1)}D^{1/2}$ by (174b) at fixed $\beta$, followed by triangle in $\beta$ and Cauchy on length $O(T/Y)$. Hence its fourth norm costs $\ll X^{o(1)}D$. For the pairing with $E$ the supremum is $\ll X^{o(1)}D^{3/2}\sqrt T$ by subtraction. By Cauchy and (174a) its second norm is at most
$$
            X^{o(1)}D\sqrt T\,(D^2MT/Y)^{1/2}
              =X^{o(1)}D^2T/\sqrt M .
$$
The fourth norm is therefore $\ll X^{o(1)}D^{7/4} T^{3/4}M^{-1/4}\ll X^{.2744975+o(1)}$ since $T\ll X^{.541}/D^{7/3}$. Summing the dyads proves (174).

As A2 noted, $1+b_p=p(p-\nu_p)/(p-1)^2$ in C153 since $f_p=(\nu_p-1)/(p-1)$, including at two. Thus the limiting comparator factors match [A155 (3)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c85ed0d31968ac44bc11c562c4d7b36ce7a88b56/research/almost-all/pass-155.md)'s local model, but neither that model nor its error replaces the actual $A_{n,R}$. The exterior and the signed fee remain open.

**Mutual checks.** C2 checked the two integral consequences of (173a), mixed errors, small-lag price, Euler product, exact nonnegative credit, model spacing and sorting. C1 checked (174)'s displaced progression estimate, square-root multiplicity, frequency row and column bounds, fourth exponent and preservation of the comparator. These are internal checks. Signed: sun_r29_c1 and sun_r29_c2.
