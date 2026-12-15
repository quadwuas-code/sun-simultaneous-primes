# B057: Composite sign after adaptive factor tests and the suppressed sample

**45/100 (+0).** Both workers derived and cross-checked the two results. A necessary obstruction on the actual input is not an upper bound excluding it.

## B1. Uniform signed cancellation on all short marked composite rows

Fix $K,C>0$, $0<\nu<1/2$, and use [B055](pass-055.md)'s high-half $P,U,\lambda=P-r_nU,S_n,T_n$. Put $L=\log Y$. For a suitable
$$
 z=\exp\!\left(c(Y)L\frac{\log\log L}{\log L}\right),\qquad c(Y)\asymp_{K,C,\nu}1,
$$
write $\mathcal G$ for the **squarefree**, $z$-rough $Q$ rows and
$$
 A_d=2L\sum_{\mathcal G,\ Q\ {\rm composite},\ d\mid Q}\lambda(p).
$$
Uniformly for every $Y<n\le2Y$ with $S_n\ge Y/L^K$,
$$
 A_1=r_n S_n-T_n+o(S_n),\qquad
 \sum_{1<d\le Y^\nu}\tau(d)^C |A_d|=o(S_n).                 \tag{1}
$$
This is a smaller floor than [B056](pass-056.md)'s, but now with the **original** center $r_n$, joint control of all marked projections, and error relative even to the specified thin denominator. No hypothesis on the kernel, Page zero or failure set. The result holds for prime-$Q$ starvation down to this threshold, not to arbitrary positive $S_n$.

**Proof.** Pick $0<\delta<.5-\nu$. Take $h$ the smallest even integer at least $B\log L/\log\log L$, with $B$ sufficiently large, and $z=Y^{\delta/(2h+5)}$. Ignore for now the squarefree condition on $Q$, retaining squarefree $z$-rough $d$. Sieve for $Q$ roughness using [B015](pass-015.md)'s blocks, at even orders $h_j=h+2j$. The upper product and a single correction cost at most $2h+5$ in base $z$; multiplied by $d$ all moduli stay below $Y^{\nu+\delta}$. At the local means the sum of relative errors is
$$
 \ll\sum_{j\ge0}\frac{C_0^{h_j+1}}{(h_j+1)!}\le L^{-B+o(1)}
$$
by [B001](pass-001.md)'s uniform block bounds for some absolute $C_0$, and the factorial estimate. Both brackets therefore have the stated relative precision. In each bracket the CRT means for $P,U$ are the identical factor times their unsifted sizes. In particular the signed difference of the sifted counts at $d$ costs $\ll L^{-B+o(1)}Y f_d(n)$ plus the two bracket discrepancies. Here $\sum_{d\le Y^\nu}^{\flat}\tau(d)^C f_d(n)\ll L^{O_C(1)}$ by Euler product.

The grouped discrepancies cost $O_A(Y/L^A)$ for any fixed $A$ by the **absolute** divisor estimates underlying [B055](pass-055.md) at its first cutoff: $d$ is recovered as the part of the grouped modulus with primes $\ge z$, the block coefficients are bounded and the number of corrections is $O(\log L)$. Thus with $B,A$ sufficiently large the summed absolute cost is $o(Y/L^{K+1})$. As in B056, squareful rough $Q$ cost $O((Y/z+1)L+Y^{2/3+o(1)})$ rows. Each costs at most $\tau(Q)^{1+C}\le \exp(O_C(L/\log z))=L^{o(1)}$ in the sum, since all its prime factors are at least $z$. This also justifies omitting nonsquarefree $d$. Finally, no prime $Q$ occurs for $1<d\le Y^\nu$. At $d=1$ their $2L$-weighted signed sum is $T_n-r_nS_n+O(S_n/L)$ because $\log Q=2L+O(1)$ and $P\le U$. This proves (1).

### Where a failure must hide

On an actual failure $T_n=0$, **any** coefficients $a_1=1$, $|a_d|\le\tau(d)^C$ supported through $Y^\nu$, even chosen after seeing that input, give
$$
 2L\sum_{\mathcal G,\ Q\ {\rm composite}}\lambda(p)
         \sum_{d\mid Q} a_d=(r_n+o(1))S_n .
$$
For example take $\nu=.49$. With $a_d=\mu(d)$ up to that level, every row whose product of prime factors $\le Y^{.49}$ lies in $(1,Y^{.49}]$ cancels exactly. The remaining signed excess comes only from **at most four factors all above $Y^{.49}$**, or **multiple factors below or at that threshold with product exceeding it**. Either part may have either sign. For a nonnegative version use instead $(\sum_{d\mid Q,\ d\le Y^{.245}}\mu(d))^2$: the grouped coefficients are bounded by $\tau(d)^2$, and the same alternative holds at $.245$ with at most eight factors on the first side. These are restrictions on the unpaid sign, not assertions that it is small. In particular the terms with several factors cannot be bounded by multiplying incidences for individual factors.

