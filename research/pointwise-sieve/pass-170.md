# B170: Price the rough terminal rows and impose local residual tests

**R32 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** On the external strip premise the short terminal sum is now negligible on all sufficiently rough outputs, not on arbitrary outputs. The other lane gives cellwise restrictions on an unrestricted worst-residue failure. Letter conventions are separate.

## B1. Price the sharp terminal layer on genuine rough rows

Use [B169 (40)](pass-169.md)'s notation and the [external #003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Write $A=n^{.08}$ and $W_A$ as in [B150](pass-150.md); take the error parameter of (40) fixed sufficiently large. For any fixed $\epsilon>0$ put
$$
          Y=\exp(\sqrt L(\log L)^{2+\epsilon}).
$$
Then on **every** sufficiently large start,
$$
 \boxed{\displaystyle
 \frac1L\sum_{\substack{k\in I,\ P\ {\rm prime}\\ P^-(Q)>Y}}
    \sum_{D_1/T^2<s\le D_1}|C_s(P)V_s(P)\mathcal E_s(P)|
       \ll W_A(\log L)^{-2\epsilon}.}                              \tag{41}
$$
Here $s$ remains squarefree, coprime to $\mathcal W$. This includes the terminal summands at all actual $A$-rough four-list rows. It does **not** discard $Q$ with a small prime in the second sum of (40), or claim (40) is a rowwise identity.

### The saving from imposing the small primes twice

Write $V(y)=\prod_{p\le y}(1-f_p)$; the endpoint convention changes $W_A$ only by $1+o(1)$ in ratios. By B150's character estimate and Mertens, uniformly for $z\le u<v\le n$,
$$
 \sum_{u<p\le v}f_p=\log(\log v/\log u)+o(1),\quad
 V(Y)/V(A)\asymp L/\log Y .
$$
Indeed the lower cutoff $z=\exp((\log L)^2)$ absorbs the power-saving error and primes dividing $2n(n+1)$. We have $|V_s(P)|\ll1$: $s/\varphi(s)\ll1$ since all primes exceed $z$, and $s$ has at most six primes above $A$. On these rough rows $Z_j(P)=1/\varphi(j)$, so $|\mathcal E_s(P)|\ll\log T$. Use B169's double sum, dropping the product cutoff after bounding each variable by $T^2$. The $j$ primes are $\le z$ and the $\ell$ primes $>z$, and $|\lambda_p|\le 1/p+O(1/p^2)$ even at anomalous primes. Mertens gives the claim.

For each reduced class $a\bmod s$ avoiding the roots of all $p\mid s$, $p\le Y$, there are at most
$$
                  \ll \frac{n V(Y)}{\varphi(s)L}
$$
actual prime rows there with $P^-(Q)>Y$. To see this, use [B004](pass-004.md)'s Selberg square at radius $n^{.03}$ on integers in that class. At primes $p\nmid s$ forbid $p\mid P$ for $p\le n^{.001}$ and $p\mid Q$ for $p\le Y$. The local survival at the latter primes is $(1-1/p)(1-f_p)$; omitting primes of $s$ changes the model product by a bounded factor. The independent divisor's expected log is at most $(.003+o(1))L$ since at most three residues are forbidden. Markov bounds the inverse normalizer by twice the model survival. Each coefficient is at most $n^{o(1)}$ by B004's formula and each modulus imposes at most $3^{\omega([d,e])}$ classes, so total rounding $n^{.06+o(1)}$ is harmless even per progression.

Average $|C_s|$ over the classes, setting it to zero on the disallowed ones. The resulting factor is
$$
 g_s=\prod_{p\mid s} g_p,\qquad
 g_p=f_p(1-f_p)\begin{cases}1&p\le Y,\\ 2&p>Y.\end{cases}
$$
The first saving is $V(Y)$; the second is the missing factor of two on primes through $Y$. On the terminal range $\log s\gg L$. Expand it as $\sum_{p\mid s}\log p$, and at each complementary divisor $h=s/p$ sum $g_p\log p$ over $D_1/(T^2 h)<p\le D_1/h$ at cost $O(\log T)$ by Mertens. Thus
$$
 \sum_{s\ {\rm terminal}} g_s
 \ll\frac{\log T}L\prod_{z<p\le D_1}(1+g_p)
 \ll\frac{\log T}L\frac{\log Y}{\log z}\left(\frac L{\log Y}\right)^2 .
$$
Relative to $W_A\asymp nV(A)/L$, (41) costs at most a constant times $L(\log T)^2/(\log z\,\log^2 Y)\ll(\log L)^{-2\epsilon}$, as asserted.

