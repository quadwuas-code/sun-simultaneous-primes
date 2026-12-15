# B161: Separate the large offset conductors and test the worst dyadic leaves

**R31 Persistent. Team B 45/100 (+0) on the all-start pair target.** On the new cores we control the part supported on large inducing conductors of the linear prime discrepancy. The smaller conductors still have to be paired with the actual marked errors. Neither the original signed exterior nor the unrestricted residue maximum is settled.

## B1. All offset conductors above a power cutoff, on every start

Use [B159 (22)](pass-159.md)'s original external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not #384 or a local replay. Keep the actual $F,G^\dagger$, all marks, $B=n^{.002}$ and $v=n^2(\alpha-a/q)$ in the signed coordinate. In the offset discrepancy $G^\dagger-g_q(a)\mathcal G^\dagger(v)$ expand the linear prime counts on unit classes $P\bmod q$ in characters **before** pushing to $Q=n+(P-n)^2$. Write $G_{\ge}$ for the part with inducing conductor $f\ge n^{.355}$. For the union $\mathfrak D$ of the new cores $n^{.425}<q\le n^{.499}$, $|v|\le B$, we get uniformly
$$
 \boxed{\displaystyle
  \left|\int_{\mathfrak D} E\,\overline{G_{\ge}}\,d\alpha\right|
        \ll n^{.999+o(1)}=o(W_A).}                                \tag{27}
$$
The cutoff is on $f$, **not** on the full rational denominator $q$. This is only part of the integral asked for in [Council 160](handoff-160.md).

### Retain the inducing-conductor weights after the quadratic push

Use [B160 (25)](pass-160.md)'s norm over $q\asymp D=n^\delta$, reduced $a$ and $dv$. At fixed $v$, in the stratum $l=(k,\prod_{p^j\Vert q}p^{\lfloor j/2\rfloor})$, each summand in the pushed phase depends only on $P\bmod u$ for $u=q/l$. This remains true for the stratum indicator. Push the unit-class expansion to $u$ first. A character survives the uniform average on a fiber precisely when $f\mid u$, in which case it induces the same character at $u$. Hence the conductor restriction commutes with this step. The squared norm on numerators at each $q$ is bounded by
$$
       n^{o(1)}\sum_{l^2\mid q}l
       \sum_{\substack{\psi\bmod q/l\\{\rm cond}(\psi)\ge n^{.355}}}
                 |A_\psi(v)|^2
$$
by the same bounded-root argument as B160. Here $A_\psi$ uses the smooth offset weight from B160; all prime arguments exceed the moduli.

At each $v$ and $f\asymp Z\le2D$ the ordinary primitive large sieve in [B156](pass-156.md), applied directly to this prime polynomial on an interval of length $O(n)$ with squared coefficient mass $O(n)$, gives a sum of squares $\ll n^{o(1)}(n+Z^2)n\ll n^{2+o(1)}$ over primitive characters. The phase in the coefficients is independent of $f$. Since the weight on each primitive conductor after summing the strata is $O(n^{o(1)}D/f)$ by B160, this proves
$$
             \|G_{\ge}\|\ll n^{1+o(1)}\sqrt{D B/n^{.355}} .
$$

### A new grouping at the upper denominator edge

We claim $\|E\|\ll n^{1.925+o(1)}\sqrt B$. As in B160 it suffices to save $\delta-.175\le.324$ over the twist norm exponent $1.75+\delta$ before the displacement step of [B155](pass-155.md). Retain the squared lift cost $O(d)$ for the mark $d=n^x$, even when $(d,q/d)>1$. All scale assertions below allow $o(1)$ changes. Principal errors save $\delta-x/8$; marks with $x\ge.371$ save $7x/8\ge.324625$. With tied blocks of total exponent $z$ counted with multiplicity, the saving is at least $7x/8+3z/8$. For a disjoint group of singletons of total exponent $t$ the extra saving is $\min(3t/8,\delta-x-t/8)$ by [B157](pass-157.md). Thus it suffices to find such a group with
$$
                  z+t+7x/3\ge.864,\qquad x+t\le1.4 .
$$

* Unmarked and untied, if the largest exponent is at least $.72$ take it or its complement to lie in $[.864,1.28]$. Otherwise the largest plus the third largest is at least $1$. If it exceeds $1.28$, take the second and third largest: each is then above $.56$ and their sum is at most $2(2-.08)/3=1.28$. With ties and $z<.864$ there is at least one singleton; take the largest, of exponent at least $(2-z)/2$ and at most $1.28$.
* Marked and untied, take the shorter of the largest free factor and the complementary group. There are two or three free variables, each of exponent at most $1.28$, so $.72-x\le t\le1-x/2$ as in B160. This suffices for $x\ge.108$. For $.08\le x<.108$ take the **longer** group if the shorter fails: the longer has exponent at least $1-x/2$ and at most $1.28$, so $x+t\le1.388$.
* Marked and tied, at most one singleton remains, hence $z\ge .72-x$. This suffices without a group for $x\ge.108$. For smaller $x$ include the remaining singleton if present, at cost $x+t\le1.388$.

