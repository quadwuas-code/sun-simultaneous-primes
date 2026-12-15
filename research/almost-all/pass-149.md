# A149: The added Gaussian band and a simultaneous count law with real signs

## A1. The full added band on the original square test

Take the actual [A145 (1)](pass-145.md) setup: dyadic $\frac12Y^{.24}\le D\le2\sqrt Y$, $L=\log Y$, $P(k+ir)=k+r^2$, [A140](pass-140.md)'s two Gaussian annuli with both norm floors $.0005$, sharp product box and [A143](pass-143.md)'s fourth norm $\mathcal T_D$. Write
$$
 \mathfrak N_D=\bigcup_{D^{1/4}Y^{-.008}<q\le D^{1/3}Y^{-.008}}
          \ \bigcup_{a\bmod q}^*\{\xi:\|\xi-a/q\|\le Y^{-.988}\}.
$$
For **any** $f$ supported in $I=(1.1Y,1.8Y]$ with $\sum|f|^2\le Y$ we obtain
$$
  \boxed{\displaystyle
   \sup_D\mathcal T_D(f_{\mathfrak N_D})\ll Y^{-.0002},
   \qquad \sum_D\mathcal T_D(f_{\mathfrak N_D})^4=o(L).}              \tag{1}
$$
This includes [A139](pass-139.md)'s very same $h1_I$, with orders two through five above $.08325$ centered against all orders above $.042$. The [145 council](handoff-145.md) band target is met as an internal deduction. The complementary spectrum is **not** paid.

### Freezing without a frequency-width loss

Work on one clipped dyad $Q\le q<2Q$ of the band. Use $F,F^\times$ of [A148](pass-148.md). Tile each scaled vertex plane $u=a/\sqrt D,\ v=b/\sqrt{Y/D}$ by squares of side $\delta=Y^{-.0125}$, keeping all squares meeting the respective annuli. For a pair of tiles keep the block only if **its whole continuous product** lies inside the scaled box. Inside a kept block use $F^\times$ in place of $F$, retaining the original vertex restrictions. Any omitted nonzero entry of the sharp matrix is within $O(\delta)$ of the product boundary since both scaled factors stay bounded. By (1) of A148, after dividing matrix norms by $\sqrt Y$, this change costs
$$
 O_\epsilon(Y^{-.00025+\epsilon})\ \text{in Hilbert-Schmidt norm},
$$
and the modified matrix has Hilbert-Schmidt norm $\ll_\epsilon Y^\epsilon$ in the same normalization. The remaining task is an operator estimate, **not** a pointwise estimate of $F$.

Let $G(t)=(g_{q,t})_q$ with the direct sum of normalized residue square norms, and set
$$
 T(u,v)=(\Im(uv))^2+\Re(uv)/\sqrt Y,\qquad
 W(t)=\sum_{j=0}^{999}\delta^{2j}\|G^{(j)}(t)\|^2 .
$$
By A143 Plancherel, $\int\|G^{(j)}\|^2\le(2\pi Y^{.012})^{2j}$, hence $\int W\ll1$. In each kept block choose a point of its closure where $W(T)$ is minimal, calling the corresponding argument $T_0$. Then
$$
       \sum_{\text{kept blocks}}\delta^4 W(T_0)\ll1 .                  \tag{1a}
$$
Indeed the left side is at most the integral of $W(T(u,v))$ over the blocks. Fix $u$, of modulus bounded away from zero, and change $v$ to $uv=x+iy$. On this domain the Jacobian is bounded above and below, and $\partial_y T=2y$ is bounded away from zero. Thus (1a) avoids replacing the width by a supremum estimate.

