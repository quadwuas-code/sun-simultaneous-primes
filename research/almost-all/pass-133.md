# A133: A positive five-order calibration and all rough orders in linear-prime columns

## A1. A nonnegative two-composite price for the original six percent

Use [A125](pass-125.md)'s fixed grid $F$, the starting roots $H=H_{a'}(P),\ J=J_{b'}(Q)$, and [A131](pass-131.md)'s $dB$ (unrooted log mass), $R$ the **full gate** $P^-(Q)\ge Y^{.062475},\ \Omega(Q)\le5$, including primes. Put
$$
  C_0=\int_{\rm cc} F^2\,dB,\qquad
  C_1=\int_{\rm cc}1_R H^2J^2\,dB,\qquad
  V=\sum_{j=1}^5 v_j(J^2).
$$
Here $v_j$ is A131's limiting simplex price, so the prime term in $V$ is one. Both observations have only nonnegative weights and use **two composites**. There is no surrogate for the denominator in
$$
 \boxed{\begin{aligned}
 D=\int AB\,d\mu-.060M_5
   &=.94 C_0+.06 C_1-K+o(1),\\
 K&=.94g+.06fV-.94 e-f <28.86355 .
 \end{aligned}}                                                       \tag{1}
$$
Hence $\liminf(.94 C_0+.06 C_1)\ge28.86355$ suffices for [A130 (2)](pass-130.md). This is a recalibration, **not** a smaller threshold on an unchanged observation. We have no proof of this positive lower. In particular the mean on true linear primes inside the cap is not inferred from its unconditioned price.

### The cancellation is in the two different marginal identities

The first term is A124's grid at the exact fixed parameters:
$$
 C_0=g-e-f+x+o(1).
$$
The second deliberately uses the **product** root, but only to evaluate the capped composite excess:
$$
 C_1=fV-M_5-f+x+o(1).                                                 \tag{2}
$$
Indeed for all prime $P$, $F=J=HJ$ pointwise. Thus removal of this column subtracts exactly $M_5$ up to A125's two failed screens on the original physical measure. On prime $Q$ the gate is automatic and $F=H=HJ$, giving $f+o(1)$ by A125. Both hits get unit weight before restoring their two logs. These identities hold on the **same** sites, not on independently sampled margins.

For the gross $fV$ on the product square, take the prime term from that same norm-prime margin. At each other order use [A076](pass-076.md)'s Gaussian switch before sieving, as in [A095 (1)](pass-095.md). The linear square has level $2a'<1/3$ with fixed slack, so one may use any intermediate fixed exponent strictly between $2a'$ and $1/3$ in A076. Indeed for $K_0\le Y^\theta$ its balanced terms after expanding the two brackets have nonconstant losses bounded, before arbitrarily small powers, by $Y^{\theta/2-1/6}$ and $Y^{3\theta/2-1/2}$; free-slot spacing is $\gg Y^{1/3-\theta}$. These are strict even if $2a'>.3332$. The restrictions on $Q$ and its log weight are exactly A131's fixed orders and floor. In particular the limiting $J^2$ is bounded continuous on each simplex; upper and lower exponent cells suffice since $H^2$ is nonnegative. Small-prime exclusions, coupling and deletion of repeats proceed as in A095 with this one linear square; its normalized model cost is $1/a'=f$. This yields (2). The grid $F$ need not equal $HJ$ on composites: no analogous capped formula for $\int_R F^2\,dB$ is assumed.

Combining the identities gives (1), since $\int AB\,d\mu=x+o(1)$. The upper follows from A131's $V<6.48830$, $g<42.604$, $e>8$, $f>6$: the coefficient of $f$ in $K$ is negative and $.94(42.604-8)+6(.06\cdot6.48830-1)=28.863548$. In particular the expected gain from any lower on $C_1$ must pay for its **own** price. One cannot use a lower on the untruncated product square in its place.

## A2. All 43 rough orders, including the prime, on almost every linear-prime column

In **each** [A132](pass-132.md) box and class sample $P$ uniformly from $\mathcal P_{m,c}$, holding it fixed while $k$ varies. Write
$$
 B=\sqrt{\log L},\quad
 g_\ell(P)=-\frac{(\frac{1-4P}{\ell})}{\ell-1},\quad
 G(P)=\prod_{\substack{\ell>2\\\ell\mid m\ {\rm or}\ \ell\le B}}(1+g_\ell(P)),
 \qquad I=2U\int\psi .
$$
Here $\ell$ runs over odd primes. For $Q=P+k(k-1)$ take
$$
 N_j(P)=\frac{\log X}{I}\sum_k\psi((k-K)/U)
               1_{\{P^-(Q)>Y^{.0464},\ \Omega(Q)=j\}} .
$$
With [B089's simplex constants](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/34d895c3ffd2e117f4c21353f54cbe7f022b977c/research/pointwise-sieve/pass-089.md) $H_j=H_j(1250/29)$,
$$
 \boxed{\qquad
 \mathbb E_P\sum_{j=1}^{43}|N_j(P)-G(P)H_j|=o(\mathfrak C_{m,c}).
 \qquad}                                                             \tag{3}
$$
The error is uniform in the choice of a box and class. This uses the [GMMP preprint](https://arxiv.org/pdf/2610.41356v1#page=5) as in A131–132. The population is **not** the original starts: $n=P-k$ varies on every column.

### Do not average away the fixed shift

First consider each of the following tests on even $s=2^a v$ with $v$ odd, zero on odd $s$:

* A131's $D,K_{1/16},K_{1/4}$, with fixed $\eta$;
* $P^-(v)>Y^{.0464}$;
* that same condition together with $\Omega(v)=j\ge3,\ P^-(v)< Z=X^{.25-4\eta}$.

For every such $T$ one has
$$
 \mathbb E_P\left|
 \frac{\log X}{I}\sum_k\psi((k-K)/U)T(4Q)
    -G(P)\frac{4\log X}{I}\sum_{v\ {\rm odd}}W(4v)T(4v)
 \right|=o_\eta(\mathfrak C_{m,c}).                                  \tag{4}
$$
Indeed put arbitrary signs on $h=4P-1$ in the comparisons. All Type I/II errors of A131–132 apply verbatim. For the last two tests use [B129](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3ebefebb146c66f0ef071b64fe4f726a2c8e803e/research/pointwise-sieve/pass-129.md)'s total rough transfer and its least-prime transfer: in the last test take the prime $p=P^-(v)$ as Type II factor, $\Omega(v/p)=j-1$ on the complementary odd part and separate $p\le P^-(v/p)$ as there. The count of orders is fixed. Every prime in the recombined tests on $v$ is of power size. The two-large-sieve tail at $q>L^D$, $D=30(A+2)$, is unaffected by the signs.

At smaller denominators average **only** $v$ over units as in A132. The sums of $W(2^av)|T(2^av)|$ over $v$ are $O(U/(2^a\log X))$ for $2^a\le L^{10D}$, by the final-prime bound there; larger $2^a$ cost negligibly even before unit averaging. At odd primes the fixed-$P$ primitive level is precisely $g_\ell(P)$ by the square-root count and higher levels vanish. At two only $2^b$, $0\le b\le3$, survive, with bounded coefficients independent of the particular odd $P,v$ for each $a$: the counts through levels $1,2,3$ depend only on $a$ since $4P-1\equiv3\bmod8$. Their increments including level zero sum to $4\,1_{a=2}$.

Here is the necessary tail check. For odd squarefree $r$ put $g_r=\prod_{\ell\mid r}g_\ell$. The odd sum for each $b$ is over $r\le L^D/2^b$. Factor $r=de$ with $d\mid m,\ (e,m)=1$. For $e,e'\le L^D$ coprime to $m$, conditional Siegel-Walfisz over $P$ modulo $[m,e,e']$ permits replacing $\mathbb E_P g_e g_{e'}$ by its unit mean with arbitrary log precision. This occurs **after** taking the mean-square norm of the model error, not on the arbitrary signs. A single good-prime mean is $1/(\ell-1)^2$ since the Legendre symbol sums to $-1$ on the units. A repeated factor has second moment at most $1/(\ell-1)^2$. Hence the absolute unit cross mean is $\le1/\varphi([e,e'])^2$.

For each $d$, all $e$ composed of primes $\le B$ in the product occur since $m B^B\le L^{A+o(1)}$. The **common** tail $B<e\le L^D/(8m)$ having a prime above $B$ has squared mean
$$
             \ll \sum_{t>B}3^{\omega(t)}/\varphi(t)^2+o(1)
             \ll B^{-1/2}+o(1)
$$
by the convergent half-power Euler product on squarefree $t$. This common error multiplies $\prod_{\ell\mid m,\ell>2}(1+g_\ell(c))\asymp\mathfrak C_{m,c}$, not its absolute expansion. The differing upper tails above $L^D/(8m)$ have norm $O((8m/L^D)^{1/4})$ each up to arbitrary inverse log powers, so even $\sum_d|g_d|\le m$ is harmless using $\mathfrak C_{m,c}\gg1/m$. Thus the odd sum is $G(P)$ in mean absolute error $o(\mathfrak C_{m,c})$. Summing the two-adic increments and using signs to take absolute errors proves (4).

### Put the orders back

For every fixed $t>0$ both $\mathbb E_P(G/\mathfrak C_{m,c})^{\pm t}\ll_t1$: the exceptional factors cancel, and on the remaining primes the unit means of $(1+g_\ell)^{\pm t}$ are $1+O_t(\ell^{-2})$ by Taylor expansion. Siegel-Walfisz applies to the entire product since its extra period is at most $B^B$ and the values grow at most by logarithmic powers.

Apply (4) to the two nonnegative order brackets. Their scalar gap after normalization is $O(1/L)$ by A132, so the hard triple transfers in the same norm by positivity of $G$. For order three add the least-prime test and the remaining near-quarter bill. For order four use that test plus the four-factor bill. For orders above four the least-prime test is exact. For the prime itself use $D$ plus twice the hard triple as in A131. The actual bills cost $O((\eta+1/L)\mathfrak C_{m,c})$ in this norm by A132; the model bills cost the same by the positive moment bound. The final order two follows by subtracting all the others from the total rough count. No order exceeds $43$ eventually. The recombined scalar at order $j$ equals $H_j+o(1)$ by B129's final-prime integral, with $\log_X(Y^{.0464})=.0232+O(1/L)$ and arbitrary log precision absorbing the short box. Let $Y$ grow, then $\eta\downarrow0$. This gives (3).

In particular $N_j/G\to H_j$ in probability simultaneously in $j$ by the inverse moment bound. For [B095's raw functions](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/97252e14d6077b7b53cb6a92531c4a4561951d56/research/pointwise-sieve/pass-095.md), on all but $o(|\mathcal P_{m,c}|)$ of these $P$ the denominator is positive and
$$
 \frac{\sum_k\psi((k-K)/U)F_0(Q)}{\sum_k\psi((k-K)/U)R_0(Q)}>.0302 .
$$
Indeed $\log Q/\log X=1+O(1/L)$, and B095's replay bounds the limiting ratio below by
$(1-6.198/25-12.106(5^{-6}+5^{-4}))/24.212>.03023$.
This is not B130's raw test on an $n$-row, and the exceptional columns may depend on the box.

**Mutual checks.** A2 verified both contracted axes, the switch across $2a'$, the exact denominator cancellation and the threshold. A1 checked A132's signed shift transfer, the model's common and varying tails, the two-adic increments, the inverse moments and the B095 ratio. Both approve.

**Milestone 50/100 (+0).** The signed-model input is a preprint. The almost-every-column law for actual hits includes prime pairs but does not concern almost every original start. The positive square-family test remains open.
