# B223: Moderate physical labels and an exact truncated-divisor reduction

**R43 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B222](pass-222.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. What the original physical sample would have to contain

Suppose [Council 220](handoff-220.md)'s normalized high-conductor sum exceeds $X^{-.0001}$ in modulus at one common $v,R$. Return to [B211](pass-211.md)'s **uncut** root transform $G=G_{r,d}$, keeping the blocks $E\le N$. Delete any $X^{-.076}TMH$ of the physical labels $(r,d,m,h)$, and also delete all labels outside
$$
           X^{-.020}\sqrt s\le |G(h\overline{mr})|\le X^{.039}\sqrt s .
$$
For the sum $U_{r,d,m}$ of the remaining $e(-hLv/f)G(h\overline{mr})$ over $h$ we must have
$$
 \boxed{\displaystyle R s X^{-.0001}\le |U_{r,d,m}|\le R s X^{.038}
           \quad\text{on }\gg TM X^{-.0761}\text{ rows}.}             \tag{111}
$$
On each such row at least $\gg R X^{.1273}$ remaining summands have positive real projection onto its sum. These are raw additive-root labels, **not** a claim that arbitrary physical and spectral deletions commute.

### A subset bound on the inverse sample

Write $\mathcal N$ for the square sum on the sample, divided by $R^2TM s^2$, with weight $V(m/M)$. The full $F_*$ square from the handoff differs from the high-conductor sum by $O(X^{-.001+o(1)})$ by the dividing-conductor argument there. Passing from $F_*$ to uncut $F$ costs $O(X^{-.002})$ in $\mathcal N$ of the difference by [B220](pass-220.md). We will use the triangle inequality on **square roots**.

For any subset $\mathcal A$ of labels, put $a=|\mathcal A|/(TMH)$. For the raw sum restricted to $\mathcal A$ we have
$$
        \mathcal N(U_{\mathcal A})\ll X^{.0376+o(1)} R^{-3/2}\sqrt a.       \tag{112}
$$
Indeed for any set of $J$ rows the multiplicities $\rho_{r,d}(x)$ of $x=h\overline{mr}\bmod d$ on these rows, including **all** frequencies there, satisfy
$$
                \sum_{r,d,x}\rho_{r,d}(x)^2
                   \ll X^{o(1)}J H(1+MH/D).
$$
Fix a first row $(r,d,m)$ and a second numerator $h'$. For a collision $hm'=h'm+jd$ there are $O(1+MH/D)$ choices of $j$; the right side is nonzero and hence has subpower factorizations. Thus by [B207](pass-207.md)'s fourth moment, the sum of $|G(h\overline{mr})|^2$ on the $J$ rows is bounded by
$$
 X^{o(1)}s\sqrt{JH(1+MH/D)T(D+s^2)}
            \ll X^{.00005+o(1)}T s\sqrt{JHR}.
$$
Here $s^2\ll T$ and $MH/T\ll X^{.0001}$. Apply Cauchy on each row of $\mathcal A$, so the full row square mass in $h$ is multiplied by at most the number of chosen labels on that row. Sum the last estimate over levels $i=1,\dots,\lfloor 2H\rfloor$ with $J=J_i$ the number of rows with at least $i$ chosen labels. Since $\sum_i\sqrt{J_i}\le\sqrt{2H|\mathcal A|}$, division by the normalization gives
$$
 \ll X^{.00005+o(1)} R^{-3/2}\sqrt a\ H^{3/2}\sqrt{T/M}/s .
$$
Use $H=X^{.0001}T/L$ and $ML\asymp X$ to obtain (112).

The arbitrary deletion thus costs $O(X^{-.0004+o(1)})$. The lower magnitude deletion costs $\ll X^{-.040}H^2/s\ll X^{-.0024}$. For the upper one use Cauchy on the full multiplicities against the indicator of the large values and B207's fourth moment. Its fraction $a$ satisfies
$$
          a\ll X^{.00005-.078+o(1)}\sqrt{RT/(MH)}.
$$
Inserting this into the bound just before (112)'s final simplification gives $\ll X^{.0002-.039+o(1)}T^2/(s X^{3/4}\sqrt L)\ll X^{-.0014+o(1)}$. Apply each estimate to disjoint parts of the union.

Rows above the upper threshold in (111) have fraction $b$ of $TM$ satisfying $b X^{.076}\ll X^{.0376+o(1)}\sqrt b$ by (112), applied with a smooth majorant at least one throughout the fixed support of $V$. Thus $b\ll X^{-.0768+o(1)}$, and their normalized square cost is $O(X^{-.0008+o(1)})$. The rows below the lower threshold cost $O(X^{-.0002})$. By the norm triangle, at least a constant times $X^{-.0001}$ in normalized square remains, proving (111) by its upper threshold. Dividing the lower threshold by $X^{.039}\sqrt s$ gives the positive projection count. Excluding (111) is open.

## B2. Reduce the actual triple discrepancy to two truncated divisor sums

Use #003 on [B221](pass-221.md)'s triple tests with $F=\Lambda-C_R$, $D_0=X^{.00002}$. Write $d_j=1^{*j}$ for the ordered divisor function, $\mu_j=\mu^{*j}$ for Dirichlet convolution powers, and
$$
 G_j(m)=\frac{\log m}{j}\sum_{e\mid m,\ e<D_0}\mu_j(e)d_j(m/e),\qquad
 Z_j=\frac{1}{(\log n)^3}\sum_{k\in I,\ k\equiv b\ (r)}
             F(J)G_j(K)\Lambda(Q).
$$
Then off $O(X^{1-\xi})$ starts, after shrinking $\xi$, for **both** orientations simultaneously,
$$
 \boxed{N_3=L_0-3Z_2+Z_3+O(HX^{-3\xi}).} \tag{B}
$$
On long legal tests a failure $N_3<.04 L_0$ requires $Z_2>.980 L_0$ and $Z_3>1.980 L_0$. The factors inside $d_j$ are now plain integers, **not** primes. The small signed prefix cannot simply be dropped.

### Stop the product, not each factor separately

For $j=2,3$, the companion $(\log m)d_j(m)1_{P^-(m)>z}/j$ differs from $G_j(m)$ by a sum of [B218](pass-218.md) Type II companions with total outer mass $X^{o(1)}$. Indeed write $m=\prod_{i=1}^j a_i$, and impose roughness independently on each $a_i$ by expanding over squarefree $e_i\mid a_i$ supported on primes $\le z$ with coefficient $\mu(e_i)$. Equal primes in different $e_i$ are allowed. The part $\prod e_i<D_0$ is exactly $G_j$: then all prime restrictions on $e_i$ are automatic and the remaining $a_i/e_i$ are unrestricted.

Otherwise read off the primes of $e_1$, then $e_2$, and so on, increasingly inside each component. Stop the prefix at its first product $d\ge D_0$, so $d\le D_0z=X^{.27982}$. Fix the crossing component. The prefix is a list of fully read divisors followed by one partial divisor. The suffix comprises the rest of this divisor, all later divisors and all unrestricted cofactors. The only coupling is that the first remaining prime in the crossing component must exceed the last read prime, with a sentinel for empty remainder. Separate this by [B214 (B1)](pass-214.md)'s Fourier expansion of logarithmic mass. Each side has subpower coefficients by ordered divisor bounds; split $\log m$ additively. Thus B218 against $F(J)$ pays the entire crossing part with actual $\Lambda(Q)$ and its usual simultaneous grid. This does **not** treat a product $e<D_0$ with cofactor $d_j(m/e)$ as Type I.

### Restore the signed incidence

On rough $K$ one can discard square divisors $p^2$, $p>z$, by B214's $O(XH/z)$ incidence and Markov. Hence there are $i=1,2,3$ distinct prime factors, and $d_j(K)/j=j^{i-1}$. Let $E_i$ be the normalized contribution of $(\log K)$ times the indicator of this $i$-factor case against $F(J)\Lambda(Q)$, using the same normalization as $Z_j$. We have
$$
 \sum_i E_i=O(HX^{-3\xi}),\quad E_1=N_3-L_0+O(HX^{-3\xi}),\quad
 E_3=B_{K,3}-\beta_3(n)L_0+O(HX^{-3\xi}).
$$
The first is B218 with stopped rough companion; the latter two use [B221](pass-221.md)'s separate discrepancies against $C_R(J)$ and the same proper-power and log conversions. Consequently $Z_2=-E_1+2E_3$ and $Z_3=-2E_1+6E_3$ up to the same errors. This proves (B); B221 gives $E_3>.0101 L_0$ on failure up to $o(L_0)$, proving both thresholds. The signed divisor sums themselves are not bounded here.

**Mutual checks.** B2 checked the layer bound, both magnitude cuts, row thresholds and passage back from the spectrum. B1 checked the signed prefix convolution, stopping, repeated-prime deletion and incidence identities. Internal review only. Signed: sun_r43_b1 and sun_r43_b2.
