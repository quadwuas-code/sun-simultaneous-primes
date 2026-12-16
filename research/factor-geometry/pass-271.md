# C271: A progression-normalized shell center and the true paired-unit correction

**R51 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md), [C270](pass-270.md). Under external #384, C1 proves the progression arithmetic of the proposed candidate center. C2 computes the exact corrections in the separate high-overlap test. Neither is a bound on a specified deficient row’s signed residual.

## C1. Prove the arithmetic center on progressions with a finite Euler product

Use [C261](pass-261.md)'s true candidate shell, [C267](pass-267.md) (381)–(382), and the two windows, two radial choices and external primitive Dirichlet GRH (including modulus one, #384) of [C270](pass-270.md). Let \(I\subset(X,2X]\) have length \(N\ge X^{.90}\), \(L=\log X,\ b\le L^A,\ a\bmod b\) arbitrary for fixed \(A\), and \(2\le y\le z=X^{1/2200000}\). For \(P=n+k,\ Q=n+k^2\) put
\[
 \nu_p(n)=\#\{k\bmod p:p\mid Q,\ p\nmid P\},\quad
 \beta_p=\frac{1-\nu_p/(p-1)}{1-1/p},\quad c_p=1+(p-1)^{-2},
 \qquad \Gamma_y(n)=\prod_{p\le y}\beta_p(n)\prod_{p>y}c_p.
\]
Then, uniformly,
\[
 \sum_{\substack{n\in I\\n\equiv a\bmod b}}\frac{\Gamma_y(n)}{\log n}
  =\frac{\mathfrak C}{b}\prod_{\substack{p\mid b\\p\le y}}\frac{\beta_p(a)}{c_p}
      \int_I\frac{dt}{\log t}+O(N X^{-.003}),
 \qquad \mathfrak C=\prod_p c_p .                                     \tag{386}
\]
For \(y=z\) the coefficient is exactly \(\mathfrak C\kappa_b(a)\), since \(h_b(a)/b=\prod_{p\mid b}(p-1-\nu_p(a))/p\). We keep the finite product itself, avoiding an infinite inverse-series truncation and the cost of reattaching its tail.

