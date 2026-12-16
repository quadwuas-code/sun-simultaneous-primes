# B209: Scaled quadratic roots and maximal residue estimates for actual hits

**R40 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B208](pass-208.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Extract a short factor before projecting the additive roots

In [B208](pass-208.md)'s decomposition we can also pay some terms below the smooth cutoff of [B207](pass-207.md). Use $MBL\asymp X$, $X^{.0096}\le B\le X^{.0099}$ and
$$
 b_j=\sum_{\substack{m\asymp M,\ t\asymp B\\ mtl=j}}
     \alpha_m\beta_t W_m(l/L).
$$
Assume subpower coefficients, and [B206](pass-206.md)'s fixed supports with derivative bounds relaxed to $X^{.00008i+o(1)}$ at order $i$. Then
$$
   \boxed{|\mathcal D(b)|\ll sX^{1-.00008}\quad(L\ge X^{.533}).}         \tag{97}
$$
Here the short factor must really separate: the bound does not assume every cofactor has such a divisor. B208's global Mellin separation before applying (97) is allowed by these derivatives. As in B206 the two bands of (93) are removed on the primes, not on single pieces.

### Additive energy with rational dilations

Repeat [B207](pass-207.md) keeping $\rho$ on $(m,h)$ alone, $H=X^{.0001}T/L$, and replacing its $G$ by
$$
 G_{r,d}(x)=\sum_{\substack{t\asymp B\\(t,f)=1}}\beta_t
      \sum_{n,a}u_{n,f,a}e_d(ax\bar t).
$$
The Poisson tail is still negligible by the $.00002$ derivative margin. We have
$$
 \sum_{r,d,x}|G_{r,d}(x)|^4
     \ll X^{o(1)}\{TD(sB)^2 + T(sB)^4\}.
$$
Indeed clear the four unit denominators in [B202](pass-202.md)'s eliminant. As before, each nonzero integer costs subpower $d$ and lifts per $r$. It remains to count coincidences of complex sums of two $(n\pm i\sqrt n)/t$. Fix $n_1,n_2,t_1,t_2$ and signs, with real and imaginary sums $A,C$. If $A$ has reduced denominator $q$, then $q\mid t_3t_4$. There are $\ll X^{o(1)}B^2/q$ choices of $t_3,t_4$ by factoring the multiples of $q$ through $O(B^2)$. For each choice, the equations
$$
 x^2/t_3+y^2/t_4=A,\qquad x/t_3+y/t_4=C
$$
have at most two real solutions for $x=\pm\sqrt{n_3},y=\pm\sqrt{n_4}$, since $t_i>0$.

For each fixed $n_1,n_2$ we claim $\sum_{t_1,t_2}1/q\ll X^{o(1)}$. Write $t_1=g u,t_2=g v$, $(u,v)=1$, $u,v\asymp V$ on dyads with $g\ll B/V$. Put $P=n_1v+n_2u>0$. Then
$$
 \frac{B^2}q\ll g\,(g,P)\,(u,n_1)\,(v,n_2).
$$
Indeed $q=guv/(guv,P)$ and $B^2/(guv)\ll g$. For fixed $u,v$, $\sum_{g\ll B/V}g(g,P)\ll(B/V)^2X^{o(1)}$ by summing divisors of $P$. Likewise $\sum_{u\asymp V}(u,n_1)\ll VX^{o(1)}$ and similarly for $v$. This proves the claim and the $(sB)^2 X^{o(1)}$ coincidence bound. It includes all repeated starts and depends neither on squarefree kernels of the starts nor on genericity of the denominators.

### Gain from the extracted scale

Now the fourth power of B207's Hölder bound relative to $sX$ is, up to subpowers,
$$
 \frac{H^3(D+s^2B^2)}{M s^2 B^2 R^4}\left(1+\frac{MH}{D}\right)
 \ll \frac{H^3(T/B+s^2 B)}{(MB)s^2}
 \ll X^{-.0005}.
$$
Here $D=T/R$, $MH/T\ll1$, and $T/B+s^2B\ll X^{.67550}$. The two costs balance at $B=\sqrt T/s$, of size $X^{.00975+o(1)}$ at the upper edge. The estimate is uniform over the dyads with the displayed fixed range of $B$. Thus (97) saves a power even at $.533$ where (95) alone did not. The general bilinear sum in (96) remains unresolved.

## B2. A maximal residue estimate almost up to the full window

Fix any one retained start of [B208](pass-208.md), keeping its $\epsilon,\xi$. Let $N(I)$ be the genuine triple count on $I$, $N(I;r,b)$ the count in one class, and $\mu_r$ the uniform probability on legal classes modulo $r$. For each eligible $H$ set
$$
 E_r(H)=r\sum_{b\bmod r}\sup_{I\subseteq[H]}
   \left|\frac{N(I;r,b)-\mu_r(b)N(I)}H\right|^2.
$$
The supremum is over intervals, **separately for each class**. Then
$$
 \boxed{\displaystyle
 \sum_{r\le H X^{-\xi}}\frac{E_r(H)}r\ll_\epsilon X^{-\xi+o(1)}.}    \tag{B}
$$
Thus outside moduli of reciprocal mass $\ll X^{-\xi/2+o(1)}$, even the sum of the normalized absolute discrepancies over classes, with separately chosen intervals, is $\le X^{-\xi/4}$. The exceptional moduli can be common to all $H$ by B208's doubling list, since $E_r(H)\le4E_r(H')$ when $H\le H'\le2H$. This is **not** a relative error in every class at a large modulus.

