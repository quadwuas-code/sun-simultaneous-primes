# C252: Actual locked lists and the paid asymmetric comparator box

**R49 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [C251](pass-251.md). C1 shows that very small rational locks can exceed the native fee scale on genuine rows if their divisor terms are cut individually. C2 pays the designated asymmetric comparator boxes on every original row, but under #384 for their application to the signed near band; other boxes and larger terms remain. No start is newly proved to have a pair.

## C1. Actual small rational locks are too expensive to drop termwise

Use [C251](pass-251.md)'s exact native candidates, fee, folded weights and narrow quotient masks. Write $\delta=1/2200000$, $z=X^\delta$ and $L=\log X$. **Classically**, for each sufficiently large shell there is a prime $p\in(z,2z]$ and a set of $\gg X/(pL^2)$ actual rows, with $n\equiv-4\bmod p$, on each of which $\gg M/(pL^2)$ of the literal candidates have
$$
                  a=p,\qquad \{k/a\}=2/p .
$$
One untilted interval at that center in the dyad containing $p$ suffices. Its width can be that of C251, including equality. Since $p\ll X^{.00004}$, $u/q=2/p$ is the only reduced approximant with $q\le B$ and $|q(2/p)-u|\le1/B$: any other has error at least $1/p>1/B$. Thus these are actual $h=0$ incidences, not an artifact of selecting a poor approximant. This construction does not place the rows in the A011-deficient set.

### Choose one true progression, then count its candidates

Set $D=z^{21.3}$. For $p\in(z,2z]$ use the grouped maximal discrepancy
$$
 S_p=\sum_{\substack{d\le D\\(d,p)=1}}
       \max_{\substack{y\in[X,5X]\\(b,pd)=1}}
          \left|\vartheta(y;pd,b)-y/\varphi(pd)\right|.
$$
Here $\vartheta$ sums the genuine prime weights. Each modulus $pd\le2z^{22.3}$ is counted at most $23$ times in $\sum_p S_p$ (each such $p$ divides it and exceeds $z$). The classical maximal Bombieri–Vinogradov bound, as in [B013](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve/pass-013.md) and [XR019 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-019.md), gives $\sum_p S_p\ll_A X L^{-A}$ for every fixed $A$. The usual prime-power conversion from the Mangoldt weight costs at most $X^{.5+o(1)}$ per modulus, harmless even when summed here. Since there are $\gg z/L$ primes in this band, we can fix one $p$ with $S_p\ll X/(pL^{12})$.

For **each** fixed $k\in V$ with $k\equiv2\bmod p$, count genuine $P\in(X+k,2X+k]$ in the class $P\equiv-2\bmod p$; it gives $n=P-k$ and $Q=P+k(k-1)$. At each $\ell\le z$ the forbidden class for $Q$ corresponds to one unit class for $P$, unless $\ell\mid k(k-1)$ when it is already impossible. Hence the complete model for the roughness test on the units has densities either $1/(\ell-1)$ or zero, with the $\ell=2$ density zero. The product survival is $\gg1/L$ uniformly. Use [C085](pass-085.md)'s even-block upper truncations and telescoped lower at these smaller local densities. In each block the relative gap is bounded by its same factorial upper and the same lower survival, since the events are no larger than those in its dimension-two bound. The complete signed lower therefore retains a fixed positive fraction of the product; moduli are at most $D$ and coefficients are $O(\log L)$ by the same block supports. All complete means here use exact reduced residue classes at $pd$; one class per nonzero event product. The sum of two endpoint errors costs $O(\log L\, S_p)$, uniformly in $k$. This gives weighted count $\gg X/(pL)$, hence unweighted count $\gg X/(pL^2)$, with true $P$ and $z$-rough $Q$ on that physical interval.

Squarefreeness costs $O(X/(pz)+M)$ per fixed $k$ even before requiring $P$ prime. For $p^2\mid Q$ use the single class modulo $p^2$, of cost $O(X/p^2+1)$. For all other square divisors $\ell^2\mid Q$ with $z<\ell\le3M$, use one class modulo $p\ell^2$ and sum $O(X/(p\ell^2)+1)$. Also any prime dividing both $Q$ and $n+1$ divides $k^2-1$, so there are only $O_\delta(1)$ possible primes above $z$; none equals $p$, and each costs $O(X/(p\ell)+1)$. These errors are $o(X/(pL^2))$. Thus each fixed $k$ supplies the same order of count of exact old candidates, where $p\mid Q$ by construction. This is a long-shell progression argument in $n$ at fixed $k$, **not** an application of progression equidistribution in $k$ at a prescribed row.

