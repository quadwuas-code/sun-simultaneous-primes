# C251: Quotient locks and the compressed native comparator

**R49 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [Council 250](handoff-250.md). C1 pays narrow quotient cuts on the original candidate set without dropping a start. C2 compresses one genuine unbalanced comparator sector and verifies its physical frequency reduction, but not the sum on the surviving frequencies. No prescribed start is settled.

## C1. Quotient masks with small divisors and exact rational locks

Keep [Council 250](handoff-250.md)'s original native fee on each actual C134 row, with $X<n\le2X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $L=\log X$, $z=X^{1/2200000}$ and $\lambda=X^{-.00002}$. The $C_n$ candidates retain genuine prime $P=n+k$, squarefree $z$-rough $Q=n+k^2$ and $(Q,n+1)=1$. No row is removed. In particular the result applies to each actual name in the A011-deficient set, not just its regular subfamilies.

Orient a proper divisor by $1<a<\sqrt Q$, and consider one $A\le a<2A$ dyad, $a\le3M$. For each of at most $J\le X^{.00001}$ masks pick a torus interval of length at most $X^{-.00008}$ and a function $F(a)$ taking integer values, with a common positive integer $s\le X^{.000005}$, and select $\{k/a-F(a)/s\}$. Interval and shift are fixed across the dyad for this row, though chosen after seeing the row; $F$ may be an integer-valued polynomial or any fixed integer-valued function of $a$, not of $k$. All statements count incidences $(a,k)$ with multiplicity across different masks as an upper bound. The untilted case is $s=1$, $F=0$.

Let $B=\lfloor X^{.00004}\rfloor$. Fix any reduced Dirichlet approximant $u/q$ to the chosen center $\theta$, with $1\le q\le B$ and $|q\theta-u|\le1/B$ for a real lift of the center. For each selected incidence choose an integer $j$ so that $k/a-F(a)/s-j$ is in that lifted interval. Then
$$
 h=qs k-qaF(a)-sa(u+qj),\quad
 |h|\ll sA/B,\quad
 a\mid h^2+(qs)^2n .
$$
This includes torus intervals crossing zero by using a single real lift. The width bound follows from $q X^{-.00008}\le B X^{-.00008}$. For each $h$, the positive integer $h^2+(qs)^2 n$ is bounded by a fixed power of $X$, so has $X^{o(1)}$ divisors uniformly. For a fixed divisor $a$ and $h$ there is **one** progression
$$
 k=\frac{h+qaF(a)+sa u}{qs}+aj
$$
if the base is integral, and otherwise none. In particular the multiplicity is $O(1+M/a)$, even if $(a,qs)>1$. Replacing this by the solutions of $qs\,k\equiv h\bmod a$ alone would lose that distinction. Nonzero $h$ has $O(sA/B)$ choices with no additive one. Across all dyads and masks its count is at most $M X^{-.00003+o(1)}$ if untilted, or $M X^{-.000025+o(1)}$ with tilt. This uses the same type of divisor identity as [XR011 section 6](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-011.md), but no large continued-fraction digit, no distribution of roots and no upper based on the number of candidate starts.

### The locked cases are different

Since $(k,a)=1$ (a common prime would divide the genuine prime $P>k$), the $h=0$ incidence must have $a$ equal to the reduced denominator of $F(a)/s+u/q$. Write $l=[q,s]$ and $r(a)=lF(a)/s+lu/q$. Thus $a=l/(l,r(a))$ and $k\equiv r(a)/(l,r(a))\pmod a$. In particular all such $a$ divide $l$ (and when $s=1,F=0$ they equal $q$). An actual lock also requires $u/q\bmod1$ to lie in the chosen interval. None occur for $a\ge X^{.001}$, the entire Council 250 dyad range. Even below it, the locks with $a\ge X^{.000035}$ cost at most
$$
 \sum_{\text{dyads, masks}}\ \sum_{\substack{a\mid l\\a\ge X^{.000035}}}
     O(1+M/a)\ll M X^{-.000025+o(1)}.
$$
The small locks below $X^{.000035}$ are kept unless their actual reciprocal sum, over dyads and masks and possible locked $a$, is $O(X^{-.000025})$. In this case $a\le3M$ makes the same bound valid. There is no loss from an inadmissible lock, for example when some $p\le z$ has $v_p(q)>v_p(s)$, which would force $p\mid a$.

