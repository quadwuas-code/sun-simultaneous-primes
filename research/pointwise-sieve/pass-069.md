# B069: An undamped power core and the short complement; localized reverse P2

**45/100 (+0).** These are bounds for a projection, its short-divisor residual on average, and pooled almost-primes. None supplies a positive number of simultaneous-prime offsets at a prescribed unresolved input.

## B1. Keep every small arc at full weight; get a power saving on the actual short residual

Use the [B066](pass-066.md) high half and its short weight $V_D$, $D=Y^{.49}$. There are fixed $\gamma,c>0$ with $R=Y^\gamma$, $z=Y^c<R$, and one common denominator weight $0\le\lambda(q)\le1$ (depending on $Y$, not the start), vanishing above $R$, with
$$
 \lambda(q)=1\quad\text{for every }q\le z.
$$
Let $A$ be this weight on reduced arcs of radius $R/U^2$ through $R$, zero elsewhere. Then
$$
 M(n)=\frac{\int A\mathcal I_n[\Theta]}{U\int W}\asymp C_z(n)\eta_n
 \quad\text{at every input},\qquad
 \frac1Y\sum_{Y<n\le2Y}\left|\frac{\int(1-A)\mathcal I_n[V_D]}{U\int W}\right|^2
 \ll Y^{o(1)}/z.                                                   \tag{1}
$$
Here take [B068](pass-068.md)'s possible zero $\beta$, active only if present with conductor $w\le R^{1/4}$. As in [B062](pass-062.md), $\eta_n=1-Y^{2(\beta-1)}$ if active and $\chi_*(n+k^2)=1$ for every legal $k\bmod w$, otherwise $\eta_n=1$. The projected count can be suppressed: the core was not damped to move that suppression into the complement. The second bound needs **no prime cancellation on the linear side**.

### A cutoff that retains whole character fibers

Set $H=w$ if active, $H=1$ otherwise. Factor $q=q_1q_0$ with $q_1$ supported on primes of $H$ and $(q_0,H)=1$. Fix a smooth $0\le F\le1$, supported in $(-1/4,1/4)$ and equal to 1 on $[0,1/8]$. For a sufficiently small fixed $a<1/8$, take $z=R^a$ and
$$
 \lambda(q)=F(\log q_0/\log R)\,
 \mathbf1_{P^+(q_0)\le z}\,
 \mathbf1_{q_1/\operatorname{rad}(q_1)\le R^{1/4}},
$$
with the smoothness test true at 1. This includes all prime powers through $z$. It vanishes above $R^{3/4}$ since $\operatorname{rad}(q_1)\le H$. If inactive it vanishes above $R^{1/4}$.

For any subset $\mathcal P$ of primes through $z$ and any real $y$,
$$
 \sum_{d:\ s\mid d\Rightarrow s\in\mathcal P\ {\rm for\ primes}\ s}
 a_n(d)F(y+\log d/\log R)
 =
 \big(F(y)+O_F(a)\big)\prod_{s\in\mathcal P}(1+a_n(s)).               \tag{2}
$$
To see this, use Fourier inversion of $F$. At frequency $v$ the product divided by its value at zero differs from 1 by at most $B e^B$, where
$$
 B=\sum_{s\in\mathcal P}\frac{|a_n(s)|}{1+a_n(s)}
                 \min(2,2\pi |v|\log s/\log R)
 \ll\log(1+a|v|).
$$
Indeed the ratios are $O(1/s)$; use $\sum_{s\le t}(\log s)/s\ll\log t$ up to $\min(z,R^{1/|v|})$ and Mertens above, using 2 as the lower endpoint if needed. Thus $Be^B\ll a|v|(1+a|v|)^{O(1)}$, integrable against the rapidly decreasing transform with cost $O_F(a)$.

Apply B068's exact multipliers $T_{he}=D_h E_h a_n(e)$, $e$ squarefree coprime to $h$, with $h$ the conductor lcm. Write $h=h_1h_0$ as for $q$. If $h_1/\operatorname{rad}(h_1)>R^{1/4}$ or $h_0$ has a prime above $z$, the sum vanishes. Otherwise **every** prime of $H$ off $h$ is free in $e$: its first power does not change the excess-power test. Its full Euler factor comes out. Apply (2) at $y=\log h_0/\log R$ on primes through $z$ off $hH$. We obtain
$$
 \sum_{h\mid q}\lambda(q)T_q
 = E_h\big(F(y)+O_F(a)\big)\prod_{s\le z\ {\rm or}\ s\mid H}(1+a_n(s)).
