# B250: Primitive edge prices and complete prime arrays through actual hits

**R48 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B249](pass-249.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A uniform square-root edge price through a low-cost common mask

Classically in [B249](pass-249.md) write $b=d/v$, $t=v/s$. At exact $v$ let $L$ be any admissible **survival** mask in [Council 245](handoff-245.md), viewed on the full character group modulo $d$ before imposing exact $v$. Only its values at that defect matter. Write
$$
 L(\lambda)=\sum_{u\bmod d}^{*}\alpha_u\lambda(u),\qquad
 C_L=\sum_u^*|\alpha_u|.
$$
Then for the same graph mass $A$ one may use this alternative to (139) on **all** moduli:
$$
 \boxed{\displaystyle A C_L\le t\sqrt b\,X^{-.02035}R^4
 \quad\Longrightarrow\quad
 \sum_{r,d,s,v}\left|\sum_{\rho\ {\rm surviving}} D^E(\rho)M_s(\rho)\right|
                         \ll\mathcal W X^{-.00009}.}                       \tag{140}
$$
This keeps signs across the primitive ratios. For the complement of $m$ disjoint [B245 (135)](pass-245.md) box translates one can take $C_L\ll(1+\sqrt m)X^{o(1)}$; bounded $m$ thus permits $A\le X^{.31983}R^{7/2}\sqrt v/s$ since $t\sqrt b=\sqrt d\sqrt v/s$. The large defects remain deleted by B240. Further full-label deletions require their own mask cost here; they are not free. Use (139) instead if better. The remaining centered test is open.

### Complete the primitive ratio locally, even with zero arguments

Expand the two physical projections into dilations as in [B246](pass-246.md) and fix one $u$ above. The full ratio has primitive component at $b$ and principal component at $v$. In [B241 (131)](pass-241.md) open $V$ at shift $h$. For each fixed edge $(z,w)$ the sum over primitive ratios factors. At primes of $s$ the edge contributes normalized Ramanujan factors of modulus at most one. At $t$ the column averages cost $X^{o(1)}$ by B246 and the multiplier contributes $c_t(h)/t$ with $c_t$ the Ramanujan sum.

At $p\mid b$ use B246's $K(y,z)$ with both arguments of the edge rescaled by the respective units. The local sum vanishes if $p\mid h$ (primitive multiplier) or $z=w=0\bmod p$ (constant columns). Otherwise character orthogonality gives
$$
 \frac{p-1}{p}\mathbb E_{y\ne0} K(y,z)\overline{K(y,w)}e_p(Hy)
     +O(1/p),
$$
where $H$ is $h$ times a unit, incorporating $u$ and CRT scalings. Indeed sum first over all characters, which forces the multiplier variable to equal $y$ times that unit apart from the CRT phase scaling. Subtract the principal term, whose multiplier has modulus $1/p$. The omitted $y=0$ costs $O(1/p)$ in the normalized sum, because at least one column there has magnitude $p^{-1/2}$ and the other at most $\sqrt p$. Completion now gives
$$
 p^{-1}\sum_{x\ne0,H} e_p(z/x-w/(x-H)).
$$
The substitution $j=x/(x-H)$ gives a Kloosterman sum with $j=1$ deleted and at least one nonzero coefficient. The [Weil bound (5.1)](https://arxiv.org/pdf/1609.06740#page=14) or the one-sided Ramanujan formula costs $O(p^{-1/2})$ after division. This proof did not demand both additive differences be units.

Since $b>1$, shift zero vanishes. For $0<|h|<Y$ the triangular weights give $\sum_h a_h (h,t)/t\ll\tau(t)/t$. Hence the signed kernel per edge costs $\ll C_L X^{o(1)}/(t\sqrt b)$. Sum against $|H_z H_w|$ and then the B246 histogram budget to prove (140).

### A simultaneous price for the translates

For the deleted translates $\eta\mathcal B$ the coefficient norm is the uniform unit average of $|K_{\mathcal B}(x)\sum_\eta\eta(x)|$, with $K_{\mathcal B}=\sum_{\beta\in\mathcal B}\beta$. Use B245's angular pieces and shorter box $\mathcal B'$ on each piece. There $|K_{\mathcal B}|\ll X^{o(1)}|\mathcal B'|$ and $P=K_{\mathcal B'}/|\mathcal B'|$ has modulus at least $1/2$. The piece has measure at most $4/|\mathcal B'|$ by orthogonality. Moreover $\mathbb E|P\sum_\eta\eta|^2=m/|\mathcal B'|$ since the short translates too are disjoint. Inserting $2|P|$ and applying Cauchy thus costs $\ll X^{o(1)}\sqrt m$ per piece, and their number is subpower. Add one for the complement. This controls the mask only after its original deletion was separately justified.

## B2. Complete arrays through almost every hit, even among the rare linear primes

Use #003 and [B248](pass-248.md)'s range, $f(i)=i(i-1)$, $L=\log X$, $\ell=\log L$. Either take all genuine Sun hits in $[H]$, or select those whose linear prime $P=n+k$ has $\chi_{1-4P}(p)=-1$ for all $p\le y=c_0L$ as in [B249](pass-249.md). Set $y=1$ for the unrestricted case. Write
$$
       R_y=\prod_{2<p\le y}\frac{p-1}{2p}=X^{-o(1)},\qquad
       t=\left\lfloor\frac{\xi L}{100\ell}\right\rfloor .
$$
Outside $O(XL^{-20})$ starts, simultaneously for all $H$, all but an $O(L^{-20})$ fraction of the indicated hits have the following property. On **each** side there are $\gg D R_y/(L\ell)$ choices of $i$ within $D$ of $k$ giving this array, for some integer $z$ and disjoint sets $A,B\subseteq[H]$ of size $t$ with $i\in A$, $k\in B$:
$$
 \boxed{\begin{aligned}
    P_a&=z+f(a)\text{ prime} &&(a\in A\cup B),\qquad P_i=P,\\
    Q_{ab}&=z+f(a)+f(b)\text{ prime} &&(a\in A,\ b\in B),\qquad Q_{ik}=n+k^2.
 \end{aligned}}                                                         \tag{B}
$$
The $2t+t^2$ displayed primes are distinct, all $P_a$ satisfy the chosen prescription, and each cell gives **two** Sun hits
$$
             (P_a-b,b),\qquad(P_b-a,a)
$$
at $2t^2$ distinct starts altogether in the dyad, including the original hit. In the selected case every linear prime thus has B249's access to all smooth destination classes from its incidences. Alternatively for any fixed $t\ge2$ both exceptional fractions can be power-small. The arrays are not required to be disjoint from one another. No start is prescribed.

### Build a graph around a common integer, not a common prime

Work at a doubling-list upper length $H'$ with $H\le H'\le2H$, using the common retained incidences of B248 there. Trim central offsets below $20D^2$ and above $H-3X^\xi$ at negligible cost. There are $\gg H R_y/(L^2\ell^C)$ indicated hits on each good row, for an absolute constant $C$ that can change. Indeed B249's local count loses at most a factor $1-O(1/p)$ relative to $(p-1)/(2p)$ at large $p$, and [B218](pass-218.md)'s central product is $\gg1/\ell$ by [B198](pass-198.md)'s character tail with at most three roots per large prime. Apply Mertens and absorb the small primes and power errors.

At such a retained hit look for a partner $i=k+d$ sharing $Q=n+k^2$ with $1\le\pm d\le D/4$, whose $P'=Q-f(i)$ satisfies the same prescription. For every odd $p\le y$ at least $(p-1)/2$ classes of $i$ work: the symbol of
$$
                      1-4P'=(2i-1)^2-4Q
$$
sums to $-1$ since $p\nmid Q$ (factor the difference of squares), with at most two zeros. They are automatically legal; at two $P'$ is odd. Apply [B246](pass-246.md) on the resulting classes modulo $W=\prod_{p\le y}p\le X^\delta$ with B249's small $\delta$, taking $W=1$ if unrestricted. Summing even $W$ errors leaves $\gg D R_y/(L\ell)$ choices per side.

Use overlapping integer blocks of length $D$, stride $\lfloor D/2\rfloor$, covering every such pair $i,k$ together; use only full blocks in $[H']$ starting above $10D^2$. For each block and $|z|\le3X$ form a simple graph on its offsets. Join $a,b$ when both ordered hits above are B248-retained at $H'$ and their linear primes meet the prescription. Our pair with $z=P-f(i)$ gives precisely such an edge unless the partner incidence fails retention. Across all rows, such failures cost $O(XH'DX^{-\epsilon})$ for some fixed $\epsilon>0$: at fixed $d$ the map $(n,k)\mapsto(n-2dk-d^2,k+d)$ is injective and the number of excluded genuine incidences at $H'$ is $O(XH'X^{-\epsilon})$. All other vertices of a block containing a trimmed center, even with subsequent shifts by at most $D$, are in $[H]$. Thus the profile counts at those vertices can use $H'$ without overshooting $H$.

### Pay the rarity twice in the graph bound

In a block let $M_z$ count possible vertices using only the odd-prime prescriptions, not primality. Then
$$
                     \sum_{|z|\le3X} M_z^2\ll XD^2 R_y^2\ell^C .
$$
Indeed $1-4(z+f(a))=2-4z-(2a-1)^2$. Away from $p\mid 2z-1$ the symbol sum has absolute value one, so at most $(p+1)/2$ residues qualify. At exceptional odd primes at most $p-1$ do. Cover the block by complete periods modulo $W\ll D$. This gives $M_z\ll D R_y\ell^C 2^{\omega((W,2z-1))}$. The mean square of this last exponential factor is $\ll\prod_{2<p\le y}(1+3/p)\ll\ell^C$ by CRT, covering the $z$ interval by complete periods as well.

In any graph on $M$ vertices the edges in **no** complete bipartite $K_{t,t}$ number $O(M^{2-1/t}+tM)$ uniformly in $t$. Indeed they form a $K_{t,t}$-free graph. Count common neighbors of $t$-sets: $\sum_u\binom{\deg u}t\le(t-1)\binom Mt$. By discrete convexity at average degree $h\ge2t$ the left side is at least $M(h/2)^t/t!$, giving the bound; smaller $h$ is immediate. Apply this with $M=M_z$ (isolated vertices can be dropped), sum by Hölder and use $O(H'/D)$ blocks. The total bad-edge count is
$$
    \ll XH'D R_y^2\ell^C
           \left((D R_y)^{-1/t}+t/(D R_y)\right)
    \ll XH'D R_y^2 L^{-90}.
$$
An oriented edge fixes the source incidence and partner, so this counts all failed extensions up to a constant. Here $\log(DR_y)=(\xi-o(1))L$, so the earlier power loss fits the same bound. Charging half the partner lower per spoiled incidence leaves $\ll XH'R_y L^{-87}$ spoiled incidences. Markov at $H'R_y L^{-40}$ per row and a union over $O(L)$ upper lengths suffice, including B248's power exceptions. For a fixed $t$ the bracket instead saves a power, which persists with smaller exponents under both cuts.

Finally on a block starting at $u>10D^2$, expand $f(u+h)=f(u)+(2u-1)h+h^2$. Equality of two pair sums forces equal sums of displacements and then equal sums of squares, hence identical unordered pairs. The linear labels are separated by more than $D$, giving distinct ordered starts, and every quadratic label exceeds every linear one since $f(u)\gg u^2$ while the variation is $O(uD)$. This proves all distinctness claims.

**Finite illustration only.** Take $z=2100000437$, $A=(26001,26020)$, $B=(26011,26041)$. The four linear labels in that order are $2776026437,2777014817,2776546547,2778108077$ and the quadratic labels in row order are $3452572547,3454134077,3453560927,3455122457$. Trial division through the square root verifies all eight primes. The four linear labels meet the prescription through five; the first cell gives the starts $2776000426,2776520546$. This checks the array identities, not the asymptotic cutoffs or exceptional-set statements.

**Mutual checks.** B2 checked primitive completion, nonunits, Ramanujan weight and the translated-box norm. B1 checked the incidence graph, both densities, common-neighbor bound, exceptions and distinctness, and independently reproduced the finite illustration. Internal review only. Signed: sun_r48_b1 and sun_r48_b2.