Taylor expand $G(T)$ about $T_0$ through order $999$. Each $j$th term uses the **fixed** vector $\delta^jG^{(j)}(T_0)$, of norm $\le\sqrt{W(T_0)}$, times $((T-T_0)/\delta)^j/j!$. In the two rescaled tile coordinates the latter is a polynomial with bounded coefficients and fixed degree: $T$ has bounded derivatives, the argument moves $O(\delta)$ and the center is in the block closure. It is a bounded sum of products of two bounded vertex functions. These are diagonal multipliers. The unit restriction for each $q$ is precisely the one in [A147 (1b)](pass-147.md), and the actual vertex restrictions are further compressions. Consequently the operator norm of the polynomial part in this block, divided by $\sqrt Y$, is
$$
       \ll \delta^2 Y^{-.001}\sqrt{W(T_0)}
$$
because $H_1 H_2=\delta^2\sqrt Y$. The total remainder at an entry is
$$
       \ll Q Y^{.006}(\delta Y^{.012})^{1000}\ll Y^{-.24}.
$$
In fact Cauchy over $O(Q^2)$ primitive centers and the frequency interval, as in A143, bounds the sum of the absolute amplitudes by $O(QY^{.006})$ before the Taylor remainder factor; $Q\ll Y^{.24}$ already suffices. Since the annuli have at most $O(Y)$ entry pairs, this error also costs $O(Y^{-.24})$ in normalized Hilbert-Schmidt norm.

### Assemble the blocks, then interpolate

For a block matrix with operator norms $s_{ij}$ on the individual blocks its operator norm is at most $(\sum s_{ij}^2)^{1/2}$, by Cauchy on the norms of the component input vectors. By (1a) the modified matrix has normalized operator norm $\ll Y^{-.001}$. For singular values $\lambda_i$ in this normalization, $\sum\lambda_i^4\le(\max\lambda_i)^2\sum\lambda_i^2$. Its fourth norm is therefore $\ll_\epsilon Y^{-.0005+\epsilon}$ before multiplying by $L^2$. Add back the Hilbert-Schmidt error by the triangle inequality, multiply by $L^2$ and sum over $O(L)$ dyads to obtain (1).

Here the incomplete Gaussian vertex sums, including nonzero duals, are bounded by [A146](pass-146.md)'s spacing argument; no zero-frequency-only replacement was used. For the actual centered $f$, the triangle inequality and Hölder over scales (the old complementary fourth powers sum to $O(L)$ by A145 and A140) now give
$$
 \sum_D\widetilde B_D
    =\sum_D\mathcal T_D(f_{(\mathfrak A_D\cup\mathfrak N_D)^c})^4+o(L).
$$
The union still has vanishing measure. This identity is not the $o(L)$ estimate for its right side that would give a positive square-box mass.

## A2. One simultaneous count law with both possible real signs

Let $0<\epsilon<.01$ be fixed. In **any** interval $\mathcal N\subset(X,2X]$ of $N$ integers, use the following ranges of real offset scales $K$:
$$
\begin{array}{lll}
\text{global:}& N\ge X/2, & X^{5/16+\epsilon}\le K\le X^{4/5-\epsilon};\\
\text{local:}& N\ge X^{73/113+\epsilon},&
 X^{292/565-\epsilon/20}\le K,\qquad K^{5/4} X^\epsilon\le N .
\end{array}                                                         \tag{2}
$$
For example $K=X^{.52501}$ with $N\ge X^{.65627}$ fits the second line for $\epsilon=10^{-6}$. This is an estimate **within each** such start interval; not a guarantee for every individual start.

Write $L=\log X$, $z=\exp(L^{.08})$, $D=\exp(L^{.2})$. Retain the possible [A148](pass-148.md) Page character only if its conductor $q\le z$; call its real zero $\beta$. As in [A140](pass-140.md) take a legal class $t\bmod m$. Given the retained character, define the **joint** factor
$$
 \begin{aligned}
 \mathcal R&=\{r\bmod [m,q]:r\equiv t\bmod m,\
                    ((n+r)(n+r^2),[m,q])=1\},\\
 A_{m,t}(n,x)&=\mathbb E_{r\in\mathcal R}
   \big(1-\chi(n+r)(n+x)^{\beta-1}\big)
   \big(1-\chi(n+r^2)(n+x^2)^{\beta-1}\big).
 \end{aligned}
