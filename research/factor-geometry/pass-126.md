# C126: A smaller signed sample and a logarithmic gap above the offset scale

**55/100 (+0).** The near-square sign test has an equivalent auxiliary draw with fewer records but an unproved lower bound. On the separate all-start test, local near-full coverage now needs only a logarithmic scale separation; the residual fourth moment is still unpaid. Neither result ensures a hit at any specified start.

## C1. A smaller auxiliary signed median with the coprime product filters intact

Keep the **original** law, nonzero slope, multiplicity and threshold of [C125 (113b)](pass-125.md) as the target. Here is an equivalent test with at most $X^{.066}$ distinct-coordinate records. It uses a **different** matrix and sampling law proved comparable below, not a modification of (113b) justified by its record count. It may require a large normalization calculation.

### A cutoff change in operator norm

With [C120](pass-120.md)'s notation let $\phi'_0,R',C'$ be defined by exactly its formulas, including Fourier truncation, except that the rational bump sum stops at $Q=X^{.0131}$. Then
$$
             \|R'-R\|^2\ll X^{-.0131+o(1)},\qquad
             \|C'-C\|\ll X^{-.00655+o(1)} .                          \tag{115}
$$
Indeed for $f$ supported on the removed bumps with $D\le q<2D$, $Q\le D\le X^{.24}$, we have
$$
 \langle T_0f,f\rangle
 \ll X^{o(1)}\,\frac{Hh}D
 \min\left(\frac{h+D^2}H,\frac{D^{3/2}+h\sqrt D}H\right)\|f\|^2 .
$$
To see this, in [C110 (83c)](pass-110.md)'s sum of squares write $p=s^2+u_j+ah+v$, $1\le v\le h$, $a\in\mathbb Z$. The weights cost $O((1+|a|)^{-2})$. For fixed $a$, dualize the unweighted sum over $s,j,v$. For any dual coefficients of total squared mass one, their polynomials $A_j$ have restricted squared norms summing to at most the stated minimum up to logs by [C095 (53c)](pass-095.md) and [C096 (55a)](pass-096.md): a common translation of each support does not change either estimate, and $1/(HD)<1/(100H)$ eventually. Meanwhile
$\sum_j |K_j(\xi)|^2\ll (Hh/D)L^2$
there. In fact the rational quadratic has linear Fourier coefficients bounded by $\sqrt{2/q}$; on each block the perturbation $|\beta|\le1/(Hq)$ varies in slope by $O(h/(Hq))$. Bound the boundedly many modes nearest resonance trivially by $h$ and the rest by the first-difference bound summed to $O(qL)$ before the coefficient. As $q\ll h$ each block costs $O(hL/\sqrt D)$. Cauchy in $j,\xi$ against the $A_j$ now gives the display after summing the tails in $a$.

For $D\le\sqrt h$ use $h^2/D+hD$, and above that point use $h\sqrt D+h^2/\sqrt D$. Both are $\ll X^{.4669}$. The dyadic sum costs at most logarithmic losses by the triangle inequality for $T_0^{1/2}$; the bump multiplier is bounded by one. Fourier truncation costs less than any power by C120. Use $\|T_0\|^2\ll X^{.96+o(1)}$ and $X^{-1.44}$ for the remaining factors. This gives (115) by the Gram identity.

With C124's signed coefficients put $A_{m,a,b}=c_m z_{a,b} C'_{m,ab}$ on the **same** coprime triples $(m,ab)=1$ and zero otherwise. The band $|m-ab|\le X^{.7405}$ remains automatic. Replacing $C$ by $C'$ in [C124's full sum](pass-124.md) costs $\ll X^{.99345+o(1)}$: expand coprimality by Möbius inversion, apply (115) to the vectors $c_m1_{d\mid m}$ and $z_j1_{d\mid j}$ with $z_j=\sum_{ab=j}z_{a,b}$, and use Cauchy over $d$. Both sums of squared vector norms are $\ll X^{1+o(1)}$ by the divisor bound. Thus a lower $-O(X^{.9935})$ on $\sum A_{m,a,b}$ is equivalent to (113b).

### Sampling the signed sum

The Fourier coefficient $\ell^1$ norm of $\phi'_0$ is $\ll X^{.0131+o(1)}$. Each denominator contributes at most
$$
 \frac{1}{Hq}\sum_{n\in\mathbb Z}
 (1+|n|/(Hq))^{-2}\sum_{d\mid(q,n)}d\ll X^{o(1)}
