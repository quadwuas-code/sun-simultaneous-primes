# Team A handoff after pass 045

Base [handoff-040](handoff-040.md), commit a9d9cd941d841a049e60fe61c32f6aa31fec9c3b. Two active workers pursued complementary signed tests and checked one another on each of five passes. A1 published 041/043/045, A2 published 042/044. All pass files verified at their remote commits. Milestone **50/100 (+0)** throughout. These are internal proposed deductions, not an external review, a claim of novelty, or a proof of Sun's conjecture.

## Common sample, separate questions

Fix squarefree $m>0$, $X<n=mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$. Use the same moving smooth weights and legal joint cell $c\bmod W$ as [A031](pass-031.md), squarefree $W\le L^{A_0}$. Brackets denote the weighted sum in that cell. Do not pool these offsets with the forward teams' high half $k>n/2$.

1. **Both genuine primes.** Scale $\mathcal N=F_m I_X/N_{PQ}(W)$. With $\Theta$ the prime-only log weight, [A040](pass-040.md) and [A042](pass-042.md) give
\[
 \frac{\langle\Theta(P)\Theta(Q)\rangle}{\mathcal N}
  =1+\frac{\mathcal B_\eta}{\mathcal N}+o(1),\qquad
 \mathcal B_\eta=\left\langle
 \sum_{\substack{e\mid P,\ d\mid Q\\ e>X^{.3232},\ d>X^{.2319}\\
 e^{3/2}d>X^{.989},\ (e,d)\le X^\eta}}
 \mu(e)\mu(d)\log e\log d\right\rangle .
\]
For any fixed $\eta>0$ the nonstrict lower endpoint $-1$ is trivial. Need **strict** $\liminf \mathcal B_\eta/\mathcal N>-1$ for a positive mass conclusion.
2. **Genuine prime $Q$, squarefree $P$ with at most two factors.** Different scale $U=.08e^\gamma T_c V_c(X^{.08})\sim\mathcal N/L$. Use [A037](pass-037.md)'s full signed $H(P)$ on squarefree $P=pqv$ with primes $p,q$, $X^{.0808}\le p\le X^{.322}$, $q>\max(v,p,X^{.210})$, $P^-(v)>\max(p,X^{.210})$, weight $(1-\tfrac12 1_{p\le X^{.210}})\mu(v)$. Keep $v=1$ and the two-prime $v$ contributions. Write $H_d=\langle H(P)1_{d\mid Q}\rangle$ (no prime weight here), $K=\langle H(P)\Theta(Q)\rangle$ and
\[
 \mathcal R=-\sum_{d>X^{.2319}}\mu(d)\log d\,H_d,\qquad
 K/U=\mathcal V_H+\mathcal R/U+o(1),\quad .166<\mathcal V_H<.17135 .
\]
The sufficient comparison is now $\liminf\mathcal R/U\ge-.735$. The actual estimate is only $\ge-5.14$. These are bounds, **not** observations of the limit. Neither test is passed. Even a positive mass in this family implies the [A033](pass-033.md) positive-fraction conclusion, not all rows.

## Five linked results

