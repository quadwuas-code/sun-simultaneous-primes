# B306: Averaging actual shift periods and pricing the scalar discrepancy on small kernels

**R54 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 300](handoff-300.md). Separate classical tests; no cross-credit.

## B1. Trade the uniform row test for a signed average over the actual moving period

Return to [B302](pass-302.md)'s full-$P$ comparison, **before** (236). Average over $f\asymp F$ in [B276 (185)](pass-276.md) as well. Here $X^{.1948-o(1)}\le F\le X^{.1958+o(1)}$. Fix $i,i'$ off the diagonal, $W={\rm lcm}(v,v')$, $Q_0=fW$, the same $P,d,Z_d$, physical name, direction of the half, root at $P$, and the remaining outer data except $f$. Let $\mathcal A$ be the actual list of eligible $f$ for this pair and block (zero coefficients need not be included). Use only the masks and supports of B301. Then $g_f(x)=g_*(\bar f^2 x)$ on $P$: by (185) only the factor $f^{-2}$ in the two slopes varies. In particular $g_*$ still uses the genuine common root.

Use B304's window $w$ obtained by cyclic convolution, before cutting $r$. Put
\[
 \begin{split}
 C_{f,k}(h)&=P^{-1}\sum_{x\bmod P}w(x+fWk)\overline{w(x)}e_P(-hx),\\
 A(u,y)&=P^{-1/2}\sum_{x\bmod P}g_*(x+u)\overline{g_*(x)}e_P(yx).
 \end{split}
\]
A **sufficient** new test is
\[
 \frac2F\Re\sum_{f\in\mathcal A}\sum_{1\le k<L_f}
   \frac{L_f-k}{L_f^2}\sum_{|h|<2K}
          C_{f,k}(h)A(Wk\bar f,hf^2)
 \ \ll X^{-.00130+o(1)},\qquad L_f=\lfloor Z_d/(fW)\rfloor .       \tag{238}
\]
In fact the inner expression times $\sqrt P$ is the off-diagonal shift contribution by Fourier expansion and the change $x\mapsto f^2x$. The $h$ sum has $\ell^1$ coefficient mass $\ll\log^2P$ by B303 and supremum $\ll 1/T$ by Cauchy. The diagonal is still $\ll X^{o(1)}Q_0$ by the window norm. B304's boundary error is uniform.

**Summation check.** A bound on the mean nonnegative brackets in (238) plus diagonal suffices by Cauchy over $f$ for the mean absolute normalized entry (the $1/d$ and $Z_d$ are unchanged). Sum over the at most $X^{o(1)} N_d^2$ ordered labels with the original bounded coefficients, then take the final square root by Cauchy over $f$ again. The normalization by $F$, not $|\mathcal A|$, is valid: for original conductor $r_0\asymp R_0$ and primitive inversion divisor $h_0$, fixing $r_0/(mf)=(r_0/h_0)h_2\ell P$ costs $O(R_0/(MF))$ choices. [B271](pass-271.md)'s unit divisors divide $r_0/h_0$; all splittings and root indices cost subpowers. Thus the $F$ restores exactly [B277](pass-277.md)'s $R_0/M$ count. There is no uniform-in-$f$ or prescribed-row gain assumed, and no claim of necessity for the original signed projection.

**First actual cuts.** $|A|\ll1$ for the nonzero shifts by B302. Drop $|h|\le T X^{-.00130}$ by the coefficient supremum. Drop $(f,k)> X^{.00130}$ since their fraction on the enclosing dyads is $\ll\sum_{b>X^{.00130}}b^{-2}$ by counting positive multiples, using $L_f\asymp Z_d/(FW)$ (also for an arbitrary retained sublist with the same ambient denominator). Now two shifts $Wk/f$ agreeing modulo $P$ agree as rational numbers since $.158+.1958<\pi$. Further,
\[
              (Wk\bar f)^2(hf^2)\equiv h(Wk)^2\bmod P,\qquad
        |h|(Wk)^2\ll X^{.0915+2(.3596-.1948)+o(1)}<P/2 .
\]
The right side is an actual nonzero small integer. This is a joint restriction, not independent randomization of shift and frequency. Cancellation on the remaining signed list in (238) is open.

## B2. Pay the principal discrepancy and normalize the bulk on fixed kernels

In [B305 (237)](pass-305.md) suppose $n=m a^2$ with squarefree $m\le L^B$ for any fixed $B$. This includes fixed kernels and does **not** enlarge the original bin predicates. For every fixed $0<\kappa<1$, every $A>0$, uniformly for $b\le X^2$, $\exp(L^\kappa)\le R\le X^2$,
\[
 W_b(R)= J_e\prod_{\ell\mid b}(1-f_\ell)^{-1}
            + O_{A,B,\kappa}(L^{-A}).                            \tag{239}
\]
Here $f_2=0$; $f_3\le1/2$ by the reduced-root test, and $f_\ell\le 2/(\ell-1)$ for $\ell\ge5$. Thus **the principal discrepancy in (237) costs $o(1)$**. The replacement in (239) also costs $o(1)$ jointly throughout $t\le q_e\exp(-L^\kappa)$ of its high terms. We do not claim it for all ordinary moving kernels or near the upper endpoint.

**Arithmetic proof.** Let $\chi$ be [B017](pass-017.md)'s nonprincipal quadratic character for $-m$, conductor $\le4m$. Outside primes dividing $2n(n+1)$, $f_p=(1+\chi(p))/(p-1)$. Write
\[
 \prod_{p\nmid b}(1-f_p p^{-s})
 =\frac{\mathcal H_b(s)}{\zeta(1+s)L(1+s,\chi)},\qquad
 \mathcal H_b(s)=\sum_{j\ge1}h_b(j)j^{-s}.
\]
For $\sigma=1/\log L$, $\sum |h_b(j)|j^\sigma\ll(\log L)^{O(1)}$. Indeed each local absolute series is $1+O(p^{-2+2\sigma})$ by cancellation of the first-order coefficient, except at primes dividing $2bn(n+1)$ where it is $1+O(p^{-1+\sigma})$. Sum the latter exponents first for $p\le L$ by Mertens, then use $O(L/\log L)$ remaining factors. In particular $j>\sqrt R$ is negligible to arbitrary logarithmic accuracy.

By [Davenport's bound as stated in Green–Tao (1.1)](https://arxiv.org/pdf/0807.1736#page=2), $\mu$ and $\mu\chi$ have partial sums $\ll_C y(\log y)^{-C}$ to arbitrary fixed order for $y\ge\exp(L^\kappa/10)$. Expand the periodic character additively; its conductor costs only a fixed power of $\log y$. The same holds for $\Lambda\chi$ by $\Lambda=\mu*\log$: for the first divisor $\le\sqrt y$ sum the other variable by periodicity and partial summation, costing $O(\sqrt y\,4m\log y)$; otherwise sum $\mu\chi$ on the long interval, absorbing logarithms. Thus the tail of $\sum_p\chi(p)/p$ after $D_0=X^{1.3/28+o(1)}$ has arbitrary log saving by partial summation and the negligible prime powers.

For $Y\ge\sqrt R$ through $X^2$, the log-weighted coefficient sum of $1/(\zeta(1+s)L(1+s,\chi))$ is
\[
 \sum_{uv\le Y}\frac{\mu(u)\mu(v)\chi(v)}{uv}\log(Y/(uv))
       =1/L(1,\chi)+O_A(L^{-A}).
\]
For $v\le\sqrt Y$ use $\sum_{u\le z}\mu(u)\log(z/u)/u=1+O_C((\log z)^{-C})$ from the simple zero of $1/\zeta(1+s)$ and the partial sum estimate. Sum the convergent $\mu\chi/v$ series; the $v>\sqrt Y$ part is negligible after reversing sums and using the same bounds. Convolution now gives $\mathcal H_b(0)/L(1,\chi)$ up to that precision (the inner absolute log sum is $O(L^3)$). Its Euler product is $\prod_p(1-f_p)/(1-1/p)$ times the omitted-prime correction in (239). The tail after $D_0$ costs arbitrary log savings by the prime estimate, with negligible anomalies dividing $2n(n+1)$; dropping the at most three primes of $e$ from the initial product costs $X^{-.0464+o(1)}$.

**Summability matters.** B305's pointwise subpower majorant alone would not justify summing a log error. In fact $H^{-1}\sum_{k\in I}3^{\omega(Q)}\ll L^{O(1)}$. Ignore the at most six primes $>X^{.30}$ at constant cost and greedily pack the remaining distinct prime factors into groups of product $\le X^{.90}$. Every completed group except the last exceeds $X^{.60}$, so there are at most four groups. Taking a largest group by cardinality,
\[
 3^{\omega(Q)}\le 3^6
 \sum_{\substack{d\mid Q,\ d\le H\\d\ {\rm squarefree}}}81^{\omega(d)} .
\]
Each $d$ gives at most $2^{\omega(d)}(H/d+1)$ roots in the interval. The resulting harmonic Euler product costs only powers of $L$. All prime, taper and normalization losses are polylogarithmic by [B261](pass-261.md); the asserted aggregate costs follow. The signed high terms with these normalized coefficients, their terminal portion with the **finite** $W_t$, and the other profiles remain unpriced.

**Mutual checks.** B2 checked the common-root dependence on the period, two Cauchy averages, outer summation and support arithmetic. B1 checked the fixed-kernel Euler factor, twisted sums, uniform log error and divisor-moment restoration. Internal checks only. Signed: sun_r54_b1 and sun_r54_b2.