$$
Here $[m,q]$ is lcm, and $\mathcal R$ is nonempty by CRT and the local root counts. With no retained character set $A_{m,t}=1$. Do not multiply two separately averaged signs.

There exists a fixed $b=b(\epsilon)>0$ such that, off $O_\epsilon(N\exp(-L^{5b}))$ starts, simultaneously for every $K$ in (2), interval $I\subset[K,2K]$ of length $H\ge K\exp(-L^b)$, $m\le\exp(L^b)$ and legal $t\bmod m$,
$$
 \boxed{\displaystyle
 \#\{k\in I\cap\mathbb Z:k\equiv t\bmod m,\ n+k,n+k^2\ \mathrm{prime}\}
  =\pi_m(n)\mathfrak S(n)
      \int_I \frac{A_{m,t}(n,x)}{\log(n+x)\log(n+x^2)}\,dx
       + O_\epsilon(H\exp(-L^{5b})).}                                \tag{3}
$$
This is an **additive** estimate. On strongly suppressed classes the sign average needs a separate lower before claiming a relative asymptotic. These are internal deductions using [Teräväinen v2](https://arxiv.org/pdf/2610.03707v2#page=2), not external certification.

### One grid and one Page choice

Take $10b<\min(.04,c)$ where $c$ is the stretched exponent of [A147 (3)](pass-147.md) at margin $\epsilon/10$. Cover the entire offset range in either line of (2), through twice the upper endpoint, by adjacent dyads $[K_j,2K_j)$ starting at the lower endpoint. Partition each into whole cells of $h_j=\lfloor K_j\exp(-L^{6b})\rfloor$ consecutive integers and a possible shorter remnant. Any requested interval meets at most two dyads up to endpoints. On whole cells the scales satisfy
$$
 h_j\min(h_j,N/K_j)\ge (X+K_j^2)^{5/8+\epsilon/10}.
$$
Indeed $K_j^2$ and $N$ both exceed the required output length by a fixed power: for $K_j^2\le X$ use the global lower endpoint, and otherwise $N\gg K_j^{5/4}X^\epsilon$ up to constants. The local range always has $K_j^2>X$. Also $h_j$ meets [A148 (2)](pass-148.md). The fixed factors from dyadic enlargement and all subpower grid costs fit these margins.

Apply A147 on each cell with $\Theta(n+k)/(3L)$ and normalized additive characters for the class. This holds before sieving and **before any split into conductor classes**. The possible model zero at level $z$ agrees with the retained Page zero when the latter exists by the narrower strip at $D$. A model zero outside that strip has $1-\beta\gg L^{-.2}$, hence its power factor is $O(\exp(-c_0 L^{.8}))$ for an absolute $c_0>0$. This synchronizes the quadratic model to $C_z(Q)$ times the stated sign at $Q=n+k^2$ with negligible error. In the following cell evaluation freeze the quadratic real power now, and the linear power only after resumming, at one real offset $x_0$ in the cell. Their derivatives in offset are $O(1/K_j)$, so this costs at most $O(h_j L^2\exp(-L^{6b}))$ on the **unexpanded** model and likewise for its eventual integral.

### Model the wheel on genuine linear primes

First suppose $q\le z$ is retained. Split only the model into $r\in\mathcal R$, where both signs are fixed apart from their real power factors. Sieve $Q$ over primes through $z$ not dividing $l=[m,q]$; use the adjacent Bonferroni orders around $L^{.05}$ with nonnegative weights. For each remaining squarefree divisor $e$ the reduced linear classes modulo $le$ number $\prod_{p\mid e}(\nu_p(n)-1)$ as in [A146](pass-146.md). In every such class the Page correction to the linear mass is exactly the same $\chi(n+r)$ times [A148 (3)](pass-148.md)'s real integral. Keep that integral until after resumming the model main terms: the coefficient $h_j-\chi(n+r)\int t^{\beta-1}dt$ is common, nonnegative and at most $2h_j$.

All moduli are $\le mz^{1+O(L^{.05})}<D$. The cost of summing the progression errors over $r,e$ is bounded by A148 (3) times $O(q\log z)$ using $e\mapsto le$ injective for fixed $l$; the $q$ factor is harmless against $\exp(-c_\epsilon L^{1/4})$. No such cost is charged to the weaker Gowers error. The deterministic product errors sum to $\ll h_j\exp(-c_1 L^{.05}\log L)$: the local exclusion sum is $O(\log L)$ and $\#\mathcal R/\varphi(l)\le l/\varphi(l)\ll L$. The unsigned main term per lift is $h_j\pi_l(n)\mathfrak S_z(n)$, and $\#\mathcal R\,\pi_l(n)=\pi_m(n)$ by CRT. Therefore after freezing the real linear integral the joint main term in prime-log units is
$$
              h_j\pi_m(n)\mathfrak S_z(n)\, A_{m,t}(n,x_0).
$$

If there is no retained zero use this argument with $l=m$ and no sign. For a Page conductor $q>z$, only linear corrections with $q\mid me$ need discarding. Their sum in units of $h_j$ is at most
$$
   O(\log z)\sum_{\substack{d\le D\\q\mid d}}
             \frac{2^{\omega(d)}}{\varphi(d)}
        \ll L^{O(1)} q^{-1/2}
$$
by [A009](pass-009.md). This uses $d=me$ and does not require $(q,m)=1$.

### Remove the logarithms and take the maximum

Take Markov at $h_j\exp(-L^{8b})$ for the averaged arithmetic and transfer errors **before** the deterministic freezing cost. There are $\ll L\exp(L^{6b}+2L^b)$ cell-class tests. The resulting exceptional count and [A148 (4)](pass-148.md)'s singular-series deletion together are $O(N\exp(-L^{5b}))$. On the remaining rows $\mathfrak S(n)\ll\log z$. Divide by the two prime logs frozen at $x_0$; replacing them on genuine pairs by the actual varying logs and converting the main term to its integral costs $O(h_j L^{O(1)}\exp(-L^{6b}))$ by the derivative bounds and the trivial site count. All discarded cell ends and remnants cost $O(K L^{O(1)}\exp(-L^{6b}))$ per requested interval even by site count, as do all accumulated deterministic errors. This proves (3) since $H\ge K\exp(-L^b)$.

The law concerns actual primes on one offset and retains both real signs even if the class already fixes the entire conductor. It neither solves a prescribed row nor supplies the much narrower reflected test of [B145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2dcefbcad150fba4c98fa232bfc06160e7ab802f/research/pointwise-sieve/pass-145.md).

**Cross-lane checks.** [C147 (157)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/38f74cb6dd3ecc03cdd0bf6de24df68e0b6cb20f/research/factor-geometry/pass-147.md)'s high-height zero-free consequence uses uniform control of logarithmic twists. The narrow rational arcs in (1) are not such a bound. Conversely the allowance for a possible real zero in (3) is not a statement about high ordinates. [B147 (B)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/294de229d96f333bab9119a087e8c4affa8dce23/research/pointwise-sieve/pass-147.md) reads one reflected set on actual hits in a fixed short cell. A simultaneous estimate for the unreflected count does not give that reading by division.

**Mutual checks.** A2 checked the integrated tile-minimum energy, Jacobian, bounded diagonal multipliers, order-1000 remainder, block Cauchy and Schatten normalization. A1 checked the local and global margins, common Page choice, unsplit transfer before conductor classes, lcm lift identity, large-conductor debit, order of freezing and grid/Markov costs. Signed: sun_r28_a1 and sun_r28_a2.

**Milestone 50/100 (+0).** The A1 council target is met internally, not the full square-grid estimate. A2 pays the additive error for prime pairs, preserving the exceptional signs; the preprint-based result is not a relative estimate on arbitrarily suppressed classes or a guarantee on a chosen row.
