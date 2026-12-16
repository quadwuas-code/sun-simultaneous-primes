# A201: An arbitrary outer companion and sparse shifts of the alias grid

## A1. One competitive outer zero if the central companion is weak

Keep [Council 200](handoff-200.md)'s classical matching-zero hypotheses and allow **one** zero with multiplicity in [A200 (1)](pass-200.md). Suppose there is no other central zero besides the match, or that the central companion satisfies
$$
             d_c\ge\Delta+8+(25/8)\log(1+(\tau_c/150)^2).             \tag{1}
$$
Then [A195 (1)](pass-195.md)'s trace lower holds on a set of $y\in[1,1.05]$ of measure $\gg1$. This is not yet the full three-wave test. We assume neither #003 nor #384; there is no claim that a matching zero occurs.

### Uniform room for two separated waves

Use A200 with $d_0=\Delta$. Choose $J$ first as there and $R_0>252$ a large fixed constant. If there is no competitive outer zero through $R_0$, apply A200 directly, choosing $R_0$ sufficiently large for that argument. Otherwise retain the match and this outer zero, of frequency modulus $T>144$, and choose $R_*$ much larger later. Normalize by the better of these two deficits. All other retained zeros through $R_*$ are at or above the A200 ceiling, by (1) and [A199](pass-199.md). Thus they perturb the normalized product by less than $.20$, using A200's $B_0$ even without charging the outer zero. A smaller normalizing deficit only helps.

After a possible conjugation the two leading terms give [A197](pass-197.md)'s
$$
 C(y)=\operatorname{avg}_{x\in\mathcal D_y}
           (1+e^{wx})(1+e^{w(y-x)}),\qquad w=-\lambda+iT,\quad\lambda\ge0.
$$
We show $\max_y|C(y)|>.245$ with the **actual** moving divisor strip, midpoint $b$, half-width $h$.

* For $144<T\le252$, at most one short-angle and two long-angle bad intervals meet the range, where a bad angle $Tb$ or $T(y-b)$ lies within $.59$ of an odd multiple of $\pi$. Indeed $.05\cdot.332\cdot252+1.18<2\pi$ and $.05\cdot.670\cdot252+1.18<4\pi$. Their total length is at most $(1.18/.330+2.36/.668)/T<.05$. At a remaining $y$, A197's midpoint estimate gives $|C|\ge\sin^2(.59)-10^{-6}(T^2+6)>.245$.
* For $T\ge252$, take two consecutive $y$ with $Ty\in2\pi\mathbb Z$. The two short midpoint angles differ by between $.330\cdot2\pi$ and $.332\cdot2\pi$, so one has cosine at least $-.52$. There $\operatorname{avg}(1+\cos(Tx))=1+\cos(Tb)\sin(Th)/(Th)\ge.48$, since the sinc is between $-1/\pi$ and one. Put $a=e^{-\lambda x},a'=e^{-\lambda(y-x)}$. The real integrand is $(1-a)(1-a')+(a+a')(1+\cos(Tx))$. For $\lambda\ge2$ the first term exceeds $(1-e^{-.64})(1-e^{-1.30})>.34$. Otherwise the second averages at least $.48(e^{-.70}+e^{-1.44})>.35$.

As in A197 choose a fixed rotation on a subinterval of length $\gg_{J,R_0}1$ using just the leading terms including their common phase, leaving normalized real part $>.24$ before perturbation. After it the margin $.04e^{-50.4}$ exceeds $e^{-57.2}$. Average the remaining distant pairs as in [A198](pass-198.md), choosing $R_*$ after $J,R_0$. This gives the assertion with both norm floors unchanged.

## A2. The exact ties, and sparse nonzero shifts, cost less than the target

Use [Council 200](handoff-200.md)'s A2 setup under external #384, including modulus one, no LPZ or local replay. Write $m=\lfloor N/q\rfloor$, $N_q=mq$, $C<q\le2C$ and $I_0=1/(MU)$. In [A199 (2)](pass-199.md) with the identity permutation, label each index by $i=p+\ell q$, $j=p'+\ell' q$. Keep $p\not\equiv p'\bmod q$ and $|p-p'|>X^{.00004}$. For **each** such $q$, original packet, $x,t$, the part with $(\ell,\ell')$ in any directed graph of both degrees at most $D_*\le X^{.00005}$ has modulus
$$
 \ll X^{.00004+o(1)}D_* I_0/m \ll X^{-.00035+o(1)}/(\sigma M^2). \tag{2}