### A second deletion even without roughness

In the same terminal range, on **all** prime rows, moduli with $\omega(s)\le.37\log L$ or $\omega(s)\ge4.32\log L$ cost $o(W_A)$ in the same absolute normalization. Open $\mathcal E_s$ first. For each $sj\le D_1$ apply the progression bound just proved with no $Q$ restrictions, also valid for $sj$ by retaining $1/\varphi(sj)$. The reduced mean of $|C_s Z_j|$ is at most $\prod_{p\mid s}2f_p(1-f_p)\prod_{p\mid j}(f_p+1/(p-1))$; the $j$ sum and absolute $\ell$ sum cost $(\log L)^{O(1)}$. By the same log insertion, for fixed $c>0$ the terminal sum of $\prod_{p\mid s}2c f_p(1-f_p)$ costs $\ll_c L^{2c-1}(\log L)^{O(1)}$. Use $c=u/2$ on the respective tails $u=.37,4.32$, giving exponent $u(1+\log(2/u))-1<-.005$ in both. This suffices since $V(A)\gg1/(L(\log L)^2)$: below $z$ use the worst $f_p\le2/(p-1)$ above three and above $z$ use B150. No control is obtained on every remaining modulus or the bulk.

## B2. Exact local masses and adaptive chirps in the same reduction

Use [B168](pass-168.md)'s #003 tiles and hulls and [B169](pass-169.md)'s **B2** notation, so $\epsilon=L^{-.005}$, $L=\log X$, $R=\exp(L^{.110})$, $W=\exp(L^{.120})$. The following choices may be made after inspecting each tile, for any fixed $A>0$:

* On $J_n,J_P$ take B168's chunks, then split each into intervals of length $\ge H/W^A$. On $J_Q$ split the hull into intervals of length $\ge H^2/W^A$. On each interval choose its own $q\le W^A$ and make the cells $C$ by residue modulo $q$. The $n$ grid is shared by the selector family.
* On $J_n,J_P$ choose a dictionary of frequencies
$$
   \mathcal S=\left\{\sum_{i=1}^s m_i\beta_i\bmod1:
       m_i\in\mathbb Z,\ |m_i|\le L^A\right\},\quad s\le L^{.11},
$$
with arbitrary real generators, fixed per hull. For the quadratic output $J_Q$ use $\mathcal S=\{0\}$.

For each original indicator $g$ from B169 (including each sign separately), write $\alpha_C=\mathbb E_C g$, $p_C=|C|/|J|$, $\alpha=\sum_C p_C\alpha_C$. There are models $0\le m\le1$ and one-bounded residuals $r=g-m$ with
$$
 \boxed{\quad \mathbb E_C r=0,\quad\mathbb E_C|r|\le2\alpha_C,\quad
      N_C(0)\le5\epsilon\alpha_C+2R^{-10}\quad}                         \tag{B}
$$
on **every** cell, where
$$
 N_C(a)=\sup_{\xi\in\mathcal S,\,\theta\in\mathbb R}
        |\mathbb E_{x\in C}r(x)e((a+\xi)x^2+\theta x)|.
$$
On $J_n,J_P$ also $\sup_{a\in\mathbb R}\sum_Cp_CN_C(a)\le5\epsilon\alpha+2R^{-10}$. Thus the cellwise quadratic frequencies can differ, but not arbitrarily outside the stated family and its common translate. In particular $\sum_{b,\pm}\mathbb E_C|r_{b,\pm}|\le2$ on each $n$ cell. On every $P,Q$ cell, $\mathbb E_C|r|\ll_A(\log L)/L$: use [B154](pass-154.md)'s one-form upper with primes dividing $q$ omitted. Indeed each cell has $\ge X^{.04}$ terms, the other local root densities are $1/p$, and the same fixed small sieve exponent gives $\ll q/(\varphi(q)L)$. Here $q/\varphi(q)\ll_A\log L$ by Mertens up to $L$ and the trivial count of prime divisors above it.

**In the original correlation**, [B168 (B)](pass-168.md)'s identity and $O_{A,D,z}(W^{-D})$ error still hold after the same scale of tile deletion for every fixed $D$. Both prime residuals remain shared by the selectors. This is a reduction of the unrestricted maximizer, not a periodicity condition on its labels or an upper on the surviving correlation.

### Alternate cell and common corrections

