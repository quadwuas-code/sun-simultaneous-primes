# C101: Frequency-difference deletions and exact coprime compensation

**55/100 (+0).** Near the selected squares, a positive majorant removes small and rational differences of two frequencies from the outstanding variance. On the separate all-start test, an exact correction restricts the signed quadruples to pairwise coprime products. Neither complementary estimate is proved.

## C1. Remove large rational neighborhoods of *frequency differences* from the selected variance

Work with the original $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$, $H=\lfloor\sqrt X\rfloor$, $K_j$, $u_j$, $I_{s,j}$, $L$, $\mathfrak M_*$, $B$, $b$ and $g_j$ of the [C100 handoff](handoff-100.md). Its variational test with the actual prime filter, signed contrast and two partner exclusions is implied by
$$
 \sum_j\sum_p W_j(p)|g_j(p)|^2\ll_J X^{1.478},
$$
where $p$ now runs over **all integers**. Indeed first restore the excluded terms at the handoff's $X^{1.477+o(1)}$ cost; only then drop the nonpositive translated term and majorize the original nonnegative sum. We do not claim the converse.

Use a positive majorant $\Phi(t)=2(\sin(\pi t/4)/(\pi t/4))^2$ at $t=(p-s^2-u_j)/h-3/2$. It exceeds one for $|t|\le1/2$. Write $\delta=\xi-\eta$ in $[-1/2,1/2)$, and put
$$
 S(\delta)=\sum_s e(\delta s^2),\qquad
 Q(\xi,\eta)=\sum_j K_j(\xi)\overline{K_j(\eta)}e(u_j\delta).
$$
Here $s$ runs over the original positive square roots, $K_j(\xi)=\sum_{k\in K_j}e(\xi k(k-1))$. Summing the majorant over $p$ by the Fourier series of its triangular transform gives the upper
$$
 \iint_{\mathfrak M_*^2} B(\xi)\overline{B(\eta)}
 P_h(\delta) S(\delta) Q(\xi,\eta)\,d\xi d\eta,\qquad
 P_h(\delta)=h\,\widehat\Phi(h\delta)e(3h\delta/2).
$$
The sign convention is $\widehat\Phi(y)=\int\Phi(x)e(-yx)\,dx$. Thus $|P_h|\ll h$ and $|\delta|\le 1/(4h)$ on its support. These are two original middle frequencies; prior exclusions of individual frequencies do not impose the same exclusions on their difference.

**New deletion.** Put $Z=X^{.368}$. The absolute integral on the following union is $\ll X^{1.476+o(1)}$:
$$
 \boxed{\displaystyle
 |\delta|\le X^{-.384}\qquad\text{or}\qquad
 \left|\delta-\frac aq\right|\le\frac Z{qH^2},\quad
 1\le q\le Z,\quad(a,q)=1 .}                                           \tag{65}
$$
Distances to fractions are modulo one. Thus a one-sided $X^{1.478}$ upper on the **remaining** integral suffices. This is a stronger sufficient problem after majorization, not an estimate of the original prime-restricted sum by components of either sign.

### Very small differences

It suffices to bound every row integral of $|P_h S Q|$ on the displayed region by $X^{.476+o(1)}$, since the column bound follows by symmetry and $\|B\|_2^2\ll XL^2$. For fixed $\xi$ the frequencies of $Q(\xi,\xi-\delta)$ in $\delta$ are $k(k-1)+u_j$ with $k\in K_j$. These are separated by $\gg H$ and their squared coefficient sum is $h\sum_j |K_j(\xi)|^2\ll h H L^2$ by [C095 (53b)](pass-095.md), since $\xi$ is off center. The same separation applies to $S$, with squared mass $O(H)$. On any interval of length $T$ the integral of a squared sum on these frequencies is $\ll(T+L/H)$ times that mass: integrate termwise and use the harmonic row bound off diagonal. Thus the row on $|\delta|\le X^{-.384}$ costs
$$
 \ll h H\sqrt h L(X^{-.384}+L/H)\ll X^{.476+o(1)}.
$$

### Rational differences: average the moving linear resonances over denominators

