# A054: Deleting actual Fourier modes and measuring parity on rough norms

Use [A053](pass-053.md)'s $P=mr^2+k$, $Q=mr^2+k^2$, fixed positive squarefree $m$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, smooth windows, legal cell and $U$. These are proposed internal deductions.

## A1: A sparse part of the actual short transform can be removed

In the [A050](pass-050.md) Gram problem continue to write $X^{.3266}\le J\le X^{.3275}$, $X^{1/3}\ll Y\ll X^{1/2}$, $YV\asymp X$, $T=X^{.01}$ and $\rho=J^3T^2/X$. A053 handled low-rank models in one slot. Here we remove up to $K\le X^{.3249}$ arbitrary **actual** Fourier modes per $j,q$, including a selection by largest modulus. Use the full Gram form on unflagged primitive centers, with flagged centers as in [A051](pass-051.md). No frequency-dependent entries are deleted inside this restricted form.

Write
\[
 F_{j,q}(n)=\sum_a f_{j,q}(a)e(n\cdot a/q).
\]
This is [A048](pass-048.md)'s short physical kernel at $n$, including any modulus weight. We improve A053's individual estimate to
\[
                  |F_{j,q}(n)|\ll X^{O(\epsilon)}\sqrt{Y/T}.
\]
For nonunit $n$ this vanishes. For a unit, put $H=\sqrt Y$ and let $S_d$ count $\beta$ in the wedge with $\beta n=(k,r)$ satisfying $k+mr^2=0\bmod d$, for $d\mid q$, in A051's reciprocal local coordinates. Expanding the centered kernel and taking absolute values costs at most $X^{O(\epsilon)}\sum_{d\mid q}(d/q)S_d$ by $b(p)\ll1/p$.

* If $d\le H$, each of the $d$ parabola residues gives a translated lattice of spacing $\gg d$, so $S_d\ll Y/(Td)+H+d$. After the factor $d/q$ this costs $O(Y/q)\ll\sqrt{Y/T}$.
* If $d>H$, open $S_d^2$ and separate its diagonal $S_d$. For a nonzero integer difference $\Delta$ of two short vectors, each permissible residue of the first vector modulo $d$ has $O(1)$ representatives. At $p\mid d$, if $\Delta\ne0\bmod p$, multiplication by $n$ preserves nonzeroness. A given nonzero difference between two points of the parabola allows at most one first point: a zero difference in $r$ would force zero difference in $k$, and otherwise the difference in $k$ determines $r$ linearly since $p\nmid 2m$. A zero difference modulo $p$ allows $p$ choices. Thus CRT gives at most $(\Delta_1,\Delta_2,d)$ residues. Sum over nonzero differences in a rotated box of side lengths $O(H),O(H/T)$:
\[
 S_d^2-S_d\ll\sum_{\substack{e\mid d\\e\ll H}}
             e\left(\frac{Y}{Te^2}+\frac He+1\right)
       \ll X^{o(1)} Y/T.
\]
Here the summand counts differences in $e$ times the lattice, weighted by $e$. This proves the improved bound after summing the divisors.

Take the Fourier expansion of $f_{j,q}$ on the full additive residue plane and retain any $K$ terms with their original coefficients $F_{j,q}(n)/q^2$ and negative phase; call this sparse function $s_{j,q}$. Parseval before any restriction gives
\[
 \sum_{j,q,a}|s_{j,q}(a)|^2\ll X^{O(\epsilon)} Y K/J .
\]
Restrict this vector to the same unflagged primitive centers as the original. The full kernel on these centers has absolute row and column bounds $\ll X^{o(1)}\rho$ in units $X/T^2$. Indeed use [A047 (3)](pass-047.md) directly without a gcd restriction on the neighboring denominator. For $Y\le X^{.364}$ the dual vector must have $|w|\ll\sqrt V/J\ll X^{.00674}$ and $w\cdot a=0\bmod q$, so only zero survives by A051's flag with $g=1$; for larger $Y$ the radius tends to zero.

Consequently the restricted Gram value on $s$ in units $YX/T^2$ costs at most
\[
 X^{O(\epsilon)}\rho K/J
 \ll X^{2(.3275)+.02+.3249-1+O(\epsilon)}
 =X^{-.0001+O(\epsilon)}.
\]
Take $\epsilon$ sufficiently small. The restricted matrix is positive semidefinite by A050's nonnegative majorant, so its square-root seminorm satisfies the triangle inequality. **A power saving for the original vector is equivalent to one for its residual after these deletions**, first on the restricted form and then using A051's prior bound on edges incident to flagged centers of the original. This does not supply the residual estimate or assert that the signed cross term is small by itself without a bound on the residual.

## A2: Actual parity after trial division on the norm

