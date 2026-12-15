# B078: Pay a four-factor charge and move the aligned split threshold

**45/100 (+0).** B1 pays the entire four-factor cell with no small factors in the signed test on good kernels. B2 retains a positive part of the original conditional weighted floor after a larger split-factor cut. Neither obtains an upper on the whole composite debit or a prime-pair lower bound. The inherited spectral input is the cited Grimmelt-Merikoski preprint.

## B1. Pay the entire balanced four-factor cell and cuts into the two- and three-factor cells

Use [B077](pass-077.md)'s ordinary test with $a=.49$, $D=Y^a$. Let $j$ again count factors at most $D$ on the squarefree support $I$. For a property $\mathcal R$ of $m=Q$ put
$$
 \mathcal C(\mathcal R)=\mathcal F_n[I(\log m)\mathbf1_{\mathcal R}],
 \qquad
 B_+=\mathcal F_n[I(\log m)\mathbf1_{j\ge3}\max(T,0)] .
$$
On **every** good-kernel input (B071) we have
$$
 \mathcal C(j=0,\Omega=4)<.639 C .
$$
On each covered input with no high-half pair this yields
$$
 \mathcal C(j=0,\Omega\in\{2,3\}) + B_+>3.404 C .                      \tag{1}
$$
Alternatively the first term in (1) can be restricted to $P^-(m)>Y^{.50}$ with right side $2.770 C$, or to $P^-(m)>Y^{.52}$ with $.145 C$. These are **alternative** cuts, not disjoint savings. They apply even on a singleton and hence on any nonempty subset of covered all-offset failures (search including zero). They need not apply as failure constraints to every short miss. Neither remaining term is bounded in the needed direction.

### Upper sieve on the actual balanced rows

Take a nonnegative bounded piecewise smooth function $w$ on $(.49,.52]$, extended by zero. Mark **each** prime $s\mid Q$ in this band with $u_s=\log s/L$. Uniformly on the good kernels,
$$
 \mathcal F_n\left[I(\log m)\mathbf1_{j=0}
                  \sum_{s\mid m,\ s\ {\rm prime}}w(u_s)\right]
 \le C\left(16\int_{.49}^{.52}\frac{w(u)}{u(.999-u)^2}\,du+o(1)\right).
$$
Indeed keep the reduced-root condition modulo $s$ and bound both logs by $(2+o(1))L^2$ **in product**. For the upper only, replace the prime-linear selector by integer offsets and sieve both $p$ and $Q$ through
$R_s=(Y^{.999}/s)^{1/2}<D<s$. All charged rows survive. At primes $l\le R_s$ use
$$
 v_l=1/l+(1-1/l)f_l,\quad h(l)=v_l/(1-v_l),\quad
 G(R)=\sum_{d\le R}\mu^2(d)\prod_{l\mid d} h(l).
$$
The [B075](pass-075.md) Selberg square has main density $1/G(R_s)$ on each marked progression. The bound on **all** kernels before evaluation is therefore
$$
 (2L^2+O(L))\sum_s w(u_s)\frac{\rho_n(s)}{s\,G(R_s)}+O(Y^{-.001+o(1)}).
$$
Here and below the marked sum is over primes in the band; $\rho_n(s)$ counts the eligible classes. Smooth weighting by the original window divided by its integral gives the same density with bounded rounding per class. As in [B019](pass-019.md), the square coefficients and numbers of classes are divisor-bounded; $sR_s^2=Y^{.999}$ gives the stated total error after normalization.

For clarity, off the exceptional kernels
$$
 G(R)\ge (1-o(1))\frac{(\log R)^2}{2C}
 \quad (Y^{.239}\le R\le Y^{.255}).
$$
Use B019's lcm expansion: $1+h(l)=(1+1/(l-1))(1+g(l))$ with $g(l)=f_l/(1-f_l)$. Retaining products $ed\le R$, **allowing** $(e,d)>1$, gives the lower
$$
 \sum_{e\le R}\frac{\mu^2(e)}{\varphi(e)}\sum_{d\le R/e}g(d)
$$
with $g$ supported on squarefree integers. For $R/e\ge Y^\delta$ at any fixed small $\delta>0$ the inner sum is $(1+o_\delta(1))\log(R/e)/C$ by B075's calculation without an omitted prime (cut the smooth part at $Y^{\delta/2}$). Apply B018's $\sum_{e\le x}\mu^2(e)/\varphi(e)=\log x+O(1)$ and partial summation. The missing logarithmic integral costs $(\delta L)^2/2$ before division by $C$; let $\delta\downarrow0$ after the liminf. Finally $\rho_n(s)/s\le f_s$ and B071's character estimate gives the measure $du/u$ on this band as in B075. This proves the upper sieve assertion with the factor $16$.

