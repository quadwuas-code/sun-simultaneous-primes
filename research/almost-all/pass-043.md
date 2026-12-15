# A043: Removing all local-unit restrictions on a high-high block

Use [A042](pass-042.md) with $X<mr^2\le2X$, fixed squarefree $m>0$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$, the same moving smooth windows and legal cell modulo squarefree $W\le L^{A_0}$. The simultaneous-prime scale is $\mathcal N=F_m I_X/N_{PQ}(W)\sim LU$; the signed two-factor gate instead uses $U$.

## A1: No parity or coprimality exclusions on the norm

Take [A040](pass-040.md)'s $\mathcal B_\eta$ with the $d$ cutoff already raised to $X^{.2319}$ by A042. Its entire portion
\[
       e\le X^{.3265},\qquad d\le X^{.65}                      \tag{1}
\]
is $O_A(\mathcal N L^{-A})$ for each fixed $A$. In particular we do not assume $Q$ is odd or $(e,Q)=1$. The existing wedge restriction $e^{3/2}d>X^{.989}$ forces $d>X^{.49925}$ in (1). This observation is used only for the lengths below.

### Large shared primes charged before splitting ideals

Write $h=(e,Q)$, a squarefree divisor of $(P,Q)$, not just $(e,d)$. For $h>L^C$ use a union bound over $h\le X^{.3265}$. At a prime divisor, $k(k-1)=0$ and $mr^2=-k$ give at most three residue pairs except at the finitely many primes of $m$, where a constant depending on $m$ suffices. The number of physical points in the union is therefore
\[
 \ll_m X^{.99}\sum_{h>L^C}\frac{\mu^2(h)3^{\omega(h)}}{h^2}
 \ll_m X^{.99}L^{-C/2}.
\]
Indeed both side lengths of the full rectangle exceed $h$, and $\sum 3^{\omega(h)}\mu^2(h)/h^{3/2}<\infty$.

All fixed moments of $2^{\omega(P)}$ and $2^{\omega(Q)}$ separately on the full rectangle cost $O(X^{.99}L^{O(1)})$. For either $n=P,Q\le3X$ set aside the at most 21 primes $>X^{.05}$ of $n$, and greedily group its smaller distinct primes into products $\le X^{.1}$, starting a new group only when the next would overflow. Each completed group exceeds $X^{.05}$, so there are at most 22 groups. Bounding their weights by the largest gives, for any fixed $j>0$,
\[
 2^{j\omega(n)}\ll_j
    \sum_{\substack{t\mid n\\t\le X^{.1}}}\mu^2(t)2^{22j\omega(t)}.
\]
The local fraction is $1/p$ for $P$ and at most $2/p$ for $Q$, so CRT and the prime harmonic sum give the assertion. Apply Hölder with exponents $2,4,4$ to the physical union and the two divisor charges. This absorbs both divisor logarithms and every fixed log loss on choosing $C$ sufficiently large. This step is before signed expansions.

### Small $h$ including nonunits

Set $e=he'$ with $h\le L^C$, $h\mid P,Q$, $(e',2mWhQ)=1$. The extra exclusions at $2m$ are automatic, since there $p\mid P$ implies $p\mid Q$. Conversely these constraints with $e'\mid P$ give exactly $(e,Q)=h$ for squarefree $e$. Now $(e,d)\le h\le X^\eta$ for each fixed $\eta>0$ and sufficiently large $X$. Use A042's ideal inclusion-exclusion for $d\mid Q$ with
\[
     (\alpha)=(g)\mathfrak d\mathfrak v,\quad
     \alpha=k+r\sqrt{-m},\quad d=g N\mathfrak d.
\]
No restriction between $g$ and $h$ is imposed. Even $g$ is allowed: $g\mathcal O\mid(\alpha)$ implies at least $g\mid2r,2k$ since $2\mathcal O\subset\mathbb Z[\sqrt{-m}]$. Thus $g>X^{.001}$ still saves a power by A042's lattice argument. For smaller $g$ take dyadic lengths
\[
    U_1\gg X^{.49825},\quad U_2\gg X^{.349},\quad
    U_1 U_2\asymp X/g^2 .
\]
Here $N\mathfrak v=Q/(gd)$.

Apply A042's curve expansion only at $e'=qt$ with nonprincipal support $q$. To avoid an invalid auxiliary unit assumption, use [A024](pass-024.md)'s class lattices $\mathfrak c,\mathfrak c^{-1}$ for the two ideal factors, so $\alpha=g\beta\gamma$. Split $\beta,\gamma$ into residue classes on those lattices modulo $M=4mWh$. This costs at most log powers and fixes $g\beta\gamma\bmod M\mathcal O$, hence membership in the order, the cell and $h\mid P,Q$ even at two. Indeed $M\mathcal O\subseteq (M/2)\mathbb Z[\sqrt{-m}]$. **Do not** expand the auxiliary conditions in characters on units. At $q$, coprime to $M$, the ordinary unit character expansion still separates on the two lattices as in A024, and $(t,Q)=1$ splits as in A042. The restriction $e^{3/2}d>X^{.989}$ for fixed $e,g$ cuts only the $\mathfrak d$ slot.