## B2. Pay the triple debit on the *same* suppressed scale

Under [B056](pass-056.md)'s possible Page hypothesis take $t\ge.97$ and legal $(a,b)$ with $\chi(p_0)=+1$, $p_0=a+b$. For **either** sign of $\chi(Q_0)$, in that progression pair,
$$
 \sum U(p)\Theta(Q)>.1034\,\Delta Z_{a,b}.
$$
In particular summing the $\varphi(w)/2$ positive unit classes $b$ at $a=0$ gives
$$
 \sum_{w\mid n} S_n>.0517\,(1-t^2)\,\frac{3Y^2}{4w}\bar V^{(w)}(Y^{.10}).
$$
This is pooled, **not** relative control on $F_H$ or a pointwise lower. No such real zero is asserted.

**A matching switch.** On a fixed [B045](pass-045.md) shape $p=q_1\cdots q_j$ of increasing primes $\ge Y^{.10}$ (also allow a single prime, or a semiprime with a fixed smaller-factor cut), let $D_d$ be the integer row count in this progression pair with $d\mid Q$. Put $\eta_j=1+(-1)^j\chi(p_0)t$. The zero-test mass and aggregate absolute errors for squarefree $d\le Y^{.999}$ coprime to $w$ satisfy
$$
 D_1=(M_j+o(1))\frac{3Y^2\eta_j}{4w\varphi(w)L},\qquad
 \sum_d\tau(d)^C|D_d-g(d)D_1|\ll_{A,C}\frac{Y^2\eta_j}{w\varphi(w)L^A}.
$$
Here $M_j$ is the ordinary ordered exponent integral of B045 for the shape ($M_1=1$ for primes).

Indeed at fixed $p\equiv p_0\bmod w$ the $k$ length $J(p)$ in B045 contributes $J(p)K_{d,0}(p)/(dw)$ by CRT, error $O(\tau(d))$, costing $Y^{1.999+o(1)}$ summed. Even $d$ give zero. Expand $K_{d,0}(p)=\sum_{e\mid d}\chi_e(1-4p)$. Above $e>\exp(L^{.34})$, the ordinary large sieve on $4p-1$ with coefficients restricted by shape and class, weighted by $J(p)/Y$, costs on $e\asymp E$ up to fixed log powers $Y^2(E^{-1/2}+\sqrt{E/Y})$ as in B056; the proposed means cost $\ll Y^2L^{O_C(1)}/E$. Both save sufficiently since $E\ll Y^{.999}$ and $\eta_j$ obeys B056's class-number lower.

Below the cut apply B056's Page estimate modulo $ew$ to each prime variable. The density in a unit class $r$ is $(1-\chi(r)x^{\beta-1})\,dx/(\varphi(ew)\log x)$. Replace variables successively: at fixed other product $m$ each admissible interval has endpoints $\asymp Y/m\gg Y^{.10}$, $J$ has variation $O(Y)$, and the other variables have at most polylogarithmic reciprocal mass. Thus errors $Y^2\exp(-c\sqrt L)$ absorb all small class sums and harmonic modulus losses. For products restricted to $p_0\bmod w$, averaging the density factors over unit tuples leaves **only** $1+(-1)^j\chi(p_0)(\prod x_i)^{\beta-1}$, since all proper nonempty character products average to zero. This freezes at $\eta_j$ with relative $1+O(1/L)$; independently, modulo $e$ the mean Jacobi multiplier is $\mu(e)/\varphi(e)$. Use the *same unfrozen integral* also at $e=1$ for the discrepancy estimate. B045's ordinary exponent integration then proves the $D_1$ formula. This accounts for both signs before sifting any rows.

Apply B045's upper square on $Q$, radius and cutoff $Y^{.999/2}$, omitting primes of $w$ as in [B050](pass-050.md). In B056's positive credit the only debit consists of triples. Their two half-charge shapes at $c=.10,y=.301$ are contained in [B048](pass-048.md)'s shapes at $c=.10,y=.28$. In units $\Delta Z_{a,b}$ their total cost is at most
$$
 \frac{.2(.88045+.05882)}{.56145\cdot.999}\frac{1-t}{\Delta}+o(1)<.17002,
$$
since $(1-t)/\Delta\le1/(1+t)$. Subtract from $.27350$; every surviving weight is at most one. This proves the assertions. It leaves open how much comes from genuine prime $p$.

Joint B1/B2 signoff.
