# A023: Both one-prime models on the same growing wheel

**Sample.** Keep [A022](pass-022.md)'s fixed squarefree $m>0$, $P=mr^2+k$, $Q=mr^2+k^2$, $X<mr^2\le2X$, $r>0$, $1\le k\le H=\lfloor X^{.49}\rfloor$, $L=\log X$, $R_m$ rows. Here $\mathbb E$ averages over all $R_m H$ points and $\mathbb E_r$ over $R_m$ rows. For any fixed $C>0$ set $z=L^C$; $\Psi_z$ is A022's normalized wheel through $z$. We obtain
\[
 \mathbb E\Theta(Q)\Psi_z(P),\qquad
 \mathbb E\Theta(P)\Psi_z(Q),\qquad
 \mathbb E\Psi_z(P)\Psi_z(Q)
 \quad\longrightarrow\quad F_m
 \tag{1}
\]
for the **same growing cutoff**, not just iterated limits. In particular the exact remaining gap for a positive-density lower bound on the sampled rows is identified below. These are proposed deductions, not claims of novelty.

## A2. Thin-strip distribution at polylogarithmic moduli

Let $\alpha\in\mathcal O=\mathcal O_K$ in the full imaginary quadratic lattice of A022. Use either the indicator $W_X$ of the rectangular strip
$\sqrt X<\Im\alpha\le\sqrt{2X}$, $0<\Re\alpha\le H$, or a fixed smooth weight $W(u,v)$ compactly supported inside
$1<u<2$, $0<v<u^{-1/2}$ in A022 coordinates
$u=N\alpha/X$, $v=X^{.01}(\pi/2-\arg\alpha)$.
For any nonprincipal multiplicative character $\xi$ modulo an ideal $\mathfrak f$ with $N\mathfrak f\le L^B$, extended by zero on nonunits, one has
\[
 \sum_{\alpha\in\mathcal O} W_X(\alpha)\Theta(N\alpha)\xi(\alpha)
       \ll_{A,B,m,W} X^{.99} L^{-A} \tag{2}
\]
for every fixed $A,B>0$, writing $W_X$ also for the smooth option.