For a finite check of both identities, the genuine labels for $n=599$, $k=60$, $a=19$ are $P=659$ and $Q=4199=13\cdot17\cdot19$. The center $3/19$ with $s=1,F=0$ gives $h=0$. For $n=337$, $k=46$, $a=11$, $P=383$ and $Q=2453=11\cdot223$. The rational test with $u/q=1/55$, $s=1,F=0$, $j=4$ gives $h=99$, $(a,q)=11$, and the unique base is $2\bmod11$. Both starts have the stated physical window for $M=\lceil n^{.52501}\rceil$. These are determinant and residue checks with toy interval widths and denominators, not checks of the asymptotic bounds.

### Return to the same signed obligation

Delete only the paid incidences from the folded [XR012 (4)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md) sum: keep its $\log Q$ term, its actual $\mu(a)$ sign, and all marked terms of its bracket together on every retained $(k,a)$. Each deleted bracket is bounded by $2\log Q=O(L)$. The fee uses the **unchanged** $C_n\gg M/L^3$ and the total absolute change is $O(M X^{-.000025+o(1)})=o(\lambda C_n)$, including logarithms. Overlap costs at most the preceding union bound; a deleted incidence is never counted twice in the edited sum. No prime site has a proper-divisor incidence. Thus the strict relative comparison, with slack in its fixed constant, can be tested on the trimmed signed sum with these cuts and with the small rational locks included. This pays an arithmetic excision only, not the signed complement, and does not use #003 or #384.

## C2. Collapse the two selected free slots before estimating them