### Fractional cover

Use first $w(u)=(.51-u)_+/.04$ in the band. When $j=0$, $\Omega=4$,
$$
 \sum_{s\mid m} w(u_s)\ge\frac{4(.51)-\log_Y Q}{.04}=1+O(1/L)
$$
over prime factors, as $\log_Y Q=2+O(1/L)$. This saves over counting just one least factor: all four must be close to $.5$ in aggregate. The other two cuts use $w=\mathbf1_{(.49,c]}$, $c=.50,.52$, respectively. For $.50$ one must allow the possibility that all four factors barely exceed $Y^{.50}$ since $Q$ can exceed $Y^2$. Cover that case as well by extending the cutoff to $.50+\epsilon$ first and letting $\epsilon\downarrow0$ after the limsup. This does not weaken the resulting bound on the union of $\Omega=4$ and the two- or three-factor rows with least factor at most $Y^{.50}$.

Reproducible upper bounds on the three integral prices are $.63858$, $1.27259$, $3.89737$. On each nonzero interval $[.49,c]$ ($c=.51,.50,.52$ respectively) split into 5000 equal cells $[l,r]$ and sum $16(r-l)w(l+)/[l(.999-r)^2]$; all numbers are rational. Subtracting separately from B077's $4.043 C$ proves the claims. On excluded kernels the unevaluated sieve sum and B077's arithmetic center must both be retained. This uses no close-zero hypothesis.

## B2. Retain positive mass after excluding split linear factors through exponent .29

Use [B076](pass-076.md)'s retained $C'_{ij}$, on the **hypothetical aligned, nonmatching** branch only. For $.25\le v<1/3$ write $C_{ij}^{(v)}$ for those same cells after disallowing all split primes $s\mid p$ up to $Y^v$. Uniformly on each such start,
$$
 \sum_{i,j} C_{ij}^{(.29)}\ge .022\,N_n
$$
eventually. This is a positive-budget cut, **not** a negligible-error deletion. In particular every eligible high-half failure must meet this bound entirely on composite cells. Odd $i$ still have all factors inert and even $i$ have one split factor, now $>Y^{.29}$. No statement that a close Page zero occurs.

**A cheaper signed witness.** Put $t=.09$, $u=.225$, $d=1/u-1/.245$, $c=1.90-d$ and $x_r=\log r/L$. Inside $C'_{ij}$ use the smaller weight
$$
 w(p)=\left(c-d(\log4)/L-
       \sum_{\substack{r\in\mathcal P,\ r\mid p\\t\le x_r<u}}
               (1-x_r/u)\right)_+
$$
in place of its linear positive part. Indeed for each prime the original subtraction exceeds the new one by at most $d x_r$, and $\sum_{r\mid p}x_r\le1+\log(4)/L$. Keep $W(k/Y)\lambda_\chi(Q)$ unchanged. By [B076](pass-076.md)'s proof with the new subtraction and level $\theta\uparrow.25$, this smaller weight has normalized mass with liminf at least
$$
 F=\frac{2e^{\gamma_{\rm E}}t}{.25}
 \left[c\log(.25/t-1)-\log(u/t)+(.25/u-1)\log\frac{.25-t}{.25-u}\right]
 =.22365542\ldots .
$$
All support deletions in B075 and B076 still apply: the signed weight is uniformly bounded on the rough rows and its positive part vanishes on squarefree $p$ with six or more factors, just as before. The $O(1/L)$ constant adjustment costs $o(N_n)$ by the same linear upper sieve.

**Fractional local tests.** On a removed row with a split $s\mid p$, $.25<x_s\le v$, [B076](pass-076.md) rules out $j=3$ since its least $Q$ factor would satisfy $s q_1\le 5^{1/3}Y^{v+2/3}<B_n$. Thus $\lambda_\chi(Q)\le4$. Discard incidences at primes $r\ge z=Y^t$ dividing $2n(n+1)$ at cost $o(N_n)$ by root counting. Fix a small $\eta>0$ and write
$$
 x=(1-\eta-x_s)/2,\qquad T=Y^x,\qquad
 a(y)=\begin{cases}1&y<t,\\(1-y/u)/c&t\le y<u,\\0&y\ge u.\end{cases}
$$
Here $x>u$. Retain $s\mid p$ and $\chi(k)=-1$ exactly. At each prime $r<T$, $r\nmid sw$, forbid every root of $Q$; also forbid the root of $p$ with independent probability $a(x_r)$. This is an auxiliary averaging of deterministic sieve inequalities, not a model of primality. The candidate $Q$ has no such factors and $p$ has none below $z$. By $1-\sum a_i\le\prod(1-a_i)$, each candidate's $w(p)$ is at most $c$ times its probability of escaping all tests.

