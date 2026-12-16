# B236: Kloosterman graph cuts and sheared Sun grids

**R46 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B235](pass-235.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Exact signed Kloosterman average and a sparse graph cut

Use [handoff 235 (J)](handoff-235.md), including the original moving coefficients, $S_*=sB$ and $\mathcal W=(T/D)S_*^2 R^4 X^{.68515}$. Open $|G_B(x)|^2=\sum_{z\bmod d} b_z e_d(zx)$ on **all** residues. Use the triangular weight $a_h=(Y-|h|)_+/Y^2$. On each block put
$$
 A_z(y)=1_{(y,d)=1}e_d(z\overline{ry}),\qquad
 K_{zw}=\sum_h a_h d^{-1}\sum_{y\bmod d} A_z(y)\overline{A_w(y+h)}
$$
with zero extension. It suffices for (J) to bound $\sum_{r,d,z,w} b_z\overline{b_w}K_{zw}\ll\mathcal W$: this is the normalized triangular correlation of the nonnegative $F$, and $a_h\ge1/(2Y)$ on the requested shifts.

Remove **any moving set of edges** $\mathcal M$ per block satisfying, for each $w$,
$$
 \sum_{z:(z,w)\in\mathcal M}\left(Y^{-1}+\sqrt{(z,d)/d}\right)
           \le X^{-.0407}R^8.
$$
Then classically
$$
 \boxed{\displaystyle\sum_{r,d}\sum_{(z,w)\in\mathcal M}
         |b_z b_w K_{zw}|\ll\mathcal W X^{-.00009}.}                 \tag{126}
$$
For example for each $w$ one may cut $\lfloor Y X^{-.0407}R^8/2\rfloor$ arbitrary $z$ with $(z,d)\le d/Y^2$, with **no degree condition** on the other side. At prime $d$ this allows all nonzero $z$ as candidates. This is a cut on pairs of additive differences, not a projection on individual inverse frequencies.

### Both unit conditions and the contraction

At shift $h$ set $g=(h,d)$, $c=d/g$. The coordinate $x=\overline{ry}$ changes to $x/(1+rhx)$, equal to $x$ modulo $g$. Modulo $c$ put $t=1+rhx$, $u=\overline{grh}\bmod c$. The exact normalized inner kernel is
$$
 \frac{c_g(z-w)}{g}\,\frac{e_c(-u(z+w))}{c}
           \sum_{\substack{t\bmod c\\(t(t-1),c)=1}}e_c(u(zt+w\bar t)),
$$
where $c_g$ denotes the Ramanujan sum and the second factor including the sum is one at $c=1$. Indeed the CRT weights are $\bar c$ modulo $g$ (a unit scaling in $c_g$) and $\bar g$ modulo $c$; $d$ is squarefree and $(r,d)=1$. At $z=w$ each local sum at $p\mid c$, $p\nmid z$ is at most $2\sqrt p+1$ by the [Weil bound used in B211](pass-211.md) and subtraction of $t=1$; elsewhere use $p$. Thus nonzero shifts cost $\ll X^{o(1)}\sqrt{g(z,d)/d}$ each. Since $\sum_{h\ne0} a_h\sqrt{(h,d)}\ll\sum_{g\mid d}g^{-1/2}$, this gives
$$
          0\le K_{zz}\ll X^{o(1)}(Y^{-1}+\sqrt{(z,d)/d}).
$$
Indeed $0\le K\le 1$ in operator order: the normalized $A_z$ synthesis is a contraction by additive Parseval followed by restriction and permutation, and triangular averaging is a length-$Y$ moving average times its adjoint. Hence $\sum_w|K_{zw}|^2\le K_{zz}$. Cauchy on the edges with factors $|b_z| |K_{zw}|/\sqrt{K_{zz}}$ and $|b_w|\sqrt{K_{zz}}$ (omit zero rows) costs $\ll X^{-.02035+o(1)} R^4\sum_z|b_z|^2$ per block. By [B224 (114)](pass-224.md) these squared norms sum to $\ll (T/D)S_*^2(D+S_*^2)X^{o(1)}$ and $S_*^2\ll X^{.7054}$, proving (126). The signed dense remainder is open.

## B2. Shear genuine triples to repeated Sun pairs on parallel rows

On #003 use [B235](pass-235.md)'s entire dense-selection hypothesis, renaming a selected start and offset $(m,h)$, with $m\in J$, $h\in I\subseteq[H]$, $\lfloor X^{.219}\rfloor\le H\le X^{.49}$, common length $\ell$, and classes $a,b\bmod r$. Write $L=\ell/r$, $\sigma_0=(r/\varphi(r))^3/(\log X)^3$. For fixed $t\ge2$, there are
$$
 \boxed{\gg_{t,\delta}L^3\sigma_0^{t^2}\quad
        (n_0,k_0,D),\qquad D\gg_{t,\delta}\ell,\quad r\mid D}         \tag{B}
$$
such that for $0\le i,j<t$, the starts $n_j=n_0+3tjD$ **share** the offsets $k_i=k_0+iD$. Every
$$
        n_j+k_i,\qquad n_j+3k_i-2,\qquad n_j+k_i^2
$$
is prime, with all $3t^2$ primes distinct, and every inverse image $(n_j+2k_i-1,k_i-1)$ is selected. The proof only needs $\gg_\delta L^2\sigma_0$ selected genuine triples on the common progression, $L\ge X^{.21}$ and $\log r\ll\log X$; the pooled lower follows from B235 in its stated scope.

Indeed project $(m,h)$ to $(n,k)=(m-2h-1,h+1)$. The outputs in order are $m-h,m+h,m+h^2$. Thus $X-2H-1<n\le2X$, $2\le k\le H+1<n$ for large $X$, and the three are units modulo $r$ by triple legality, with $(n,k)\equiv(a-2b-1,b+1)\pmod r$. The projected start need **not** be in $J$ or above $X$. In fact $n\equiv2\bmod3$ is impossible because of the extra linear prime. This is a genuine local obstruction to this projection, not to Sun's question. For $n\not\equiv2\bmod3$ the three forms have some allowed offset at every prime: take parity opposite $n$, at $3$ take $k=1$ if $3\mid n$ and $k=0$ otherwise, and above $3$ there are at most four roots.

### Two signed labels survive the shear

Apply the [B234](pass-234.md)–B235 wheel to the original coordinates. Use B235's form count, levels, $W,B,G$ and a single allowed residue pair mod $rW$ carrying $\gg_\delta L^2\sigma_0/(W^2 B)$ selected points. Choose prime $64t^2 L/W<N<128t^2 L/W$. The function $f$ equal to $G\asymp_t B/\sigma_0$ on this indexed support and zero elsewhere still has positive mean bounded below in terms of $t,\delta$, and $0\le f\le\nu$.

Use [Conlon–Fox–Zhao, Theorem 3.1](https://arxiv.org/pdf/1305.5440#page=8) with $\mathbb Z_N\to\mathbb Z_N^2$, $d\mapsto vd$, for
$$
            v=(2i+3tj,i).
$$
The differences generate: $(2,1),(3t,0)$ have determinant $-3t$. Each edge argument $\sum_{u\ne v}(u-v)x_u$ therefore has rank two at all included primes for large $X$. Any two distinct copies in the doubled forms test have a variable exclusive to the first. On a wrap piece its direction $rW(u-v)$ has both signed coefficients nonzero modulo every included prime: $i+3tj$ and $3i+3tj$ are each injective. The quadratic in that variable has degree two or, when the offset does not move, one. Hence conditional on the other variables at most four values hit. This gives joint hit mass $O_t(p^{-2})$ and B235's same wrap, CRT and orthogonal-square estimates apply. The theorem gives $\mathbb E_{x,d}\prod_v f(x+vd)\gg_{t,\delta}1$. On $|d|_N\le\epsilon N$ the upper with $\nu$ is $2\epsilon+o(1)$ by the same calculation: fixing one vector leaves $d$ free, and the other moves in the tested difference direction.

For sufficiently small fixed $\epsilon$ there is still positive mass. The offset difference between $(1,0)$ and $(0,0)$ in index labels $(i,j)$ gives a signed step of magnitude $\le2L/W$; since all coefficients are $<4t^2$, the size of $N$ forces integer equalities in both coordinates. Reverse both axes if negative. Thus the original points are
$$
      (m_0+(2i+3tj)D,\ h_0+iD),\qquad D\ge rW\epsilon N.
$$
Project to get (B), using B234's slow-wheel contradiction on the lower $\gg N^3/G^{t^2}\gg L^3\sigma_0^{t^2}/W^3$ and losing at most two to reversal. For fixed $m_0,D$, equalities within either linear sign are impossible by injectivity; distinct quadratic outputs as polynomials in $h_0$ have distinct linear coefficients or constants. Every other collision also excludes at most two $h_0$. Deleting $O_t(L^2)$ choices is negligible. Nothing asserts a grid through a designated start.

**Mutual checks.** B2 checked the two unit conditions, CRT signs, contraction and edge budget. B1 checked the projected identities and local obstruction, relative forms test, lift, wheel and collisions. Internal review only. Signed: sun_r46_b1 and sun_r46_b2.
