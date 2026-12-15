# B175: A sparse signed divisor process pays the whole terminal sum

**R33 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** B1 meets its [Council 170](handoff-170.md) diagnostic internally, using the [external #003 strip and its zeta case](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. The first sum of (40) is a different problem. Notation is separate.

## B1. The terminal sum is negligible at every sufficiently large start

For the **entire second sum** $\mathcal R$ of [B169 (40)](pass-169.md), at error power ten and with the fixed $B$ sufficiently large, we get
$$
 \boxed{\displaystyle |\mathcal R|\ll nL^{-1.004}=o(LW_A).}          \tag{49}
$$
Keep the sharp $I$, true primes, all marks, the exact $\mathcal E_s$, $L=\log n$ and $A=n^{.08}$. The little-oh follows from [B170](pass-170.md)'s $LW_A\gg n/(L(\log L)^2)$. In particular the roughness and factor-count restrictions there are unnecessary for (49). This is a **signed** estimate, not an absolute estimate on the individual summands indexed by $s$.

Use the independent products, parameters $U=L^{.60},Y=e^U,K,Z$ and reduction [B174 (47)](pass-174.md). Fix $g$ and put
$$
  F(t)=G(e^t,g),\qquad
  \Phi_m(t)=\sum_{d\mid m}\mu(d)F(t-\log d),\qquad
  B_g=\|F\|_\infty+\operatorname{Var}_{\mathbb R} F .
$$
By [B172 (44)](pass-172.md) and [B173](pass-173.md), $F$ is zero for $t<0$, constant for $t\ge3\log T$, and $B_g\ll 2^{\omega(g)}(\log L)^{O(1)}$. We will bound the first absolute moment by combining **a small support** and **a signed mean square**. Using only the absolute divisor count in both estimates would lose the saving.

### Support in the joint space of patterns and cutoff positions

Call $m$ good when $\omega(m)\le1.2\log U$ and some $p\mid m$ has $\log p\le U^{.08}$. Since $\log z=(\log L)^2=o(U^{.08})$, the probability of the latter condition failing is $\ll (\log z) U^{-.08}$ by B170's reciprocal mass law. Also
$$
 \Pr(\omega(m)>1.2\log U)
   \le 1.2^{-1.2\log U}\prod_{z<p\le Y}(1+.2 f_p)
   \ll U^{.2-1.2\log 1.2}\ll U^{-.018}.
$$
For good $m$, pair $d$ and $pd$ for $d\mid m/p$ at one such $p$. Their difference vanishes outside an interval of length at most $\log p+3\log T$, since $F$ is constant past that point in its own coordinate. Consequently the support length is
$$
 \le 2^{\omega(m)-1}(U^{.08}+3\log T)\ll U^{.92}.
$$
For all bad patterns just use the length $Z\ll U\log L$ of the interval in (47). Thus, writing $\mathbb E_m$ for the product-law expectation,
$$
    \mathbb E_m \int_0^Z 1_{\Phi_m(t)\ne0}\,dt
          \ll U^{1-.018}(\log L)^{O(1)} .                           \tag{50}
$$

### Signed square via the derivative of the sharp kernel

For $m>1$, $\Phi_m$ has compact support by $\sum_{d\mid m}\mu(d)=0$. Its distributional derivative is the convolution of the finite signed measure $dF$ with $\sum_{d\mid m}\mu(d)\delta_{\log d}$. Using $\widehat f(\tau)=\int f(t)e^{-i\tau t}\,dt$ and Plancherel gives
$$
 \mathbb E_m 1_{m>1}\int_{\mathbb R}|\Phi_m(t)|^2dt
 \le \frac{B_g^2}{2\pi}\int_{\mathbb R}
       \frac{\mathcal P(\tau)-P_0}{\tau^2}\,d\tau,\qquad
 \mathcal P(\tau)=\prod_{z<p\le Y}
     (1+f_p(1-2\cos(\tau\log p))),\quad P_0=\prod_{z<p\le Y}(1-f_p).
$$
Indeed each selected prime contributes $|1-p^{-i\tau}|^2$ to the square, and subtracting the empty pattern is essential near zero. Values at jumps are immaterial **after** B174's pointwise variation bound.

Here $P_0\asymp(\log z)/U$. For $0\le\tau\le1/U$ use
$$
 \mathcal P(\tau)-P_0
   =P_0\left[\prod_{z<p\le Y}
       \left(1+\frac{f_p}{1-f_p}|1-p^{-i\tau}|^2\right)-1\right]
   \ll P_0(\tau U)^2 ,
$$
by $\sum_{p\le Y} f_p\log^2p\ll U^2$. For $1/U\le\tau\le L^{10}$ we have
$$
 \sum_{z<p\le Y} f_p\cos(\tau\log p)
      =\int_{\log z}^{U}\cos(\tau v)\frac{dv}{v}+O(1)
      \ge \log^+\frac1{\tau\log z}-O(1).
$$
For the equality use the ordinary prime number theorem with power error from #003's zeta case and [B150](pass-150.md)'s character bound by partial summation. The factor $1+|\tau|$ in differentiating the weight is harmless since $z$ dominates every fixed power of $L$; the exceptional primes of $2n(n+1)$ cost $O(L/z)$. For the inequality integrate up to $\tau v=1$ where applicable using $1-\cos y=O(y^2)$, and integrate by parts beyond one. It follows that
$$
 \mathcal P(\tau)\ll
 \begin{cases}
 U(\log z)\tau^2,&1/U\le\tau\le1/\log z,\\
 U/\log z,&1/\log z\le\tau\le L^{10},\\
 U^3,&\tau>L^{10},
 \end{cases}
$$
the last bound from $\prod(1+3f_p)$. With the $1/\tau^2$ weight these ranges and the small range together cost $O(U)$. The empty pattern contributes at most $P_0 Z B_g^2$ on $[0,Z]$. Hence
$$
        \mathbb E_m\int_0^Z|\Phi_m(t)|^2dt\ll U B_g^2.               \tag{51}
$$

### Apply the two estimates together

Cauchy on the product of probability and Lebesgue measure using (50) and (51) gives
$$
 \mathbb E_m\int_0^Z|\Phi_m(t)|\,dt
             \ll B_g U^{1-.009}(\log L)^{O(1)} .
$$
The restriction $\omega(gm)\le K$ can only reduce this nonnegative integral. Average in $g$ using $\mathbb E_g 2^{\omega(g)}=\prod_{p\le z}(1+f_p)\ll(\log L)^{O(1)}$. Substitution into (47) costs $\ll (n/L)L^{-.0054}(\log L)^{O(1)}+O(nL^{-1.15})$, proving (49).

This removes **only** the sharp terminal error from (40). In particular the physical coefficient for the bulk contains a long harmonic sum, not a bounded-variation plateau of this size. The proof does not give [B165 (36)](pass-165.md), the entire signed exterior in [B151](pass-151.md), or two primes for each start.

## B2. Price a single input with unrelated local chirps, even against two arbitrary others

In [B171 (B)](pass-171.md)'s #003 setting with fixed $s,C,D$ and fixed extractor $z\ge4$, off tiles totaling $O_{s,C,D,z}(XW^{-D})$ starts we obtain
$$
 \boxed{\displaystyle |T_b(A;u,v)|\ll_{s,C,D,z} W^{-D}}               \tag{B}
$$
uniformly in $b$ if **one** of the following holds, with both other inputs arbitrary one-bounded:

* $u(P)$ is a combination of B171's $P$-atoms of any fixed degree $\le s$;
* $v(Q)$ is a combination of its $Q$-atoms of any fixed degree $\le s$;
* $A(n)$ is a combination of its row atoms of degree $\le2$.

In each case allow coefficient absolute sum $\le W^C$. In particular no quadratic coefficient on the linear-prime chunks needs to be common. The $v$ case is [B172](pass-172.md); [B174](pass-174.md) reduces the $u$ case to degree at most two, with costs of fixed powers of $W$. It suffices to prove arbitrary fixed savings on quadratic or lower atoms.

### Use the changing modulation twice at the same strip

For $u$, take triangle to select one cell per $P$ chunk at cost $W^{2C}$. As in [B168](pass-168.md), impose its interval by cyclic Fourier with period $32H$ at cost $O(\log H)$ and both the residue and the offset label with mass one. Restrict $n,M$ to the possible intervals for each full chunk, so there is no alias. Choose maximizing modes per chunk, color by the chunk index modulo 40 and align in the row factor. Only matched $n,M$ strips can contribute since $|n-M|\le H$ and same-color support intervals of length $\le4H$ are separated by more than $10H$. With $P=2n-M$ and
$$
        P^2=2(n^2-n)+2Q-M^2
$$
absorb the linear and quadratic phases to reduce to
$$
 \sum_{x\in\mathbb Z,\ k\in[H]}
   B(x)F(x+R_1(k))v(x+R_2(k))e(\lambda_i(x+R_2(k))) .
$$
Here $x=n$, $R_1=-k$, $R_2=k^2$, $B$ is one-bounded on the disjoint base strips indexed by $i$, and $F=\sum_i F_i$ with $F_i$ equal to $f$ times a quadratic phase on an interval $I_i$ and zero elsewhere; divide $f$ by its fixed sup bound. The coefficient $\lambda_i=2\beta_i$ comes from that chunk's own top coefficient. All inputs are supported on a common translated interval of length $\asymp H^2$.

For the $A$ case choose cells in row chunks, restrict $P,M$ to their corresponding intervals, expand the imposed row interval and congruences as above, and use
$$
      n^2=(P^2+M^2+P+M)/2-Q,\qquad 2n=P+M .
$$
Now $x=P$, $R_1=-2k$, $R_2=k^2-k$ and $\lambda_i=-\beta_i$. The same separation works since $|P-M|\le2H$.

Average translates $x\mapsto x+j$ over $j\in[H]$, with zero extension, then apply Cauchy over $O(H^3)$ pairs $(x,k)$. A lower bound $H^3W^{-D'}$ for any fixed $D'>0$ forces $\gg HW^{-D_0}$ positive differences $h\le H$ with
$$
 \left|\sum_{x,k} B_h(x)\Delta_h F(x+R_1(k))
                \Delta_h v(x+R_2(k))\right|\ge H^3W^{-D_0},
 \qquad D_0=3D'+5 .
$$
Indeed the diagonal costs $O(1/H)$ on the normalized scale, negative differences are conjugate and
$B_h(x)=\Delta_h B(x)e(\lambda_i h)$ since $x,x+h$ must be in the **same** strip. Here $\Delta_h F(t)=F(t+h)\overline{F(t)}$. In particular the quadratic-output function is now common to all strips.

Apply [Shao and Wang, Theorem 1.3](https://arxiv.org/pdf/2505.16822#page=3) to the two distinct degrees on the common translated interval. The short-box alternative is impossible since $H$ exceeds every fixed power of $W$. For each such $h$ the linear input admits a step $q_h\le W^E$ and one-bounded test $\phi_h$ Lipschitz with constant $\le W^E/H$ along $q_h\mathbb Z$ with
$$
 \left|\sum_M\Delta_h F(M)\phi_h(M)\right|\ge H^2 W^{-E}
$$
for some sufficiently large fixed $E>D_0+D'+5$. Thus the sum over these $h$ of absolute test correlations is $\gg H^3W^{-2E}$.

### Price the total over differences with a common Fourier estimate

Use [B152 (B3)](pass-152.md) at length $20H$, degree two and exponent $40E$ on anchors in $[\min I_i-3H,\min I_i-2H]$. As in B171, charge $H$ bad anchors to each strip with none good, discarding tiles with $>H^2W^{-10E}$ bad anchors in the fixed $O(H)$ enlargement, at cost $O_z(XW^{-30E})$ starts by bounded overlap. The bad strips contribute $O(H^3 W^{-10E})$ over all differences by their separation. On every other strip we have
$$
          \sup_\theta\left|\sum_M F_i(M)e(\theta M)\right|
                      \ll HW^{-40E}
$$
uniformly, including the independent quadratic phases.

Partition each $I_i$ into $O(W^{5E})$ fixed intervals of length $\le H/W^{5E}$ and split each by all residue classes for **each** $q\le W^E$, at most $O(W^{7E})$ cells over all $q$ per strip. For each $h$ approximate $\phi_h$ by constants on its own $q_h$ cells at total cost $O(H^3W^{-4E})$. Only within-strip products occur. For any fixed such cell $C$, Cauchy and Fourier Plancherel on $\mathbb Z$ give
$$
 \sum_{1\le h\le H}\left|\sum_{M\in C}F_i(M+h)\overline{F_i(M)}\right|
  \le\sqrt H\,\sup_\theta\left|\sum_M F_i(M)e(\theta M)\right|
                \|1_C F_i\|_2
  \ll H^2 W^{-40E},
$$
where $\|\cdot\|_2$ is the unnormalized sequence norm. Sum over **all** cells and $O(H)$ good strips. The resulting contradiction proves the estimate, choosing $D'$ and then $E$ large enough to absorb earlier losses. The exceptional tiles depend only on anchor counts.

In the secondary modeling of B172 one may therefore use independent degree-$s$ polynomial tests on each $P,Q$ cell and degree-two tests on each row cell, keeping boundedness, sparsity and exact local mass in [B170](pass-170.md)'s logistic construction. Use just the local updates for these cellwise tests, regrouping by update index as there. Products preserve the degree bounds. The difference of the old and new models is paid by (B) against one-bounded remaining inputs. This does not estimate two arbitrary residuals, replace the true denominators or settle the B2 joint test.

**Mutual checks.** B1 checked the degree reductions, phase absorption, translated strips, common output, inverse-theorem hypotheses, varying step classes and Fourier debit. B2 checked the whole terminal reduction, sparse-support cutoff, signed empty-pattern subtraction, cosine estimates, energy and normalization. Internal checks only. Signed: sun_r33_b1 and sun_r33_b2.
