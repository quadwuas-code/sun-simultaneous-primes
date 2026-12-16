# B241: Joint ratio lists and two-sided partners at the same hit

**R47 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B240 handoff](handoff-240.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A common large-ratio deletion and an inverse test on all moduli

In [handoff 235 (J)](handoff-235.md)'s classical scope start with [B237](pass-237.md)'s $F_2$ and perform [B240 (130)](pass-240.md), including any of its allowed local lists. This is before phase or shift pruning. Write $S_*$ for the original start-count times $B$; here $s$ denotes an additive gcd. A surviving full ratio $\lambda=\chi\bar\psi\bmod d$ has
$$
              v=d/\operatorname{cond}(\lambda)<Q=X^{.02035}R^{-4}.
$$
For $s\mid v$ set $c=d/s$, $\rho=\lambda_c$, so $sc/\operatorname{cond}(\rho)=v$. For retained $\chi$ with $s\mid q_\chi$ put
$$
 u_{\chi,s}=b_\chi\frac{\varphi(s)}s\frac{\tau_c(\chi_c)}{\sqrt c},\quad
 D_s(\rho)=\sum_{\chi_c\bar\psi_c=\rho}u_{\chi,s}\overline{u_{\psi,s}},\quad
 M_s(\rho)=c^{-1}\sum_{y\bmod c}^* V(sy)\bar\rho(-y).
$$
Both characters in the sum must have this same $s$ eligibility. Use the positive-exponent Gauss sum and B240's $V$. Then the entire contribution of $\lambda$ to the triangular form equals
$$
 \boxed{\displaystyle
     \sum_{s\mid v}D_s(\lambda_c)M_s(\lambda_c),\qquad
     \sum_{\rho\bmod c}|M_s(\rho)|^2\le1/Y.}                          \tag{131}
$$

Indeed the normalized additive transform with negative exponent is
$\widehat F_2(sy)=c^{-1/2}\sum_\chi u_{\chi,s}\bar\chi_c(-y)$
at units $y\bmod c$, since summation over units modulo $s$ kills all other characters. In the square the two local components at $s$ are principal, so lifting the ratio back to $d$ is unique. Thus B240's Parseval identity separates as claimed. Multiplicative orthogonality gives the squared norm $\varphi(c)c^{-2}\sum_y^*V(sy)^2$. Use $0\le V\le1$ and the **complete** sum $\sum_y V(sy)=c/Y$ since $c\gg X^{.680375}/(RQ)\gg Y$. This also verifies the proposed sufficient bound
$$
               \sum_{r,d,\lambda}\sum_{s\mid v}|D_s(\lambda_c)|^2
                       \ll \mathcal W^2 Y X^{-.00001}/T :
$$
Cauchy costs at most $(T X^{o(1)}/Y)^{1/2}$ in the multiplier, by the divisor bound and the number of blocks. The displayed energy bound itself is not proved.

### Sort across slices, not within one slice

In each block at each exact $v$ sort
$$
                  A_v(\lambda)=\left(\sum_{s\mid v}|D_s(\lambda_c)|^2\right)^{1/2}
$$
in decreasing order $A_v^*(j)$ on the remaining full ratios. Delete the first
$K=\lfloor X^{.42255}R^5/\tau(d)\rfloor$
per $v$ (or all if fewer; $\tau(d)$ counts divisors). This deletion costs $\ll\mathcal W X^{-.0001}$ by [B237 (127)](pass-237.md): each full ratio gives at most one edge per row or column. The cut is on the **whole** ratio across all $s$, not inside individual terms of (131). It extends the global list size $Y/Q$ of (130); (130) still separately allows large cylinders on local components.

It therefore suffices for (J) that
$$
        \sum_{r,d}\max_{v,\ j>K}\sqrt j\,A_v^*(j)\ll\mathcal W X^{.16718}
$$
(empty maximum zero). Indeed the block's remaining square mass is at most this block maximum squared times $\tau(d)(1+\log d)$, and Cauchy in (131) costs $X^{o(1)}/\sqrt Y$ per block, with $\sqrt Y\asymp X^{.16719}$. In particular the simpler test
$\sum_{r,d,v,\lambda} A_v(\lambda)\ll\mathcal W X^{.37845}R^{5/2}$
suffices by $jA_v^*(j)\le\sum_\lambda A_v(\lambda)$ and $.37845-.42255/2=.167175$.

Writing $E_{r,d}=\sum_{q_\chi<Q}|b_\chi|^2$, B237 gives $\sum E_{r,d}\ll\mathcal W X^{.02025+o(1)}R^{-4}$. Thus only blocks having **more than $K$** ratios in some single class $v$, with
$\sqrt j A_v^*(j)>E_{r,d}X^{.14691}R^4$
at some $j>K$, need further estimates. This inverse test concerns the triangular divisor bound, not prime existence or an assertion that such blocks are absent.

## B2. Natural partner counts on both sides of the very same hit

On #003 keep the [Council 240](handoff-240.md) shared-prime notation and longer range, shrinking $\xi$ if needed. Write $D=D_*$, $N=4n+1$, $a_d=1-2d$, $b_d=d(1-d)$, $U_d=n+a_d k+b_d$ and
$$
 L_\pm(k)=\#\{1\le\pm d\le D:U_d\text{ prime}\}.
$$
For some fixed $\epsilon>0$, off $O(X^{1-\epsilon})$ starts simultaneously for all those $H$,
$$
 \boxed{ |L_+(k)-L_-(k)|\le D X^{-\epsilon}
      \quad\text{except at }O(HX^{-\epsilon})\text{ offsets}.} \tag{B}
$$
Consequently $\gg T_n$ genuine Sun hits each have $\gg D F_n/\log X$ partners **on each side at once**, with the same quadratic prime and all Council 240 retention conditions. This is not yet a fixed-constant lower for almost every hit. The key is a signed second moment on *all* offsets, not separate upper moments on the selected primes.

### Strip the prime residual in mean square

Use [B240](pass-240.md)'s $R=\lfloor X^{10^{-10}}\rfloor$, $F=\Lambda-C_R$. A star restricts shifts to $(a_d,N)=1$; omitted shifts never give primes. For either sign and each fixed $H$ in range,
$$
 \sum_{X<n\le2X}\sum_{k\le H}\Big|D^{-1}\sum_{1\le\pm d\le D}^* F(U_d)\Big|^2\ll X^{1-c} H
$$
for some $c>0$. The diagonal costs $X^{1+o(1)}H/D$. For each $d\ne e$ use B240's linear Fourier step only, with an arbitrary bounded row mask absorbing both legality tests. On each $H$-chunk of starts impose
$$
 a_e(U_d-b_d)-a_d(U_e-b_e)=(a_e-a_d)n
$$
by circle integration and $U_d-b_d-n\in a_d[H]$ by additive expansion on a cycle larger than twice the entire difference range. This latter progression costs $O(\log H)$ by the geometric sum bound (or take a prime cycle of comparable size); it enforces **integral** $k$ even when the slopes share a factor. All three multipliers in the integral are nonzero. The $U_d$ Fourier supremum on its hull is $\ll D H X^{-c_0}$ by B240's good subchunks and the other two transforms cost $\ll D^{1/2} H X^{o(1)}$ together by Plancherel. Failed chunks cover $O(D X^{1-c_0})$ starts by the same preceding-anchor count. Taking $\xi<c_0/10$ suffices, since both residuals are subpower and we average the pairs. No estimate for three independent linear inputs against a row mask was used.

### Shorten both models, then compare their periods

Take $Z=\lfloor D^{1/4}\rfloor$. For **every** start the mean square over $k\in[H]$ of the analogous starred average of $(C_R-C_Z)(U_d)$ is
$$
                 \ll X^{o(1)}(D^{-1}+Z^{-1/2}+R^4/H).
$$
Use the trivial diagonal. For distinct legal shifts, expand both sums in squarefree Ramanujan indices $Z<q,q'\le R$ as in [B205](pass-205.md); completing $k$ modulo $[q,q']$ costs $O(R^4/H)$ altogether since each local factor $(1-p1_{p\mid U})/(p-1)$ has modulus at most one. Outside primes of the nonzero integer
$$
 2a_d a_e(a_e-a_d)(N+a_da_e)