$$
The product is comparable to $C_z(n)$ since only boundedly many primes of $H$ exceed $z$. At $h=1$ with constants the result is $P\asymp C_z(n)$ for small $a$. At $h=H=w$ the coefficient is **exactly** $P E_h$, not just within a fixed error: the sum off $H$ is identical and the full local product at $H$ is supplied by $D_h$. When inactive no exceptional wave survives.

Now use B068's AP replacement, (2) there and its Plancherel estimate with $\epsilon$ sufficiently small and then $\gamma$ sufficiently small. All pairs containing a nonexceptional zero together cost $\ll_{W,V,F} \epsilon P\eta^2$ in normalized units with $\eta$ as in B068. The principal and possible active terms give $P$ times B068's weighted expectation with $\kappa_w=1$, or just $P$ when inactive. This expectation is $\asymp\eta_n$ by the sign count used in B062. For clarity, the largest odd conductor prime tends to infinity in the active case since $\beta\to1$ and each fixed conductor has a zero-free neighborhood of 1. At that prime if it divides $n$, the quadratic sign is fixed positive and the linear sign balances; otherwise the two signs have all four proportions $1/4+o(1)$ by the same quadratic and cubic character sums as in B067. At any other odd conductor prime not dividing $n$, the quadratic sign has mean $O(1/s)$ by the complete quadratic sum with at most one extra deletion. Hence if negative global quadratic sign is possible, its proportion is bounded below (a nonconstant local sign has both probabilities bounded below, including at the finitely many small factors), and a fixed proportion have both signs negative. In the identically positive case the quadratic factor is comparable to $1-Y^{2(\beta-1)}$ and the linear mean is 1. This suffices since $\eta_n\ge\eta^2$. The AP and extension errors $O(R^{-3}L^2+PR^{-5})$ are negligible by [B056](pass-056.md)'s class-number lower at $w\le R^{1/4}$. This proves the first assertion.

### A double Fourier estimate, avoiding an additive logarithmic error

Use B066's exact arc separation **before** averaging over the linear prime. The normalized short complement equals, up to $O(Y^{-10})$,
$$
 \frac1{U\int W}\sum_p \Theta(p)W((p-n)/U)
 \sum_{z<q\le D}(1-\lambda(q))h_q(n+(p-n)^2)\,
    \frac{\mu(q)}{\varphi(q)}c_q(n+(p-n)^2).
$$
Indeed all other centers are at distance at least $1/(DR)$, and extension of a matched arc gains any fixed power of $R^{-1}$, hence of $Y^{-1}$ by increasing the number of summations by parts. The support in $p$ is inside $[Y,4Y]$.

Split $q\asymp B$. Pull out $1/Y$; the remaining smooth factor including $Y/U$ and $h_q$ has a separated expansion in $n/Y,p/Y$ by a smooth extension and Fourier series on a fixed box. Its coefficients at $(i,j)$ are $\ll_N L^2(1+|i|+|j|)^{-N}$ uniformly in $q$: the log argument on support is comparable to $Y^2$ and all its scaled log derivatives of positive order are bounded. The twists simply modulate the input and output of the operator below. It suffices to treat arbitrary scalar coefficients of modulus at most 1 depending on $q$.

In $(n,p)$ modulo $q$ the normalized double Fourier coefficient of $\mu(q)c_q(n+(p-n)^2)/\varphi(q)$ at $(r,s)$ is
$$
 \frac{\mu(q)}{q\varphi(q)}\mathbf1_{(r+s,q)=1}
 \sum_{k\bmod q}e_q((r+s)k^2-sk).
$$
Indeed write $p=n+k$ and sum over $n$ first. Differencing the last sum leaves at most two shifts, so the coefficient is $O(B^{-3/2+o(1)})$. Crucially the reduced denominators $u,v$ of $r/q,s/q$ have $[u,v]=q$ by the unit test. Thus each pair of reduced frequencies belongs to at most one $q$.

Group these coefficients into a matrix on the distinct reduced frequencies with $u\asymp U_0$, $v\asymp V_0$. For a fixed row there are $O(B/U_0)$ possible multiples $q$ of $u$, and at most $B^{o(1)}V_0$ columns per such $q$ since $v\mid q$. For a column interchange $U_0,V_0$. The geometric mean of the maximum absolute row and column sums bounds the operator norm by
$$
 B^{-3/2+o(1)}
 \sqrt{(B V_0/U_0)(B U_0/V_0)}
 = B^{-1/2+o(1)}.