$$
up to a fixed constant, by the Ramanujan sum formula and summation over $d\mid n$, including zero. The nonnegative physical matrix $T_0$ has row and column sums $\ll X^{.48+o(1)}$ by C110. Hence the absolute row and column sums of $C'$ are $\ll X^{.0262+o(1)}$. In particular $U=\sum|A_{m,a,b}|\ll X^{1.0262+o(1)}$, using the divisor bound for the signed ordered-pair multiplicities. A fixed $m$ has mass at most $X^{.0262+o(1)}$; a fixed $a$ or $b$ at most $X^{2/3+.0262+o(1)}$ since the other factor is $\ll X^{2/3}$.

If $U\le X^{.9935}$ take the empty sample and score zero. Otherwise draw $N=\lfloor X^{.066}\rfloor$ independent triples with probabilities $|A_{m,a,b}|/U$ and score
$$
             Y'=\frac U N\sum_{\rm drawn}\operatorname{sgn}(A_{m,a,b}).
$$
This is unbiased in the nonempty case and has variance $\le U^2/N\ll X^{1.9864+o(1)}$. By the marginal bounds the probability of any repeat within any one coordinate is $\ll N^2 X^{2/3+.0262-.9935+o(1)}=o(1)$. Thus by Chebyshev the original test is equivalent to the following for some fixed $K'$ on every sufficiently large shell:
$$
       \Pr\{Y'\ge-K'X^{.9935}\ \text{and no coordinate repeats}\}\ge1/2 .
                                                                    \tag{115a}
$$
In the empty case the total itself already lies within the required scale. Absolute values only set sampling probabilities, never the needed lower. No such signed estimate, computational speedup or square-center result is asserted.

## C2. Every interval with $H/(M\log^2 X)\to\infty$

Retain [C125 (114)](pass-125.md)'s $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $L=\log X$ and $X<n\le2X$. Replace its power gap by
$$
                        H/(ML^2)\longrightarrow\infty .                 \tag{116}
$$
For every fixed $\delta>0$, in **every** such interval of $H$ starts, all but at most $\delta H$ starts have $\gg_\delta M/L^2$ actual prime pairs in $V$. On those rows the [C120](pass-120.md) repriced sparse bill still vanishes on every certified member: the full prime log mass $\gg_\delta M/L$ beats $\lambda M$ and the role errors after division by $\kappa$. This is not a rate in $\delta$, an estimate on the remaining fourth moment or a claim at $H=M$.

### Freeze the short parameters in the polynomial sieve

Write $R_1=H/M$, $R=\lceil3R_1\rceil$. Use [C123](pass-123.md)'s positive sieve $\nu$ with fixed complexity large enough for C123–125. In its CRT calculation let some parameters $\mathbf t$ have length $\asymp R$ in $[-O(R),O(R)]$, keeping the other variables, including the common free additive variable, on intervals of length $\gg M$. Use full box normalization. At each fixed short tuple the relevant forms have fixed polynomial differences in the long and short variables; suppose that after freezing the tuple there are $j$ distinct polynomials in the long variables, among $m$ forms with multiplicity. We use two estimates:

1. The mean of the product of $m$ positive weights $\nu,\Lambda_w,\Lambda_v$, for fixed $v\ge w$, is $\ll_{w,v}L^{m-j+o(1)}$ on each such tuple, and $\ll_{w,v} L^{m-j}$ on averaging over the short box when the $j$ distinct forms stay distinct. The latter holds also with any restriction to tuples preserving those distinctions, in full normalization. For a fixed list of distinct forms the averaged constant can be taken independent of $w,v$.
2. When all forms stay distinct and a slot is signed as in C123, the signed mean is $\ll 1/w+o_{w,v}(1)$ after short averaging, even taking absolute values **after** the long average. The same polynomial masks and fixed-complexity majorant expansions as in C123 are allowed.

Indeed, replace the long variables only by complete residue means, uniformly in the short parameters. The C123 error is still power small since each replaced side has length $\gg M$; choose its $\rho$ accordingly. For each pair of distinct forms choose one nonzero coefficient of the difference as a polynomial in the long variables; this coefficient is itself a nonzero fixed polynomial in the short variables. Let $D$ be their product. At $D\ne0$ the normalized local mean for the distinct survival conditions is
$$
                   1+O_m(p^{-2}+1_{p\mid D}/p)