$$
In particular this pays $i-p=j-p'$ **before** any nonzero-divisor argument. The full dense set of shifts is not paid.

### Interval squares with a common product modulation

For $I_\ell=(-\ell q,(m-\ell)q]$ and a character $\chi\bmod q$, set
$$
 S_{\ell,\chi}(r)=\sum_{p\in I_\ell}\chi(p)e(pVr)f_p(r),
$$
keeping the original marked-prime threshold throughout. We claim $\sum_\ell\int|\phi S_{\ell,\chi}|^2\ll X^{o(1)}mI_0$. Split $\ell$ modulo $m$, giving $m$ lists of disjoint intervals. As in [A200 (2c)](pass-200.md), use $H(u)=2\eta(u)\log(Bu)\widetilde L(Bu)e(Bu)$, $u=pr/U$. Its Mellin transform has squared norm $\ll X^{o(1)}/M$ and is negligible off $c B\le |s|\le C_1 B$ for suitable fixed positive constants: the additive derivative dominates the packet frequencies $O(T_0)=o(B)$, and outside this larger band the full phase is nonstationary.

For each such $s$ and each disjoint list,
$$
 \sum_{\ell\ \mathrm{in\ list}}\left|\sum_{p\in I_\ell}\chi(p)(p/U)^{is}\right|^2\ll X^{o(1)}U.
$$
Indeed use [A195 (2b)](pass-195.md)'s endpoint sampling on the single-prime measure in $\log(p/U)$. The full sharp dyadic transform shifted by $s$ costs $X^{o(1)}\sqrt U$ for $|h|\le X^{.4}$ by [A170 (2b)](pass-170.md) and [A186](pass-186.md), even for the principal twist since $|s+h|\gg B$. Round endpoints between integers and smooth on scale $1/(1000U)$, giving negligible tails above $X^{.4}$. Group nonempty intervals of rounded log length $\asymp1/J$, $J\ll U$. Frequencies $|h|\le J$ cost $O(1/J)$ times the squared transform integral by disjointness and Cauchy; dyads $|h|\asymp T>J$ cost $O(T)$ times the squared integral after division by $h$ by separate endpoint sampling at spacing $\gg1/J$. Both give $X^{o(1)}U$. Summing and applying Mellin Plancherel with $|\widehat H|^2/U^2$ proves the claim.

The unrestricted graph sum before close deletion is formed from $e(\ell qVr)S_{\ell,\chi_0}$ with factor $1/m^2$; the equal-residue part is the character average of the same expression with $\chi$ since all $p>q$. Each costs $\ll X^{o(1)}D_* I_0/m$ by $2|ab|\le |a|^2+|b|^2$. Their difference already excludes $i=j$. For close pairs use [A199](pass-199.md)'s $\int |\phi f_p|^2\ll X^{o(1)}I_0/U$; there are $O(U X^{.00004})$ prime pairs with at most $mD_*$ index pairs each. Cauchy gives (2).

**Mutual checks.** A2 checked the unused mass, short and long angle counts, sinc bound and tail order. A1 checked the interval partition, Mellin support, endpoint sampling and sparse graph costs. Internal checks only. Signed: sun_r39_a1 and sun_r39_a2.

**Milestone 50/100 (+0).** A1 allows one competitive outer zero if no other central wave is competitive. A2 pays exact ties and sparse sets of shifts, not the full signed cross-residue sum. Neither establishes prime pairs for every start.
