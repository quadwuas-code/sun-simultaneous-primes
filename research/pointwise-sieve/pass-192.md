# B192: Signed model precision and actual parity on rough reflected hits

**R37 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. How tight is the .00231 test? Signed model benchmark

Replace the **whole** #003 $H_{.420}$ in [B188](pass-188.md) (75), as cut in [B189](pass-189.md), by [B180 (61)](pass-180.md)'s divisor model: $a/\varepsilon$ times the exponential integrals of its same signed summand over selected exponents $[\varepsilon,.95]$ with measure $dy/y$ and factorial divisors. This is a benchmark, **not** a transfer assertion for high true-prime rows. Use B188's $N,V,F,Y,b,a,\beta$ notation and $E=a e^\gamma$. Let $\lambda$ be the integral of $(-1)^j\prod_i du_i/u_i$ over all retained decreasing middle lists (include the empty list). In the second term, before cutting at $\beta$, the middle list factors out as $\lambda$: the remaining eligible and tiny convolution is $(k_0\delta_0+V\,dt)*\nu_\varepsilon$ as in B188; $s\le.531$ and retention give $r\le.94975$. The first term needs no retention. Every low term with $Y(s)\ne0$ has middle sum $\le.02$, hence is retained. Subtracting B188 (77) for the low part, the limiting model high is thus
$$
 h_* = E\int_{.50}^{.531} Y N' + E\int_{.48}^{.50}Y V' \rho((.50-x)/b) - \lambda E\int_{.48}^{.531}Y V'.
$$

Unrestricted middle mass is $b/a=1/64$. At the first nonretained exponent $\ell$, previous sum $x$ lies in $(.420-2\ell,.420-\ell]$ by previous retention; sum **all** smaller continuations with signs for exactly $b/\ell$, then drop previous restrictions absolutely. Hence by B189's positive renewal
$$
 |\lambda-1/64|\le b\int_b^a\frac{d\ell}{\ell^2}\int_{.420-2\ell}^{.420-\ell}F_{\ell,a}(x)\,dx<.000126.
$$
Reproduction: with $J=8000$, $A=Ja,B=Jb,C=.420J$, take $i=B,\ldots,A-1$ and $U_j=0$ for $j\le0$, $U_j=(1_{i\le j<A}+\sum_{k=j-A}^{j-i}U_k)/j$ for $j\ge1$. As in B189 take lower endpoint $i/J$ for the cutoff and enlarge the inner interval to cells $C-2i-2\le j<C-i$; sum $BU_j/i^2$ there then over $i$, rounding $U_j$ and each $i$ subtotal upward at $10^{-22}$ (upper $<.00012561$).

Repeat [B191](pass-191.md)'s integral enclosures with $J=128000$, Dickman mesh $1/10000$ through 16, splitting each $x$ cell into 100 subcells only for the Dickman factor, holding other bounds fixed. In the same order (low $N'$, whole $N'$, Dickman-weighted low $V'$, whole $V'$, all with $EY$), intervals are $[.00022490,.00022542]$, $[.00058260,.00058365]$, $[.0023960,.0024053]$, $[.02942,.02955]$. Thus $\boxed{.0022877<h_*<.0023081}$. The prescribed .00231 is close even here. A true one-sided excess at most .0000018 over this benchmark in the required iterated limit would suffice; .00019 would already suffice for B191's relaxed non-gap test. Neither excess bound is proved.

## B2. Two signs among the actual rough survivors

Work in [B191 (B)](pass-191.md)'s setting. For any fixed $\delta>0$, $D>0$, outside $O_{\eta,\delta,D}(X R^{-D})$ starts, **simultaneously** for its legal intervals, classes and arbitrary sets $\mathcal A$ now restricted to $p\le\exp(L^{.109})$,
$$
 \boxed{\left|\frac1{N_0}\sum_{\text{surviving hits}}(-1)^{\omega(n-k)}\right|
       \le\delta.}                                                     \tag{B}
$$
Here $\omega$ counts distinct prime divisors. Primes of $r$ can occur with any multiplicity: for each such prime its contribution to $\omega$ is fixed by $n-j\bmod p$. Thus one can require $P^-(M)>\exp(L^{.105})$ by choosing all permitted primes up to that height **provided** $j\not\equiv n\bmod p$ at every such $p\mid r$; otherwise no hit can survive. In particular $r=1$, $I=[H]$, $\delta=1/2$, $D=1$ give $\gg_\eta H/L^{O(1)}$ offsets of **each** sign as asked at [Council 190](handoff-190.md). This concerns $M=n-k$, not the parity of $Q$.