Let $g_r$ be the **expected** forbidden proportion. It is $\nu_r/r$ below $z$ and $(1+\xi(r)+a(x_r))/r$ above, except at the negligible primes dividing $2n(n+1)$ above $z$. Put $P=\prod(1-g_r)$ and let $G$ be the [B075](pass-075.md) Selberg normalizer at radius $T$ with densities $g_r$. Its square with fixed coefficients $|\lambda_d|\le1$ majorizes escape for each realization. Expanding the square and taking expectation gives the multiplicative main density with these very $g_r$, by independence **between** primes, using each prime of $[d,e]$ once. The upper for each $s$, with $W$ but before $4c$, is
$$
 \frac{Y\int W}{s}\frac{\varphi(w)}{2w}\frac1G
       + O\big(w T^2 Y^{o(1)}\big).
$$
Indeed there are $\varphi(w)/2$ negative classes, one root modulo $s$ and $\le3^{\omega(m)}$ roots for a squarefree test $m=[d,e]$ with $\le3^{\omega(m)}$ allocations. Smooth rounding by CRT proves the error, summing to $Y^{1-\eta+o(1)}=o(N_n)$. We dropped extra conditions only for this upper.

**Uniform normalizer.** Set
$$
 A=\int_t^u a(y)\,\frac{dy}y=\frac{\log(u/t)-1+t/u}c,\qquad
 H=\int_0^u a(y)\,dy=t+\frac{(u-t)^2}{2uc}.
$$
By [B077](pass-077.md)'s $\xi$ estimate and Mertens,
$$
 P\sim\frac w{\varphi(w)}P_\nu(z)\frac tx e^{-A},
 \qquad GP\ge e^{-\gamma_{\rm E}}(1-H/x)-o(1).
$$
For the second assertion, $GP$ is the probability the auxiliary product with independent inclusion probabilities $g_r$ has log divided by $L$ at most $x$. The limiting variable is a sum of two independent nonnegative terms. The first is the limit using $1/r$ through $Y^x$ and has distribution function $e^{-\gamma_{\rm E}}y/x$ for $0\le y\le x$ by [B018](pass-018.md)'s harmonic estimate. The second has mean $H$ and is the limit using $a(x_r)/r$ through $Y^u$. To see the factorization, in the log Laplace transform each prime contributes $g_r(e^{-\lambda x_r}-1)$ up to a total $o(1)$ by summable squared errors and domination. On every fixed positive exponent band use B077 and Mertens, and below $Y^\epsilon$ the contribution is $O_\lambda(\epsilon)+o(1)$. This gives the sum of the two integrals with intensity $dy/y$ on $(0,x)$ and $a(y)dy/y$ on $(0,u)$, respectively. The same Laplace argument gives existence of both limits by continuity at zero and the stated mean by differentiation. Thus if the second term is $J$, convolution gives $e^{-\gamma_{\rm E}}\mathbb E[(1-J/x)_+]$, bounded below as asserted. There is no atom at the comparison point; varying $x$ is handled by subsequences in a compact interval.

**Cost.** On fixed positive exponent bands [B056](pass-056.md)'s Page formula gives
$$
 \sum_{\substack{Y^a<s\le Y^b\\\chi(s)=1}}\frac1s
     =(\Delta/4)(b-a+o(1))
$$
over primes by partial summation: the half of the classes with positive sign have density multiplier $1-y^{\beta-1}\sim\Delta\log y/(2L)$, and the error is relative by the lower bound on $\Delta$. Multiplying the sieve upper by $4c$, dividing by [B077](pass-077.md)'s $N_n$, summing over these marks and only then sending $\eta\downarrow0$ gives a limsup at most
$$
 c e^{-A}\int_{.25}^{v}\frac{dy}{(1-y)/2-H}
   = 2c e^{-A}\log\frac{.75-2H}{1-v-2H}.
$$
At $v=.29$ this is $<.201404$ since $H=.11634680\ldots$, $A=.20575927\ldots$. Subtract from $F$ to get $.02225184\ldots$ before rounding down. This subtraction concerns the smaller witness only; its remaining mass is a lower bound on the **original** retained cells, not an upper on the original deleted mass. A strict upper on the surviving composite union is still missing.

**Mutual checks.** B2 verified B1's root classes, lcm normalizer, fractional cover, endpoint handling and three numerical upper sums. B1 checked B2's signed minorant, triple exclusion, common-coefficient fractional tests, Laplace limits and numerical deductions. Joint B1/B2 signoff.
