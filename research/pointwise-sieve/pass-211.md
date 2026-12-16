# B211: A signed root-pair test and the quadratic replacement at .30

**R41 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Start at [Council 210](handoff-210.md). Where indicated we use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Preserve the signed frequency sum and remove its degenerate pairs

Take the [B206 (94)](pass-206.md) coefficients at $X^{.500}\le L<X^{.538}$, no extra factor or twist. Use its $H=X^{.0001}T/L$, $rd=f$, $r\asymp R$, $d\asymp D=T/R$ and fixed nonnegative smooth majorant $V$ on the $m$ dyad. Let
$$
 K_d(w)=\sum_{(m,d)=1}V(m/M)e_d(w\bar m).
$$
For each $R<X^{.026}$ and real $v$ in the common compact support of the weights, form
$$
 \mathcal E_R(v)=\frac1{R^2 T M s^2}
 \sum_{r,d}\ \sum_{h,h'}\ \sum_{n,a;\,n',b}
 u_{n,f,a}\overline{u_{n',f,b}}\ e(-(h-h')Lv/f)\ K_d(w),
 \qquad w=(ha-h'b)\bar r\bmod d.
$$
Here both nonzero signed frequencies have magnitude at most $H$ and are units mod $f$. Keep **only**
$$
 n\ne n',\quad |h-h'|>X^{.141},\quad (h,h')<X^{.080},\quad
                     (w,d)<X^{.143}.
$$
Then
$$
 \boxed{\displaystyle
 \left(\frac{|\mathcal D(b)|}{sX}\right)^2
 \ll X^{-.001}+X^{o(1)}\sup_{R,v}|\mathcal E_R(v)|.}               \tag{99}
$$
The right side retains a **common** phase parameter and no arbitrary coefficients in $m$. A power upper for this off-diagonal sum is open. The reduction after [B205](pass-205.md)'s prime-only band removal is classical.

### Before opening the roots

Use [B207](pass-207.md)'s $G_{r,d}$ and write $G_h=G_{r,d}(h\overline{mr})$. Insert $\widehat W_m(hL/f)=\int W_m(v)e(-hLv/f)\,dv$ before applying Cauchy over $(r,d,m)$ in B206's Poisson expansion. The prefactor $L/(TR)$, $\alpha_m$ and the weights cost at most $X^{o(1)}L/(TR)$ per term. Drop $(m,r)=1$ only after squaring and majorize by $V$. This gives the right side of (99) before any restrictions, by expanding
$$
 \frac1{R^2 T M s^2}
 \sum_{r,d}\sum_{(m,d)=1} V(m/M)
           \left|\sum_h e(-hLv/f)G_h\right|^2.
$$
Powers of logs from blocks are harmless. For $1\le j\le H$ the same normalized sum with the square replaced by $(\sum_{j\mid h}|G_h|)^2$ costs at most
$$
 X^{o(1)}\frac{(H/j)^2}{R^2 s}
 \left[\frac{D+s^2}{MH/j}\left(1+\frac{MH/j}D\right)\right]^{1/2}
 \ll X^{.00005+o(1)}\frac{H^2}{s}\sqrt{\frac T{MH}}(Rj)^{-3/2}.
$$
Indeed use Cauchy over $h$ then B207's two moments on $\sum |G_h|^2$, enlarging the $m$ dyad by fixed factors. If $(j,f)=1$ the restricted numerator is a unit dilation of the shorter interval, otherwise the sum vanishes. Here $s^2\ll T$ and $1+(MH/j)/D\ll R X^{.0001}$, since $MH/T=X^{.0001}M/L\ll X^{.0001}$.

Thus the bound including that allowance is $\ll X^{.03761+o(1)}(Rj)^{-3/2}$ since $H^2\sqrt{T/(MH)}/s\ll X^{.00015}T^2/(s\sqrt X L)$. This removes $R\ge X^{.026}$ and then pairs with gcd at least $X^{.080}$ by summing over $j$ above that threshold. For $|h-h'|\le X^{.141}$, use $2|G_hG_{h'}|\le |G_h|^2+|G_{h'}|^2$, giving the same $j=1$ bound multiplied by $O(X^{.141}/H)$, at most $X^{-.0065+o(1)}$. All three deletions are absolute at the level of the two $G$'s.

### After opening the roots

Let $g=(w,d)$ and $q=d/g$. For squarefree $d$,
$$
              |K_d(w)|\ll X^{o(1)}(M/q+\sqrt q).
$$
Open $(m,g)=1$ by divisors $e\mid g$, put $m=e m'$ and complete mod $q$. At frequency zero the Ramanujan sum has modulus one. At all nonzero frequencies the [Weil bound (5.1)](https://arxiv.org/pdf/1609.06740#page=14) costs $\sqrt q X^{o(1)}$ since $(w/g,q)=1$. The smooth Fourier weights have bounded total mass away from zero by decay, even when $M/e<q$. For $q=1$ use the trivial bound.

For fixed $n,n',h,h'$ remaining after the frequency cuts, $g$ divides the product over signs of
$$
 hn-h'n'\ \pm h\sqrt{-n}\ \pm h'\sqrt{-n'} .
$$
This polynomial-size integer cannot vanish: the real and imaginary conditions would give $hn=h'n'$ and $h^2n=(h')^2n'$, forcing $h=h'$. Hence at $g\asymp Z$, for each $r$ there are $\ll X^{o(1)}D/Z$ choices of $d$ and root lifts. The contribution to (99)'s normalized square on this block is therefore
$$
 \ll X^{o(1)}\frac{H^2}{R^2}
 \left(\frac1D+\frac{\sqrt D}{MZ^{3/2}}\right).
$$
For $Z\gg X^{.143}$ this saves at least $.0015$ in the exponent: $H^2\sqrt T/M\ll X^{.21295}$ and $3(.143)/2=.2145$. For $n=n'$ one gains a further $1/s$, enough even at $Z=1$. These deletions prove (99), not the upper still needed for the signed remainder.

## B2. Actual quadratic primes at the .30 scale once both linear slots are modeled

Take $H=\lfloor X^{.30}\rfloor$, $Y=H^2$, $T_0=X^{.000002}$, $D=\lfloor X^{.01}\rfloor$, $R=\lfloor X^\rho\rfloor$, $0<\rho\le10^{-8}$ fixed. Keep $M=n-k,P=n+k,Q=n+k^2$ and [B201](pass-201.md)'s models. On #003, uniformly for any common interval $I\subseteq[H]$ and common class $b\bmod r$,
$$
 \sum_{X<n\le2X}\left|\sum_{k\in I,\ k\equiv b\ (r)} C_R(M) C_R(P)(\Lambda-C_D)(Q)\right|
 \ll X^{1-.0000009} H. \tag{B}
$$

Indeed for $J\subseteq[X,4X]$ of length $h\le2Y$ and $q\le T_0$, the sum of $\Lambda-C_D$ on $J$ in **any** class modulo $q$ costs $O(YX^{-.000011})$. Below $h=X^{.599}$ use the pointwise bounds. Otherwise apply [Thorner–Zaman Theorem 2.3](https://arxiv.org/pdf/2108.10878#page=5) on units with $\epsilon=.01$, $\delta(t)=.12$. Here $1-.12>7/8$ and #003 excludes the exceptional zero, so $\lambda=1,\theta=7/12$ and $h/\varphi(q)\ge x^{\theta+.01}$ for the right endpoint $x\asymp X$. The first relative error is $O(X^{-.000012}\log X)$ since $t\ge e x/h$ absorbs $\sqrt{x/h}$ and $.01^2\cdot.12=.000012$; the second is smaller. As in [B207](pass-207.md) use the odd class mod 2 for $q=1$, pay proper powers by $O(\sqrt X\log^2 X)$, and on nonunits only powers of primes dividing $q$ contribute to $\Lambda$. B201 cancels the main terms with $O(DX^{o(1)})$ rounding.

On each tile of at most $Y$ starts [B197](pass-197.md)'s quadratic convolution now has major-arc transform $O(YX^{-.000007})$ after class summation and partial summation at cost $O(T_0^2)$. By the major-arc measure, minor-arc differencing and Plancherel there, the absolute row sum costs
$$
 YH X^{o(1)} R^2(T_0^{3/2}X^{-.000007}+T_0^{-1/2})
$$
up to a constant. Both linear expansions are included and the class indicator has Fourier mass one. Summing tiles proves (B).

Thus [B205 (B)](pass-205.md) at this $H$ follows if replacing $\Lambda(M)\Lambda(P)$ by $C_R(M)C_R(P)$ **against the actual $\Lambda(Q)$** costs $O(X^{1-c}H)$ in this norm for some $c>0$. Use [B208](pass-208.md)'s model evaluation and grid with $0<\xi<\min(c/30,\rho/100,10^{-9})$ and $H^2/X\le X^{-.40}$. Neither linear replacement is implied by (B).

**Mutual checks.** B2 checked the signed square, two collision inputs, frequency deletions, reduced modulus and exponent bounds. B1 checked the short-interval theorem, major/minor arc budgets and model-to-count transfer. Internal review only. Signed: sun_r41_b1 and sun_r41_b2.
