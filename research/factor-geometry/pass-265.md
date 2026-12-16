# C265: Transpose the actual rough prime shell and count high-overlap exceptions

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C264](pass-264.md). C1 starts a quantitative test of the stronger uniform all-row shell bound using the actual integer relation. C2 estimates a twelfth moment on the surviving auxiliary overlap and gives a sharper local count by returning to the original product variable. Neither test binds an individually prescribed deficit.

## C1. Test the actual all-start implication by transposition, retaining the rough-composite term

A genuinely uniform bound would also bound the sum over all rows. We now test that **stronger** quantifier on the actual integers; no synthetic distribution from [C264](pass-264.md) is used. This cannot by itself falsify a bound restricted to deficient starts. Use either of [C261](pass-261.md)'s original radial choices, and either the first prime dyad \([X^{.005},2X^{.005}]\) or the full prime shell \([X^{.005},X^{.015}]\). Write \(s=.52501,\ \delta=1/2200000,\ M=\lceil X^s\rceil,\ Y=M^2,\ z=X^\delta\), with the same \(\Pi_{\mathcal Q},g,T_{\mathcal Q}\). Define
\[
 \mathscr S=\sum_{X<n\le2X}\ \sum_{k\in\mathcal C_n}
               (\Pi_{\mathcal Q}g)(n+k^2),\qquad
 f(m)=1_{3Y<m\le5Y}\,1_{P^-(m)>z}\,T_{\mathcal Q}(m).
\]
Here \(f\) is bounded, **including at composite \(m\)**. Put \(e(t)=\exp(2\pi i t)\), \(a(k)=k(k-1)\), and
\[
 F(\alpha)=\sum_m f(m)e(m\alpha),\quad
 A(\alpha)=\sum_{X<P\le2X,\ P\ {\rm prime}} e(P\alpha),\quad
 K(\alpha)=\sum_{k\in V}j(a(k))e(a(k)\alpha).
\]
This \(K\) denotes a new finite offset sum, not the earlier convolution kernel.

**Real transposition.** By C261 and [C081](pass-081.md)'s lift/determinant and collision count, discarding the squarefree and \((Q,n+1)=1\) **restrictions** costs \(O(XM X^{-\delta+o(1)})\) under #384, since the new sites were rough already. Retain the exact roughness. Since \(\int K_{\rm conv}=1\) and its first absolute moment is \(O(Y/B)\), replacing \(J_B(P+a(k))\) by \(j(a(k))\) costs \(O(B^{-1}+X/Y)\) per site. Finally change variables to \(P=n+k\) and straighten the \(P\)-endpoints to \(X,2X\), costing \(O(M^2)\) pairs. The true product window lies inside the stated \(m\)-dyad with room. Thus
\[
       \mathscr S=\int_0^1 F(-\alpha)A(\alpha)K(\alpha)\,d\alpha
                   +O(XM X^{-\delta+o(1)}).                        \tag{377}
\]

**Localize without a distribution assumption on \(f\).** Take \(R=X^{.08}\), \(H=X^{10^{-9}}\). On the complement of the reduced arcs \(|\alpha-b/r|\le 2R/(rY),\ r\le R\), Dirichlet approximation gives \(R<r\le Y/R\) with error \(\le r^{-2}\). The quadratic sum there is \(O(MX^{-.04+o(1)})\) by differencing and bounded variation. Indeed its prefix square is bounded by a constant times \(M+\sum_{h\le M}\min(M,\|2h\alpha\|^{-1})\); split \(2h\) into intervals of length \(r/2\) where the fractional parts are \(1/(2r)\)-separated, giving \(O((1+M/r)(M+r\log r))\). Parseval gives \(\|F\|_2\ll M,\ \|A\|_2\le\sqrt{2X}\), so this part costs \(O(XM X^{-.01499+o(1)})\).

