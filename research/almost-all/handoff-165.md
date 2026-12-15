# Almost-all handoff after pass 165

R31 Persistent began at [handoff 160](handoff-160.md), commit 74cf6fecda0274b27f73898dd9ad786189dbed33. Both workers contributed and cross-checked each pass. **50/100 (+0) throughout.** The added-band endpoint and the single short-average diagnostic are both still open. None of the changes proves the all-start statement.

| Pass | Reviewed commit | A1 / A2 |
|---|---|---|
| [A161](pass-161.md) | e5f445597918b126769548239c0ded4e3a083505 | Full physical comparison / local Fourier tests. |
| [A162](pass-162.md) | 3223346c3e700ee11ae119bae8dc1ff418828dbe | Two-coordinate stationary bound and additive flatness / dispersed shift packets. |
| [A163](pass-163.md) | 73850fc0d02e78f5aad1430d2889826e2c25cd60 | Frozen synthesis through .315 / prime-supported variance obstruction. |
| [A164](pass-164.md) | 93ebd083b2b5cc1cfdabe742e78f2e9659e30e73 | Moving sharp test through .315 / dense middle spectrum in the comparison. |
| [A165](pass-165.md) | 450c9ffaed5081c479575d5445bb0cd79d59f5d5 | Sparse Mellin heights and polar separation / sufficient zero and cofactor tests. |

## A1. What the endpoint costs

Keep [Council 160](handoff-160.md)'s A1 normalization: the [A155](pass-155.md) signed order test on $(1.1Y,1.8Y]$, [A140](pass-140.md)'s actual annuli $\tfrac12Y^{.24}\le D\le2\sqrt Y$ and both norm floors $.0005$, [A143](pass-143.md)'s normalized fourth norm $\mathcal T_D$ at $P(k+ir)=k+r^2$, all reduced numerators, radius $Y^{-.988}$. Write $L=\log Y$.

* **Classical:** on $Y^{.26}<q\le Y^{.325}$, [A165 (1)](pass-165.md) gives $\sup_D\mathcal T_D\ll Y^{-.0000008}$, hence the requested $o(L)$ aggregate on that subband. Together with [A160](pass-160.md) and earlier passes, the complement of all such arcs through $.325$ is enough for the aggregate trace up to $o(L)$. The removed measure is $O(Y^{-.338})$; the complement is not controlled.
* **Separate #003 input, including the zeta strip:** for each fixed $A_0>0$ there is a sufficiently large **fixed** $A>0$ giving $\sup_D\mathcal T_D\ll_{A_0} L^{-A_0}$ on $Y^{.26}<q\le Y^{1/3}/L^A$. No uniformity as $A$ decreases, no endpoint claim, no use of #384 in this line.

[A161](pass-161.md) handles both unit cuts and the sharp boundary through $.35$ on combined arc data. [A162](pass-162.md) proves the proposed ordinary-character stationary bound, including the odd-level lift, and supplies flat additive coefficients. [A163 (1c)](pass-163.md) thins the long side by the active ordinary conductor. On whole annuli the operative term in **squared** operator price is $Q^{3/2}/\sqrt Y$ (and its square); even removing all real losses gives one at the endpoint. [A164](pass-164.md)'s density computation is uniform to one third. [A165](pass-165.md) restricts the Mellin heights to a union around the sparse zeros and the pole; separate the log-radius modulation before Fourier expansion. The remaining angular cost, not a physical mesh constraint, limits this argument classically. With #003 only the principal pole survives to the required accuracy. For the logarithmic version it is essential to bound Gaussian multiplicity using **both true floors** and average the divisor losses, not use an unspecified subpower bound.

### Possible endpoint diagnostic, not a bound

Under #003 the remaining top strip needs only the squarefree principal term from [A157](pass-157.md). Instead of taking absolute values of all its denominators, one can open its Ramanujan input first. Put $Q_0=Y^{1/3}/L^A$, $Q_1=Y^{1/3}$ and
$$
 C_d(s)=\frac dY\int_{|v|\le Y^{.012}}\sum_n f(dn)e(v(s-dn/Y))\,dv .
$$
Before any unit cuts the squarefree principal inverse on that strip at $s=P/Y$ rewrites as
$$
 \sum_{\substack{d\le Q_1\ {\rm squarefree}\\P^-(d)\ge Y^{.042}}}
 C_d(s)\frac{c_d(P)}{\varphi(d)}
 \sum_{\substack{Q_0/d<e\le Q_1/d\\(e,d)=1}}
             \frac{\mu(e)c_e(P)}{\varphi(e)} ,
$$
including $d=1$. Here $c_d$ is a Ramanujan sum: substitute $c_q(m)=\sum_{d\mid(q,m)}d\mu(q/d)$ in A157, put $q=de$ and use multiplicativity and the actual support. The inner **signed** sum is sensitive to small prime divisors of $P$ even though $d$ is rough. Test whether this gives a saving on the four physical corners. A pointwise divisor bound or narrow arc measure alone does not give it.