$$
a singleton averages to zero and the two-slot average is $O(p^{-2})$: the two roots are distinct by $4b_d=1-a_d^2$. At exceptional primes either slot has at most one root by legality, so each nonempty selection costs $O(1/p)$. Multiplying absolute local means with weight $[q,q']^{1/2}$ now sums to $X^{o(1)}$ by an Euler product, giving the stated tail.

For each index $q\le Z$ and $l\mid N$, the Ramanujan term times $1_{l\mid a_d}$ has period $[q,l]$ in $d$ and support on at most $q$ classes in that period ($l$ odd). The two length-$D$ intervals therefore give sums differing by $O(q)$, uniformly in $k$. Möbius inversion on $N$ gives normalized difference $\ll Z^2 X^{o(1)}/D$. This step retains even small primes of $4n+1$.

Combine the bounds, summing only over a doubling list of upper lengths including the maximum. The squared discrepancies are nonnegative and independent of $H$, so every shorter prefix up to a factor two is covered. Markov first on starts then on offsets gives the analogue of (B) for normalized $\Lambda$ sums, with a smaller positive exponent. As in B240 delete all starts meeting proper powers at cost $O(X^{.99+\xi}\log X)$; $\log U_d=\log n+O(X^{-.49})$. Shrinking $\epsilon$ yields (B).

Finally $T_n=H X^{o(1)}$ and $F_n/\log X=X^{o(1)}$ also from below. Intersect Council 240's one-sided lower with (B), its central trims and the bound of $U_*$ discarded bad partners per surviving hit from its first proof. Only $o(T_n)$ centers are lost and $U_*=o(D F_n/\log X)$. The opposite side now attains the same order there. No prescribed start is covered.

**Mutual checks.** B2 checked the additive separation, full-ratio lift, common deletion and inverse thresholds. B1 checked the two-slope integral, diagonal and collision costs, short-period comparison, simultaneous exceptions and retained partners. Internal review only. Signed: sun_r47_b1 and sun_r47_b2.