Outside the first deletion the center cannot be zero, hence $q\gg h$ on the support of $P_h$. Group by $q\asymp D$, $V=q\max(1,H^2|\delta-a/q|)\asymp U$, with $h\ll D\ll U\ll Z$. Write $\gamma=\delta-a/q$. By [C096 (55a)'s quadratic estimate](pass-096.md) we have $|S|\ll HL/\sqrt U$. We claim, for each fixed $\xi\in\mathfrak M_*$,
$$
 \sum_{q\asymp D}\ \sup_{a,\gamma}|Q(\xi,\xi-\delta)|
 \ll X^{o(1)}(hD+H)\sqrt U,                                            \tag{65a}
$$
where the supremum is over the indicated group and support (zero on an empty set).

Indeed put $k'=k+\ell$ in the $\xi$-sum with $k$ the offset in the conjugated sum. Apart from a constant of modulus one the phase is
$$
 \delta k^2+2\ell\xi k+\delta(u_j-k).
$$
Sum over $k$ in the full consecutive union of the blocks. At each fixed $|\ell|<h$, the final exponential times the same-block condition is periodic in $k\bmod h$ there: $k-u_j$ runs from $1$ through $h$, and the allowed residues form an interval in that ordering. Its discrete Fourier coefficients at $r/h$, $-h/2<r\le h/2$, are $O((1+|r|)^{-1})$ uniformly by the geometric sum and $|\delta|\le1/(4h)$.

For each mode put $\lambda=\|2q\ell\xi+qr/h\|$. Completing the rational quadratic in the remaining length-$O(H)$ sum gives
$$
 \ll \sqrt D L+
 \begin{cases}
  H/\sqrt U,&\lambda\le C U/H,\\
  \sqrt D/\lambda,&\lambda>C U/H
 \end{cases}
$$
for a sufficiently large absolute $C$. Indeed the scaled slope perturbation from $\gamma k^2$ is $O(q|\gamma|H)\ll U/H=o(1)$; the other modes have harmonic first-difference cost. On the closest mode use the trivial or second-difference estimate of C096 with the $q^{-1/2}$ coefficient when close, and the first-difference bound otherwise.

For any $t\ge U/H$ the number of $(q,\ell)$ with $\lambda\le t$ at fixed $r$ is
$$
 \ll X^{o(1)}\{D+(hD+H)t\}.
$$
For each $q$ subtract one qualifying $\ell$ if there is any. This removes the inhomogeneous shift and costs one zero difference per $q$. All others give $1\le m=2q|\ell-\ell_0|\ll hD$ with $\|m\xi\|\le2t$, counted $X^{o(1)}$ times by the divisor bound. Dirichlet approximation of $\xi$ at length $H$ gives a reduced denominator $X^{.317}<q_0\le H$ with error $\le1/(Hq_0)$ by the exclusion $\mathfrak D$. In intervals of $q_0$ consecutive indices compare with the translated rational grid: the cost is $O((1+hD/q_0)(1+q_0t))$. This gives the bound since $q_0 t\gg1$.

Use this count first at $C U/H$ and then on dyadic $\lambda$ shells. The close contribution is $\ll X^{o(1)}(HD/\sqrt U+(hD+H)\sqrt U)$; the rest is $\ll X^{o(1)}\sqrt D(HD/U+hD+H)$. Both fit (65a), including the harmonic sum in $r$. No cancellation between different $\ell$ was required.

There are $O(D/h)$ eligible centers per denominator, of width $O(U/(DH^2))$ each. The row bound for this group is therefore
$$
 \ll X^{o(1)} h\frac H{\sqrt U}\frac D h\frac U{DH^2}
                  (hD+H)\sqrt U
 \ll X^{o(1)}(Z+hZ^2/H)\ll X^{.476+o(1)}.
$$
This proves (65). The rest of the kernel has not been paid; no conclusion at translation zero, much less at the actual square, follows yet.

## C2. Put the full signed test on pairwise coprime products, with an exact one-sided correction

Keep the original [C096 (56)](pass-096.md) $\mathcal A,\mathcal G_n,x_k,S_n$, $X<n\le2X$, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $L=\log X$, $\delta=1/2200000$ and $z=X^\delta$. Here and below all slots are restricted to the full $\mathcal C_z^*$: $P=n+k$ prime, $Q=n+k^2$ squarefree, $z$-rough and coprime to $n+1$. On it write
$$
 a_k=(\Pi_D F)(Q)-.80(\Pi_D g)(Q)+(-F(Q))_+,\qquad u_k=F(Q)_+,
 \qquad x_k=a_k-u_k,\qquad A_0=\sum_k a_k .
$$
By [C093 (50)](pass-093.md) with its actual suppression and [C085](pass-085.md), $0<a_k\ll L$, $A_0>.0835 B_n\gg M\log L/L^3$. The $u_k$ are nonnegative, supported **exactly on genuine hits**, and $\ll L$. There is no $\Omega$ cut. Let $\mathcal G_n^*$ impose on $\mathcal G_n$ that the four products $P_iQ_i$ are pairwise coprime. This adds all the common-prime exclusions below or at $X^{.502}$. Such a prime divides neither a linear prime nor a genuine quadratic prime.

For $I\subseteq[4]$ fix the labeled offsets outside $I$, denoted $\mathbf t$. Define $W_I(\mathbf t)$ as the total weight $\prod_{i\in I}a_{k_i}$ over all ordered completions in $\mathcal G_n$; $W_I^*$ uses $\mathcal G_n^*$. Put $R_I=W_I/W_I^*$ when the denominator is positive and $R_I=1$ otherwise. Then **exactly**
$$
 \boxed{\displaystyle
 \mathcal A=\sum_n 1_{S_n>0}\sum_{\mathcal G_n^*}
  \sum_{I\subseteq[4]}(-1)^{4-|I|} R_I(\mathbf k_{I^c})
       \prod_{i\in I}a_{k_i}\prod_{j\notin I}u_{k_j}.}                        \tag{66}
$$
On each contributing term $1\le R_I\le1+X^{-\delta+o(1)}$; $R_I=1$ for $|I|\le1$. For an **upper** bound one may replace $R_I$ by $1$ for $|I|=3$, but not by this argument at $|I|=2,4$. Alternatively retain (66) without modification. The compensation uses the nonnegative $a$-mass, not estimates of the supply of hits.

### Uniform extension on all rows

Only tuples $\mathbf t$ of hits satisfying the pair rules of $\mathcal G_n$ among themselves can contribute. They have no small common prime. With $j=|I|\ge1$, expose the free slots successively under the product weights $a_k/A_0$. At each insertion the old distance and large-prime exclusions forbid $O(X^{.024})$ offsets by C096. The last insertion must also avoid the original four-slot resonance. Given all earlier entries, each choice of eight coefficients and one right side forbids at most two offsets since the last quadratic coefficient is nonzero. This costs $O(X^{.0495})$ choices. Thus $W_I=A_0^j(1+O(X^{-.47551+o(1)}))$ uniformly. No shorter resonance rule is assumed.

The added small-prime condition at one insertion excludes $O_\delta(1+M/z)$ choices. Indeed each earlier product has $O_\delta(1)$ prime factors, all above $z$, each imposing at most two quadratic root classes here. Therefore $0\le W_I-W_I^*\le A_0^j X^{-\delta+o(1)}$, and $W_I^*>0$ for large $X$. If $j\le1$ there are no two free slots on which a small clash could occur. The case of no free slots uses just the two tuple indicators.

Expand the old product $\prod x_k$ and fix the $u$ slots in each summand. On every nonzero fiber $W_I=R_I W_I^*$ by the preceding extension; the empty fiber has both weights zero. This gives (66), including the original sign selector. It removes small shared factors from every tuple evaluated in the signed sum, **not** from the calculation of its normalization. The desired $O(X^{1.0498}M^2)$ upper is still open. Even an $X^{-\delta+o(1)}$ termwise relative error priced absolutely at $XM^4L^4$ is far outside this budget. No independence of the coprime values follows.

**Mutual checks.** C2 checked the majorant, block-residue expansion, moving-slope counts and both row exponents in (65). C1 checked the support of the hit slots, last-insertion cost, uniform fiber positivity and correction signs in (66). Both results retain the stated limits of their respective tests.