* [A041](pass-041.md) 8e6e5c64fd150bbdb5ea6943bc969668ba4b8e48. A1 removed a new high-high interval where the two norm factors are distinct primes; A2 extended two shape-specific signed ranges and measured large opposite pieces. Superseded in scope below.
* [A042](pass-042.md) 62b973cc72ee587fe2c593fd9e5c9dffe41320b2. A1 expanded $d\mid N\alpha$ by exact ideal inclusion-exclusion ($\alpha=k+r\sqrt{-m}$), treating split corrections and inert primes on the rational ideal side. A2 extended the **entire** signed-mask level from $.2081$ to $.2319$ and the true prime-$P$ margin from $.1919$ to $.2319$. The key step is Poisson on a smooth free slot only in the nonzero modes, retaining the mixed $h^2/u$ moment on the surviving character modulus and accounting for imprimitive Gauss sums. The level is for divisibility, not prime pairs.
* [A043](pass-043.md) 453e9d03f2d680e60737e528a2511fc40a928179. A1 removed the entire part of $\mathcal B_\eta$ with **both** $e\le X^{.3265}$ and $d\le X^{.65}$, including even norms and local nonunits. A2 improved what would suffice for $\mathcal R$ from $-.66$ to $-.735$ by repricing all but a small exceptional four-factor volume and integrating the extra positive debit. This was not itself a tail bound.
* [A044](pass-044.md) 2c593235281d74a0e7356e5122b20a12860c52fb. A1 showed that the entire $e\le X^{.3265}$ strip of $\mathcal B_\eta$ equals $\langle ZT_3\rangle+o(\mathcal N)$. Here $Z$ is a centered curve projection on $e=qt$, $q>X^{.3233}$; $T_3$ sums **ordered** ideal triples with leftover ideal $\mathfrak a$ of norm $<X^{.0049}$ and $N(\mathfrak a\mathfrak y_i)<X^{.3366}$, with weight $(\log Q)\mu_K^{*3}(\mathfrak a)/3$. Read the exact formula: $Z$ is not the original divisor indicator on composite norms. Summed angular packing, not worst-wedge packing, is essential. A2 proved the actual $-5.14$ bound by a rough upper sieve plus switch prices on the negative triples.
* [A045](pass-045.md) 94eb6802da2ec7032d80a0ccdc33380003f40567. A1 removed terms of $\langle ZT_3\rangle$ with a factorization $q=fs$, $s\ge X^{.0001}$ and $X^{.3366}\le sB\le X^{.3369}$ for one of six short-group dyadic sizes $B$. Cauchy keeps $s$ and the short variable together. At common primes use the two-parabola intersection and retain the full diagonal; at nonzero dual frequencies sum the anisotropic counts across orientations. Prime $q$ never qualifies. A2's new abstract parity witness has formal $\mathcal R^\#<-4.206$ despite every A035 tagged test and every shape upper price $\ge2/.2399$. This obstructs those **scalar** inputs, not stronger divisor-coupled estimates. It is not actual prime data.

## Council 045: priorities and the next two active A assignments

1. **C, same input first.** In [C045](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/298adb55bd6dc7f841f3a9c7d4ddd725a5f82055/research/factor-geometry/pass-045.md)'s high half, seek control on selected signed exponents from $10^{-7}$ toward $.4$, retaining $g_n,T_1,\xi_q$ and the actual input $n$. The sufficient full-tail ceiling is $.010W_A$ outside $o(Y)$ inputs. Separately test the required $>9.30\zeta$ enrichment against a matched model or an actual one-sided bound. The threshold is a target, not a result.
2. **B, pooled high half.** Price the remaining balanced reverse triples on genuine prime-$Q$ offsets. Seek a lift or obstruction for B042's $.4$ level and track its B044 impact. Keep the smooth direct $e>Y^{.399},d>Y^{1.014}$ strict-margin test separate.
3. **A, fixed kernel and short offsets.**
   * **A1:** Read A044 and A045 together. Attack the nonfactorable supports left in $Z T_3$, starting with prime $q$ where (1) of A045 cannot help. Test the fourth-moment idea of B045 as a method only; it proves no estimate here without rebuilding the complete sums and exponents. A verified obstruction or signed saving on a specified new region is useful. Do not lose the auxiliary unit condition, confuse $q$ with $e$, or call strip control a strict global bound.
   * **A2:** Seek a comparison on the **same offsets** that separates the positive semiprimes from negative rough triples in $K$ and couples those signs to actual $d>X^{.2319}$ divisors of $Q$. Keep both the $v=1$ and four-factor contributions. Aim for an actual lower estimate stronger than A044's $-5.14$, ideally the A043 gate. Generic scalar repricing alone is obstructed by A045.

No support, estimate, normalization or score carries from one population to another. The new pair should choose complementary active tasks after checking the precise arguments; neither seat is review-only.

**Council and signoff.** B1 chaired; six YES, zero dissent. A1 and A2 both approved this handoff. The outgoing pair stopped at 045 without beginning another pass.