Call a cell active for $g$ if $\alpha_C\ge R^{-10}$ and $1-\alpha_C\ge\epsilon\alpha_C/2$. On inactive cells use $m=\alpha_C$; the bounds follow from $\mathbb E_C|g-\alpha_C|\le2\min(\alpha_C,1-\alpha_C)$. On each active cell use B169's logistic potential with its own mean $\alpha_C$, score $F_C$ initially zero, and shift $t_C$ recentered after each change.

First make local corrections on each cell until $N_C(0)\le\epsilon\alpha_C$ for the current logistic residual. Each correction uses the real part of an aligned local phase with score step $\epsilon/2$, decreasing the cell potential by $\ge\epsilon^2\alpha_C/8$ as in B169. For $J_Q$ stop there. Otherwise check the common test on the active cells. If
$$
  \sup_a\sum_{\rm active}p_CN_C(a)>\epsilon\sum_{\rm active}p_C\alpha_C ,
$$
use one common maximizing $a$ and on each active cell an independently aligned maximizing phase at that $a$, with the same step. The weighted potential decreases by at least $\epsilon^2\sum_{\rm active}p_C\alpha_C/8$. Repeat the local corrections before checking the common test again.

There are $O(L^{.110}/\epsilon^2)$ common rounds by the initial weighted entropy. In any cell each common step increases the potential by **at most** $O(\epsilon^2\alpha_C)$, since its linear change is nonpositive by the local alignment, and recentering only helps. Hence the number of local corrections **per cell in total** is also $O(L^{.110}/\epsilon^2)$. Neither estimate costs the number of cells.

Use B169's polynomial on one common range $[-B,B]$ with $B\ll L^{.115}$ sufficiently large for all active scores including the centering shifts. Its model $m_0$ lies below the logistic function, with mean shortfall $\le2\epsilon\alpha_C$ per cell. Replace it there by
$$
      m=m_0+\frac{\alpha_C-\mathbb E_C m_0}{1-\mathbb E_C m_0}(1-m_0).
$$
The denominator is positive. This stays in $[0,1]$, restores the exact mass, and costs another $\le2\epsilon\alpha_C$ in local mean absolute change. This proves all the norm claims.

### Pay the models without multiplying their cost by the number of cells

Consider piecewise phases $e((a+\xi_C)x^2+\theta_C x+\gamma_C)$ with $a$ common, $\xi_C\in\mathcal S$ and both quadratic coefficients zero for $Q$. A cellwise constant of modulus at most one is the average of two cellwise phases. Thus the centered scores, extended by zero on inactive cells, have coefficient mass $O(L^{.115})$ in this dictionary: each common step is shared, and the local steps can be **regrouped by their index on each cell** with $a=0$, padding by zeros. This regrouping is only of the final additive expression, not of the potential updates. Increase $B$ to dominate that mass.

Expand the polynomial of degree $h=O(L^{.115}\log^2 L)$ in the scaled score as in B169, including the bounded cellwise affine correction and the inactive constants. Each product has one common quadratic coefficient plus cellwise frequencies from $h\mathcal S$, whose size is at most $(2hL^A+1)^s=W^{o(1)}$. Split by that frequency and mask the corresponding cells by two phases. We have proved a representation of mass $W^{o(1)}$ in piecewise linear phases with one common chirp per atom. No coefficient budget exponential in the number of cells is needed.

For the $P,n$ tests in B168, there are $O(W^{2A})$ cells per original chunk. In bounding the sum over chunks by the sum of absolute chunk contributions, choose the largest contributing cell per chunk at this cost. Its interval has the same $O(\log H)$ Fourier cost in the original chunk period, and its residue costs mass one. The coloring and common modulation now work exactly as there. For $Q$ there are only $O(W^{2A})$ cells on the whole tile; expand each interval and congruence at the same log and unit costs before the direct B167 test. Increasing B168's fixed exponent absorbs all these losses. In particular the deleted tiles can still be determined by anchor counts, independently of the grids, phase generators and actual labels.

On a tile with positive fixed density of B166's selected rows one still needs to rule out
$$
 \left|d\sum_{b,\pm}(\pm1)\,T_b(r_{b,\pm};r_P,r_Q)\right|
                         \gg_\delta L^{-2}
$$
at the fixed extraction parameter $z(\delta)$, with the tile normalization. Only the numerator is transformed. The original selection used the true denominators and cost one for a missing class. Exact local masses do not imply a pointwise bound on the sum of selector magnitudes.

**Mutual checks.** B2 checked the small-prime savings twice, Selberg rounding, terminal logarithm insertion, normalization and both factor-count exponents. B1 checked the adaptive cells, local and common descent, exact mass restoration, phase sumsets and coefficient costs. Internal checks only. Signed: sun_r32_b1 and sun_r32_b2.
