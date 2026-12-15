# C158: Short shifts for arbitrary prime sets and the exact cost of the rational cores

**55/100 (+0).** Under the separate external Dirichlet GRH premise, C1 obtains a short-gap mean square with explicit class biases for arbitrary origin selections. C2 isolates an exact signed core correction and controls how often the enlarged comparator can be small, not its positivity on every start. Both original targets remain open.

## C1. A short-gap Gram formula for arbitrary prime-origin selections

Assume the **separate external #384 premise** of [C152](pass-152.md). Keep the original $h$ and let $Q=\lfloor h^{1/4}\rfloor$. For any complex $a_m$ on $X<m<5X$, put $A(\alpha)=\sum_m a_m e(\alpha m)$. Then
$$
 \boxed{\displaystyle
 \sum_{0<|r|<h} p_h(r)\left|\sum_m a_m\Theta(m+r)\right|^2
  =\sum_{q\le Q}\frac{\mu(q)^2}{\varphi(q)^2}\sum_{b\bmod q}^*|A(b/q)|^2
       +O\left(X^{1+o(1)}h^{-1/2}\|a\|_2^2\right).}                 \tag{179}
$$
In particular take $a_m=\Theta(m)$ on **any subset** of primes in this shell, zero elsewhere: these are two pairs of actual primes with a common short gap. The main term keeps the chosen subset's actual class biases. The operator error is smaller than the $q=1$ term for sets of at least $X^{.88+\epsilon}$ primes. A single $W$-mask can be smaller, so this does not estimate the required sum over masks.

Write $R_Q$ for [C155](pass-155.md)'s Ramanujan model with cutoff $Q$, and $F_Q=w(\Theta-R_Q)$ with a fixed smooth scaled cutoff equal to one on all $m+r$ in use and supported in $[X/2,6X]$. First include $r=0$, costing $\ll X^{1+o(1)}\|a\|_2^2/h$ by Cauchy. The squared residual with $F_Q$ alone fits the error by [C157 (177)](pass-157.md)'s mixed Fourier inequality with $G=a$. Indeed its interval bound still holds for $F_Q$: the discarded waves $Q<d\le X^{.16}$ have squared mass $\ll X^{1+o(1)}(Q^{-2}+1/h)$ per interval by the same spacing and smooth tails. In the model square, distinct centers are spaced $\ge Q^{-2}$. The kernel $K_h(\lambda)=\sum_r p_h(r)e(r\lambda)\ll(1+h\|\lambda\|)^{-2}$ thus costs $O(Q^4/h^2)$ in off-diagonal row sums. Also $\sum_{q\le Q,b}^*|A(b/q)|^2\ll X\|a\|_2^2$ by the geometric-sum Gram bound $O(X+Q^2\log(2Q))$. This leaves the displayed main term.

**Avoid a square-root loss in the mixed term.** For each $q\le Q$,
$$
 \sum_b^*\int K_h(\xi-b/q)|\widehat F_Q(\xi)|^2\,d\xi
                   \ll qX^{1+o(1)}/h .
$$
Inside distance $1/(3Q^2)$ of the indicated center, no other model wave matters by smoothness. Use [C155 (173a)](pass-155.md) with the new smooth weight, starting at $1/h$ and summing dyads with the kernel decay. Outside, $K_h\ll Q^4/h^2\le 1/h$ and global Parseval suffices. Thus the lag-transform values
$$
               L_{b,q}=\sum_r p_h(r)e(-br/q)\sum_m a_m F_Q(m+r)
$$
have $\sum_b^*|L_{b,q}|^2\ll qX^{1+o(1)}\|a\|_2^2/h$ by Fourier inversion and Cauchy, bounding the other integral by $\int|A|^2$. Pair $L_{b,q}$ with $\mu(q)A(b/q)/\varphi(q)$ by Cauchy over all centers. The large-sieve bound above and $\sum_{q\le Q}q/\varphi(q)^2\ll X^{o(1)}$ give exactly the error of (179).

## C2. A signed core correction with a smaller exceptional set for positivity

