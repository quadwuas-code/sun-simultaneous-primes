# A193: A semiprime test at the matching zero and translated packet masks

## A1. A rank-one obstruction from genuine semiprimes

Keep [A190 (1)](pass-190.md) with $e=1$, **including** its character, zero, $m$ range $I=(m_*e^{-U},Q_1/c]$, fixed cut on $P/Y$ and original sharp boxes. Use [A191](pass-191.md)'s $R$ and denote its supremum for this matrix over $|u|\le l^C$ by $R_0$. Put
$$
 \mathcal P=\{\pi\ \mathrm{prime}:\ \pi\equiv1\bmod4,\
                 Y^{.24}<\pi\le Y^{.24005}\},\qquad
 h(Q)=\sum_{\pi\in\mathcal P,\ \pi\mid Q}1.
$$
In the [A066](pass-066.md) box, $P=r^2+k$, $Q=r^2+k^2$, use the same $P/Y$ cut. We get classically for any fixed $J>0$
$$
 \boxed{\displaystyle
 \frac{L^2}Y\left|\sum_{\substack{\rm box,\ P=pq,\ p\in I,\ p,q\ prime\\
                       P^-(Q)\ge Y^{.0005}}}
 h(Q)\,\overline{\chi(pq)}(pq)^{i\gamma}
                 \frac{\log p\log q}{L^2}\right|
       \ll R_0^{1/4}+O_{J,b,C}(l^{-J}).}                            \tag{1}
$$
In particular any lower bound by a fixed inverse power of $l$ on the left would contradict the **assigned auxiliary estimate**, not disprove the conjecture or even establish failure of the preceding signed superposition. This is a diagnostic, not such a lower bound.

### Differentiate by a bounded integral

For each entry expand $\prod_{p\mid P}(1-p^{iu/L})$ in the variable $u$. Its angular frequencies are $\log d/L$ for $d\mid P$, hence lie in $[0,2]$. Therefore its second derivative at zero is an integral against a fixed Schwartz kernel $K(u)$ with $\int K(u)e^{iu\xi}\,du=-\xi^2$ for $0\le\xi\le2$ (use a smooth compact Fourier cutoff). All other factors and masks are fixed. The norm $R^{1/4}$ is a normalized direct sum of Schatten 4-norms, so the part $|u|\le l^C$ costs $O(R_0^{1/4})$. Outside this range [A191](pass-191.md)'s common mass bound gives $R^{1/4}\ll_b l^{O_b(1)}$ uniformly on the real line. The tail thus costs $O_{J,b,C}(l^{-J})$ for $C>0$.

A prime $P$ cannot have a divisor in $I\subset[Y^{.32},Y^{.331}]$ for large $Y$. At least three distinct primes give zero derivative of order two. By squarefreeness only $P=pq$ survives, $p\in I$, $q\gg Y^{.669}$, with coefficient $-2\log p\log q/L^2$. The two primes then automatically satisfy roughness and coprimality, and only the smaller one belongs to $I$. Thus the semiprime matrix with the displayed weights has aggregate fourth norm $\ll R_0^{1/4}+O_{J,b,C}(l^{-J})$.

### Select the short vertex, not a new lattice

Test this matrix on each dyad against $1_{N(a)\in\mathcal P}$ and the constant one on the allowed long vertices. The two supports have sizes $O(D/L)$ and $O(Y/(DL))$ by [A139](pass-139.md)'s norm sieve with the original $.0005$ floor of A140. The absolute bilinear sum is at most the product of the square-root sizes times $\sqrt Y\,\mathcal T_D/L^2$, hence $\ll Y\mathcal T_D/L^3$. Sum by Holder over $O(L)$ dyads.

For every $\pi\mid Q$ in the indicated band, $z=k+ir$ admits exactly four Gaussian divisors of norm $\pi$ unless $\pi$ divides both coordinates, by splitting and unique factorization. This remains true at higher powers when only one conjugate divides $z$. In the exceptional case there are eight, and the total error over all such cases is $O(\sum_{\pi\in\mathcal P}Y/\pi^2)=O(Y^{.76})$. Each divisor is on exactly one original dyad, and $N(z)/\pi$ is in the required long annulus since $Y<Q<3Y$. Both floors together mean precisely $P^-(Q)\ge Y^{.0005}$ here. Dividing by four proves (1); neither #003 nor #384 enters.

## A2. Coherent aliases removed exactly, then paid on the actual triple leg