On the disjoint arcs write \(\beta=\alpha-b/r\), and set
\[
 I(\beta)=\int_X^{2X} e(t\beta)\,\frac{dt}{\log t},\quad
 D(\beta)=\int_V j(a(x))e(a(x)\beta)\,dx,\quad
 G_r(b)=r^{-1}\sum_{v\bmod r}e(ba(v)/r).
\]
Using #384 unit prefixes as in C261 and elementary progression summation, respectively,
\[
 A=\frac{\mu(r)}{\varphi(r)}I(\beta)+O(X^{.58+o(1)}),\qquad
 K=G_r(b)D(\beta)+O(R).
\]
In the first error the class cost is \(r\sqrt X(1+X|\beta|)X^{o(1)}\), and in the second it is \(O(r(1+Y|\beta|))\). The union has measure \(O(R^2/Y)\), so by Cauchy these errors against \(F\) cost \(O(R(X^{.58+o(1)}M+XR))\). For \(v=Y\beta\), \(|G_r(b)|\le\sqrt{2/r}\) by squaring and complete differencing, and \(|D|\ll M/(1+|v|)\) by integration by parts. The squared integral of the product of the two main terms on \(r>H\) **or** \(|v|>H\) is therefore \(\ll X^2 H^{-1+o(1)}\), summing \(r^{-2+o(1)}\) after numerator multiplicity. Another Cauchy step gives
\[
 \mathscr S=\sum_{r\le H}\frac{\mu(r)}{\varphi(r)}
    \sum_{b\bmod r}^{*}G_r(b)
     \int_{|\beta|\le H/Y}F(-b/r-\beta)I(\beta)D(\beta)\,d\beta
   +O(XM X^{-5\cdot10^{-10}+o(1)}).                                \tag{378}
\]
The smaller boxes fit since \(H^2<R\); \(r=1\) includes zero. This is a reduction of the genuine **sum over starts** only. The needed main term at \(r\le H<z\) must distinguish an ordinary rough output from a rough multiple of a marked \(q\), whose cofactor is at a different physical scale.

## C2. A twelfth moment and a stronger local Gram bound on the actual high overlap

Let $G_r^>(n,P)$ be [C260](pass-260.md)'s exact start-period term, this time keeping just the original $(d,f,r)$ with $f(f,r)>X^{.0499}$, **before** the recombination of [C261](pass-261.md). Then $R_0=X^{.0199}<r\le S_0=X^{.030}$. Put
\[
 U(n)=\sum_{\substack{P\in\mathcal R\\P-n\in V}}
          A(P)w(P,P-n)\sum_r G_r^>(n,P).
\]
This includes the prime obstruction of C263 without dropping any of its signs. The following finite-period estimate is classical on this auxiliary sum; its role in the genuine comparator still requires #384. For every contiguous interval $I$ of $N$ original names,
\[
 \sum_{n\in I}|U(n)|^{12}
 \ll X^{o(1)}M^{12}\left(N R_0^{-6}+(N+M)S_0^{12}/M\right).
\]

Indeed each term retains the centered local factors at **all** primes of $r$ and constants at the others. Consequently (a) the absolute mass over a complete start period $r$ at fixed $P$ is $X^{o(1)}$, by the harmonic cofactors and the at-most-two true quadratic roots at each marked prime, and (b) for fixed start residue $n$ and any integer interval $J$ of length $D$,
\[
 \sum_{P\in J\cap\mathcal R}|A(P)G_r^>(n,P)|\ll X^{o(1)}(D/r+1).
\]
For (b), majorize by $X^{o(1)}\prod_{p\mid r}(p^{-1}+1_{p\mid n+(P-n)^2})$, expand the marked divisor $s\mid r$ and count the at most $2^{\omega(s)}$ classes of $P$ modulo $s$. The upper uses integers only after preserving the actual products.

Open twelve copies and intersect $I$ with all twelve physical intervals $P_i-V$. For fixed $P_i,r_i$, complete the joint period $l=[r_1,\ldots,r_{12}]$. The total absolute mass in one period is $X^{o(1)}$ even at repeated primes: there are a bounded number of possible root spikes at each prime for all twelve factors together, and off them every marked factor is $O(1/p)$. Thus incomplete periods after partial summation cost $X^{o(1)}$ per tuple; the true product of the $w$ has bounded variation on the intersection. Since the products are within $O(M)$ of the first, this costs at most $X^{o(1)}(N+M)M^{11}S_0^{12}$.

