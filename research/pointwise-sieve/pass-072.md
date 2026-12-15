# B072: Signed small-factor tags and the half-level marked split debit

**45/100 (+0).** B1 localizes the unprojected signed residual to rough outputs outside a thin family of kernels, without silently doing so in the projection. B2 conditionally pays the actual split-composite debit whenever the least factor lies below any fixed power less than one half, on each eligible start. Neither gives the missing prime-pair lower bound.

## B1. Arbitrary small-factor tags on the actual switched remainder

Use [B071](pass-071.md)'s notation and kernel exceptions. Set $D=Y^{.49}$ and
$$
 T(m)=\sum_{bd=m,\ d>D}\mu(d)\log b=\Lambda(m)-V_D(m).
$$
Write $\mathcal P_n,\mathcal F_n$ for the normalized $A$-projection and full-circle integral, so $\mathcal J_n=\mathcal F_n-\mathcal P_n$. For every fixed $B,C>0$,
$$
 \sum_{\substack{1<r\le Y^{.008}\\r\ {\rm squarefree}}}\tau(r)^C
 \left|\mathcal L_n[T(m)\mathbf1_{r\mid m}]\right|
 \ll_{B,C} L^{-B}.                                                    \tag{A}
$$
Here $\mathcal L_n=\mathcal P_n$ on **every** input, or $\mathcal F_n,\mathcal J_n$ off the [B071](pass-071.md) exceptional kernels (choose the exceptions for the requested precision). This allows arbitrary input-dependent coefficients on the tags, including their signs. It is relative to $M$ on any covered mask with $\eta_n\ge L^{-J}$ for fixed $J$ upon increasing $B$.

**Expansion and small frequencies.** Genuine quadratic primes contribute zero to all tags, and proper powers are negligible by B071 even with the $Y^{o(1)}$ total divisor weight per output. For $V_D(m)\mathbf1_{r\mid m}$ the coefficient of $c_q(m)$ is
$$
 u_{r,q}(m)=\sum_{\substack{d\le D\\q\mid[d,r]}}\frac{\mu(d)}{[d,r]}\log(m/d)
 =\frac{\mu(v)}{rv}\sum_{a\mid r}\mu(a)
 \sum_{\substack{e\le D/(av)\\(e,rv)=1}}\frac{\mu(e)}e
       \log\frac m{ave},\qquad v=q/(q,r).
$$
Only squarefree $q\le Dr$ occur; $d=ave$, $a=(d,r)$. By [B066](pass-066.md)'s Fourier separation and weighted Bombieri–Vinogradov argument, $\mathcal L_n$ on each such tagged short weight gives
$$
 \sum_q b(q)\,\mu(q)\varphi(q)a_n(q)\ \bar u_{r,q}(n)
$$
up to errors summing with the weights in (A) to $O_B(L^{-B})$. Here $b=\lambda,1,1-\lambda$ respectively and the bar replaces $\log m$ by $\ell_n$. Indeed the spacing proof permits the polynomial number of comparisons since $Dr\le Y^{.498}$. After expanding $c_q$ at a fixed divisor $f\mid q$ the total coefficient and variation cost at most
$$
 L^{O(1)}\sum_{\substack{l\le Y^{.498}\\f\mid l}}\tau(l)^{C+3}\,f/l
 \ll \tau(f)^{C+3}L^{O_C(1)}.
$$
This counts the choices $l=[d,r]$, $q\mid l$, and the reduced-root multiplicity is $\le2^{\omega(f)}$ as in B066. This still leaves fixed power room in the progression theorem.

For $v\le Y^{.1}$ the inner sum in $u$ is $rv/\varphi(rv)+O_{B'}(L^{-B'})$ for arbitrarily large fixed $B'$, independent of $a$ in its main term. Use B066's restricted Möbius moments with cutoff $\ge Y^{.382}$; the same Rankin tail applies since $\prod_{s\mid rv}(1-s^{-.9})^{-1}=Y^{o(1)}$. Thus $\sum_{a\mid r}\mu(a)=0$ cancels the main term. The errors sum at polylogarithmic loss since $|\varphi(q)a_n(q)|\le C_0^{\omega(q)}$ and $q=tv$, $t\mid r$. This proves the projection estimate everywhere ($R<Y^{.1}$).