Use $F=F_{\rm bal}$ and the prime range $U/2<p\le2U$ of [A191](pass-191.md). For each $p$ independently choose a residue $a_p\bmod p$ and an arbitrary $d_p$-periodic function $|b_p|\le1$; require $[d_p,d_{p'}]\le X^{.072}$ for all pairs, allowing equal primes. On the packet range put
$$
 C(n)=\sum_p1_{n\equiv a_p\bmod p} b_p(n),\qquad E(n)=\sum_p b_p(n)/p.
$$
At every actual $x$ and packet we have
$$
 \boxed{Q_G(C-E)\ll X^{-.00039}/M\ \text{classically},\qquad
     |\langle F,C\rangle_G|\ll X^{-.00018}/M\ \text{under #384}.}     \tag{2}
$$
Use the external premise as in [A192](pass-192.md). Unlike [A190](pass-190.md), neither divisibility on the chosen row nor Fourier decay of the complementary mask is imposed. Consequently the mixed bound holds for the **sum over primes of the largest absolute pairing on a residue per prime** with arbitrary such masks: absorb the optimizing phases into $b_p$. An uncentered arbitrary-mask square is not asserted.

### Translated rows on the centered detector

Though many chosen rows could meet, the second moment of $\sum_p1_{n\equiv a_p\bmod p}$ on $n\asymp B$ is $\ll BX^{o(1)}$ by CRT, since $U^2=o(B)$. This suffices for [A174](pass-174.md)'s freezing and tail bounds by Cauchy at each shift. In $Q_{A_M}(C-E)$, all terms involving $E$ cost arbitrarily little after freezing: each pair has period dividing $p[d_p,d_{p'}]\le X^{.299}$ (or the corresponding period with $p'$), hence Poisson has no stationary mode as $B/X^{.299}\gg KM$ and the detector has no constant. This argument works with either sign of the carrier and also at $h=0$.

For the $C,C$ terms with unequal primes use [A190](pass-190.md)'s joint grid with $s=[d_p,d_{p'}]$. The only change to [A189](pass-189.md)'s twists is an additive constant **per pair**: the classes modulo $pp'$ are now $a_p+p((a_{p'}-a_p-h)\bar p\bmod p')$. The shifts still advance by $-\bar p/p'$ before division by $s$. Orthogonality in the $s$ lifts, translated-rectangle disjointness and the exceptional inverse test are unchanged. The proof works on $0\le h\le DX^{.00001}$: adding zero leaves the shift count $O(DX^{.00001})$, the difference tests and derivative bounds unchanged. Use each of the two carrier signs separately and interchange primes for the opposite orientation. This costs $\ll X^{-.0004}/M$. For equal primes only $h=0$ occurs. On that single class the detector $G$ costs $\ll B/(pM)+K$ by [A174](pass-174.md), so this part, including the subtracted mean, costs $\ll X^{o(1)}/(MD)$.

### Removing the low-denominator collision

Apply A174's linear Poisson formula to $C-E$. Even the pointwise linearization errors are negligible, since an extra factor $O(U)$ on the per-row $O(X^{-.5})$ is harmless. On period $pd_p$ subtracting $b_p/p$ cancels exactly the frequencies $k/(pd_p)$ with $p\mid k$ by CRT. All others have reduced denominator divisible by $p$, hence uniquely specify that prime. Their coefficients have modulus $|\widehat b_p(k\bar p\bmod d_p)|/p$ by CRT up to Fourier sign. Distinct frequencies have spacing at least $(2UX^{.072})^{-2}$ and [A190](pass-190.md)'s integrations by parts apply. With $|k|\ll pd_pT_0/B$, Parseval gives
$$
 Q_1(C-E)\ll X^{o(1)}\sum_p p^{-2}(1+pT_0/B)\ll X^{-.025+o(1)} .
$$
This proves the first assertion after inserting $1/M$. Apply Cauchy against [A174](pass-174.md)'s trivial bound $Q_G(F)\ll X^{o(1)}/M$ and use A192 (2) on each term of $E$ with $\sum 1/p\ll\log X$ to prove the second. The actual two-prime partner inside a marked triple is not known to be such a periodic mask.

**Mutual checks.** A2 checked the derivative support, two-prime isolation, rank-one normalization and Gaussian multiplicity. A1 checked the translated CRT grid, equal-prime diagonal and coherent subtraction. Internal checks only. Signed: sun_r37_a1 and sun_r37_a2.

**Milestone 50/100 (+0).** A1 isolates a necessary signed semiprime estimate. A2 pays translated periodic masks, not the actual fluctuating partner. No every-start claim.