Keep [A053](pass-053.md)'s precise $z=.0585$, $y=.240$, $\delta=.2399$, $w(P)$, $\mathcal V_i$, $M_i$ and $L=\log X$. Now **omit prime $P$** in both ratios. Define
\[
 B_i(v)=L\langle w(P)1_{\Omega(P)=i}1_{P^-(Q)\ge X^v}\rangle,
 \quad R_*(v)=\frac{B_2(v)+B_4(v)-B_3(v)}{B_2(v)+B_4(v)+B_3(v)}.
\]
Let $R_*(\mathrm{prime})$ be the same expression with $M_i$ instead of $B_i(v)$ when the denominator is positive. We obtain **unconditionally within the preceding deductions**
\[
 \liminf R_*(.050)>.350,\qquad
 \liminf R_*(.091)>.015,\qquad
 \liminf R_*(.100)>-.175 .
\]
On any subsequence with $(M_1+M_2)/U\to0$, A053's lower bound on $M/U$ keeps the composite denominator positive, $R_*(\mathrm{prime})=R+o(1)$, and
\[
 \limsup R_*(\mathrm{prime})\le
 -1+\frac{4(.05809846)}{.2399(1.266388)}<-.235.
\]
Thus failure would force a drop in the mean Möbius sign of composite $P$ greater than $.585$, $.250$, $.060$ respectively on moving from those actual rough norms to prime norms. This necessary drop is not ruled out. The composite restriction is important: the failure here concerns **both** primes and semiprimes on the $P$ side.

### Distribution for all three shapes

For each $i=2,3,4$ use [A042 (1)](pass-042.md) at level $X^\delta$ for $\lambda(P)=w(P)1_{\Omega(P)=i}$. For $i=3,4$ this is A053's [A047](pass-047.md) argument taking the least slot alone. For $i=2$ the original primes have smaller exponent in $[.0585,.5]$ up to $o(1)$, and larger exponent at least $.5+o(1)$. The zero-mode argument of A039 has short loss $-.0585/2+\delta\epsilon<0$ and the long length exceeds $Ws$ throughout. The nonunit estimates of A036 and the repeat costs of A050 still save a power. In the unit nonzero modes:

* If the smaller exponent is at most $.38$, apply A047 directly with $\beta=.0585,\alpha=.38$: $.5+.38/2+1.25\delta=.989875<.99$ and $.995-.0585/2<.99$.
* Otherwise expand **both** prime slots in the smooth boxes by A042's $\Lambda/\log$ argument and threefold convolution, using threshold $.38$ in place of $.390$. Its power-replacement error is $O(X^{1-.19+o(1)})$. A group in $[.0808,.38]$ uses A047. Absent one, a slot at least $.38$ is free: otherwise all slots would be smaller than $.0808$ and accumulation to the first crossing gives a group. Apply A047's free-slot check with dual exponent at most $.3699$ and complement at most $.620$.

All exponent margins are strict, so boxes straddling a threshold by $o(1)$ are harmless. The sharp boundaries are recovered using the positive majorants of A042. This gives the required estimates with arbitrary fixed log savings and fixed divisor weights.

### Sieve and numerical check

By A032 the common model scale before sifting $Q$ is $I_X/(LW\varphi(W))$, with factors $\mathcal V_i+o(1)$. The dimension-one local product outside $W$ follows from [A029](pass-029.md):
\[
 \prod_{\substack{p<X^v\\p\nmid W}}(1-g_*(p))
 \sim \frac{e^{-\gamma}F_m}{vL}
          \prod_{p\mid W}(1-g_*(p))^{-1}.
\]
In particular the usual upper product condition follows from the fixed-field Mertens product with its logarithmic remainder, and omitting primes of $W$ only improves it. Use the linear sieve of [A031](pass-031.md) at parameter $\delta/v$, with $l,u$ as in A050. A032's local identity gives
\[
 \liminf B_i(v)/U\ge 2\mathcal V_i\,l(\delta/v)/\delta,\qquad
 \limsup B_i(v)/U\le 2\mathcal V_i\,u(\delta/v)/\delta.
\]
From A053 take $e=2.023212016684$ below $\mathcal V_2+\mathcal V_4$, and $o=.966632940853$ above $\mathcal V_3$. The lower ratio is at least $(el-ou)/(el+ou)$. With the arrays and rounding of A053's replay the following gives the lower/upper pairs.

~~~python
T = 4798
assert [(l[T*N//a], H[up(T*N,a)]) for a in (1000,1820,2000)] == [
    (1342896624292,1350981520298),
    (492397310958,1000000000000),
    (335750561758,1000000000000)]
~~~

In particular $\liminf B_2(.100)/U\ge 2(.335750561758)(1.965229286072)/.2399>5.5008$. This last bound survives requiring $Q$ squarefree with **at most nine** factors. Repeated factors $p\ge X^{.1}$ cost $O(X^{.9+o(1)})$ by counting multiples of $p^2$ and using at most $X^{o(1)}$ norm representations per integer (A038). Ten factors force one in $[X^{.1},3X^{.1}]$ since $Q\le3X$, and eleven are impossible. Tag such a prime on $Q$ as in A031, applying the preceding distribution at the product modulus and sifting the cofactor below $X^{.1}$ with remaining level $X^{.1398}$. No sieve prime can equal the tag. The upper sieve costs a bounded multiple of $\sum_{X^{.1}\le p\le 3X^{.1}}g_*(p)\ll 1/L$ in units $U$, with negligible remainder by the divisor weights. This deletes the ten-factor case at $o(U)$ cost.

**Mutual checks.** A2 checked the difference count, centered expansion, PSD restriction and sparse normalization. A1 checked the semiprime expansion, independently reproduced all six delay bounds and verified the parity ratios and nine-factor deletion. Both approve these proposed deductions.

**Milestone 50/100 (+0).** Neither the residual Gram estimate nor a parity bound on prime norms follows. This fixed-kernel family does not by itself control [A011](pass-011.md)'s actual deficient set or imply overlap with the high-half routes.