**Proof.** Use [Coleman and Swallow, Theorem 1 (1.2)](https://eprints.maths.manchester.ac.uk/298/1/BomVin.pdf#page=2) at upper endpoint $3X$, sector parameter $y=\ell=X^{-.01} L^{-A-3}$, level $L^B$, and log saving $A+B+3$. The size $3X y^2$ exceeds $(3X)^{3/5}$ times any fixed log power, and $L^B$ is below $y^2(3X)^{1/2}$ divided by any fixed log power for large $X$.

Tile a bounding rectangle in $(u,v)$ by $O(X^{.01} L^{2A+6})$ cells of their shape $S(x,\theta,\ell)$, half-width $\ell$ in $\arg\alpha/(2\pi)$, with successive norm centers in ratio $(1+\ell)/(1-\ell)$. Each ray or circle boundary has $O_m(\sqrt X)$ lattice points by separation, negligible even at that cell count. For the smooth case replace the weight by a constant in each cell with error $O_W(L^{-A-3})$ on $O_m(X^{.99})$ points. For the indicator case the boundary cells lie within $O(L^{-A-3})$ of the actual boundary in scaled rectangular coordinates $(\Im\alpha/\sqrt X,\Re\alpha/X^{.49})$, by the sine and cosine formulas of A022. Thus they cost $O_m(X^{.99}L^{-A-3}+\sqrt X)$ points by enclosing them in four strips. These losses absorb a log weight.

On each remaining cell sum the theorem's reduced-residue estimates against $\xi$. The common main term cancels and the at most $L^B$ residues cost together $\ll\ell^2 X L^{-A-3}$. Their ideal von Mangoldt weight can be replaced by $\Theta(N\alpha)$: degree-two primes and proper powers of prime ideals in the whole region cost $O_m(\sqrt X L^2)$ by counting rational primes and exponents with boundedly many ideals and unit multiples. This proves (2).

Put $T=\sum_{r,k}\Theta(Q)$. Then $T/(R_m H)\to c_m>0$ by A022. For squarefree $d\le L^B$,
\[
 \sum_{d\mid P}\Theta(Q)=T b(d)+O_{A,B,m}(R_mH L^{-A}),\qquad
 b(p)=\Pr_{r,k\bmod p}(P\equiv0\ \big|\ Q\not\equiv0).
 \tag{3}
\]
Here the sum is on our sample, $b$ is multiplicative, and the conditional probability means the proportion with $p\mid P$ **among** residue pairs with $p\nmid Q$. Indeed, for $M=\operatorname{lcm}(2,d)$ use (2) and character orthogonality on $\mathcal O/(2M\mathcal O)$; all norm-prime points are units since $Q>X$. Arbitrary log savings absorb the polylogarithmically many terms. Restricting to $\mathcal O'$ and applying the divisibility condition are congruence restrictions on those elements. Each $Q$-legal pair modulo $M$ has exactly $4/t$ lifts as in A022, so the ratio of permitted classes is $b(d)$ by CRT. We have not applied (2) to an assumed nonprincipal character on the suborder.

## A1. Turning polylogarithmic levels into a growing wheel

By A022,
\[
 b(p)=1-(1-1/p)\bar f_p/\bar g_p .
\]
This is zero at $p\mid 2m$, is always below one, and is $1/p+O(1/p^2)$ away from $2m$. Directly imposing all primes through $z$ would use a modulus far beyond (3) at large $C$. Instead we give the needed sieve approximation.

Divide primes into groups $z^{2^{-j-1}}<p\le z^{2^{-j}}$, $j\ge0$, ignoring empty groups. In each group the sum of $b(p)$ is bounded by an absolute constant $K$, by Mertens and the bounded small-prime terms. Fix a positive integer $s$. Write $I_j$ for survival, $U_j$ for the even Bonferroni truncation at $h_j=2(s+j)$ divisors counted by number of distinct group primes, and $V_j$ for the odd truncation one term deeper. Then
\[
 \prod_j U_j-\sum_i(U_i-V_i)\prod_{j\ne i}U_j
 \ \le\ \prod_j I_j\ \le\ \prod_j U_j
\]
by telescoping and $0\le I_j\le U_j$, $V_j\le I_j$. Both polynomials use only $d\le z^{4s+6}$ since $\sum_{j\ge0}(h_j+1)2^{-j}=4s+6$. Every coefficient has magnitude at most one: each subtraction selects exactly one group beyond its upper truncation.

By (3), for fixed $s,C$ we can average these polynomials against $\Theta(Q)/T$ by the independent divisibility model of probabilities $b(p)$, with errors smaller than any fixed inverse log power. In that model the group survival $\prod(1-b(p))$ is bounded below uniformly by a positive constant, and the mean of $U_j-V_j$ is at most $K^{h_j+1}/(h_j+1)!$. The sum of these relative errors tends to zero as $s\to\infty$. Independence bounds the product upper excess by the exponential of that sum minus one, and bounds the sum of the subtractions relative to the upper product by the same sum. Taking $X\to\infty$ first and then $s\to\infty$ gives
\[
 \mathbb E\Theta(Q)\Psi_z(P)
 =(1+o(1))\frac{T}{R_mH}\prod_{p\le z}\frac{1-b(p)}{1-1/p}
 \to c_m\prod_p\frac{\bar f_p}{\bar g_p}=F_m .
\]

**The other two limits.** For $\Theta(P)\Psi_z(Q)$ use [A021 (1)](pass-021.md) and the proof of its (2) with cutoff $z\le w$. If a retained Page conductor $q\le z$ occurs, the legal linear sign is still $o(1)$ in mean on the legal residue classes, uniformly in the row. For $q>z$ use the sharper bound on the omitted correction: in the squarefree sieve expansion $q\mid d$ forces $q$ squarefree and $z$-smooth, or the term is absent. The absolute normalized main-term cost is at most
\[
 \prod_{p\le z}(1-1/p)^{-1}
 \prod_{p\le z}\left(1+\frac2{p-1}\right)
 \prod_{p\mid q}\frac{2}{p+1}
 \ll (\log z)^3 q^{-1/2}=o(1).
\]
The CRT mean of $C_z(mr^2)$ tends to $F_m$ as in A022, and exceptional rows of stretched-small fraction cost $o(1)$ even with trivial polylogarithmic bounds. For the double wheel, inclusion-exclusion over $k$ at adjacent depths around $L^{.05}$ gives $C_z(mr^2)+o(1)$ uniformly in $r$: per squarefree $d$ the class-count error is at most $3^{\omega(d)}/H$, $d\le z^{L^{.05}+2}=X^{o(1)}$, and the deterministic factorial tail uses $\sum_{p\le z}3/p=O(\log L)$. This completes (1).

## Joint consequence and exact missing inequality

Set
\[
 \mathcal D_X=\mathbb E[(\Theta(P)-\Psi_z(P))(\Theta(Q)-\Psi_z(Q))].
\]
Then $\mathbb E\Theta(P)\Theta(Q)=F_m+\mathcal D_X+o(1)$. Consequently $\liminf_{X\to\infty}\mathcal D_X>-F_m$ is **equivalent** to a positive fraction of these rows having $\gg_m H/L^2$ genuine paired offsets for all sufficiently large $X$ (with positive constants for the fixed choices). In fact
\[
 H^{-1}\sum_k\Theta(P)\Theta(Q)\ll_m W_r(H^{.005})\ll_m B_r
\]
by Mertens on prime $P$ and [A022 (2)](pass-022.md); the bounded second moment gives the forward implication by Cauchy, and the converse follows from the sizes of the logarithms. This is not an estimate of the signed term. Both positive marginal limits are compatible in this calculation with complete cancellation.

**Mutual checks.** A1 checked the sector mesh, suborder lifts and nonprincipal cancellation. A2 checked the independent-group truncations, Page tail and the bounded second moment implication.

**Milestone 50/100 (+0).** A single matched growing cutoff isolates a centered interaction, not yet a sparse prime-pair lower bound or a proof for every row.
