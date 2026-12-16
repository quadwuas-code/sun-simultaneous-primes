# C207: A two-modulus test and a localized dual obstruction

**R40 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 separates the row-dependent arithmetic selection from the common prime measure. C2 narrows the dual sums that still require cancellation. Neither step proves a prime pair for an individual start.

## C1. Two progression tests suffice to formulate the remaining obstruction

Use [C204](pass-204.md)'s notation and [C206](pass-206.md)'s $D=M^{.000001}$, $H=M/R$. Write $B_n=S(n)M/L^2$. Discard $o(|E|)$ rows, including the comparison exceptions, and then $o(B_n)$ offsets from each remaining row **once**, before any adaptive choices. Keep every remaining eligible semiprime hit of [C190 (243)](pass-190.md) before the optional deletions. On each dyad $T$ there are $J_T=T/H$ full cells. Set $y=(n,g)$ with $g$ the least-prime band and give every remaining $y$ mass $1/(|E|R)$ in a subprobability $\pi$. For each hit on that dyad put mass $L/(|E| B_n)$ at $(y,I,q)$ in $\lambda$, with $I$ the larger-prime cell. Put mass $(\log q)/T$ at $(I,q)$ in $\mu$ for **every** prime of the dyad. Let $\rho$ choose a uniform cell and an independent uniform unit modulo the lcm of the integers through $\lfloor D^2\rfloor$. Only projections of this last coordinate will be used.

For any two choices $d_y,d'_y\le D$ after seeing the rows, write $m_y=[d_y,d'_y]$. Then uniformly on each dyad,
$$
 \boxed{\displaystyle
 \lambda(y,I,q\equiv h\bmod m_y)
       \ll\frac{\pi(y)}{J_T\varphi(m_y)},\qquad
 \lambda(q\in A)\ll \mu(q\in A)+o(1)} \tag{277}
$$
for every unit $h$ and every **one** set $A$ of primes on the dyad. Thus the first comparison is with $\pi\times\rho$ on the specified residues. In the second the set cannot depend on $y$. All these measures have bounded total mass, for $\mu$ by the elementary prime upper bound. With [C206](pass-206.md)'s normalization, $\mu(F_d<\kappa)\le\kappa$ for any fixed $d\le D$: the mass at $(I,h)$ is exactly $F_d(I,h)/(J_T\varphi(d))$.

### Check the extra product in the simultaneous upper

Use [C204](pass-204.md)'s simultaneous bound for **all** moduli $m\le D^2$ instead of $D$. On $T\ge M^{1.020}$ its pooled discrepancy multiplier becomes at most
$$
        R^2\sum_{m\le D^2}m^3\ll M^{.000012}.
$$
This still leaves a saving $.000108$ in the exponent of [C196](pass-196.md). In the upper for the center the progression sieve on $p$ has length $\gg A/(Rm)$ with $A=M^2/T\gg M^{.501}$ (this $A$ is not the prime set above); the error $M^{.000044+o(1)}$ is negligible. So too is the offset rounding $O(mM^{.000044+o(1)})$ compared with $pS(n)/(RL^2U_{n,m})$.

On $T<M^{1.020}$ the combined modulus of [C202](pass-202.md) is now at most $M^{.0000021}$, including the sieve divisor. At width $1/R$ the Fourier cutoff $M^{.00001}$ still suffices. The two exponents for the real-phase error and completed correlation are at most
$$
 .02001+2(.0003+.0000021+.0003-.0138)<-.006,\qquad
 .0003021+(.00121-.0130)/2<-.005.
$$
Summing over the sieve divisors, column and offset classes costs at most $M^{.0000064+o(1)}$. This leaves $O(A M^{-.000052})$ from completion, including the subpower class-count factor. Annulus rounding costs at most $O(M^{.000007}(U+W+1))$ per regular form before its width factor, negligible by [C198](pass-198.md)'s $U,W$ bounds. Irregular classes cost $O(A M^{-.0003+o(1)})$. These errors fit even against $A M^{-.000008}L^{-4}$. The local unit and sign calculations in [C203](pass-203.md) and C204 use no further size condition on $m$.

Thus [C205](pass-205.md)'s single discard gives $\ll S(n)A/(R^2L^3U_{n,m}\varphi(m))$ hits per compatible offset and first-prime residue pair for all these moduli. Sum over the $U_{n,m}$ pairs forcing the specified $q$ class. Multiplication by $L/(|E|B_n)$ gives (277)'s first bound. The second uses [C191](pass-191.md)'s center and [C192](pass-192.md)'s absolute discrepancy summed over the full sector with its nonnegative upper sieve. At our normalization the center is $\ll L\sum_{q\in A}1/q\ll\mu(A)$; the power saving absorbs the extra $L$ and the minimum occupancy loss. The discrepancy is uniform in $A$.

### What still needs transfer

It suffices to prove
$$
 \lim_{\kappa\downarrow0}\limsup_{X\to\infty}
       \sup_{T,E,(d_y)}\lambda\{F_{d_y}(I,q)<\kappa\}=0 .