Use the exact [XR020 (7)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md#L77-L100) on its original smooth cube-root dyads \(a,e,v\asymp X^{1/3}\), and the full signed expansion in [XR022 section 3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md). This application to the all-\(P\) native comparison inherits the external [#384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), not #003. The selection identity and estimates below are classical by themselves.

Select exactly one free slot in each of \(a,e\) by the same preassigned smooth scale filter on **all** eligible free slots within that label. Denote these filters by \(J_a,J_e\), sums of whole dyadic partition functions with scales in \([X^{.281},X^{.283}]\). Two slots from this scale band cannot occur in the same literal cube-root label, and no \(\mu_0\) slot qualifies. Thus the slot sum counts just the selected signed boxes, not a separate label-removal rule. In the \(e\) label the \(\log\) slot is eligible on the same terms as its \(\mathbf 1\) slots. For the resulting partial expansions write \(\mu_J,\Lambda_J\). Their exact compressed formulas are
\[
 \mu_J(a)=-\sum_{u\mid a}J_a(u)(\mu*\mu)(a/u),\qquad
 \Lambda_J(e)=\log e\sum_{w\mid e}J_e(w)\mu(e/w).                 \tag{365}
\]
Indeed use the convolution unit \(\mathbf e\), \(Z_0=\mu_0*\mathbf1\), \(H_0=\mathbf e-Z_0\), and the polynomial \(F(z)=1-(1-z)^{200}\) with multiplication interpreted as convolution at \(z=Z_0\). The coefficient of a designated \(\mathbf1\) slot in order \(j\) has the multiplier \(j-1\). Its remaining convolution factor is
\[
 \mu_0^{*2}*Z_0^{*-2}*[Z_0*F'(Z_0)-F(Z_0)]
  =(\mu*\mu)*[-\mathbf e+H_0^{*200}+200Z_0*H_0^{*199}].
\]
The inverse exists because \(Z_0(1)=1\). Both power terms vanish on either residual argument \(a/u,e/w\le X^{.053}\), since \(H_0\) is supported above \(X^{.005}\). This proves the first identity and gives \(-\mu*\mu*\log\) for an ordinary free slot in the second identity. Designating the \(\log\) slot itself gives \(\mu(e/w)\log w\). Since \(\mu*\log=\Lambda\) and \(\mu*\Lambda=-\mu\cdot\log\) (differentiate the convolution identity \(\mu*\mathbf1=\mathbf e\)), the two parts add to \(\mu(e/w)\log e\).

Thus on this selected part set \(a=c_a u,\ e=c_e w,\ c=c_a c_e\), and \(P=cuvw\), **still** requiring \(P-n\in V=(2M,2.1M]\). The original minus sign in (7) leaves the signed cofactor \((\mu*\mu)(c_a)\mu(c_e)\) times \(\log(c_e w)\). Keep the original \(\log P\) denominator or the literal smooth \(\rho(n+(P-n)^2)/\log P\) multiplier. Separate the original smooth \(a,e\) dyad weights by Mellin inversion before collecting \(c_a c_e=c\); their transforms have finite absolute moments of each fixed order, by integration by parts. Split \(\log(c_e w)\) additively. After summing factorizations of \(c\) the exact coefficient is \(X^{o(1)}\), independent of the three free integer arguments and the centered denominator. This description keeps the original weight, not a positive surrogate and not all of (7).

### Verify the old paid portion on these newly separated cells

Set \(U=X^\alpha,\ T=X^\beta,\ Z=X^\gamma\) for the scales of \(u,v,w\), respectively, with \(\alpha,\gamma\in[.281,.283]\), \(\beta=1/3+o(1)\) and \(\sigma=\alpha+\beta+\gamma\). The largest free pair has exponent at most \(.617\); \(3\sigma+\beta\le3.032\), so even the best slot choice misses [C173 (210)](pass-173.md). Also, a product of selected whole factors containing at most one of \(u,v,w\) has exponent at most \(\beta+1-\sigma\le .438+o(1)\); the smallest two already give \(.562\). C162's scale regrouping into \([X^{.481},X^{.519}]\) is therefore unavailable. This does not exclude an actual balanced divisor obtained by splitting a factor. [C184 (232)](pass-184.md)'s stated three individual scale bounds do not cover this cell.

Using [C161](pass-161.md)'s expansion \(\mathcal D_n(P)=\sum_{1<f\le X^{.030}}B_fh_f(P)\), smooth the two physical product endpoints once at width \(MX^{-.00011}\), costing \(MX^{-.00011+o(1)}\) by the pointwise divisor bound. The smooth product weight, including the exact \(\rho/\log P\) when used, has bounded variation and the same scaled derivative budget. On the separated dyads truncate the **physical Poisson** frequency \(\Omega=X^\tau\) at \(X^{.47512}\), by repeated integration by parts. Mellin frequencies of the smooth original dyad masks may be truncated at \(X^\epsilon\) with arbitrarily small fixed \(\epsilon\) inside the truncation slack.

For \(\delta=\log_X f\), put \(\xi=2(\delta+\tau)-\sigma\), \(Q_0=f^2\Omega^2/(UZ)\) and \(J=f\Omega/T\), \(N_0=JC/f\) where \(C\asymp X/(UTZ)\). The absolute terms from [C163 (190)](pass-163.md) in one modulus have exponents \((\tau-\sigma)/2\) and \(\xi-\delta\); the first and stationary errors fit, since \(\Omega\gg X^{.303+o(1)}\) on every nonzero stationary dyad and \(\delta+\tau-\sigma<-.39+o(1)\). For \(\xi\le-.026\) the second costs \(X^{-.026+o(1)}/f\). Otherwise \(Q_0\gg X^{.307+o(1)}\), \(Q_0/\Omega\ll X^{-.02688+o(1)}\), \(N_0\gg X^{.171+o(1)}\), and \(N_0/\Omega\ll X^{-.2286+o(1)}\). In particular \(f\ll Q_0\ll\Omega\) and \(1\ll N_0\ll\Omega\). These are the separations for the complete residue norm, rational-packet spacing and sample estimate [C166 (196a)](pass-166.md), verified here for \(v\) as the distinguished slot rather than assumed from the former scale range. Its one endpoint integration in \(P\) gives the normalized per-\(f\) bound \(X^{\tau-1/2+o(1)}\min(1,X/(M\Omega))\), with the literal smooth multiplier retained.

It follows that this genuine signed selected piece is equal, to raw error \(O(MX^{-.00011+o(1)})\), to its physical stationary part with \(f>X^{.0249}\), \(f\Omega>X^{.4998}\), and hence \(.4698<\tau\le.47512\). To see the summed errors, \(f\le X^{.0249}\) times the uniform per-modulus price \(X^{-.02501+o(1)}\) costs \(X^{-.00011+o(1)}\); on the other dyads with \(f\Omega\le X^{.4998}\) the pre-integration bound sums to \(X^{-.0002+o(1)}\). Neither height is the Mellin height of XR021 (2). These reductions do not bound the retained large-\(f\) term, the other boxes of (7), or the original native excess. Mesh and summation errors fit \(o(\lambda C_n)\) by the true C085 candidate lower \(C_n\gg M/(\log X)^3\).

**Mutual checks.** C2 checked C1's choice of lifts, sole progression, exact rational locks, both finite incidence identities and fee scale. C1 checked C2's convolution identity including the selected logarithmic slot, the cofactor signs, distinct scope from C173 and C184, and the physical stationary-frequency and summation margins. These are internal checks. Signed: sun_r49_c1 and sun_r49_c2.
