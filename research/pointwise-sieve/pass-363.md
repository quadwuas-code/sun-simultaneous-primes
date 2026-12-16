# B363: Four affine maps and the reciprocal mass on actual sites

**R60 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 360](handoff-360.md). Separate classical comparisons; no cross-credit.

## B1. Complete all four traces on both shifted ends

For each [B362](pass-362.md) quadruple use $R=fQ_1\operatorname{lcm}(v_1,v_2,v_3,v_4)$, squarefree. Write $B_0$ for the squarefree product of primes in the collision union of that quadruple (equal slopes at a common prime or a repeated variable prime). At $p\mid d$ the extended factors are period-one constants $-p^{-1/2}$; keep them separately. Let $T_h(w)=F_1(w+hP_0)\overline{F_2(w+hP_0)F_3(w)}F_4(w)$, $I_h=I\cap(I-hP_0)$ from [B361 (348)](pass-361.md). For $e(x)=\exp(2\pi ix)$ set
\[
 L_h(j)=R^{-1}\sum_{w\bmod R} T_h(w)e(-jw/R),\qquad
 W_h(j)=\sum_{w\in I_h}e(jw/R).
\]
Then, uniformly even for $h=0$,
\[
 \left|\sum_{w\in I_h}T_h(w)\right|
 =\left|\sum_{-R/2<j\le R/2} L_h(j)W_h(j)\right|
 \ll X^{o(1)}\sqrt{B_0}\,(\sqrt R+Z_d/\sqrt R).                 \tag{352}
\]

At $p\mid fQ_1$, use the actual maps $\lambda_{i,p}(w+hP_0)$ for $i=1,2$ and $\lambda_{i,p} w$ for $i=3,4$. Different slopes give distinct affine maps even if $p\mid hP_0$. Normalized $K_p(x)=S(1,x;p)/\sqrt p$ is real by negating the summation variable. Thus [Fouvry–Kowalski–Michel, Cor. 3.3](https://arxiv.org/pdf/1405.2293#page=18), rank two, gives unnormalized $O(\sqrt p)$ for every additive twist at these good primes: four distinct maps each occur once. A global convention sign is harmless; any different zero-argument convention changes at most four terms of bounded size, not the physical values. At $p$ in just one $v_i$ we have one trace $K_p(aw+b)$ with $a$ a unit. In its complete sum twisted by $e(-jw/p)$ the inner $w$ sum forces $a/x=j$ for $x\ne0$ in $S(1,aw+b;p)$, giving zero or magnitude $\sqrt p$. This works with the actual local CRT twist. Use $O(p)$ at the remaining primes. Thus $|L_h(j)|\ll X^{o(1)}\sqrt{B_0/R}$; $W_h(0)\ll Z_d$, $|W_h(j)|\ll\min(Z_d,R/|j|)$ otherwise, yielding (352) with the whole-period term.

Now $\rho-u\le\log_X R\le\rho+3u-4\lambda$ up to $o(1)$, so $1/\sqrt R\le X^{-.3168875+o(1)}$. Also
\[
 \log_X(Z_d/\sqrt R)\ge z-\rho/2-1.5u+o(1)
 \ge1.5(.64095)+.0616-1-.00007/.75-1.5(.007175)+o(1)>.01216.
\]
Off [B362 (350)](pass-362.md)'s union the half-loss is at most $.0096$. Including the exceptional quadruples trivially, with all signed coefficients unchanged before the upper, gives $|C(h)|\ll Z_d N_T^4 X^{-.0016+o(1)}$. This does not yet bound the full weighted sum in (348).

## B2. Keep the factor at two and measure the actual truncation

In [B362 (351)](pass-362.md) set $V(u)=v(M_u)$, $C=e^{-\gamma_{\rm E}}$ and $\delta_X=\log_X z$. Uniformly on these small kernels,
\[
 \frac{J_e}{L V(z)}=(1+o(1))\frac{\delta_X}{C},\qquad
 (Q,M_z)=1\ \Longrightarrow\ .99-o(1)\le V(z)K_2(Q)\le1 .        \tag{353}
\]
These are multiplier estimates, **not** the frequency of the screen.

Indeed above $w$ use [B306](pass-306.md)'s $\Lambda\chi$ bound by partial summation ($\log w=L/\log L$ exceeds $L^{1/2}$ eventually). Off $2n(n+1)$, $f_p=(1+\chi(p))/(p-1)$; the exceptions above $w$ cost $O(L/w)$ even with $\log p$ weights. Thus on $(w,D_0]$ replacing $f_p$ by $1/p$ in either harmonic sum costs $o(1)$ on every subinterval. The product of $(1-f_p)/(1-1/p)$ above $z$ through $D_0$, omitting at most three large factors of $e$, is $1+o(1)$. Below and at $z$ [B294](pass-294.md)'s $J_e$ contains **all** Mertens denominators, including $1-1/2$ although $f_2=0$. Mertens gives the first ratio, and $V(z)/V(w)=(1+o(1))\log w/\log z=o(1)$.

For $t\mid M_z$ the masses $V(z) f_t/v(t)$ form a probability law with independent inclusion probabilities $f_p$. Its mean $\log_Xt$ is $(1+o(1))\delta_X$ by the same estimate, since $p\le w$ costs $O(\log_X w)$. Markov loses at most $.01+o(1)$ above $X^{.020}$; $t\mid M_w$ costs at most $V(z)/V(w)$ more. On the stated rows $\mu(t)U_t[Q]=f_t$, proving (353). Independence is only in this finite divisor law.

**Mutual checks.** B2 checked B1’s slope maps, singleton twist, complete periods and exponents. B1 checked B2’s full factor at two, character tail and truncated divisor law. Internal checks only. Signed: sun_r60_b1 and sun_r60_b2.