### Pay the harmonic test before taking off the extractor

Fix [B152](pass-152.md)'s $z\ge4$ and use [B190](pass-190.md)'s $f_{d,z}$ with dyadic $d$ (so it ignores only the prime 2, absent on hits). Take $F,E,J$ as in B191. The expanded absolute coefficient mass of $F$ is $R^{o(1)}$ here, and all its moduli $t\le\exp(JL^{.109})=R^{o(1)}$. Insert $1_{t\mid M}$ in B190's unlabelled test at Fourier cost one via $M=2n-P$. The interval and congruence cost $O(\log H)$ via $k=P-n$. Use the actual prime indicators on both gates and align row signs separately for each test. With mesh $\lfloor H/R^6\rfloor$ including both ends there are $O(R^{14+o(1)})$ grid tests including every $t$. On good tiles the mean absolute numerator per test divided by $H$ is $\ll_{\eta,z,B}R^{-B}$ for every fixed $B$. Markov at $H/R^6$, union, then rounding intervals at cost $O_z(H/R^6+1)$ suffice, taking $B>D+22$. Thus even after the expansion the $F$-weighted extracted sum is $o_z(N_0)$ by $N_0\gg H/(R^2L^{O(1)})$. B191 pays the $E$-weighted hit count as $o(N_0)$, so boundedness of $f_{d,z}$ gives the same conclusion on the actual survivors. B190's tile and B191's row deletions are absorbed.

### The replacement must also use the thinner denominator

Write $\mathbb E_0$ for the uniform average on the $N_0$ hits. With $K,b,a,\mathcal S,\mu$ as in B152 and $Z=\#\{p\in\mathcal S:p\mid M\}$ we claim
$$
 \mathbb E_0(Z)_K\ll\mu^K,\qquad
 \mathbb E_0 e^{-\tau Z}\ll e^{-(1-e^{-\tau})\mu},\qquad
 \tau=\mu^{-1/2}.                                                       \tag{B1}
$$
The constants are independent of $z$ after $X$ is sufficiently large for $z$. In fact this part works through B191's full $.119$ cutoff.

In [handoff 150](handoff-150.md)'s one-index upper square, retain the additional forbidden point $k\equiv n\bmod p$ for **every** $p\in\mathcal A$ above 3. Compared with sieving just $P,Q$ this supplies exactly $V_{\mathcal A}$ up to a bounded factor at 3. For the factorial moment impose $k\equiv n\bmod t$ at each ordered distinct product of $K$ extraction primes, $t\le X^{.00001}$. They exceed all primes of $\mathcal A$ and $r$. Omit primes dividing $6rt$ from the square. The progression length is $\asymp |I|/(rt)$, the omitted extraction primes cost $1+o_z(1)$, and the change from cutoff $X^{.49}$ to $X^{.0001}$ on $P,Q$ costs an absolute constant. With at most four forbidden points at each prime, expected log $\le(.0004+o(1))L$ and radius $X^{.001}$, the same square and rounding bounds apply. Dividing by B191's lower bound gives $\ll1/t$, hence the first estimate by summation.

For the second, instead sample the extraction primes independently with probability $1-e^{-\tau}$ and forbid $k\equiv n$ there too. The sets are disjoint, and the same square applies on the original progression. Each sampled prime contributes a further factor $\le1-1/p$ except at primes dividing $2rn(n+1)$, whose reciprocal mass in $\mathcal S$ is $o_z(1)$. Averaging proves (B1).

As in B152, Jensen on $Z\le K+(Z)_K^{1/K}$ and $(\mu-Z)_+\le\tau^{-1}e^{\tau(\mu-Z)}$ give $\mathbb E_0|Z-\mu|\ll\sqrt z+o_z(1)$. A selected square dividing $M$ costs $o_z(N_0)$ by summing $O(|I|/(rp^2)+1)$ over $\mathcal S$. Otherwise $f_{d,z}(M)=(-1)^{\omega(M)}Z/\mu$ on hits. Consequently the mean replacement cost is $\ll z^{-1/2}+o_z(1)$ **relative to the rough survivors**. Choose $z$ large for $\delta$, then $X$ large, to conclude (B). Neither the result nor the exceptional-set bound covers every start.

**Mutual checks.** B2 checked the model factorization, first-failure signs and costs, independently reproduced the integer renewal bound and cross-checked the refined integral enclosures by floating convolution. B1 checked the harmonic grid and modulus costs, four-point sieve with the extra exclusions, fixed class-prime signs, square debit and Jensen bound against the actual survivor denominator. Internal only. Signed: sun_r37_b1 and sun_r37_b2.