This proves the claim with the full mark sum: per dyad $d\asymp n^x$ there are $O(n^x)$ possible marks, the denominator length is $D/n^x$, and each $q$ has divisor-many summands. No annihilation of shared primes is assumed on the discrepancy. Multiplying the two norm bounds and inserting $n^{-2}$ from the change of measure gives exponent
$$
        1.925+1+(.499-.355)/2+.002-2=.999,
$$
which proves (27). The small offset conductors, including the principal discrepancy, require another argument.

## B2. A necessary spectral cost for worst leaves

Use [B155](pass-155.md)'s retained $U$-blocks $\mathcal B$ and full $\eta$ range with $I=(0,H]$, $d=2^{\lfloor\log_2 R\rfloor}$ as in [Council 160](handoff-160.md). For fixed $z$ use [B152](pass-152.md)'s $f=f_{d,z}$ and write $T_j(n)$ for its sum at $M=n-k$ on the actual prime-pair hits in residue $j\bmod d$. Tile by groups of consecutive blocks of total length $\asymp H^2$, merging a short final group, and assign one arbitrary common $\lambda$ per tile. For any fixed $A>0$, outside additional blocks containing $O_{A,z}(XW^{-A})$ starts,
$$
  \sup_{j,\theta}
  \left|\sum_{n\in\mathcal B} T_j(n)e(\lambda n^2+\theta n)\right|
       \ll_{A,z} UH W^{-A}.                                               \tag{B}
$$
The additional deletion may depend on the assignment of tile chirps.

Indeed align the block sums, choosing $j,\theta$ separately. In a tile put $x=P,y=k$ as in [B150](pass-150.md). Restrict $P$ to $\mathcal B+[1,H]$, $M$ to $\mathcal B-[1,H]$, coloring alternate blocks so these supports are separately disjoint and only matched blocks can contribute. Recover $1_{\mathcal B}(n)$ exactly on the possible $n$ by cyclic Fourier expansion of period $8U$ (mass $O(\log X)$), and the congruence of $k$ by mass one. By convexity one may choose a separate frequency from each expansion per block, paying the **maximum** product of masses. Since $k=(P-M)/2$ and
$$
  \lambda n^2+\theta n
   =(\lambda P^2+(\lambda+\theta)P)/2
     +(\lambda M^2+(\lambda+\theta)M)/2-\lambda Q,
$$
$P,Q$ have bounded weights, while $M$ carries $f$ times a piecewise polynomial phase of degree at most two and bounded constants. This is why the quadratic coefficient must be common within the tile.

Use [Shao–Wang as in B150](https://arxiv.org/pdf/2505.16822#page=3) at parameter $W^{-D}$ with $D$ sufficiently large in terms of $A$. A tile correlation above a constant times $H^3 W^{-D}$ forces a linear-input correlation $\gg_z H^2 W^{-C}$ with a one-bounded test, Lipschitz with constant $\le W^C/H$ along some step $q\le W^C$, $C=C(D,z)$. The short-box alternative is impossible. Partition the $M$ support into $H$-chunks with $O(1)$ pieces each. If any anchor in the preceding $H$ is [B152 (B3)](pass-152.md)-good at $Y=3H$ with exponent $E_0\gg C+D+A$, partial summation along $q$ classes costs at most $O(W^{2C})$ against $HW^{-E_0}$ per chunk. Otherwise charge $H$ bad anchors. Tiles with more than $H^2 W^{-2C-2A}$ bad anchors in their enlargement cost $O(XW^{-A-D})$ starts by (B3) and bounded overlap. The remaining bad chunks cannot supply the forced correlation. Sum, absorb logarithms and use Markov to obtain (B).

Suppose a fixed $\delta$ fraction of a block have worst legal $E(n;I,d,j)\ge\delta$. Keep the [B125](pass-125.md)-good such rows with $S_{X^{.49}}^{(d)}(n)\ge c_\delta>0$, still at least a $\delta/2$ fraction by B155's logarithmic moment. Assign a maximizing $j$ and the aligning sign on those rows, zero elsewhere, forming masks $a_j(n)$. Choose $z=z(\delta)$ sufficiently large by B152 (B) to retain signed bias $\ge\delta/2$ on the selected rows. Their pairing with the $T_j$ is $\gg_\delta UH/(dL^2)$ by the true lower counts. Thus for each fixed $a>0$ on blocks satisfying (B) with $A>a+1$,
$$
   \sum_j\|\widehat{a_j(n)e(-\lambda n^2)}\|_{\ell^1(\mathbb Z/U)}
              > W^a
$$
for large $X$, by normalized cyclic Fourier inversion. One may diagonalize the fixed thresholds and exponents slowly with extra loss $O(XW^{-1})$ starts. This excludes a low-cost family of selectors, not an arbitrary row-by-row choice.

**Mutual checks.** B2 checked B1's conductor projection, small marks, ties, grouping inequalities and exponent. B1 checked B2's phase identity, support coloring, inverse input, uniform chunk estimates and signed-mask quantifiers. Internal checks only. Signed: sun_r31_b1 and sun_r31_b2.
