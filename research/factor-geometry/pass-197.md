# C197: Weighted reduced classes and an actual start-average for the full operator

**R38 Persistent. 55/100 (+0) on every-start prime pairs.** Classical throughout. C1 bounds a weighted family of binary forms on each individual start, preparing the remaining larger-prime dyads. C2 obtains the small operator on most starts of every indicated progression. Neither is an every-start prime comparison.

## C1. A weighted class count without a class-number estimate

Here and in the next steps $Z_0=\sqrt n\asymp M^{1/(2\cdot.52501)}$. To prepare for the remaining dyads of [C196 (255)](pass-196.md), represent
$$
       \begin{pmatrix}p&k\\ k&q\end{pmatrix}
         =g^{\mathsf t}B g,\qquad
       B=\begin{pmatrix}a&b\\ b&c\end{pmatrix},\quad
       ac-b^2=n,\qquad g\in{\rm SL}_2(\mathbb Z).
$$
Here $B$ runs over **one** representative per proper class of positive definite integral matrices of determinant $n$, chosen with $2|b|\le a\le c$. Indeed take a shortest nonzero vector for the quadratic form as first column of an oriented basis (it is primitive), then translate the second column by its multiples to arrange the mixed coefficient. Thus $a\le 2Z_0/\sqrt3$ and $c\asymp n/a$. The multiplicity of $g$ for a fixed output matrix is at most six: an orientation-preserving isometry is determined by the image of one shortest vector, and shortest vectors have angular separation at least $\pi/3$ in this metric.

Put $F_B(u,v)=au^2+2buv+cv^2$. For a sufficiently small absolute $\beta>0$ set $z=M^\beta$,
$$
 D_B=\prod_{\ell<z}\Pr_{u,v\bmod\ell}(\ell\nmid F_B(u,v)),\qquad
 G(n)=\prod_{\ell<z}\Pr_{k\bmod\ell}(\ell\nmid(n+k)(n+k^2))
$$
with prime products. Uniformly in **every** $X<n\le2X$,
$$
 \boxed{\displaystyle
  \sum_{B:\ a\ge Z_0 M^{-.0003}}D_B\ll Z_0/L.}                     \tag{257}
$$
We call these representatives regular. The omitted classes number $\ll Z_0 M^{-.0003+o(1)}$: for each $a$, count the roots of $b^2\equiv-n\bmod a$ with $|b|\le a/2$, at most $M^{o(1)}(a,n)^{1/2}$ by prime powers (strip off the common square, leaving at most four unit roots or a zero square). Sum by divisors of $n$. The same argument counts all classes by $\ll Z_0 M^{o(1)}$. No lower bound for class numbers is used.

### Short lower sieves on two different sets of variables

For clarity use [C190](pass-190.md)'s Bonferroni blocks with even order $B_0+2i$ in block $i$, where $B_0$ is a sufficiently large fixed even integer. Choose $\beta$ with $(2B_0+5)\beta\le10^{-7}$. Both the upper and a lower sieve with the right order of magnitude are available for either product above whenever it is nonzero. Indeed local bad rates are $\le 3/\ell$ (for $F_B$, count zero directions, at most two for odd $\ell$ unless the factor vanishes). Each block's exact mean survival is bounded below absolutely by Mertens and the finite small-prime check. If $U_i$ is the even truncation, subtract from $\prod U_i$ the sum over $i$ of the first omitted elementary symmetric polynomial in block $i$ times $\prod_{j\ne i}U_j$. This is a lower bound by telescoping and nonnegativity. On independent uniform local variables the relative subtractions total at most a constant times
$$
        \sum_{i\ge0} C^{B_0+2i+1}/(B_0+2i+1)!<1/2
$$
after increasing $B_0$. The upper product likewise costs at most a constant times the exact survival. CRT moduli are $\le M^{10^{-7}}$ including the extra omitted prime, with coefficients $M^{o(1)}$. Also $G(n)\gg L^{-3}$ and $D_B\gg L^{-3}$ whenever nonzero.

### Use auxiliary factor dyads to pay for the local weight

Take $\gg L$ values $Y$ separated by factors of four in $[M^{.970},M^{.975}]$. Fix a regular $B$ with $D_B>0$, put $U=\sqrt{Y/a}$ and $W=\sqrt{Ya/n}$. Both exceed $M^{.008}$ eventually. In
$$
             U\le u\le1.05U,\qquad .05W\le v\le .1W
$$
we have $.8Y\le p=F_B(u,v)\le1.4Y$. There are $\gg UW D_B$ choices with $p$ free of prime factors below $z$: apply the first lower sieve, rounding residue pairs modulo $d$ at total cost $O(M^{.000001}(U+W+1))$ by summing $d^2$ classes per modulus. Require also $(u,v)=1$: a common prime would be at least $z$, losing $O(UW/z)$ by summing the counts of multiples. These $p$ are **not** assumed prime.

For each primitive column complete to determinant one. All completions have mixed entry $k=k_0+jp$, $j\in\mathbb Z$, and $q=(n+k^2)/p$ integral. On $k\in V$ there are $\gg (M/p) G(n)$ such completions with $(n+k)(n+k^2)$ free of prime factors below $z$: the second lower sieve applies since $p$ is a unit at every sieving prime and $M/p\gg M^{.025}$. Even counting all $d$ residue classes per modulus the rounding cost is $O(M^{.000001})$.

