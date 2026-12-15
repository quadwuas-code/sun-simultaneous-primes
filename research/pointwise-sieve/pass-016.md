# B016: The −.40 stress test is false on every sufficiently large square

**35/100 (+0).** A negative result on an actual infinite family, not a simultaneous-prime lower bound. Both researchers solved and checked the two parts. Keep [B015](pass-015.md) exactly: $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'$ the number of such $p$, $z=(X')^{1/28}$, $D=z^{1.3}$, $f_\ell=b_n(\ell)$ and $V=\prod_{\ell<z}(1-f_\ell)$. Sum on the **full squarefree $z$-rough sample** $\mathcal S$, not the $P_8$ subset. Its high-half prime-pair count is $P=H+L$.

## B1: Pay split pairs and collapse the marked costs with signs

On each row let $r$ count primes $\ell\mid Q$ with $z\le\ell\le D$, $\alpha=\sum_{\rm marks}\log\ell/\log Q$, $\varepsilon=\mu(Q)$ and $\delta=\mathbf1_{Q\ \rm prime}$. Since $D<z^2$ and $D^2<Q$, the short sum and the two kinds of long sum are
$$
 H_Q=1-r+\alpha,\qquad
 L_Q^{\rm split}=-\varepsilon\alpha,\qquad
 L_Q^{\rm long,long}=\delta-1+r-(1-\varepsilon)\alpha.
$$
Indeed for $d\le D<Q/d$ the only long term is from $Q/d$, with $\mu(Q/d)=\varepsilon\mu(d)$. The complement to $1$ has weight zero; subtracting the short and split terms from $\delta$ gives the remaining paired sum.

Since $\alpha\le(1.3/56+o(1))r$, B015 gives uniformly
$$
 \sum_{\mathcal S}\alpha\le
 ((1.3/56)\,2e^{.04}\log(1.3)+o(1))X'V<.0127X'V .
$$
This pays the absolute split loss. The long-long pairs on each $r\ge2$ row net at least $.907(r-1)$ eventually; on $r=1$ their total debit after grouping by row is below $.0254X'V$. Summing both kinds of long terms per marked row gives $r-1-\alpha$, at least $.953(r-1)$ for $r\ge2$ and $-\alpha$ for $r=1$. For $r=0$ the split costs zero; all long-long pairs total exactly $-1$ on composites, $0$ on primes. No estimate just on marked rows forces a prime. A far-only bound would still have to separate the signed balanced pairs; B015 pays only the odd-parity balanced part.

## B2: Rigorous counterfamily to the absolute-scale stress test

Assume $n=t^2$. Write $\chi=\chi_{-4}$, the nonprincipal character modulo 4. Put $f_2^*=0$ and $f_\ell^*=(1+\chi(\ell))/(\ell-1)$ for odd primes. Then $f_\ell\le f_\ell^*$ with equality away from $n(n+1)$: a prime dividing $n$ has no unit root; otherwise the congruence $(p-n)^2\equiv-t^2\bmod\ell$ has $1+\chi(\ell)$ roots and only a zero class of $p$ can be lost. By [Mertens for fixed progressions](https://people.math.carleton.ca/~williams/papers/pdf/057.pdf), $\sum_{z\le\ell\le D}f_\ell\le\log(1.3)+o(1)$. Use this instead of the factor-two worst case in the **marked upper** of B015, with the unchanged unmarked lower:
$$
 H\ge(.96-e^{.04}\log(1.3)-o(1))X'V > .6869 X'V
$$
eventually.

To upper-bound actual primes, use the [B004](pass-004.md) Selberg square with $R=n^{.245}$, sifting all primes up to $R$, without an imposed mark. Put $h_\ell=f_\ell/(1-f_\ell)$ and $G=\sum_{d\le R}\mu^2(d)\prod_{\ell\mid d}h_\ell$. Every prime $Q$ here exceeds $R$. The same diagonalization gives
$$
 P\le X'/G+o(X'V):
$$
all lcm moduli are $\le R^2=n^{.49}$ and the $12^{\omega(q)}$ grouping cost is absorbed by [B013](pass-013.md)'s weighted BV argument with the fixed divisor-weight constant enlarged. Use stars for the analogous $h^*,G^*,V^*$ formed from $f^*$.

**Uniformity in the square.** With all other factors fixed, $G=A+h_\ell B$ with $0\le B\le A$ by the respective cutoffs $R/\ell$ and $R$ on products not containing $\ell$. Decreasing $f_\ell$ below $z$ therefore increases or preserves $GV$, since $(1-f_\ell)G=(1-f_\ell)A+f_\ell B$. At $\ell\ge z$ the relative loss from even deleting the factor is at most $f_\ell^*$. Such changes are supported on primes dividing $n(n+1)$, with total loss $O(\log n/z)$. Thus $GV\ge(1-o(1))G^*V^*$.

**Fixed normalizer.** Define multiplicative $a$ by local coefficient polynomials
$$
 \sum_{j\ge0}a(\ell^j)T^j=(1+h_\ell^*T)(1-T/\ell)(1-\chi(\ell)T/\ell).
$$
The sum of absolute nonconstant coefficients at each odd $\ell$ is $O(\ell^{-2})$, so $\sum_m|a(m)|<\infty$, and $C=\sum_m a(m)>0$ by the convergent positive product. The summand of $G^*$ is the Dirichlet convolution of $a$, $1/m$ and $\chi(m)/m$. Bounded partial sums of $\chi$ give $\sum_{uv\le x}\chi(v)/(uv)=L(1,\chi)\log x+O(1)$ by summing $v$ first. Dominated convergence after division by $\log R$ yields $G^*\sim C L(1,\chi)\log R$. The same local polynomials at $T=1$, ordinary Mertens and the fixed-character Euler product give
$$
 (V^*)^{-1}\sim C e^\gamma L(1,\chi)\log z .
$$
Indeed $\sum_{\ell}\chi(\ell)/\ell$ converges by fixed-progression Mertens; taking the limit from $s>1$ identifies the product at 1.

Consequently
$$
 \frac{P}{X'V}\le\frac{e^\gamma}{28\cdot .245}+o(1)<.260,\qquad
 \frac{L}{X'V}=\frac{P-H}{X'V}<-.426
$$
for every sufficiently large perfect square $n$. This **disproves** the [handoff](handoff-015.md) stress test $L\ge-.40 X'V$ for all large $n$. It does not disprove Sun's conjecture or a positive matched margin $L\ge-H+cX'V$ with smaller $c$. No effective crossover, lower bound for $P$, individual far-box estimate or density claim is asserted.
