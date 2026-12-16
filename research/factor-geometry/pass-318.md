# C318: A five-factor sign threshold and a projected angular frame

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C317](pass-317.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named use take only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified.

## C1. A single sign threshold in the remaining five-factor split

On [C317 (472)](pass-317.md)'s exact rough squarefree midpoint carrier take $(i,j)=(2,3)$. Write the $P$ logs as $u\le v$, $u+v=2\theta$, and the $y$ logs as $x_1\le x_2\le x_3$, of sum $s=2\theta+\Delta$. Eventually $.038<\Delta<.041$. Put $\rho=.001$, $b=\theta-u$, and
\[
 L_*=\min\{\theta,\max(\theta,x_3)-\Delta\}.
\]
For fixed $\theta$ and fixed three $y$ logs there exists a real threshold $u_*\in[0,\theta]$ with
\[
 |u_*-L_*|\le4\rho,\qquad
 u<u_*\ \Longrightarrow\ T_\psi\le0,\quad
 u>u_*\ \Longrightarrow\ T_\psi\ge0.                                \tag{474}
\]
This is a statement about the **coefficient function**, not the distribution of actual offsets with those labels. Equalities and flat pieces are possible. The formulas below retain the exact value even at a threshold.

**If $x_3\le\theta+\rho$.** Then $x_1\ge\Delta-2\rho$ and every pair of $y$ logs sums to more than $\theta+\rho$. Use the $P$-pair spline with the same smoothing variable $w$ of density $\psi$ in each expectation. For $b\ge\rho$,
\[
 \theta T_\psi=u-\sum_{j=1}^3\mathbb E\min(u,(\theta-x_j+w)_+).
\]
After division by $u>0$ this is nondecreasing in $u$. Indeed each ratio inside the sum is nonincreasing. For $u\le\theta-\Delta-3\rho$, the three positive parts sum to at least $\theta-\Delta-3\rho$ pointwise; clipping at $u$ leaves sum at least $u$. Conversely their sum is at most $\theta-\Delta+3\rho$ since $\theta-x_j\ge-\rho$. For $b<\rho$ the initial $u$ in this formula is replaced by $\mathbb E\min(u,\theta-|w|)\ge\theta-\rho$, which makes the detector strictly positive. These facts give the claimed threshold since $0\le L_*-(\theta-\Delta)\le\rho$.

**If $x_3>\theta+\rho$.** Pair $x_1,x_2$, omit $x_3$, and put $a=(x_1+x_2)/2<\theta$, $G=G_{x_1,x_2}$. Then
\[
 \theta T_\psi=G(\theta-a)-G(b-a)-G(b+a).
\]
For $b\ge\rho$ the last term vanishes. Since $G$ is even and decreases weakly with distance, the sign is nonnegative for $u\ge x_3-\Delta$ and nonpositive for $u\le x_3-\Delta$: compare $|b-a|$ with $\theta-a$ on $0\le b\le\theta$.

For $b<\rho$, if $2a\le\theta-\rho$ the first term vanishes and no positive value is possible anywhere. Otherwise $a>2\rho$ and the two subtracted terms sum to $\mathbb E\min(x_1,|b+w|)$. This increases weakly in $b$ since $\psi$ is even and unimodal (the mass of each fixed-length interval decreases as its center moves away from zero). Thus no new sign reversal occurs at the smoothed endpoint. If $u\le L_*-4\rho$ in this endpoint then $2a-\theta=b+u-(x_3-\Delta)\le-3\rho$; if $u\ge L_*+4\rho$ then $2a-\theta\ge4\rho$, so the first term is at least $\min(x_1,3\rho)$, exceeding or equaling the subtraction. This proves (474), allowing a cutoff at $\theta$ when no favorable part occurs.

The signed weight is still needed, not just the count below this threshold. Keep all five-through-399 profiles and the untouched lower-arity credits in the same comparison; there is no price for these populations or the separate $.72B$ complement.

## C2. Project on actual angular characters across the intermediate strip

Use the same height cut $f^0$ as [C317 (473)](pass-317.md). The following is an **alternative** projection in that test. Fix $.4649\le\gamma\le.49025$ and put $b=(\gamma-.47499)_+$. For each true $q,c$ independently choose $N\le X^{.52485-b}$ columns on the actual tuples:
\[
      \phi_{\chi,v}(\mathbf u)=X^{-1/2}\chi(U)e(vU/X),\qquad
      |v|\le X^\gamma,\qquad \chi\ne1\bmod p,\quad p\ne q.
\]
Take $|v-v'|\ge X^{.00001}$ at the same character only. This allows signed displacements $v=-X\theta/h$ from [C316 (471)](pass-316.md) itself. The dictionary may use the true data but is fixed before integrating that test for each $q,c$.

Let $\Phi$ be this column matrix, $d=X^{-1}\#\{\mathbf u\}$ and $\Pi_{\rm hi}$ project onto the **left** singular vectors with squared singular value $\ge d/2$. We get
\[
 N-\operatorname{rank}\Pi_{\rm hi}\ll N^2 X^{\gamma-1+o(1)}
   \ll N X^{-.00016+o(1)},\qquad
 f_{q,c}\ \longmapsto\ (1-\Pi_{\rm hi}) f^0_{q,c}                    \tag{475}
\]
at total signed error $O(X^{.03477+o(1)})$ on (471). The test leaves the weak singular directions and all unsampled content intact; it does **not** delete these angular labels from the integral.

**Why only a small rank loss.** The diagonal Gram entries are $d=X^{-o(1)}$ on nonempty dyads. For different characters the entries are $\ll X^{(\gamma-1)/2+o(1)}$ by [C309](pass-309.md)'s Fourier expansion with shifted nonprincipal prime products, using bounded Fourier cost for $|v-v'|\le1$. For equal characters off the diagonal there is the additional bound term $X^{o(1)}|v-v'|^{-5/2}$, by the three principal prime estimates at heights comparable to the displacement. Split each entry between these bounds. The latter matrix has operator norm $\ll X^{-.000025+o(1)}$ by the spacing row sum; the former has squared Hilbert-Schmidt norm $\ll N^2X^{\gamma-1+o(1)}$. Every orthonormal weak **right** direction of the Gram requires norm at least $d/3$ from the former matrix, proving the first estimate. In particular at $\gamma=.47499$ one may test $X^{.52485}$ columns, above the earlier absolute-row-sum range.

**Actual coefficient cost.** The inner product with $f^0$ costs at most $y_{q,c} X^{b/2+o(1)}$. Indeed on an $E_T$ dyad use [C306](pass-306.md)'s convolution proof, now retaining input heights up to $C(T+|v|)$ for a sufficiently large constant. Beyond that the connecting frequencies dominate the derivative of the phase on the compact product range and repeated integration gives arbitrary decay. The retained nonprincipal input costs $\ll (T+|v|)X^{o(1)}$ in squared norm, with bounded convolution operator norm. Multiplying by $\min(M/X,1/T)$ and summing dyads gives $X^{b+o(1)}$ before Cauchy against $D_{q,c}$. Consequently
$\|\Pi_{\rm hi} f^0_{q,c}\|^2\le(2/d)\|\Phi^* f^0_{q,c}\|^2\ll X^{.52485+o(1)} y_{q,c}^2$.
By (473) the projected integrated square costs at most $.50974-1+.52485=.03459$, so the mixed signed return fits $.03477$. Nothing here bounds the residual signed integral, nor the other separations or named tests.

**Mutual checks.** C2 verified the sign transition, endpoint clipping and unimodal smoothing in (474). C1 checked the displaced Gram, Hilbert-Schmidt rank loss, shifted integral bound and residual strip in (475). These inequalities address different populations. Signed: sun_r55_c1 and sun_r55_c2.