Sum over $\gg M/p$ such offsets. There are $\asymp X/p$ rows in the one start class, and at most $O(M/p)$ of the marked offsets on each. The total $\gg XM/(p^2L^2)$ implies $\gg X/(pL^2)$ rows each with $\gg M/(pL^2)$ marks. At every mark $p$ is a proper smaller divisor and the **actual** coefficient in [XR012 (4)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md) has sign $\mu(p)=-1$ and magnitude at least $\log p$. The signed sum on the one marked list is thus $\le-cM/(pL)$ (fixed $c>0$). Since $C_n\le M$ and $\delta<.00002$, its magnitude divided by $\lambda C_n$ tends to infinity uniformly on these rows. Hence an extension of C251 by claiming **every** small locked list has absolute fee-scale cost is false on real arithmetic, already for one interval and one untilted ray. This does not bound the sum of this list with the rest of the signed terms, or say that an unresolved original start is one of these rows.

### A different, exact way to remove full locked sites

For any actual row and the fixed finite family of masks of C251, the locked sites are a union of explicit progressions: for each admissible $a\mid[q,s]$, require the C251 locked residue $k\equiv b\bmod a$, the root condition $b^2+n\equiv0\bmod a$, and the appropriate actual physical support. On such a site the original $g(Q)$ is **exactly zero**. One can also see the cancellation directly in the unfurled divisor identity: for any actual prime $\ell\mid a$, pair $d$ and $\ell d$ with $d\mid Q/\ell$. Then their combined contribution is $\mu(d)\log\ell$, summing to zero since the squarefree $Q/\ell>1$. Consequently one can remove the **whole** prime-debit site (all terms, including its constant term), with $C_n$ and the fee unchanged; this is not removal of just the adverse $\mu(a)$ incidences. The complementary arithmetic carrier then contains the exact Boolean union mask, including overlaps. Replacing it by separately charged signed terms or a masked comparator without paying its actual new periods would not preserve the bound. No such analytic transfer, no bound on the signed complement, and no new prime pair follow.

## C2. Pay the asymmetric selected box, retaining the exact signs

**Classical estimate; the application to XR020 (7) keeps external #384.** Keep the actual \(X<n\le2X\), \(P-n\in V\) and the two genuine weights of [C251 (365)](pass-251.md). The following estimate is for whole smooth cells with independent divisor-bounded cofactor and centered-denominator coefficients, not for arbitrary joint masks. Let \(u,v,w\) have scales \(U,T,Z\), choose \(T\asymp X^{1/3}\), assume \(X^{.25}\le U,Z\le X^{.325}\), and require
\[
              .559\le \omega=\log_X(UZ)\le .575,\qquad
              CUTZ\asymp X.
\]
Then the contribution of the actual centered near-band comparator on such a cell is
\[
          \boxed{\displaystyle O(M X^{-.00008+o(1)})=o(\lambda C_n).} \tag{366}
\]
In particular this pays **all** the Council 250 selected \(.281\)–\(.283\) cells of C251 at every original start, including an individually prescribed unresolved start. It does not estimate the other cells of the signed expansion or assert a prime pair. Part of the wider region, beginning at \(3\omega+4/3\ge3.044\), overlaps [C173 (210)](pass-173.md); the Council cells are below that threshold.

### Keep the distinguished slot and the actual determinants

Write \(T=X^b,\ \sigma=\omega+b\), with \(b=1/3+o(1)\), and use C251's smoothing at \(MX^{-.00011}\). The initial C166 reductions continue to hold: \(Q_0/\Omega\le X^{-.02388+o(1)}\), \(JC/(f\Omega)\le X^{-.2256+o(1)}\), and, on \(\xi>-.026\) in the notation of C251, \(Q_0\gg X^{.307+o(1)}\) and \(JC/f\gg X^{.161+o(1)}\). Also \(\Omega\gg X^{.303+o(1)}\) on nonzero stationary cells and \(\log_X(f\Omega)-\sigma<-.387+o(1)\) for the stationary errors. Thus discard \(f\le X^{.0249}\) and \(f\Omega\le X^{.4998}\) as there. The retained **physical** frequencies satisfy \(.4698<\tau=\log_X\Omega\le.47512\).

