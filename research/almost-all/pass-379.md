# A379: Audit of the signed selector and exact lag mean

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A378](pass-378.md). Separate classical comparisons; no new prescribed start. Audit only.

## A1. Audit of the signed selector and the excess implication

Keep [A375](pass-375.md)'s heavy set defined using **actual** $D_p$. No claim that its membership is stable under an $o(M_n)$ perturbation is needed. In [A374 (374.A1)](pass-374.md) only the outside factors $S_{b,p},S_{c,p}$ in [A376](pass-376.md)'s identities are replaced by $S_{0,p}$, never the denominators defining the rates. Thus before summing, the absolute change in the positive part is at most
$$
 \sum_{i=b,c}|S_{i,p}-S_{0,p}|r_{i,p}
 \le \sum_{j;\,i=b,c}|S_{j,p,i}-S_{j,p,0}|.
$$
This also holds for empty lists. The sum of the bounds is negligible by [A372](pass-372.md)–[A373](pass-373.md). For an adaptive set in A374's upper the indicator is inserted **at the band prime** before estimating the $f$ interval; it cannot shorten that interval differently at individual successful $f$.

Charge light primes first where $D_p\le .00159 S_{0,p}$, then the remaining light primes at $M_n\rho_p/L$. If the heavy set has $\rho\le.00159$, the leading upper is $.00002195472$, strictly below $.000022$. Conversely for a strict excess on a sufficiently large row, above $X^{.490001}$ the heavy mass exceeds $.00159-.001055=.000535$, whereas $5\cdot10^{-7}X^{.490001}$ atoms there cost at most $.000520$. For each heavy prime the weight lower $M_n\rho_p/L\gg H_s X^{-.491}L^{-2.90}$ is converted to a **count** only after dividing by $O(L)$, as required by [A376](pass-376.md)'s single positive weight per site. The necessary size and count do not prove an excess, or disprove it. No change to the gate.

## A2. Audit the lag mean, including the short-period remainder

For a selected subset in [A375](pass-375.md) let $d$ be its product of primes above 5. After factoring out the remaining constants $1-2\nu_p/p\in[0,1]$, the summand is nonnegative and periodic modulo $30d$. Its mass in one period is at most
$$
 30\prod_{p\mid d}\nu_p^2/p.
$$
Indeed the small-prime product is at most one, and $\sum_{h\bmod p}c_p(h)=\nu_p^2$ counts ordered pairs of residues in $B_p$, with the diagonal included. On any integer interval, the error from length times mean is bounded by this period mass, even if $d>H$. Apply separately to each orientation. This justifies the $O(L^9)$ remainder without presuming the lag range exceeds $z$. The main product dominates that error after multiplication by $H$, since [A271](pass-271.md) gives $G_z\gg L^{-2}$. Enlarging to all nonzero sub-$H$ lags was only an upper on nonnegative slot mass.

**Reproducible finite check of the mean only.** For $P=2310$ and each $n=1,\ldots,P$, put $A=\prod_{p\mid P}(p-\nu_p)$. Directly summing
$$
 \prod_{p\mid P}(p-|B_p\cup(B_p+h)|)
$$
for $h=1,\ldots,P$ gave $A^2$ on all 2310 rows, with $3426962$ zero products among $5336100$ terms and grand sum $206794026$. Independent local checks: summing $(p-\nu_p)^2$ over $n\bmod p$ gives $2,9,61,201,937$ for $p=2,3,5,7,11$; counting nonzero $(n,h)\bmod p$ products gives $2,7,23,49,121$. Multiply each list by CRT. This checks root multiplicity and blocked lags, not occupancy or a gate.

**Mutual checks.** A2 checked A1's genuine deficit selector, adaptive weights and heavy-prime implication. A1 checked A2's full-period mass and partial lag remainder, and independently reproduced all 5,336,100 terms by good-residue differences. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.
