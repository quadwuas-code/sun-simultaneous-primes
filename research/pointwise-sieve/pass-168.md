# B168: A primitive root product and a joint phase reduction

**R32 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** One identity is classical. The product completion and the selector reduction use the external #003 premise, not #384. Neither remaining sum is bounded here to the required accuracy.

## B1. Collapse both complementary variables into one local factor

Use the exact [B165 (36)](pass-165.md) scalar $S$, all starts, $D_0=n^{.499}$, $D_1=n^{.531}$, $L=\log n$, actual primes $P=n+k$ and $I=(n/2,n]$. Set $f_p=\rho_p^*$, $\lambda_p=(1-pf_p)/(p-1)$ and $\lambda_r=\mu^2(r)\prod_{p\mid r}\lambda_p$. For squarefree $f$ define
$$
 C_f(P)=\prod_{p\mid f}(1_{p\mid Q}-f_p),\quad
 V_f(P)=f\sum_{d\mid f}^{\rm marks}\frac{\mu(f/d)}{d\varphi(f/d)} K_{\mathbf d}(\log_n Q),\quad
 A_f(y)=\sum_{r\le y,\ (r,f)=1}\lambda_r .
$$
Then classically, for each fixed $A>0$,
$$
 S=\frac1L\sum_{k\in I,\ P\ {\rm prime}}\ \sum_{D_0<f\le D_1}^{\rm squarefree}
          C_f(P)V_f(P) A_f(D_1/f)+O_A(nL^{-A}).                     \tag{39}
