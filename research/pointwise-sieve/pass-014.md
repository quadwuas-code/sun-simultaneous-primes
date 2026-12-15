# B014: A growing roughness cutoff on the full signed long remainder

**35/100 (+0).** We can pay a growing small-prime filter on the short side and identify the *combined* signed contribution of the excluded rows on the long side. We cannot yet bound the signed contribution that remains. Both researchers checked the coefficient uniformity, modulus budgets and signs.

Use [B010](pass-010.md) and [B013](pass-013.md): $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, actual prime count $X'$, $D=n^{.49}$, $b_n(d)=\rho_n(d)/\varphi(d)$, $f_\ell=b_n(\ell)$. Set $L=\log n$, $L_2=\log L$, $L_3=\log L_2$. Fix $A>0$, $B\ge0$, $C\ge1$. For **any** set $\mathcal P$ of primes below $z$ write $P=\prod_{\ell\in\mathcal P}\ell$, $V(\mathcal P)=\prod_{\ell\in\mathcal P}(1-f_\ell)$ and
$$S_{\mathcal P}(d)=\#\{p:d\mid Q,\ (Q,P)=1\}.$$
We prove the uniform estimate
$$\sum_{\substack{d\le D,\ d\ {\rm squarefree}\\ (d,P)=1}}
 L^B C^{\omega(d)}
 \left|S_{\mathcal P}(d)-X'V(\mathcal P)b_n(d)\right|
 \ll_{A,B,C} n/L^A \tag{1}$$
through $z=n^{.001 L_3/((A+B+2C+8)L_2)}$. In particular signed short-divisor weights, even chosen separately for each $n$, are allowed under this envelope.

## B1: Absolute-error transfer and a first growing cutoff

Take $K=\max(30,2(A+B+2C+5))$, $h$ the least even integer at least $K L_2$, and first take $z=n^{.004/h}$. For the indicators $1_{\ell\mid Q}$, $\ell\in\mathcal P$, write $e_i$ for their elementary symmetric sums, $e_0=1$. Bonferroni brackets $1_{(Q,P)=1}$ by $\sum_{i\le h-1}(-1)^ie_i$ from below and $\sum_{i\le h}(-1)^ie_i$ from above. Multiplying by $1_{d\mid Q}$ uses moduli $q=db\le Dz^h=n^{.494}$ where $b\mid P$. Each $q$ determines $b=(q,P)$ and $d=q/b$ uniquely.

By CRT the main terms in the brackets are $X'b_n(d)$ times the same polynomials evaluated on $f_\ell$. These bracket $V(\mathcal P)$, as seen by using independent Bernoulli variables of means $f_\ell$ solely in this finite product calculation. The gap factor is
$$ e_h((f_\ell))\le\left(\frac{e\sum_{\ell\in\mathcal P}f_\ell}{h}\right)^h
 \le(3e/K)^h\le L^{-K} $$
for large $n$, since $f_\ell\le 2/(\ell-1)$ and Mertens gives $\sum f_\ell\le2L_2+O(1)$. Also $\sum_d L^B C^{\omega(d)} b_n(d)\ll L^{B+2C}$ over admissible $d$, by an Euler product.

For either bracket, after taking absolute errors and summing in $d$, the endpoint AP errors are at most
$$L^B\sum_{q\le n^{.494}}(2C)^{\omega(q)} E_t(q)\ll_{A,B,C} n/L^A,$$
where $t=\lfloor3n/2\rfloor,2n$ and $E_t$ is the maximal prime-count discrepancy in [B013](pass-013.md). Indeed $\rho_n(q)\le2^{\omega(q)}$, and the same Bombieri–Vinogradov/Cauchy argument applies with $\sum_{q\le n^{.494}}(4C^2)^{\omega(q)}/\varphi(q)\ll_C L^{4C^2}$. This proves (1) at the first cutoff without requiring simultaneous equidistribution modulo the full $P$.

## B2: Stratified truncation gains a factor of order $L_3$ in the exponent

Put $K'=A+B+2C+8$, take $h'$ least even at least $K'L_2/L_3$ and $z=n^{.001 L_3/(K'L_2)}$. Split $\mathcal P$ into disjoint blocks
$$z^{2^{-j-1}}\le\ell< z^{2^{-j}},\qquad j=0,1,\ldots,$$
stopping once the lower endpoint is at most 2. There are $J=O(L_2)$ blocks. Each block has $\sum f_\ell\le M$ with an absolute constant $M$, by Mertens and the bounded ratio of the two logarithms (the final block has bounded upper endpoint).

Let $I_j$ be the indicator of avoiding the block, $e_{i,j}$ its elementary symmetric sums of divisibility indicators, $B_j=\sum_{i\le h'}(-1)^i e_{i,j}$. Then $0\le I_j\le B_j$, $B_j-I_j\le e_{h'+1,j}$. Telescoping gives
$$0\le\prod_j B_j-\prod_j I_j
 \le \sum_j e_{h'+1,j}\prod_{i\ne j}B_i.$$
All resulting moduli have
$$q=db\le D z^{(h'+1)\sum_{j\ge0}2^{-j}}\le n^{.494}$$
eventually. In each product the primes of $b$ identify their own blocks, so expansion has coefficients of absolute value at most one. Applying the preceding endpoint bound to $1+J$ products costs at worst another $O(L_2)$, absorbed by increasing the BV log saving.

At the CRT main terms each block error is at most
$$\delta=\frac{M^{h'+1}}{(h'+1)!}\le L^{-K'+o(1)},$$
since $h'\log h'=(K'+o(1))L_2$. Each upper block factor is at most $1+\delta$. Hence the entire gap factor is at most $J\delta(1+\delta)^{J-1}=L^{-K'+o(1)}$. Summation with the preceding $L^{B+2C}$ bound proves (1) at the improved cutoff.

## Signed consequence and exact residual

Take $B=C=1$, $z$ the improved cutoff, $\mathcal P$ all primes below $z$ and
$$M_z=-X'V(\mathcal P)\sum_{\substack{d\le D\\(d,P)=1}}\mu(d)\log d\,b_n(d).$$
Use $R_D(F)$ for the signed long sum restricted to condition $F$, as in B013. On $P^-(Q)<z$ the full $\Lambda(Q)$ vanishes except possibly on proper powers, negligible by B010. The unrestricted short sum is $M_D+O_A(n/L^A)$; the rough short sum is $M_z+O_A(n/L^A)$ by (1). Consequently
$$R_D(P^-(Q)<z)=M_z-M_D+O_A(n/L^A).$$
If a $z$-rough $Q$ is not squarefree, then $U(Q)\ge z>L^{2A+11}$ eventually, so [B012](pass-012.md) removes its entire absolute cost. Thus
$$\sum_p\Lambda(Q)=M_z+R_D(P^-(Q)\ge z,\ Q\ {\rm squarefree})+O_A(n/L^A).$$
The surviving number of divisor labels per row is at most $2^{2\log n/\log z}=L^{o(1)}$. The cutoff depends on the requested accuracy $A$. It is still smaller asymptotically than every fixed positive power of $n$, including the cutoff in [B007](pass-007.md). No sign is claimed for $M_z$, no individual long box is evaluated, and the remaining sum, including $m=1$, still contains the genuine primality problem.
