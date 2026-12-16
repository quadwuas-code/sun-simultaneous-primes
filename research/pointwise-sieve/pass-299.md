# B299: Bound the root-twisted Gauss packets and gain a square root on the short products

**R53 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 290](handoff-290.md). Distinct classical scopes; no cross-credit.

## B1. Actual root-twisted Gauss phases and a signed large-value gate

Take [B298](pass-298.md)'s linear route after (218), with the list chosen in conjugate pairs as specified there (or just use the gcd deletion). In each retained primitive character write
\[
 B_\chi=\sum_\alpha b_\alpha e(\theta_\alpha)
                     \chi\big(h^2(v,v')^2cc'\big),\qquad
 G_p(\chi_p)=p^{-1}\tau_p(\chi_p)^2\overline{\chi_p(\psi_p^2)},
 \quad G_\chi=\prod_{p\mid P}G_p(\chi_p).
\]
These $\psi_p$ are the actual B297 units, and $\tau_p(\chi_p)=\sum_x^*\chi_p(x)e_p(x)$. Thus the retained scalar is $\sqrt P/\varphi(P)$ times $\sum_\chi G_\chi B_\chi$, by the inverse in $\xi_\alpha$ and the conjugation in the Fourier coefficient. Each $G_p$ has modulus one. Neither $B_\chi$ nor the permitted lists below are modeled as independent of that phase.

**Delete small local phase packets.** In a singleton put $\delta_p=.103$; in a pair put $\delta_p=.0515$ at each prime. One may remove all characters on which **every** $G_p$ lies in its own prescribed arc of length $X^{-\delta_p}$, at total cost $\ll X^{-.0386+o(1)}/d$. This includes any fixed finite union of such products. In the pair case this is not a strip on the sum of the two angles.

Indeed for $k\ge1$ the average of $G_p^k$ over nonprincipal characters is $\ll k/\sqrt p$. Add the principal term and divide by $p-1$ first: by orthogonality the result is $p^{-k}$ times the $2k$-variable hyper-Kloosterman sum with product $\psi_p^{2k}$, with absolute value at most $2k/\sqrt p$ after normalization by [Deligne's explicit rank bound, as stated in Kowalski–Michel–Sawin, p. 3](https://people.math.ethz.ch/~kowalski/kloosterman-characters.pdf#page=3). Subtracting the principal term and adjusting the denominator preserves the estimate. The Fejér majorant of B296 at order $\asymp X^{\delta_p}$ thus bounds the local fraction by $O(X^{-\delta_p}+X^{\delta_p}/\sqrt p)=O(X^{-\delta_p})$, since $4\delta_p<\log_X p$. Multiplying the counts before restricting the list of characters gives at most $X^{.446-.103+o(1)}$ modes. Apply (223); the estimate is on the signed sum of this sublist at the actual roots, not on an average at substitute roots.

**A remaining signed test.** Among the surviving characters of order $>X^{.3434}$, a sufficient test is
\[
 \mathcal H=\{\chi:\Re(G_\chi B_\chi)>P^{-1/2}X^{-.0385}\}.
 \qquad |\mathcal H|\ \ll\ d^2 X^{.3437+o(1)}                       \tag{225}
\]
Indeed the complementary real contribution costs at most $X^{-.0385}$ after multiplying back by $\sqrt P/\varphi(P)$. On $\mathcal H$ use (223) and $-.21035+.3437/2=-.0385$. This one-sided bound suffices by [B288](pass-288.md) and the preceding absolute linear deletions. Thus a power-sized violation would need many **positively aligned** terms even after the prescribed packet cuts; the counting test is stronger than the scalar bound, not necessary for success. Parseval alone at this small threshold does not give (225). The character sum still contains the full $\theta_\alpha$, small periods and true signed masks.

## B2. Save the square root of the short progression on the true return

In [B298 (224)](pass-298.md), still only at $d>X^{.6030}$, enlarge the short product cutoff to
\[
      D'=(Y/R)\sqrt J\,X^{-.0002},\qquad U'=\sqrt{D'},\qquad J=H/E .     \tag{226}
\]
The same **aggregate** $X^{-.0002+o(1)}$ cost holds with $U'$ throughout (224); the worst exponent of $U'$ is now at least $.061525-o(1)$. This is not a per-sample estimate.

Redo B298 with $U'$. For $b\mid d$, $b<d$ its progression floor errors are harmless since $b\le dX^{-.0464}$, whereas $\sqrt J\ll X^{.00475}$. Retain the density cancellation across **all** $b$. For the remaining $b=d$ error, expand $v\equiv q\bar u\bmod d$ additively, with $u$ the short product, $(u,d)=1$. The zero mode was the density just canceled. At $0<|h|\le d/2$ the geometric sum over $uv\in\mathcal V_e$, including a possible $\log v$, contributes $\ll X^{o(1)}R/|h|$ after the $\varphi(d)/d$ factor. Its dependence on the sample is only $e_d(-h q\bar u)$, $e_d(x)=\exp(2\pi i x/d)$.

Fix nonzero $h$ and $u\asymp W$. For each actual label $l=(e,d,k_0)$, with $e\asymp E$, $d\mid e$, $d\asymp R$, write $k=k_0+ej$ as in B291. Since $q=q_0+2k_0j\bmod d$, it suffices to bound
\[
 \sum_l\sum_{u\asymp W,(u,d)=1}|S_l(2hk_0\bar u/d)|,\qquad
 S_l(\xi)=\sum_j w_{l,j}\exp(-2\pi i j\xi).
\]
Here $|w_{l,j}|\le X^{o(1)}$ includes the original genuine linear prime, signed marks, taper, physical sample and unit condition as in [B296](pass-296.md), independent of $u$. Other $u$-dependent bounded factors and the constant phase have been majorized only in this error. For $W\le J$ the trivial $O(X^{o(1)}E W J)$ suffices, costing $\ll X^{o(1)} R J/Y$ after normalization.

For $W>J$, partition the circle into $\lceil J\rceil$ equal arcs and count frequencies in each arc with multiplicity $m_{l,A}$. Then
\[
 \sum_{l,A}m_{l,A}^2\ll X^{o(1)}E W^2/J .
\]
Indeed equal $u$ costs $O(X^{o(1)}E W)$. For distinct $u,u'$ in the same arc there is $|r|\ll R/J$ with
\[
 2hk_0(u'-u)\equiv ruu'\bmod d,\qquad
 d\mid (ruu')^2+4nh^2(u'-u)^2 .
\]
The latter integer is positive and polynomially bounded. For each $u,u',r$ this leaves subpower many $d$, then $O(E/R)$ multiples $e$ and boundedly many roots. This uses the actual quadratic inputs, not equidistribution of $k_0$.

Also $\sum_A\sup_{\xi\in A}|S_l(\xi)|^2\ll X^{o(1)}J^2$: remove the initial phase to leave frequencies of size $O(J)$, bound by arc averages plus the integral of the absolute derivative of $|S_l|^2$, then apply Parseval and Cauchy. Thus the displayed double sum is $\ll X^{o(1)} E W\sqrt J$ by Cauchy over labels and arcs. Sum $1/|h|$ and the dyads with the original $1/(HY)$ factor; the total cost is $\ll X^{o(1)}R D'/(Y\sqrt J)$ as claimed.

The remaining signed $a,w>U'$ contribution and the literal point difference still need estimates; no matching of prime labels or exposure of new AP depth follows.

**Mutual checks.** B2 checked the conjugate Gauss phases, Deligne rank dependence, one- and two-prime packet fractions and sufficient positive count. B1 checked the sample-weight independence from the short product, positive norm, arc multiplicity, geometric bound and aggregate exponents. Internal checks only. Signed: sun_r53_b1 and sun_r53_b2.