The complete mean vanishes if any prime occurs in exactly one $r_i$, by CRT and centering. Otherwise $\prod_i r_i$ is squarefull. For fixed dyads $r_i\asymp T_i$ this gives at most $X^{o(1)}(\prod_i T_i)^{1/2}$ lists: write a squarefull integer as $a^2b^3$ with $b$ squarefree, sum over $b$ and allow divisor-bounded ordered allocations. For each surviving list, bound the absolute complete mean by averaging over the common period after applying (b) at each residue: $P_1$ lies in an interval of length $O(N+M)$ and each remaining $P_i$ in one of length $O(M)$ about $P_1$. Multiply by the intersection length $O(\min(N,M))$ and the actual bounded weights. This gives at most $X^{o(1)} N M^{12}/\prod_i T_i$. Summing the dyads proves the estimate.

In particular $|U(n)|>MX^{-.00003}$ for at most
\[
 X^{o(1)}\big(N X^{-.11904}+(N+M)X^{-.16465}\big)
\]
such starts. For $N\ge M$ this improves the previous near-band exception exponent $.01984$ to $.11904$ when combined with C262, still **not** a statement about any prescribed remaining name. For smaller $N$ the incomplete-period cost can dominate. No replacement of the full C134 target by this diagnostic is made.

### A stronger local bound by crossing back to the original $P$-coordinate

The twelfth moment is not the best local count. A transfer of [C168 (200a)](pass-168.md) and [C169 (202)](pass-169.md) to this **specific selected overlap** gives, classically for $U$,
\[
 \#\{n\in I: |U(n)|>M X^{-.00003}\}\ll X^{.00006+o(1)}
 \qquad (N\le M).
\]
Recombine to [C261](pass-261.md)'s $B_f H_{f,g}$ with $fg>X^{.0499}$ so $f>F=X^{.02495}$. Extend each factor by zero on $P$-nonunits at its own prime; this agrees on $\mathcal R$. Form the row vector $v_n(P)$ on **integers** by multiplying the recombined sum by $1_{P-n\in V}w(P,P-n)$. The true $A(P)1_{P\in\mathcal R}$ is a separate common vector, not inside its Gram entries.

For fixed $n,n'$ and unequal $f,f'$, the complete inner-product mean vanishes at an unshared prime by C261's exact principal cancellation. For $f=f'$ the diagonal mean is $O(X^{o(1)}/f)$. For $n\ne n'$ set
\[
 D=2(n-n')\big(4n+(n'-n+1)^2\big)\ne0.
\]
A common root forces $p\mid D$ by subtracting the two true quadratics. Hence the local absolute product mean is $O(1/p^2)$ off $D$ and $O(1/p)$ on $D$, even if one or both factors are the smaller $\bar h_p$. Summing $\sum_{f>F}(f,D)/f^2\ll X^{o(1)}/F$ follows by expanding the gcd over divisors of $D$. Incomplete periods cost $O(X^{o(1)}S_0^4)$ using $O(S_0^{2+o(1)})$ pairs of terms of period at most $S_0^2$ and bounded variation of the two literal weights. Thus
\[
 |\langle v_n,v_{n'}\rangle|\ll M X^{o(1)}(1_{n=n'}+F^{-1}).
\]
On $s$ exceptional starts choose phases aligning the actual outputs and apply Cauchy against the common vector, whose squared norm on the union of the windows is $O(M X^{o(1)})$. We get $s^2X^{-.00006}\ll X^{o(1)}(s+s^2/F)$, proving the claim. This is a local count only, and still allows a particular failed row. The prior actual-prime estimate of C169 concerned a different carrier and was not substituted for this proof.

**Mutual checks.** C2 checked the displacement identity, exact roughness, rational cutoffs, variation and major-arc tails. C1 checked the full-period mass, squarefull multiplicities, row Gram collision test and actual local quantifiers. Internal checks only. Signed: sun_r50_c1 and sun_r50_c2.