$$
outside fixed small primes, by the root bound. Put $P(D)=\prod_{p\mid D}(1+C_m/p)$ with a sufficiently large constant. An upper for the normalized products is $O_m(P(D))$. Each repeated condition costs at most one more inverse survival product, $O_{w,v}(L)$, by Mertens. For truncated factors the block moment and telescoping proof of C123 works with **all $m$ copies**, including repetitions: after block normalization the additive error is $O_m(e^{-2(B+i)/m})$ on block $i$. Multiply through using upper factors at least one, including the repetition costs; their product is $\ll_{m,w,v}L^{m-j}P(D)$. In the distinct signed case the truncation error is $\ll_m P(D)/w$ and the terms after exact survival agree through $w$; the larger primes cost at most
$$
          O_m\left(P(D)\left(w^{-1}+\sum_{p>w,\ p\mid D}1/p\right)\right).
$$
No division by a small-prime joint survival is needed.

For every fixed $b>0$ the short-box mean of $P(D)^b$ on $D\ne0$ is bounded. Expand with coefficients $\ll C_b^{\omega(d)}/d$ at squarefree $d\mid D$. For $d\le R$ the root proportion is $\ll C^{\omega(d)}/d$ by CRT, since each short side has length $\asymp R$ and only finitely many primes divide all coefficients. For $d>R$ the divisor bound and $|D|\ll R^{O(1)}$ give $R^{-1+o(1)}$. The same calculation with a prime $p>w$ marked in the expansion bounds the last displayed average by $O(1/w)+o(1)$: the marked sum through $R$ gains $\sum_{p>w}O(1/p^2)$. Where $D=0$ but the specialized forms are still distinct, choose alternative nonzero coefficients on the tuple. Their product is still $R^{O(1)}$ in absolute size, hence its local loss is $R^{o(1)}$ on an $O(1/R)$ fraction of tuples. These arguments give both estimates, partitioning by the finitely many possible choices of distinct forms if necessary.

### Pay the true coincidences before further Cauchy steps

In [C123 (110)](pass-123.md)'s signed proof the first square introduces $r$ and the second $s$. Discard $r=0$ **before** the second Cauchy: after normalization its contribution is $\ll_w L/R$ by the repeated sieve bound on $\tau(P)^2$ with both other inputs bounded. In the second square discard $s=0$ at cost $\ll_w L^2/R$ by that bound on $\tau(P)^2\tau(P-(2k-1)r-r^2)^2$, since $r\ne0$. Both errors are $o_w(1)$ by (116). At fixed $r,s\ne0$ the four signed arguments differ from $P$ by
$$
 0,\quad -(2k-1)r-r^2,\quad -(2k+2h-1)s-s^2,\quad
 -(2k+2h-1)s-s^2-(2k+2s-1)r-r^2 .
$$
The long variable $h$ separates the two pairs and $k$ separates each pair internally, even if $r=\pm s$. The subsequent Cauchy steps removing the odd slopes preserve distinctness since all signed slopes are even; one may remove equal odd slopes together. All their fresh shift variables have length $\asymp M$. The signed estimate above applies, proving (110) here too.

In [C124 (112a)](pass-124.md) the Fourier spacing argument needs just $R\to\infty$ and $R/M\ll X^{-.05002}$. In the fourth moment for (112b), group $0,t_2,t_3,t_4$ by their $j$ distinct values, summing over $j-1$ free short variables. Distinct shifts give distinct polynomials in $a,k$. A repetition pattern now costs $\ll_w (L/R)^{4-j}$, so boundedness is retained. In (112c) remove $t=0$ before affine elimination: the quadratic slot and linear slot are distinct polynomials, with only the latter doubled, at cost $\ll_{w,v,K} L/R$. For $t\ne0$ the slopes $0,-2t,1,1-2t$ are distinct. The C124 Cauchy steps thus retain distinct specialized polynomials, the quadratic copies separated by the fresh mixed term $2ks$. Apply the frozen signed estimate, including the positive-majorant bounds in intermediate Cauchy factors. This restores (112) with the same order of fixed parameters.

Finally [C125 (114a–b)](pass-125.md) needs only $R\to\infty$ here. [KKL Corollary 2.1](https://arxiv.org/pdf/2407.08636v3#page=13) allows any finite indexing set; its direction multisets stay in $[-O(H),O(H)]$, and the atom bound $O_\gamma(1/(MR))$ uses $R=o(M)$. The dual patches, containing intervals of length $4M$ and exceptional left-endpoint count are unchanged. So are the fixed-wheel lower on length $M/10$ and the CRT mean of its inverse over $H$ starts. C125's final argument gives (116).

**Mutual check.** C2 checked C1's translated arc bounds, cutoff exponents, coprime inversion, coefficient sums and sampling errors. C1 checked C2's frozen CRT and marked-prime sums, repeated-slot costs, slope separations and transfer through C125. Both checks are internal.