For reduced $a/d$ put
$$
 D_I(a/d)=H^{-1}\left(\sum_{k\in I\text{ hit}}e(ak/d)-N(I)\widehat\mu_d(a)\right),\qquad
 \widehat\mu_d(a)=\sum_{b\bmod d}\mu_d(b)e(ab/d).
$$
Legality depends only on reductions at the distinct prime divisors, so $\mu_r$ projects to $\mu_d$ for each $d\mid r$. Thus the normalized discrepancy inside $E_r$ is $r^{-1}\sum_{d\mid r}\sum_{a\bmod d}^* e(-ab/d)D_I(a/d)$, including $0/1$.

For $d\le X^\xi$, B208's proved $O(HX^{-3\xi})$ error and exact class normalization give $|D_I(a/d)|\ll d X^{-3\xi}$. Illegal classes contribute zero since all primes exceed the modulus. The part from these $d$ is $\ll r^{-1}X^{-\xi+o(1)}$ pointwise after summing over divisors. Its squared contribution to (B) is $\ll X^{-2\xi+o(1)}$.

For the rest, pad to the next power of two and sum over the standard disjoint dyadic blocks $J$ at each level, intersected with $[H]$. Each $I$ is a union of $O(\log X)$ such blocks. By Cauchy, bound its squared contribution by $O(\log X)$ times the sum of the corresponding squares over **all** blocks. Parseval in $b$ is now legal, even for varying $I$. After summing multiples $r$ the required bound reduces, up to logs, to
$$
 \sum_{J}\sum_{X^\xi<d\le H X^{-\xi}}\frac1d
          \sum_{a\bmod d}^{*}|D_J(a/d)|^2.
$$
At any one level and $d\asymp D$ the hit part costs $\ll(H+D^2)/(DH)$ by the [additive large sieve](pass-096.md), since the squared input norms sum to at most $H$. This is $O(X^{-\xi})$. The model part costs $\ll D^{-1+o(1)}$: at primitive frequencies $\widehat\mu_d(a)$ vanishes unless $d$ is squarefree, and then has magnitude at most $\prod_{p\mid d}\nu_p(n)/(p-\nu_p(n))\le d^{-1+o(1)}$ by subtracting the forbidden residues locally. Also $\sum_J N(J)^2\le H^2$ per level. Sum both contributions over levels and dyads. The large sieve was applied to actual hits, not independent prime models.

**Mutual checks.** B2 checked the scaled-root eliminant, denominator estimate, derivative budget and Hölder powers. B1 checked the legal-class projection, separate interval maxima, both Fourier ranges and reciprocal-mass threshold. Internal review only. Signed: sun_r40_b1 and sun_r40_b2.