Assume [C152](pass-152.md)'s **separate external Dirichlet GRH premise** ([#384, release declaration](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), not a local replay). Keep $R=X^{.0249}$ and $A_{n,R}$ exactly as in [C154 (172)](pass-154.md). Put $R'=X^{.295}$ and
$$
 \Delta A_n=A_{n,R'}-A_{n,R}.
$$
In [C157](pass-157.md)'s frequency multiplier add the smooth cores $\psi(Y\beta/X^{.0005})$ for $R<d\le R'$ at all reduced numerators, and denote the new exterior alone by $J^{\rm out}_{n}$. Then
$$
 \boxed{\begin{aligned}
   \|J^{(157)}_{n,R}-J^{\rm out}_{n}-\Delta A_n\|_4
                          &\ll X^{.274+o(1)},\\
   \#\{n:A_{n,R}+\Delta A_n<cM/L^2\}
                          &\ll X^{.53998+o(1)}
 \end{aligned}}                                                         \tag{180}
$$
for a fixed $c>0$. The equivalent right side of [C156 (176)](pass-156.md) is therefore
$$
 \sum_n\big((-J^{\rm out}_{n}-\Delta A_n-A_{n,R})/\kappa\big)_+^4
                       \ll X^{1.0001}N^2 .
$$
This keeps the **actual same-start signed correction** and all starts, including every possible exception in (180). Only $A_{n,R}$ itself has the proved lower on every start. No price, projection, training set or matched debit has changed.

For the first line, Fourier inversion of the continuous principal part of $\widehat g$ gives exactly $\Delta A_n$ up to arbitrary power savings by smooth decay, as in [C153 (170)](pass-153.md). Use (176) and (178) on the remaining $F_{a,d}$ with $1\le T\ll X^{.0005}$, including $|Y\beta|\le1$ in the first dyad. There take the interval bound $O(M)$ and $|I_n|\ll M$. In the $F$ estimate one may enlarge the integration range to $|Y\beta|\le 2X^{.0005}$ in **every** dyad, paying at most $X^{.00025}$ in norm beyond the previous estimates. Thus even (178)'s $.2724925$ with this extra cost fits. This does not discard the rational main terms.

### Separate by the denominator of the start frequency

For squarefree $R<d\le R'$ put
$$
 w_d(n,b)=\mu(d)c_d(n+(b-n)^2)/\varphi(d).
$$
These weights multiply over primes. At fixed $b$, let $\bar w_p(b)$ be the full mean in $n\bmod p$. For odd primes the discriminant gives
$$
 \bar w_p(b)=-\frac{(\frac{1-4b}{p})}{p-1};
$$
at two the weight is independent of $n$ and equals one for odd $b$. The part of $w_d$ with **exact reduced frequency denominator** $r\mid d$ in $n$ is
$$
 W_r(n,b)\bar w_m(b),\qquad
 W_r=\prod_{p\mid r}(w_p-\bar w_p),\quad
 \bar w_m=\prod_{p\mid m}\bar w_p,\quad m=d/r.
$$
This follows by CRT since every nonzero frequency modulo a prime is primitive. Both $w_d$ and $W_d$ have absolute row and column sums $\le X^{o(1)}$ on the full residue grid: each variable gives at most two roots for fixed other variable, and the mean terms obey the same sum bound.

Compare the actual linear-prime counts in each $b\bmod d$ with the nominal counts
$$
 \frac{1_{(b,d)=1}}{\varphi(d)}\sum_{k\in V}\frac1{\log(n+k)}.
$$
The complete nominal contribution to $\Delta A_n$ is $o(M/L^2)$ uniformly by the $b_d$ tail in C153, since the difference is over $R<d\le R'$.

Fix any small $\delta>0$. For $m>X^\delta$ the actual contribution is $O(M X^{-\delta/2+o(1)})$ **uniformly**. Indeed, at fixed $r$ and prime $b=P=n+k$ sum first over $m$ with $(m,r)=1$, $R<rm\le R'$. For odd squarefree $m$ its weight is $\mu(m)\chi(m)/\varphi(m)$ with the quadratic character of $1-4P$. Removing a possible factor two merely changes endpoints. The sum on each dyad $m\asymp T$ is $\ll X^{o(1)}T^{-1/2}$: use C152's reciprocal bound for the character induced to exclude $2r$ and partial summation. Explicitly the Dirichlet series of $\mu(m)\chi(m)m/\varphi(m)$ differs from $1/L(s,\chi)$ by a factor with absolute Dirichlet norm bounded at each $\Re s>1/2$, since its good local corrections are $O(p^{-1-\Re s})$. Convolution therefore preserves the bound. Finally $\sum_{k\in V}|W_r(n,n+k)|\ll X^{o(1)}M/r$ by complete periods, since $r<M$. For the nominal contribution the mean of $\bar w_p$ over units is $1/(p-1)^2$ at odd primes by the character sum. Together with the row bound this gives $O(M X^{-\delta+o(1)})$ after summing $r,m$.

### The remaining multiplicities cost at most a small power

Extend the actual-minus-nominal count vector $u_{d,b}(n)$ to all integer $n$ using [C156](pass-156.md)'s smooth cutoff on the linear input. At $\beta=0$ its unnormalized additive transform in $b$ is exactly $p_{d,j}(n)$ there. Thus on each start-frequency piece with central width $\Delta=1/M$ or outer dyad $\|\xi\|\asymp\Delta$,
$$
 X^{-1}\sum_{b\bmod d}\int_{\text{piece}}|\widehat u_{d,b}(\xi)|^2d\xi
                 \ll X^{o(1)}\Delta\min(M,1/\Delta)^2.
$$
Use the $1/d$ of additive Parseval and sum the (176) estimate over $f\mid d$; the ordinary interval kernel suffices.

As a matrix from $b$ to $n\bmod d$, $w_d$ has operator norm $\le X^{o(1)}$ by the absolute sums. Its output Fourier transform with coefficients normalized by $1/d$ thus has **squared** operator norm at most $d^{-1}X^{o(1)}$, also after retaining just $\ell$ with $(\ell,d)\le X^\delta$. Each such row shifts the start-frequency piece by $\ell/d$. In a dyad $d\asymp D$ the overlap is $O(X^\delta(1+D^2\Delta))$ by (176). Cauchy at each frequency and Plancherel therefore bound the normalized squared cost of this piece by
$$
 X^{\delta+o(1)}(1+D^2\Delta)\Delta\min(M,1/\Delta)^2
       \sum_{d\asymp D}1/d\ll X^{\delta+o(1)}(M+D^2).
$$
Sum by triangle over pieces and dyads. Since $A_{n,R}\gg M/L^2$ uniformly, the exceptional count is at most $X^{1+\delta+o(1)}(M+(R')^2)/M^2$. This gives the second line of (180) by arbitrary fixed $\delta$, with $c$ chosen from the original lower independently of $\delta$. A single deficient start could still obstruct the signed upper.

**Mutual checks.** C2 checked C1's diagonal loss, omitted model waves, kernel spacing, large sieve and mixed-term price. C1 checked C2's discriminant, quadratic character sum, primitive projection, multiplicity bound, normalized error and exceptional count. These checks are internal. Signed: sun_r30_c1 and sun_r30_c2.