$$
Indeed there are $O(L)$ dyads and the normalization includes $L$. Markov would then pay the worst choices simultaneously on all but a prescribed small fraction of the rows, since for each row and band a maximizing modulus can be picked separately. The unmarked cells and interval endpoints admit [C204 (271)](pass-204.md)'s direct charges. A bound just for one fixed $d$ from the second comparison in (277) does not establish this limit.

## C2. Only the top shift scales on nearly round lattices remain

Keep [C206 (276)](pass-206.md) with all signs, shared-prime lifts and moving phases. In its sufficient test we may **simultaneously** restrict the averages in $\mathcal D_{gk}$ to
$$
 \boxed{ B_*< X^{.00245},\qquad |u|>X^{-.00210} S/V_0,\qquad
     \arg u\notin\mathcal J.} \tag{278}
$$
Here $\mathcal J$ may be any bounded number of arcs of total length $\le X^{-.00490}$ chosen separately for each pair of cofactors, moduli and label, before observing the shift. The omitted terms are paid, not discarded by a density heuristic. This leaves the bulk open.

### Sharp area and boundary counts

Start with $B_*<S$, $|u|\asymp X^{-a}S/V_0$, $0\le a\le.0175$, absorbing constant factors in dyads. For a fixed $u$ put $t'=t-a$, $h=r/2-t'/3$, $U=X^h$, $Y=X^{2t'/3}$. For every chart we claim
$$
  \frac T N |D_u|\ll X^{-h+o(1)}(1+B_*X^{-.0047}).
$$
It suffices by C206 to bound the corresponding normalized first correlation on that chart: its stationary error $O(X^{o(1)}B_*^2/N)$ fits. Apply the second translation in [C201](pass-201.md) at radius $U/\sqrt N$ in the **full** lattice. It is legal also with the localized amplitude, with the first shift fixed. The normalized square costs a diagonal $O(X^{o(1)}U^{-2})$ and absolute double correlations. For a second difference of relative size $w\ll1$ the new parameter is comparable to $wY$ since $T\asymp X^{t'}$. Zero frequency and small parameters contribute $\ll X^{o(1)}/Y$ as in C201.

A lattice of density $V^2$ up to constants with shortest length $\gg1/(B_*V)$ has at most $O(V^2 A+B_*V l)$ **nonzero** points of a sector at the origin of area $A$ and perimeter $l$. Split into convex sectors and count on lines parallel to a shortest primitive vector: the sum of intersection lengths differs from area divided by line spacing by $O(l)$ by concavity on the projection. Rounding per line costs $O(1+Vl)$ in all, since the shortest length is $O(1/V)$; a nonzero point absorbs the constant. This works on the dual too with its own density.

For $wY\gg1$ there are $O((wY)^2/N+B_*wY/\sqrt N)$ relevant nonzero dual points. At each point use [C202](pass-202.md)'s rotating fold in the second difference direction. For fold distance $\le b$ the second-difference probability is now $O(w^2(b+\epsilon)+B_*w/U)$ by the sector count, where $\epsilon=\eta+S/V_0+U/\sqrt N$. Multiply by $X^{o(1)}(wY)^{-1} b^{-1/4}$ down to $b\asymp(wY)^{-2/3}$ including the inner strip, and use $b\asymp1$ on regular charts. Summing gives a cost up to subpowers of
$$
 \left(Y/N+B_*/\sqrt N\right)\left(1+\epsilon Y^{1/6}+B_*Y^{1/6}/U\right).
$$
Here $Y/N=U^{-2}$, and $\log_X(Y/\sqrt N)>.00477$, $\log_X(U/Y^{1/6})>.022$, $\log_X(Y/U^2)>.0095$, $h-s>.028$, and $\epsilon Y^{1/6}=o(1)$ by the C206 vertices and both endpoints of $a$. Take square roots to prove the claim.

### The three removed parts

At $a=0$ let $h_0=r/2-t/3$; then $2s-h_0\le.0048995+o(1)$ by the same vertices. The [C189](pass-189.md) second moment of $B_*$ pays the part $B_*\ge X^{.00245}$ of the claim at total cost $\ll X^{-h_0+o(1)}(X^{-.00490}+X^{-.0047-.00245})$. The first-difference probabilities on the size dyad and on $\mathcal J$ are respectively $O(X^{-2a}+B_*X^{-a}/S)$ and $O(X^{-.00490}+B_*/S)$ by the sector count. Multiply by the claim and average with the same second moment. Since $h=h_0+a/3$ and $s>.0206$, the small-size tail beginning at $a=.00210$ saves at least $7(.00210)/3=.00490$ beyond $h_0$, and the angular tail does as well. Thus all three costs fit $X^{-2s+o(1)}$ in C206's normalized energy, proving (278) with the original signed convolution majorant. No cancellation of distinct labels is presumed.

**Mutual checks.** C2 checked C1’s enlarged modulus, error margins, single discard, normalizations, common prime comparison and row maximization. C1 checked C2’s sector count, rotating fold, vertex bounds and the three removed parts with the signed convolution majorant. Internal only. Signed: sun_r40_c1 and sun_r40_c2.