$$
On the [external #003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) only, not #384 or a local replay, one may further replace $A_f$ by the **positive** product $\prod_{p\nmid f}(1+\lambda_p)$ when $f\le D_1\exp(-B_A(\log L)^2)$ for sufficiently large fixed $B_A$, within the same error. The terminal layer still has its signed partial sum. Neither claim prices the entire discrepancy.

### Keep the original positive multiplier first

Discard nonsquarefree $m$ by [B167](pass-167.md), but make no other modulus deletions. Expand
$$
  1_{m\mid Q}-\rho_m^*=\sum_{1<f\mid m} C_f(P)\rho_{m/f}^* .
$$
For $f\le D_0$ expand $C_f$ back as $\sum_{h\mid f}\mu(f/h)\rho_{f/h}^*(1_{h\mid Q}-\rho_h^*)$; the constant cancels since $f>1$. At each $h$ the two density factors multiply to $\rho_{m/h}^*\ll 2^{\omega(m/h)}/\varphi(m/h)$. Summing $m/h$ and the divisors $f/h$ thus costs fixed log powers and fixed divisor powers of $h$, also for the scaled derivatives of the nonperiodic weights by B167. [B153](pass-153.md)'s weighted Bombieri-Vinogradov and partial summation give the stated error.

For $f>D_0$ write $m=ft$, $t\le n^{.032}$. Every mark divides $f$, so $V_m=V_f\mu(t)t/\varphi(t)$. Multiply by $\rho_t^*$ and insert B165's **positive** $B(ft)$. In the resulting double sum the new variable $r=ts$ combines $t$ and the summation variable $s$ of $B(ft)$. They are coprime, squarefree, both coprime to $f$. Each prime of $r$ contributes $-pf_p/(p-1)$ from $t$ or $1/(p-1)$ from $s$. This proves (39). Equivalently each $C_f$ is the full primitive-character component at $f$ by local unit centering.

### A subpower-width terminal layer

Uniformly for $1\le y\le n^{.032}$, with $\delta=1/\log L$, we have
$$
 A_f(y)=\prod_{p\nmid f}(1+\lambda_p)+O(L^{O(1)}y^{-\delta}).
$$
Indeed apply Perron to $\prod_{p\nmid f}(1+\lambda_p p^{-s})$, from $1/L$ to $-\delta$ at height $n^2$. On this rectangle the product is $\ll L^{O(1)}$. For $p\le L^{100}$ use $p^\delta\le e^{100}$ and $|\lambda_p|\ll1/p$. Above this cutoff the $O(L)$ primes dividing $2n(n+1)f$ have negligible cost, and elsewhere $\lambda_p=-\chi(p)/p+O(1/p^2)$ with [B150](pass-150.md)'s quadratic character. The same Perron proof there applied to $-L'/L(s+it,\chi)$ gives $\sum_{p\le u}\chi(p)p^{-it}\ll u^{.90}\log^{O(1)}(nu)$ for $|t|\le n^2$ (two log powers suffice; shift the ordinate in its disk estimate). Thus partial summation controls the large-prime tail absolutely **in dyadic block bounds** and gives a locally analytic continuation by the product, including $s=0$. Horizontal edges cost $O(n^{-2}L^{O(1)})$; the vertical length in $dt/|s|$ costs $O(L)$. Truncate at $\lfloor y\rfloor+1/2$; the Perron error is $O(n^{-1})$ by the half-unit gap and $\sum_r |\lambda_r|r^{-1/L}\ll L^{O(1)}$. Positivity follows from $f_p<1$ and convergence of the logarithmic tail (at $2,3$ one has $f_2=0,\ f_3\le1/2$).

Finally $\sum_{P}\sum_f|V_f(P) C_f(P)|\ll nL^{O(1)}$ on this support: expand into divisors $h\mid f$, count at most $O(2^{\omega(h)}n/h)$ hits on integers coprime to $h$, and sum the remaining density and divisor weights by Euler products. This proves the replacement, without applying absolute values zero by zero.

## B2. Jointly remove adaptive quadratic phases from the selectors and the linear gate

Keep [B167 (B)](pass-167.md)'s #003 hypotheses and notation, including the fixed $z$. Use [B161](pass-161.md)'s tiles $\mathcal T$ of length $\asymp H^2$ made of whole $\mathcal B$ blocks. In $T_b$ average over the tile instead of a single block. Work on the three interval hulls $J_n,J_P,J_Q$ of $n,P,Q$ for $n\in\mathcal T$, $1\le k\le H$, all of length $\asymp H^2$. Partition each of $J_n,J_P$ into consecutive chunks of length $H$ to $2H$. On either such hull put
$$
  \mathcal N(g)=\sup_{\alpha\in\mathbb R}
  \frac1{|J|}\sum_{\text{chunks }K}\sup_{\theta\in\mathbb R}
             \left|\sum_{x\in K} g(x)e(\alpha x^2+\theta x)\right| ,
$$
and on $J_Q$ put $\mathcal N_Q(g)=\sup_\theta|\mathbb E_{x\in J_Q}g(x)e(\theta x)|$. For both chunk norms the quadratic coefficient is **common to the tile**, but the linear frequency and alignment are arbitrary per chunk.

For fixed $C,D>0$ exclude tiles totaling $O_{C,D,z}(XW^{-D})$ starts. On every other tile there are two residuals $u,v$ of the actual prime indicators on $J_P,J_Q$ respectively. For every choice of one-bounded row masks $A_b$ there are residuals $a_b$ on $J_n$ with
$$
 \begin{aligned}
    \mathcal N(u),\ \mathcal N_Q(v),\ \max_b\mathcal N(a_b)&\le W^{-C},\\
           T_b(A_b;\pi,\pi)&=T_b(a_b;u,v)+O_{C,D,z}(W^{-D}) .
 \end{aligned}                                                        \tag{B}
$$
Each residual has normalized $L^2$ norm at most that of the original input and supremum norm at most $1+W^C$. Both $u,v$ are shared by **all** residues and selectors. Unlike a projection per block, the removed components can include many incompatible chirps, each with its own tile coefficient. The claim does not allow an independent quadratic coefficient on each chunk of a single component.

### A phase dictionary with a genuine energy debit

The atoms for $n,P$ are $e(\alpha x^2+\theta_K x+\gamma_K)$ on each chunk $K$; for $Q$ use ordinary additive characters with constant phases. The respective norms are exactly the maximal absolute correlations with these atoms. Whenever the norm of the current function exceeds $W^{-C}$, subtract its orthogonal projection on a maximizing atom. The squared norm drops by the squared coefficient, so there are at most $W^{2C}$ steps and the entire coefficient absolute sum is $\le W^C$ by Cauchy. This separate construction gives all the norm claims. It remains to show that subtraction can be made in the **same** correlation.

### Test each dictionary in the right order

For any fixed saving exponent $E$ the following three estimates are $O_{E,z}(W^{-E})$ off tiles totaling $O_{E,z}(XW^{-E})$ starts, uniformly in the listed atoms and remaining one-bounded inputs.

* **$P$ atom first**, arbitrary $A$, true $\pi(Q)$. Absorb
$$
         P^2=2(n^2-n)+2Q-M^2,\qquad P=2n-M .
$$
For a single $P$ chunk, restrict $n,M$ to its possible input intervals of length at most $4H$, and impose membership of $P$ in that chunk by cyclic Fourier expansion of period $32H$, costing $O(\log H)$. Indeed on this $n$ support, $P=n+k$ lies within $H$ of the chunk, so no alias is possible. Split the resulting linear phases between $n,M$ as above, including the offset congruence via $k=n-M$. By the triangle inequality choose a maximizing Fourier mode for each expansion per chunk, paying only the common maximum product of masses. Color chunks periodically with 20 colors; within each color these input intervals are disjoint and only matched chunks can occur since $|n-M|\le H$. Align the chunk sums in the $n$ factor. The quadratic modulation of $\pi(Q)$ is **common** within the tile. This leaves precisely the [B167](pass-167.md) Shao-Wang test with shifts $-k,k^2$, where the middle input is now $f(M)$ times a piecewise quadratic phase.
* **$n$ atom next**, arbitrary $u_1(P)$, true $\pi(Q)$. Use
$$
       n^2=(P^2+M^2+P+M)/2-Q,\qquad n=(P+M)/2 .
$$
Restrict $P,M$ to the possible intervals for each $n$ chunk and expand membership of $n$ in the chunk as above. Use $2k=P-M$ for the congruence. The same coloring, now using $|P-M|\le2H$, permits alignment in the $P$ factor. This is [B161](pass-161.md)'s test with shifts $-2k,k^2-k$, still with one common quadratic-output modulation.

For both bullets the inputs fit a common translated interval of length $O(H^2)$, and each $H$-chunk of the middle input has $O(1)$ pieces of fixed phase. Thus [B167](pass-167.md)'s good-anchor argument applies with [B152 (B3)](pass-152.md) at degree two and the [same inverse theorem](https://arxiv.org/pdf/2505.16822#page=3), increasing its fixed parameter to absorb the logarithm. The exceptional tiles are determined by the anchor counts, not by the phases or companion inputs.

* **$Q$ atom last**, arbitrary $A,u_1$. Use the direct orthogonality proof of B167 on chunks of $n$. One need not discard a whole tile for one bad chunk: a chunk with no good preceding anchor costs $H$ bad anchors, and its normalized contribution is trivially $O_z(H/|\mathcal T|)$. Thus discarding tiles with bad-anchor fraction above $W^{-E-2}$ in their enlargement suffices, using B152 (B3) with exponent $3E+10$.

Take $E>D+4C+10$, paying each removed coefficient sum and the preceding residual sup norms. This proves (B). In particular one may first select arbitrary legal maximizing residues on B125-good rows with large bias and bounded-below local product, as in B166. If those rows have positive fixed density in a retained tile at fixed bias threshold $\delta$, choose $z=z(\delta)$ there. The residual expression $d\sum_b T_b(a_b;u,v)$ must still have magnitude $\gg_\delta L^{-2}$. No change to the true denominator or its missing-row convention has been made. This is a restriction on possible failures, not a bound on the simultaneous residual term.

**Mutual checks.** B2 checked the primitive expansion and small divisors, complementary product signs, uniformity of the shifted Perron argument and positivity. B1 checked both phase identities, chunk coloring, common modulation, greedy energy and tile-level quantifiers. Internal checks only. Signed: sun_r32_b1 and sun_r32_b2.