For $q>L^D$ apply A042's dyadic angular estimate with these lengths: the single terms have exponents $-.349/4+.005$ and $.3265/2-.349/2+.005$. The two-factor bounds after summing with $g^{-2}$ have exponents
\[
 .3265/2-.25+.01,\qquad .3265-.25-.349/4+.01=-.00075,\qquad
 1.5(.3265)-.49=-.00025 .
\]
The last incurs a logarithm, harmless as before. Use $\epsilon=.00001$ and take $D$ sufficiently large **after** $C$. The additional log in $\log e=\log(hqt)$ is harmless. For $q\le L^D$ fix the norm factorization and point first. The $t$ interval may have a $d$-dependent lower bound but both endpoints, when nonempty, are at least $X^{.3232}/(hq)$. The same ordinary $\mu(t)b(t)\log(hqt)$ cancellation with excluded primes of $2mWhqQ$ holds uniformly by A042. This proves (1).

Consequently, besides the prior wedge and gcd conditions, one may impose
\[
          e>X^{.3265}\quad\textbf{or}\quad d>X^{.65}
\]
on the residual sum. This is a union, **not** a simultaneous raising of both cutoffs.

## A2: A less demanding sufficient bound on the original signed tail

Use [A037](pass-037.md)'s $G,K$, [A039](pass-039.md)'s $H_d$, and the **full** [A042](pass-042.md) tail
\[
 \mathcal R=-\sum_{d>X^{.2319}}\mu(d)\log d\,H_d,\qquad
 K/U=\mathcal V_H+\mathcal R/U+o(1),\qquad \mathcal V_H>.166 .
\]
No change to the mask or to the successful population is needed. We improve the actual sufficient threshold by reducing the upper prices charged against $M_0+K$ in A037. All letters in the volume arguments below denote limiting base-$X$ prime **exponents**. The fixed mesh approximations in A038 are permitted because all level inequalities have a strict margin.

### A higher level except on one small four-factor set

The shorter group in $[.25,.38]$ permits level $.2399$ by [A038 (1)](pass-038.md), since $\min(.24,.392-.4\cdot.38,.25-.01)=.24$. A038's four-factor level $.2319$ remains available everywhere.

* For four factors $p\le u\le v\le w$ on the positive support, $p\ge.0808$ and $u\ge.210$. Use $w$ if $w\le.38$; otherwise try $p+u\ge.2908$. Failure requires $p+u>.38$ and $w>.38$, hence $.21\le u\le v<.24$ and $.38-u<p<.62-u-v$. In particular $.14<p<.20$ and the weight is $1/2$. The width in $p$ is at most $.24-v$. Integrating over $u,v$ gives exceptional weighted volume at most
\[
 \frac{.5\cdot.03^3}{6\cdot.21^2\cdot.14\cdot.38}<.000960 .
\]
* For five factors the least exponent $p\le.16$, and with the next exponent $u$ we have $.2908\le p+u\le p+(1-p)/4\le.37$. For the triples missed by $K$ the least exponent alone lies in $[.322,1/3]$. The four-factor terms charged a **second** time for $K$ have largest exponent $w>.420$ in the interior, hence $p+u<.37$. These all use $.2399$.

### Integrate the actual extra four-factor shape

In the extra four-factor part of $K$ put $b=u+v$ and $z=.0808$. Then $p$ has weight $1/2$, $.42<b<.4596$, $.21<u\le b/2$, $z\le p<1-2b$, and $w=1-b-p>b$. Endpoints are immaterial for volume. Integrating the unordered shape once, first in $u$ and $p$, gives
\[
 \frac12\int_{.42}^{.4596}
 \log\frac{b-.21}{.21}\,
 \log\frac{(1-2b)(1-b-z)}{zb}\,\frac{db}{b(1-b)}.
\]
The first logarithm is at most $(b-.42)/.21$; the second $g$ is concave since
$g''=-4/(1-2b)^2-1/(1-b-z)^2+1/b^2<0$.
Its tangent at $.4596$ is $(2/z+2/.4596)(.4596-b)$. With $b(1-b)\ge.42\cdot.58$, the volume is therefore at most
\[
 \frac{.5(2/z+2/.4596)\cdot.0396^3}{6\cdot.21\cdot.42\cdot.58}<.002945.
\]
This replaces the looser $.007231$ on the **second** debit only.

Restoring [A038 (3)](pass-038.md)'s bookkeeping, the four/five base volume $.104177$ and missed-triple volume $.002886$ give
\[
 \liminf \frac{2G}{U}\ \ge\
 1.487-\frac{2}{.2399}(.104177+.002886+.002945)
 -\left(\frac{2}{.2319}-\frac{2}{.2399}\right).000960
 +.166+\liminf\frac{\mathcal R}{U}.
\]
The constant on the right is $>.73560$. Thus a new sufficient comparison is
\[
 \boxed{\liminf\mathcal R/U\ge-.735 .}
\]
It would give positive mass on the original prime-$Q$, squarefree-at-most-two-factor-$P$ support and [A033](pass-033.md)'s positive-fraction row consequence. We have **not** obtained that comparison. This is a change in what would suffice, not an observed tail estimate.

**Mutual checks.** A2 checked the shared-prime moment argument, nonunit auxiliary residues, angular lengths and exponents. A1 checked the regrouping, exceptional support, both volume bounds and the resulting constant (about $.7356084$). Both sign these proposed internal deductions.

**Milestone 50/100 (+0).** Neither the two-factor threshold nor the strict simultaneous-prime bound has been met. No all-input claim.