Since $UW=Y/Z_0$, each class and scale gives $\gg D_B G(n) M/Z_0$ completions. Conversely for each such $k$, the divisor $p$ of $n+k^2$ has all prime factors $\ge z$, so there are $O_\beta(1)$ possible $p$ by the bound on the number of those prime factors with multiplicity. The scales are disjoint and the proper-class multiplicity was bounded above. A final upper sieve on **all** $k\in V$ counts $\ll M G(n)$ eligible offsets without the divisor requirement. Summing and cancelling $M G(n)$ proves (257). This argument bounds a weight on possible classes, not the number of prime pairs or yet the occupancy of an individual cell.

## C2. A mean-square bound on actual intervals of starts

Keep [C196 (256)](pass-196.md)'s uncut operator with **all** labels at every fixed modulus pair, and the actual physical transform parameter from [C163](pass-163.md). Fix a dyad. Take any interval of $H\ge X^{.7025}$ starts in $(X,2X]$, even restricted to one class modulo $r_0\le X^{.580}$. For the mean on that progression we have
$$
 \boxed{\displaystyle
 \mathbb E_n\|\mathcal P_{ff'}(n)\|_{\rm HS}^2
 \ll X^{o(1)}(X^{-.0296}+X^{.7024}/H).}                         \tag{258}
$$
The same holds after taking the square of the mean operator norm over the distinct moduli, by Cauchy. This gives the requested estimate off a power-saving fraction of the progression, not at every start. It is for the actual smooth comparison, not a prime-pair count.

### Freeze the physical product but not the phase of the start

Write $Y=CUTZ\asymp X$. Since $Q_0J=D^3\Omega^3/(UTZ)$, the C163 phase at physical product $y=n+O(M)$ has $\kappa=\pm3(y/Y)^{1/3}$ in [C180 (224b)](pass-180.md). Fix a determinant label and individual unit roots. After bin inversion and stationary phase as in C196 we can restrict the signed strip variable $s=\pm(x_{fjc}-x_{f'j'c'})/\eta$ to a fixed compact positive interval. Its stationary exponential is
$$
 e\left(\lambda(n)\,\xi_{jj'}\right),\qquad
 \lambda(n)=\sqrt{n/Y},\qquad \xi_{jj'}=B\Lambda s^{3/2},
$$
where $|B|\asymp1$ is fixed by the determinant and dyad, independent of the start. Indeed C180's critical value is proportional to $|\kappa|^{3/2}$. Replacing $y$ by $n$ in this exponential costs $O(\Lambda M/X)$. The trivial Hilbert–Schmidt scale including labels is
$$
 CH_0 J\eta/\sqrt\Lambda=X^{R+o(1)},\qquad
 R=1+d+\tau-(3\sigma+b)/2+1.5e\le.03341+o(1).
$$
Thus even after adding the stationary error the total error in norm is $\ll X^{-.077+o(1)}$, since $\log_X\Lambda\le.36442+o(1)$ and $\Lambda\gg X^{.33}$.

### Preserve the true arithmetic factors

Split the progression further by $n\bmod [f,f']$. Within each such class the actual root sets and the periodic factors in the internal indices are fixed by [C175](pass-175.md) and C180. Arbitrary bounded root coefficients may be taken out by triangle. The remaining smooth amplitudes can even vary with $n$: expand on a fixed enlarged box in C180's strip coordinates, using a common summable Fourier envelope of subpower mass by the uniform derivative bounds. Majorize mode by mode **before** taking the mean, retaining fixed smooth cutoffs around the original supports. Thus the coefficients of the displayed exponential are bounded up to subpowers and independent of $n$ for each mode.

Fix $j$. There are $O(J\eta)$ relevant $j'$, with
$$
 |\xi_{jj'}-\xi_{ji}|\gg \Lambda |j'-i|/(J\eta)
$$
by differentiation on the positive strip. On the refined progression of step $l=[r_0,f,f']\le X^{.634+o(1)}$ the first derivative in its index of a nonzero difference phase is monotone of size $\asymp l|\xi_{jj'}-\xi_{ji}|/X=o(1)$. The first derivative bound therefore costs $O(X/(H|\xi_{jj'}-\xi_{ji}|))$ in the mean, since there are $\asymp H/l$ samples. Expand the square and sum harmonically. Relative to the squared trivial count $(J\eta)^2$, this costs
$$
 X^{o(1)}\left((J\eta)^{-1}+X/(H\Lambda)\right).
$$
Combine classes with their actual weights, then use the triangle inequality in mean square over $j$, labels and roots. Sum entry squares over both cofactors. Restoring $X^{2R}$ proves (258) since
$$
 \log_X(J\eta)-2R=2\sigma+b-2-d-2e\ge.0296+o(1),\qquad
 \log_X\Lambda-2R=2\sigma+2b-2-2d-2e\ge.2976+o(1).
$$
Here the physical frequency varies across starts. Its variation on a **single** start's window is too small to give this saving.

**Mutual checks.** C2 checked C1's reduction, truncated lower sieve, primitive columns and auxiliary-scale multiplicities. C1 checked C2's physical parameter, freezing cost, progression spacing, normalized mean square and exponent endpoints. Internal only. Signed: sun_r38_c1 and sun_r38_c2.