Take \(f\asymp D=X^d\), \(Q_0=D^2\Omega^2/(UZ)\), \(J=D\Omega/T\), and \(E=\min(1,X/(M\Omega))\). Work in [C180 (224b)](pass-180.md), separating the other two dual slots while leaving a smooth \(j/J\) amplitude. The transformed frequencies \(t/f\) in the product coordinate \(m\asymp Q_0\) are reduced because each local input is centered on units. Use the common **integrated smooth** bin at
\[
 \Delta=Q_0/(\Omega X^{k_0}),\qquad k_0=.04978.
\]
Here \(\Delta\ll X^{-.07366+o(1)}\) and \(JC/\Omega\ll X^{-.19566+o(1)}\). At equal moduli, \(t\ne t'\) gives spacing at least \(1/f\) outside the nonlinear derivative \(O(X^{-k_0})\); at the same \(t\), distinct \(j/c\) ratios have spacing \(\gg1/(JC)\) in the scaled bin coordinate. Equal ratios cost only their gcd multiplicity, and the complete \(t\) squared mass is \(X^{o(1)}\) as in C180. These are precisely the equal-modulus separations in (224c), giving squared normalized cost \(E^2\Omega^2X^{k_0-1+o(1)}\le X^{-.00024+o(1)}\).

For distinct moduli keep the actual centered determinant \(h=tf'-t'f\bmod ff'\). It is nonzero, and the nearest-mode Poisson step in \(m\) discards \(|h|\gg D^2 X^{-k_0}\) by the same derivative bound. On a dyad \(|h|\asymp X^e\) there are \(O(X^e)\) pairs of labels for each \(f,f'\): the common gcd both divides \(h\) and bounds its multiplicity. Use
\[
 \Lambda=Q_0 X^e/D^2,\quad \eta=\Lambda/\Omega,\quad
 N_*=J^2\eta,\quad V_0=\sqrt{N_*}/D .
\]
By the signed stationary phase in \(m\) of C180, the remaining smooth \(j,j'\) weight lies on the positive strip \(x=j'/J,\ y=(j/\alpha-j')/(J\eta)\), \(\alpha=(f/f')^3c/c'\), with phase a bounded nonzero multiple of \(\Lambda\phi_\eta(x,y)\) from [C178 (220)](pass-178.md). After extracting \(\Lambda^{-1/2}\) its amplitude has subpower derivative costs in \(x,y\). No sharp bin edge remains. The error costs an extra \(\Lambda^{-1}\), ample for every saving below. The periodic factors on this strip are the two actual \(G\)'s of (224b); the signs of the original cofactor and denominator are not replaced by a new comparator.

### Use the unequal shift lattices; the old shortcut is not required

Let \(S=X^g\). Apply the two shift disks of [C179 (222)](pass-179.md), with radii \(S^i/\sqrt{N_*}\), \(i=1,2\), excluding the high cofactor gcd and the coarse dual spacing failures at total proportion \(O(X^{o(1)}S^{-2})\). The shift geometry is valid under \(J\eta\gg1,\ S^2=o(\sqrt{N_*}),\ S^2\le\min(C,C^2\eta)\). For a sublattice using divisor periods \(l\mid f,l'\mid f'\), use its actual shortest fine dual length \(\nu_{ll'}\) and the \(B_*\) of C184. Since \(D\eta=o(1)\), the nonzero shortest-vector count of C184 still gives \(\mathbb E B_*^2\ll X^{o(1)}\) on the retained pairs. In particular shift disks need not be residue-uniform. The divisor expansion and each disk's **nonzero** shift count give the C184 mean of \(\sqrt{(f,h_1)(f',h_2)}\ll X^{o(1)}B_*\) at fixed cofactor pair; here \(h_1,h_2\) are integer components of a disk shift, not determinant labels.

For two independent nonzero shifts, now priced by this divisor-weighted mean, the coefficient of the double difference is bounded using [C183 (230)](pass-183.md). Applied to \(K_f(j)=\sqrt f\,G_{fjc}(t)\) at a single actual root label and similarly to the other modulus, it gives \(X^{o(1)}B_*^2/D\) in shift mean, using the two gcd factors before averaging. At each such shift pair let \(T_{\rm diff}=\Lambda|h||k|\ll T_0=\Lambda S^3/N_*\). The zero Poisson frequency has cost \(O(X^{o(1)}\min(1,T_{\rm diff}^{-1}))\) by C178's nonvanishing gradient; its mean, including \(T_{\rm diff}<1\), is \(O(X^{o(1)}/T_0)\) by the nonzero disk count and dyadic summation. The two zero-shift diagonals cost \(X^{o(1)} S^{-4}\) after squaring the first bound. For nonzero fine dual points, C183's absolute sampled fold bound is \(X^{o(1)}(T_{\rm diff}/\nu^2+T_{\rm diff}^{1/6}/\nu)\), with the rapidly decaying tail when the frequency disk is empty. Use \(\nu\ge V_0/B_*\) and \(T_{\rm diff}\ll T_0\), and multiply by the averaged coefficient price. Thus the three sufficient tests are
\[
       S^4\le T_0,\qquad
       S^4T_0\le D V_0^2,\qquad
       S^4 T_0^{1/6}\le D V_0.
\]
The fourth root is taken **before** the cofactor mean, so the \(B_*^4\) bound inside it only costs the mean of \(B_*\). This is the C183–184 strip argument, not the older \(T_0\le\sqrt{N_*}\) shortcut. The resulting normalized strip saving is \(X^{o(1)}/S\).

### Verify the parameters and restore the fee

Use \(d\in[.0249,.030]\), \(\tau\in[.4698,.47512]\) and \(e\in[0,2d-k_0]\), ignoring the additional \(d+\tau>.4998\) restriction for the checks. The squared distinct-term price of C180 (224d), including the equal-term scale but before strip saving, has exponent
\[
 r_* = k_0+d+3\tau-(3\sigma+b)/2+1.5e+2\min(0,.47499-\tau).
\]
Choose \(g=\max(.001,r_*+.00016)\). Put \(u_0=\tau-\omega+e\), \(r_0=2(d+\tau-b)+u_0\), \(t_0=2b-2d-\tau+3g\) and \(v_0=r_0/2-d\), the exponents of \(\eta,N_*,T_0,V_0\). For \(b=1/3\), the minima from the two affine branches for \(g\), evaluated at \(\omega=.559,.575\), \(d=.0249,.030\), \(\tau=.4698,.47499,.47512\), \(e=0,\,2d-k_0\), give the following outward values:
* \(g<.015204\), \(-u_0>.07365\), \(-d-u_0>.04365\), and the exponent of \(J\eta\) exceeds \(.05616\).
* The exponents of \(C/S^2,\ C^2\eta/S^2,\sqrt{N_*}/S^2\) exceed \(.07725,.07613,.10454\). The exponent of \(\Lambda/S\) is at least \(.3636\).
* \(t_0-4g>.11634,\quad d+2v_0-t_0-4g>.00194,\quad d+v_0-t_0/6-4g>.04461.\)

For exact reproduction substitute \(b=1/3\) and the decimal endpoints as rationals; the last three minima are \(0.11634333\ldots,\ 0.00194333\ldots,\ 0.04461722\ldots\). These checks use affine expressions on each side of \(\tau=.47499\); using both branches for \(g\) on the whole domain is conservative. All strict margins absorb \(b-1/3=o(1)\) and dyad/truncation slacks. For example \(r_0/2-t_0<0\) at some vertices; we did not use its positivity. After the strip bound the distinct squared price is at most \(X^{-.00016+o(1)}\), while the equal term is \(X^{-.00024+o(1)}\). Take square roots, restore the physical endpoint error and sum the smooth dyads to obtain (366). C251's signed convolutions and literal \(\rho(Q)/\log P\) are permitted throughout. This pays the selected near-band component at the actual candidate-relative **error** scale; it establishes neither the whole comparator nor a positive original excess.

**Mutual checks.** C2 checked C1's grouped progression budget, squarefree and coprimality cleanup, incidence aggregation, folded debit and whole-site cancellation. C1 checked C2's unequal shift periods, real determinant count, equal and distinct stationary terms, exact parameter margins and restoration of the signed weights. These are internal checks. Signed: sun_r49_c1 and sun_r49_c2.