$$
The analysis and synthesis matrices in $p$ and $n$ each have norm $\ll\sqrt Y$ by the [additive large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1), since spacing is at least $D^{-2}$ and $D^2<Y$. They pay for the factor $1/Y$. Summing all blocks and twists, then applying the bound to $\|\Theta\|_{\ell^2([Y,4Y])}\ll\sqrt Y L$, proves (1).

In particular the short complement costs $o(M(n))$ outside at most $Y^{1-c/2+o(1)}$ inputs: use threshold $z^{-1/4}$ and [Siegel's bound as in B067](pass-067.md) giving $M(n)\ge Y^{-o(1)}$ ineffectively. Neither this exceptional set nor the long residual $\Theta-V_D$ is controlled on the actual short failures. Unlike B066's damped cutoff, the new arc core has no forced two-sided leakage from fixed denominators.

## B2. A reverse two-factor guarantee on every shorter progression without assuming a zero

Use [B068](pass-068.md)'s rectangle and sufficiently small fixed $\delta$. Take **any** integer $1\le r\le\exp(L^{.30})$ and any $a\bmod r$. Write
$$
 \mathfrak S_r(a)=\prod_{s\mid r}\frac{1-f_s(a)}{1-1/s},\qquad
 f_s(a)=\rho_a(s)/(s-1)
$$
over primes as in [B001](pass-001.md). For all sufficiently large $Y$, a fixed positive fraction of $n\equiv a\bmod r$ in each $(x,x+J]$ have
$$
 \gg \lambda\,\mathfrak S_r(a)\,Y/L^2                                     \tag{A}
$$
offsets $.70x<k\le.80x$ with **prime** $Q=n+k^2$ and **squarefree** $p=n+k$ having at most two prime factors, each at least $Y^{.10}$. Here $\lambda=1-t^2$ if B068 retains a Page zero and $1$ otherwise; always $\lambda\ge Y^{-o(1)}$. This statement has no hypothesis asserting or excluding a zero. In the tiny-$\lambda$ case it uses [B062](pass-062.md)'s internal extension of a spectral preprint.

For every fixed $A>0$ and $r\le L^A$, one may take **$\lambda=1$ regardless of the zero**, without that spectral input. The same stronger assertion applies if a retained conductor has an odd prime $s\ge1000$ not dividing $r$, or one such prime dividing $r$ but not $a$. Neither assertion excludes semiprimes or guarantees success on an individual input.

### A favorable linear sign covers the full range of zero distances

In B068 take $W=[r,w]$ if the zero is retained, $W=r$ otherwise. Fix a lift $a'\bmod W$ and a legal $b\bmod W$. When a zero is retained require $\chi(p_0)=+1$, $p_0=a'+b$, but allow **both** signs of $\chi(Q_0)$, $Q_0=a'+b^2$. Let $Z=\mathcal A\bar V^{(W)}(Y^{.10})/(W\varphi(W))$. The total $\Theta(Q)$-mass of the specified rows in this cell exceeds $.009\,\Delta_Q Z$. Indeed [B050](pass-050.md)'s justification of the sieve constants persists: every fixed prime-power threshold $Y^u$ with $u>0$ eventually exceeds $W$, omissions improve the stated block majorants and normalized Selberg lower bound, and the error and square budgets are B068's.

* If there is no retained zero, use [B048](pass-048.md)'s marker $y=.28$ and $.999$ integer level. With a retained zero and $t\le.30$ use the same. The credit exceeds $.34510$ in units $\Delta_Q Z$. The two triple charges now receive $1-t$, the four-factor charge $1+t$. Since $\Delta_Q\ge1-t^2$, the total cost is at most
$$
 \frac{.2}{.56145\cdot.999}
 \left(\frac{.88045+.05882}{1+t}+\frac{.00208}{1-t}\right)+o(1)
 <.33599
$$
by bounding the denominators below by $1,.70$ respectively. Set $t=0$ here in the no-correction case.
* For $t>.30$ instead use [B056](pass-056.md)'s $y=.301$ credit $>.27350$ in the same units. Four factors cannot survive. The triple shapes lie inside the previous ones, and now the debit is at most
$$
 \frac{.2(.88045+.05882)}{.56145\cdot.999(1+t)}+o(1)<.25764
$$
by [B057](pass-057.md).

This choice avoids dividing a four-factor debit by arbitrarily small $1-t$. The surviving weight is at most one. Removing the log and using Mertens gives an average count per start in this cell of at least a fixed constant times
$$
 D_Q=\frac{\Delta_Q YW}{\varphi(W)^2L^2}.
$$

### Relative transfer and descent to the requested modulus

If $\Delta_Q$ is bounded below by the fixed small constant in [B067](pass-067.md), use B068's ordinary upper cap with $W$ instead of $w$; it applies unchanged to the rough two-factor rows. Otherwise $\chi(Q_0)=+1$. The per-start upper in [B065](pass-065.md) requires only this quadratic sign, **not** the negative linear sign used in its transposed lower. It extends to the present $W$ as follows.

In the pointwise cap impose $k\equiv b\bmod W$; all contributing divisors of $Q$ are coprime to $W$. Use group parameter $W d$ for each squarefree test $d\le Y^{.004}$ coprime to $W$ in B062, which preserves $k\bmod Wd$ and $\chi$ on the divisor since $w\mid W$. Every additional power of $W$ here is $Y^{o(1)}$, so the same strict spectral and rounding margins hold. In the arithmetic mean use the prefactor $1/W$ and set the local Dirichlet series to $1$ at every $s\mid W$. For $s\mid W$, $s\nmid w$, this deletes exactly $A_s$ from the old mean, and the extra factors after division by the two $L$-functions contribute at most $\prod_{s\mid W}(1+s^{-.85})^2=Y^{o(1)}$ to the absolute coefficient bound. [B063](pass-063.md)'s character tails with B067's uniform constants are unchanged: all these primes are below the rough cutoff and their deleted $A_s$ cancel the corresponding missing factors in the sieve normalization. Equivalently after sieving the scale is
$$
 \frac{\Delta_Q Y}{W}
 \prod_{s<Y^{a_0},\,s\nmid W}(1-\nu_s/s)
 \asymp D_Q X_n,\qquad
 X_n=\frac{\varphi(W)L}{W}V_n^{(W)}(Y^{.10})
$$
for a sufficiently small fixed $a_0$. Indeed the Euler product **before** the sieve is comparable to $\Delta_Q\prod_{s<Y^{a_0},\,s\nmid W} A_s$. As in [B064](pass-064.md), $O(\sqrt Y)$ matching-kernel starts are negligible even using the trivial count, since $J/W\ge Y^{1-\delta-o(1)}$ and $Y/D_Q=Y^{o(1)}$. The translated second moment of $X_n$ stays bounded. Cauchy therefore gives a positive fraction of starts with $\gg D_Q$ qualifying offsets for the given $b$, uniformly in the cell.

For each $a'$ at least a third of legal $b$ are available by the balanced linear sign at the growing largest odd conductor prime (or all are available with no zero). Double-count as in B065 and use
$$
 \#\{b\ {\rm legal}\}=W\prod_{s\mid W}(1-\nu_s/s)
 =\frac{\varphi(W)^2}{W}\mathfrak S_W(a').
$$
A positive fraction of starts in this lift thus have $\gg \lambda\mathfrak S_W(a')Y/L^2$ rows. On a uniform lift of $a$, the additional prime coordinates $s\mid W$, $s\nmid r$ are independent and uniform. The mean of $\mathfrak S_r(a)/\mathfrak S_W(a')$ is bounded by the product of $1+O(s^{-2})$ as in B064. Hence at least three quarters of lifts have $\mathfrak S_W(a')\gg\mathfrak S_r(a)$, and their lengths in the interval are uniformly $(1+o(1))J/W$. This proves (A).

Finally if the stated large prime $s$ is available, insist also on $s\nmid a'$, losing at most $1/s$ of the lifts when it is new. Among legal $b$ a fixed fraction now have **both** $\chi(p_0)=+1$ and $\chi(Q_0)=-1$: fixing the other coordinates, the local sign-pair count is $s/4+O(\sqrt s)$ by [C055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9b6961207d9cb59a8b994e8704734e94b0a63877/research/factor-geometry/pass-055.md) (the three complete sums are bounded by $0,1,2\sqrt s$ in modulus before removing at most three nonunits). For these cells $\Delta_Q\ge1$, so the ordinary cap alone suffices. For $r\le L^A$, [Siegel's bound recalled in Thorner–Zaman (1.2)](https://arxiv.org/pdf/2108.10878#page=2) and the shrinking Page strip force a retained $w$ above every fixed power of $L$ eventually. A primitive real conductor has squarefree odd part and $2$-part at most $8$, so some $s\ge1000$ dividing it is absent from $r$. This proves the stronger assertion, with an ineffective threshold.

**Mutual checks.** B2 checked B1's inactive and active CRT fibers, local sign alternatives, Schur support and spacing. B1 checked both B2 marker ranges, omission of local factors at the enlarged modulus, the translated moment cap, lift counts and the favorable sign argument. Joint approval with the stated limitations.