**Larger frequencies.** Only the full integral remains. Use the same decomposition $q=tv$. For $v>Y^{.1}$ supported on primes $\le Z=\exp(L^{.7})$, the Rankin bound of B071 wins against every log loss. Otherwise write $v=js$ with largest prime $s>Z$. In the summand after opening $u$, the two Möbius signs $\mu(q)\mu(v)$ leave just $\mu(t)$, so the $s$-factor apart from the moving logarithm is $(1-1/s)a_n(s)$. For fixed $r,t,a,j,e$ use
$$
 \max(Z,P^+(j),Y^{.1}/j)<s\le D/(aje).
$$
Omitting primes of $re\,n(n+1)$ costs $O(L/Z)$ in harmonic weight. B071's character estimate and partial summation now apply unchanged. The outer cost is polylogarithmic by summing $\tau(r)^C C_0^{\omega(tj)}/(rje)$ over $a,t\mid r$ and the other variables. This proves (A).

**Sharp consequence, and its limit.** In the *unprojected* long sum one may discard every $m$ divisible by a prime $\le Z_* = Y^{1/(\log L)^3}$ at the same precision off the exceptions. Indeed use inclusion-exclusion through $h=\lceil(\log L)^2\rceil$ prime tags from that range, so the products fit (A) eventually. On an output $Q$ with $t$ such distinct primes, the absolute cutoff error is $\le\tau(Q)\mathbf1_{t\ge h}$. For actual $p$, $(Q,n)=1$, so counting $h$-tuples of distinct prime divisors by congruences costs at most
$$
 \ll Y\,(2\sum_{s\le Z_*,\,s\ {\rm prime}}1/s)^h/h!,
$$
since every product is $<Y$ and the number of roots is at most $2^h$. This saves every log power. Also $\sum_{k:\,p\ {\rm prime}} \tau(Q)^4\ll YL^{O(1)}$ in this window: remove the bounded number of prime factors $>Y^{.1}$ with multiplicity, and group the rest greedily into a bounded number of blocks of size $\le Y^{.2}$, closing each at size $\ge Y^{.1}$ except possibly the last. Submultiplicativity bounds $\tau(Q)^4$ by a constant times $\sum_{f\mid Q,\ f\le Y^{.2}}\tau(f)^{C_1}$ for fixed $C_1$ (take a block of largest divisor count). Sum by congruences using at most $2^{1+\omega(f)}$ roots for $(f,n)=1$. Cauchy and $|T(Q)|\ll L\tau(Q)$ finish.

Thus for the original $R_D$ one may use $\mathcal F_n[T\mathbf1_{P^-(m)>Z_*}]-\mathcal P_n[T]$ up to arbitrary log savings there. The subtraction is **not** silently restricted to rough outputs. The tagged projection estimate allows the same *truncated* inclusion-exclusion on that side, not the sharp cutoff by this argument. Bad kernels and extreme suppression still require separate relative debits. Small tags vanish on primes, so the [B070](pass-070.md) decoded erasure is invisible to them: this identifies a genuine residual on rough outputs, not a positive margin.

## B2. Average the marked orbits, not the starts: reach every fixed exponent below one half

Keep [B071](pass-071.md)'s conditional aligned branch ($w\mid n$, nonmatching, hypothetical $\Delta\le L^{-4}$). At **each** such $n$, for every fixed $0<\sigma\le .01$,
$$
 D_n^{\rm bal}(q_1\le Y^{1/2-\sigma})\ll_\sigma\Delta^2 H_n.              \tag{B}
$$
This again retains the actual prime in the debit, including on every nonempty subset of the eligible failures. It is not an estimate for the remaining larger factors or for the genuine parent lower bound.

**Parameters.** In B071 (3) allow the new marks and set $\varepsilon=\sigma/30$, $r\le Y^\varepsilon$, $R=wr$. We show
$$
 \sum_q |E_{q,r}|\ll_\sigma Y^{1-2\varepsilon}.
$$
This suffices by the same upper sieve with fixed $a(2h+5)<\varepsilon$. Here $D=Y/\sqrt q\ge Y^{.75}$; in the B062 harmonic-tail argument truncate the correction index at $Y^{.08}$ and split the hyperbola at $U=Y^{.06}, V'\gg Y^{.61}$. This gives $O(Y^{-.011}/q)$ for the harmonic error, since the correction tail saves $.15\cdot .08=.012$. Ordinary rounding through $t\ll Y^{1-4\varepsilon}$ costs $\le Y^{1-3\varepsilon+o(1)}$ in total. For the remaining smooth blocks $q\asymp P$, $t\asymp K\ll Y\sqrt P$ use $B=Y$ and $B=Y^{2\varepsilon}\max(Y,K)$; Poisson applies at the second length. As in B071 the smooth test can depend on $q$, with uniform derivatives.

