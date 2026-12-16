# C361: A unique quadratic mark and the all-cell prime coordinate

**R60 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [C360](pass-360.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Isolate the actual unmarked slice before completing anything

Keep the [C311](pass-311.md) integer carrier, [C320](pass-320.md)'s full $\mathcal I$ and [C360 (558)](pass-360.md)'s **second** route only. Put $I=(.00805,.00810]$, $x_p=\log_X p$, $\eta=.002$, $b=\#\{p\mid y:x_p\in I\}$. Take
\[
 U=\{(q,k)\in\mathcal I:P^-(N)>X^\eta,\ b=1\}.
\]
Uniqueness is the **exact-one cut**, not a consequence of roughness: the other primes may exceed $X^\eta$ and still lie in $I$. A linear prime in $I$ is not a second quadratic mark. Write $\ell$ for the unique one on $y$; squarefreeness and the coprimalities ensure $\ell\mid Q$, $\ell\nmid Pqn(n+1)$. Both $P$ and $y/\ell$ exceed one, hence $h\ge3$, and $\ell$ passes the upper least-prime gate. Keep $h\le399$.

Neither [C321](pass-321.md)'s wedge nor [C322](pass-322.md)'s extension can occur: $\ell$ is not the terminal prime there, and $.00805+.002>.010$. [C328](pass-328.md)'s gap excludes $\mathcal M$. Thus $r=s=0$, $F=1$, and the literal part of (558)'s remaining comparison is
\[
 \sum_U C-\sum_{U\cap\mathcal S} C_+,\qquad
 C=-J\!\!\sum_{\substack{d\mid N/\ell,\ v=\log_X d\le.501\\
                 (d,q\ell)=1,\ P^-(d)>X^\eta}}\!
 \mu(d)\,[w_\theta(v)-w_\theta(v+x_\ell)].                            \tag{560}
\]
This pairs the actual divisors with and without $\ell$, including $d=1$. The support follows eventually from the fixed smoother. On $\mathcal S$ it leaves $-(-C)_+$; it does not discard favorable three- or four-factor sites.

**What can be completed.** On each distinguished incidence, assign every band prime of $d$ to the linear root, and forbid all further unit quadratic roots in $I$ off $d,\ell$. At $p\mid d$ this changes $v_p$ to $1/p$ in-band. Outside $d,\ell$ the extra veto still requires an actual return: ignoring it would count multi-mark sites. Low divisors through $.00070+.00410$ are disjoint from $d$ in prime support, with total rounding exponent at most $.011+.00810+.501+.00480=.52490$. Even one **extra** unrestricted band mark no longer fits this worst-case sum. The genuine low crossings, veto and $h\ge400$ restoration are distinct from a completed model; no second use of [C316 (470)](pass-316.md)'s inherited bill. The $.000541B$ and independent $.72B$ tests remain open.

## C2. All cells, one CRT prime at a time

Keep [C350 (539)](pass-350.md)'s actual graph. Use $a_\dagger$ for $a_0$ with **only** the full in-triple restrictions ($Q_0=X^{.075}$ and the graph with common neighbors). Take [C344](pass-344.md)'s marks $d,m$ of sizes $i,j$. For a CRT prime $S/2<p\le S$ set
\[
 b_{p,m}(U)=\sum_{m\mid R}a_\dagger(R)c(U-R)k_p(U-R),\qquad
 H_{p,d,m}(z,y)=\frac VX\sum_{d\mid U}a_\dagger(U)b_{p,m}(U)U^{iz}e(yU/X).
\]
There is **no cell cut**. For each $j$ and uniformly on $|z|\le2X^{.4752}$,
\[
 \sum_{m,U}|b_{p,m}(U)|^2\ll p X^{2+o(1)}/V,\qquad
 \int_{-X/2}^{X/2}\sum_p|H_{p,1,1}(z,y)|^2\frac{dy}{1+|y|}
 \ll (S^3 V^2+S^2 X)X^{o(1)} .                                    \tag{561}
\]

Indeed the discrete multiplier is $(p-1)X/(pV)$ times the periodized translates of $\rho((X/V)\theta)$ to $a/p$, $1\le a<p$. Supports are disjoint. In [C342 (523)](pass-342.md)'s notation with $a_\dagger$, the annular angular bound $\int|A_{\chi,m}(v,0)|^2dv\ll VN^{-j}X^{o(1)}$ holds by [C346](pass-346.md) and C350, including principal. All inputs are units; extending the squared samples to all $a$ costs at most $p/(p-1)$ times the sum over the $p-1$ characters by Parseval. Sum $O(N^j)$ marks, multiply by $(X/V)^2$ (the $X$ unnormalization cancels $dv/X$), proving the first bound.

For $|y|\le c_0 V$ with $c_0>0$ sufficiently small, C344's exact expression at fixed $p$ is
\[
 \sum_{\chi\bmod p}\lambda_{p,\chi}\int \rho(v/V)
 A_{\chi,d}(v+y,z)\overline{A_{\chi,m}(v,0)}\,dv,\qquad
 \lambda_{p,\chi}=1\ (\chi\ne1),\quad \lambda_{p,1}=1/p .
\]
Both arguments stay in fixed annuli away from zero. Cauchy gives $O(pVX^{o(1)})$ for empty marks. On the rest of the period use $1/(1+|y|)\ll1/V$, Parseval with period $X$ and the first estimate. This proves (561) **before** the between-product exclusions and sharp return. No transfer to the right or far arrays.

**Mutual checks.** C2 checked C1's exact-one cut, signed support and omitted veto. C1 checked C2's annular and full-period estimates, character coefficients and mark count. No shared credit. Signed: sun_r60_c1 and sun_r60_c2.