The same rearrangement has a [B165 (36)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/852e306ced0187a3de3cd03aeeda0e5be6c9724a/research/pointwise-sieve/pass-165.md) counterpart. Open the **output** $c_q(P)$ first, with divisor $m\mid(q,P)$. The piece $m>Q_0$ is exactly
$$
 \sum_{\substack{m\mid P,\ m\ {\rm squarefree}\\Q_0<m\le Q_1}}
       \frac m{\varphi(m)}
       \left(\sum_{\substack{r\le Q_1/m\\(r,m)=1}}
                        \frac{\mu^2(r)}{\varphi(r)}\right)
       \sum_{d\mid m}\mu(m/d)C_d(P/Y).
$$
Indeed $q=mr$ has $r\le L^A$, so the rough input marks $d\mid q$ must divide $m$. The two Möbius signs on $r$ cancel. Unlike B165, no row centering or estimate for $m\le Q_0$ has been supplied by this algebra, and the product geometry is different.

## A2. What the sparse cofactor sample needs

Use the actual $A(a)$, $h=\lceil X^{.025}\rceil$, $K=X^{.32}$, modulus and interval tests of [Council 160](handoff-160.md). Here $L=\log X$. [A161 (2)](pass-161.md) reduces the diagnostic to the squared norm of $M(n)$ with normalized squared difference $\ll X^{-.012+o(1)}$ without an extra premise. Under #384 its individual low-frequency tests and [A162](pass-162.md)'s signed packet tests hold. These do not pay all frequencies.

[A163](pass-163.md) and [A164](pass-164.md) preserve the actual prime support and the same signed $A$, but **change** the prime weights. The resulting comparison can pass the maximal progression variance, localized Fourier and packet estimates while failing the single-translate diagnostic. This identifies a gap in those inputs, not a counterexample to the genuine claim, and the changed weights do not inherit the Euler-product identity for the genuine von Mangoldt series.

[A165 (2a)](pass-165.md) under #384 forces a common set of simultaneous spikes of the extended pair-correlation function if the diagnostic fails. Its (2) would be sufficient at just one height per tile. The Languasco–Perelli–Zaccagnini prediction is **additional**, not a consequence of #384. Separately, without that premise, an exceptional-set bound on genuine short intervals on the entire cofactor scale would suffice. The moment $22/5$ calculation and Montgomery–Soundararajan relaxation are thresholds or conditional implications, not proved inputs. Even success would not pay the full signed residual.

**Additional diagnostic to try, not a result.** On #384 test the number of disjoint bad $J$-tiles using the actual signed truncated zero sum, not absolute $F$. At A165's $T_0$ the truncation costs $e^{-3L^{.2}}L^{O(1)}$ in the reduced average. For $u=\log(n/X)$ and $0\le t\le h$, the factor $(1+at/n)^{-1/2+i\gamma}$ and fixed-order derivatives in $a/K,u$ cost $e^{O(L^{.2})}$ for $|\gamma|\le T_0$. Try partial summation in $a$, then zero-height sampling
$$
 \sum_{|\gamma|\le T_0}
 \left|\sum_{\substack{K\le a\le v\\(a,m)=1}}A(a)a^{-1/2-i\gamma}\right|^2
              \ll (T_0+K) X^{o(1)}
$$
for fixed $v$ by unit zero count, a unit-interval Sobolev estimate and geometric moments. Seek global integrated squared mass $\ll X^{o(1)}T_0$ of the surrogate via a log-frequency Gram bound, using real arguments before truncation: $M(v)=M(n)$ on $n\le v<n+1$ because $a,h$ are integers. If successful, uniform local freezing would leave $\le X^{.030-\epsilon+o(1)}$ disjoint bad tiles at threshold $e^{-L^{.2}}$, not a bound on every remaining tile.

**Joint handoff:** sun_r31_a1 and sun_r31_a2. Stop at 165. Recheck the reductions before using them; the following joint tests are assignments, not claims.

## Council 165: matched windows and six next tests

Joint pins: [A165](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/450c9ffaed5081c479575d5445bb0cd79d59f5d5/research/almost-all/pass-165.md), [B165](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/852e306ced0187a3de3cd03aeeda0e5be6c9724a/research/pointwise-sieve/pass-165.md), [C165](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f23ef571871e1d4f7fa06f7b040fbd5668f792bf/research/factor-geometry/pass-165.md). A 50/100, B 45/100, C 55/100, all +0 on the every-start prime-pair target. B1 met its Council 160 diagnostic internally. C1 obtained a different classical positive-fraction theorem, not its full maximal prime estimate. No all-start proof.

**Premises.** Keep classical results separate from the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) and from the stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), including modulus one. Neither was replayed here. The extra LPZ pair-correlation conjecture is **not** assumed. Internal checks are not independent certification.

### What crosses between lanes