**Pair arithmetic for the second kernel.** In [GM Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8) at the B071 levels $qR^2$ take $Z_2=1$. Summed over these marks the absolute second kernel costs
$$
 \le Y^{o(1)}R^4(Y+P\sqrt Y).
$$
To see this, move each source form and all its nearby lifted targets by the **same** unimodular transformation so the source becomes a reduced form $A$. Left translation by $a_R^{-1}$ in B071 does not alter distance. As in B060, there are $\le Y^{1/2+o(1)}$ reduced sources and at most this many nearby integral targets $C$ per reduced source. Each source has at most $R^{2}Y^{o(1)}$ lifts per mark by the two-line argument. Target stabilizers cancel as before. But a contributing pair now has a **common** isotropic line modulo $q$, since before reduction both bottom entries vanished there. Hence
$$
 q\mid \big(\operatorname{tr}(\operatorname{adj}(A)C)\big)^2-4n^2.
$$
Indeed move the line to the bottom coordinate: the two off-diagonal entries square to $-n$ modulo $q$, and the mixed determinant is minus twice their product. The integer on the right is polynomially bounded (reduced sources and their neighbors have polynomial entries). It vanishes only for $C=A$: the positive eigenvalues of $A^{-1}C$ have product one and their sum is at least two with equality only for the identity, by similarity to a positive definite symmetric matrix. Thus each distinct pair costs $Y^{o(1)}$ marks by the divisor bound; only the diagonal allows $O(P)$. The subtracted constant contributes $\ll Y^{1+o(1)}R^4$ after summation, using the inverse covolume $\ll 1/q$ and the squared source count.

**First kernel.** Take $Z_1=P$, $Z_0\asymp B/(\sqrt n P)$ large enough for the product condition; $P\le Y^{1/2-\sigma}$ up to constants. Write $X=\mathcal X\asymp B/(KR)$ for the skew, common up to constants. Summing absolute first kernels costs
$$
 \le Y^{o(1)}\{P(1+X)+1/X\}\le P Y^{6\varepsilon+o(1)}.
$$
For details, at dyadic size $1\le T\ll P$ for $(1+u_X)^{1/2}$ the kernel is $O(1/T)$ by GM. For entries $\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)$ we have $a,d\ll T$ in absolute value, $|b|\ll TX$, $|c|\ll T/X$, $qR^2\mid c$. If $bc\ne0$, fixing $a,d$ leaves divisor-bounded choices of $b,c$ and then divisor-bounded marks, costing $\le TY^{o(1)}$ with weight. If $c\ne0,b=0$ the charge is $\ll Y^{o(1)}/X$. When $c=0$ it is $\ll P(1+X)$. The subtracted constants fit: the Haar volume through size $T$ is $O(T^2)$ by hyperbolic disk area and conjugation, so the weighted mass through $P$ is $O(P)$ before division by covolume. Finally $X\ll Y^{6\varepsilon}$, $1/X\ll R\sqrt P$, and $P\gg Y^{.10}$.

**Discrepancy.** Cauchy over $q$ and the two kernel estimates give, with $\theta=7/64$,
$$
 \ll Y^{o(1)}\frac YB (B/\sqrt n)^{1/2}
       \left(\frac B{\sqrt n P}\right)^\theta
       (P Y^{6\varepsilon}YR^4)^{1/2}
 \ll Y^{1-(1/2-\theta)\sigma+5\varepsilon+o(1)}.
$$
Indeed the bound decreases for $B\ge Y$; at $B=Y$ it costs $Y^{3/4+\theta/2+5\varepsilon+o(1)}P^{1/2-\theta}$. This suffices after the smooth blocks. It uses the spectral preprint as in B071, not a squarefreeness assumption on $n$. At $P\asymp\sqrt Y$ the present estimate loses its power margin even before the sieve. No extension to that boundary by taking $\sigma\to0$ with $Y$ is claimed.

Joint B1/B2 signoff.