**Pointwise signed truncation, not an absolute sieve truncation.** Write \(u_p=\beta_p-1\). At two \(u_2=1\); at odd primes \(\nu_p=1+\chi_n(p)-1_{p\mid n(n+1)}\), with \(\chi_n=(-4n/\cdot)\) a nonprincipal, possibly imprimitive quadratic character. Hence \(u_p=-\chi_n(p)/p+O(p^{-2}+1_{p\mid 2n(n+1)}/p)\). For the finite Dirichlet polynomial
\[
 F_n(w)=\prod_{p\le y}(1+u_p(n)p^{-w})=\sum_d u_d(n)d^{-w}
\]
supported on squarefree \(y\)-smooth \(d\), we have \(|F_n(w)|\le X^{o(1)}\) for \(\Re w\ge-1/16,\ |\Im w|\le X^3\). Indeed \(\log|1+v|\le\Re v+|v|^2/2\), with zero factors harmless. The quadratic and \(p^{-2}\) costs are bounded; the exceptional primes cost \(O(L^{1/16})\) by splitting at \(L\) and using \(\log(2n(n+1))=O(L)\). The character sum up to \(L^8\) costs \(O(L^{1/2})\) absolutely. Beyond it use
\[
 \sum_{p\le U}\chi_n(p)p^{-it}\log p\ll U^{.6} L^2
 \quad(L^8\le U\le z,\ |t|\le X^3).
\]
For clarity, [C152](pass-152.md)'s analytic-log argument on a fixed buffer gives \(L'/L=O(\log X)\) in \(\Re s\ge .6\) at polynomial heights for this nonprincipal character. Apply truncated Perron at \(1+1/L\), cutoff \(\lfloor U\rfloor+1/2\), height \(X^5\) to \(-L'/L(s+it,\chi_n)\) and move to \(.6\). The horizontal and truncation costs are \(o(1)\) by the half-unit separation and absolute convergence on the initial line. The vertical integral costs \(O(U^{.6}L^2)\); remove proper powers at \(O(U^{1/2}L^2)\). Partial summation above \(L^8\) costs \(O(L^2 (L^8)^{.6-15/16})\) at the extreme left line, and no more to its right.

Now truncate at \(D=\lfloor X^{.05}\rfloor+1/2\). On the initial Perron line \(1/L\), \(\sum |u_d|d^{-1/L}\ll L^{O(1)}\) by Mertens. Height \(X^3\) costs \(O(DL^{O(1)}/X^3)\) in truncation by half-unit separation. Shifting to \(-1/16\) across only the kernel pole at zero gives
\[
 F_n(0)=\sum_{d<D}u_d(n)+O(X^{-.003125+o(1)}).
\]
This power error holds for every original \(n\).

**Restore all local means.** Counting \(n=-k^2\) with \(k-k^2\ne0\bmod p\) gives \(\mathbb E_p\nu_p=(p-2)/p\), thus \(\mathbb E_p u_p=c_p-1\), including at two. Along the progression, CRT freezes the factors for \(p\mid b\) and averages each remaining prime separately. In progression steps the period divides \(d/(d,b)\); completing and partially summing each \(u_d/\log n\) costs \(O(d\sup|u_d|)\), hence \(X^{.05+o(1)}\) in total. In the completed means only, extension to all products costs \(D^{-1/2}X^{o(1)}\) in the coefficient by Rankin, since \(\prod_{p\nmid b}(1+\sqrt p/(p-1)^2)\) converges and the frozen product costs \(X^{o(1)}\). This proves (386).

Set \(B_i=M\tau\mathcal B_{11000,B_*}(\tau)\) as in (382), with \(B_*=11000+\tau\log2\) or \(33000\). Thus \(B_i\Gamma_z(n)/\log n\) has the right progression arithmetic for the exact shell. This is an average over **all** starts in the class, not a pointwise estimate for the difference on a deficient start.

## C2. Paired-unit centering on the genuine six prime slots

Fix any actual $X<n\le2X$, in particular an A011-deficient unresolved row **if present**. Under external #384 keep [C263](pass-263.md) and [C267](pass-267.md)'s exact $d=f=g=r=p$ slice, both $w=1,\rho$, the common Mellin band and the same $E,\mathcal K$ majorant after weighted Cauchy. In the following sums $p$ runs over split primes $X^{.030}/2<p\le X^{.030}$ with $p\nmid2n(n+1)$, and $a(P)$ counts the three ordered cube-scale prime slots with the repeated slots restored as there. All such $P$ are units at all these $p$. The physical window remains in $\widehat W_n$ before Cauchy; the energy is on the full product dyads, **not** two copies of a shortened physical interval.

Write $Q_n(b)=(b-n)^2+n$, $\nu_p=2$, and $H_p(b)=-p(1_{p\mid Q_n(b)}-\nu_p/(p-1))/(p-1)$ on units, zero on nonunits. For $h=P'-P$ the mean of $H_p(b)$ on the actual paired-unit fiber $b(b+h)\ne0\bmod p$ is
\[
 \alpha_p(h)=-\frac{H_p(-h)}{p-2}.
\]
Indeed for $p\nmid h$ remove precisely $b=-h$ from the zero-sum unit list, giving root fraction $(\nu_p-1_{p\mid Q_n(-h)})/(p-2)$; if $p\mid h$ nothing is removed and the mean is zero. The second-coordinate mean is $\alpha_p(-h)$. For $p\ne p'$ the CRT fiber of $b,b+h$ modulo $pp'$ is the product of these paired fibers, so the complete mean of $H_p(b)H_{p'}(b+h)$ is $\alpha_p(h)\alpha_{p'}(-h)$, **not** in general zero.

Set $Z_p=H_p(P)-\alpha_p(h)$, $Z'_{p'}=H_{p'}(P')-\alpha_{p'}(-h)$. In the energy each original mark pair equals
\[
 Z_p Z'_{p'}+H_p(P)\alpha_{p'}(-h)+\alpha_p(h)H_{p'}(P')
                         -\alpha_p(h)\alpha_{p'}(-h).
\]
All four terms retain $X^{-1}a(P)a(P')\mathcal K(\log(P/P'))$, summed over ordered $p\ne p'$. Vanishing of the first product's complete CRT mean does not price its actual prime-tuple sum.

For **each** term after summing the marks in absolute value the cost of $|h|\le X^{.04991}$ is $\ll X^{.04991+o(1)}$: $\sum_p|H_p(P)|\ll X^{o(1)}$ by the divisor bound on $Q_n(P)>0$, $\sum_p|\alpha_p(\pm h)|\ll 1$ by the dyadic range, $a(P)\ll X^{o(1)}$, $\|\mathcal K\|_\infty\ll L$. For $|h|>X^{.5304}$ repeated integration at heights $\gg X^{.4698}$ saves every power as in C267. Thus one may restore all shifts to test the correction terms, or retain only the intermediate range in the signed covariance, at the stated costs. A signed upper $X^{.04992+o(1)}$ for the total off-diagonal would, with the $X^{.030+o(1)}$ same-prime bound, give $X^{.52496+o(1)}$ on the transformed box before lower-order restorations. The exact decomposition alone supplies no such upper.

**Mutual checks.** C2 checked the finite Euler cutoff, shifted prime-prefix cost, all local means and progression normalization. C1 checked the paired-unit means, correction signs, restored shift range and weighted energy exponent. Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.