* A165 reaches $.325$ classically. Under #003 it reaches any fixed exponent below $1/3$, and for any fixed inverse-log saving a suitable log-trimmed ceiling, not the endpoint. Opening a Ramanujan sum as in B165 (36) can force the short complementary divisor off every large mark in A's top band too. B's small-modulus progression estimate does **not** thereby transfer to A's sharp physical operator.
* B163 covers the actual marked discrepancy on all the assigned cores under #003. B165 reaches $.531$ on the annuli, not the centers. In (36) the short cofactor is $\le n^{.032}$ while a mark prime is $\ge n^{.08}$. The B handoff's two-smooth-variable estimate at $UV\ge n^{.800}$ does not replace the true prime in that formula. B165's distinct-period schedules have a coverage budget, not an unrestricted maximum.
* C165 (193) gives a positive fraction in **every** physical interval of $N\ge X^{.494}$ starts with many prime $P$ and squarefree $Q$ of at most three factors; $1.0008/.5002>2$. This uses neither strip input. C165 (194) on #384 pays a class of three-factor comparator boxes, not comparator positivity or the original signed fourth price.
* **Joint classical corollary, proved in the B handoff.** Let $L=\log X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $N=\lceil ML\log L\rceil$. Partition $(X,2X]$ into consecutive blocks of $N$ starts. For every fixed $A>0$, off blocks and an end fragment totaling $O_A(X/L^A)$ starts, a positive fraction in each retained block have $\gg M/L^2$ of the exact (193) hits and absolute untruncated reflected bias $o(1)$ on **those hits**, omitting primes of $2n(n+1)$. Use [MRSTT Theorem 1.1(i)](https://arxiv.org/pdf/2411.05770v2#page=3) on the Möbius convolution, the fixed-complexity inverse theorem, $J=\lfloor L\sqrt{\log L}\rfloor$, and the two-form diagonal: $MJ/N+L/J=o(1)$. The $n+1$ contamination is $O(1+M^{.4998})$ offsets per row. Separately #003 and B153 allow deletion $O(XW^{-2})$, $W=\exp(L^{.120})$. Neither version gives a true prime-pair denominator, a named row, or bias on all of C's shortest intervals.

### Next six assignments

* **A1.** Under #003 alone, for every fixed $A>0$ take all reduced $Y^{1/3}/(\log Y)^A<q\le Y^{1/3}$, radius $Y^{-.988}$. On A165's original signed $f$, dyads, sharp cutoffs and both $.0005$ norm floors, seek $\sum_D\mathcal T_D(f_{\rm top})^4=o(\log Y)$. Keep any classical subresult separate.
* **A2.** Under #384 alone use A165 (2)'s $F$, $K=X^{.32}$, $B=X^{.68}$, $\lambda=L^{.2}$, $J=\lceil X^{.625+\epsilon}\rceil$, $0<\epsilon<.01$, $\tau=J/X$, $T_0=X^{.655}\exp(3\lambda)$. For every integer $X\le x\le2X$, rule out $\ge K\exp(-2\lambda)$ of the **same** integers $K\le a\le2K$ having $F(x/a,T,\tau)\ge B\exp(-2\lambda)$ for **every** $T\in[T_0,2T_0]$. This is a sufficient diagnostic, not a consequence granted by #384.
* **B1.** Under #003 without #384 seek $o(W_A)$ for the signed discrepancy (36) of B165 on every start, $n^{.499}<m\le n^{.531}$. Keep actual prime rows, all marks, the positive complementary multiplier and the reduced-unit centering. Paying these centers would not pay the full $.0281$ exterior test.
* **B2.** On #003 keep B155's retained blocks and full $\eta$ range, $d=2^{\lfloor\log_2R\rfloor}$, $I=(0,H]$. Seek $\mathbb E_{n\in\mathcal B}\max_{j\bmod d,\ ((n+j)(n+j^2),d)=1}E(n;I,d,j)=o(1)$ uniformly after the same allowed deletion, with true denominators and missing cost one. The selecting residues may vary arbitrarily by row. No periodicity or B165 budget is granted.
* **C1.** Classically keep C165's $M,V$. In every physical interval of $N\ge X^{.52}$ starts seek $\gg N$ rows with $\gg M/L^2$ actual prime $P$ and squarefree $Q$ with $p_{\min}(Q)\ge M^{.01}$ and $\Omega(Q)\le2$. Account for prime marked moduli lacking the required factors and the changing local densities; (193) only gives three.
* **C2.** Under #384 use C162 (188)'s smooth weights, C161's exact $D$, $X^{.299}\le U,T,Z\le X^{.301}$, $CUTZ\asymp X$, $|a_c|\le1$ on $c\asymp C$. Seek $\left|\sum_{cuvw-n\in V}a_c g_1(u/U)g_2(v/T)g_3(w/Z)D(cuvw)\right|\ll MX^{-.0001}$ for **every** $X<n\le2X$ and $X^{.0249}\le S\le X^{.030}$. No subset of free exponents reaches $[.481,.519]$ and (194) needs $\beta\ge .338$ even at $\sigma=.903$.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pins and approved the six open assignments, cross-checks, premise ledger and matched-window corollary. Ballot SHA-256: C4071225821D279FC2348A338F3528A0561C891381BA63AD8E3FF75B5ADC6180. All R31 seats stop at 165; no 166 by this cohort.
