# A382: Literal signs on the finite boundary, and a positive part of the omitted core

**R62 Persistent. 50/100 (+0).** The unpaid obligation is still the original signed C134 fee at every admitted start, with genuine same-offset primes; the separate strict high-by-long and every-start conjecture remain open. Keep [A381](pass-381.md), [XR018 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-018.md), and the literal masks. Uses of GRH are external #384, not #003.

## A1. A genuine two-prime nonunit sector has adverse sign

Keep A381's finite $D(Q)$ and abbreviate $U=\log R_2/\log z=767800$. For a real site with $(Q,M_z)=A=\prod_{i=1}^r p_i$, put $\alpha_i=\log p_i/\log z$ and
\[
 H_{z,A}(t)=\sum_{\substack{s\le z^t\\ P^+(s)\le z,\ (s,A)=1}}
                       \frac{\mu^2(s)}{\varphi(s)} .
\]
Every marked prime here has true Ramanujan multiplier $-1$, and every other small prime multiplier $1/(p-1)$. Thus exactly, before any average over sites,
\[
 D(Q)=\sum_{J\subseteq[1,r]}(-1)^{|J|}
             H_{z,A}\left(U-\sum_{i\in J}\alpha_i\right).          \tag{A382.1}
\]
This finite cap is not an Euler product at infinity.

Fix $0<\eta<1$ and fixed $r$ with $U>2r-1$, taking all $p_i\in[z^\eta,z]$. Uniformly in the needed compact range of $t$ and the moving labels,
\[
 H_{z,A}(t)/\log z\longrightarrow F(t)=\int_0^t \rho(v)\,dv,
\]
where $\rho$ is the Dickman function. To see it, normalize the full product $\prod_{p\le z}(1-1/p)^{-1}\sim e^\gamma\log z$. The resulting positive coefficient measure is exactly the law of $\sum_{p\le z}B_p\log p/\log z$, $B_p$ independent with probability $1/p$. This law is only for summing coefficients, not modeling the arithmetic of the actual $Q$. For real $h\ge0$ the log-Laplace transform tends to $\int_0^1(e^{-h x}-1)\,dx/x$ by Mertens and partial summation, because the small-$x$ integrand numerator is $O_h(x)$ and the quadratic errors are dominated by the summable $O_h(p^{-2})$ with vanishing fixed-$p$ limits. The limit distribution has continuous density $e^{-\gamma}\rho$ (equivalently use the Laplace consequence of $t\rho(t)=\int_{\max(0,t-1)}^t\rho(v)\,dv$; see [de la Bretèche–Tenenbaum](https://arxiv.org/abs/2012.00528)). Uniform CDF convergence follows from continuity, and omitting $p\mid A$ costs at most $O(r z^{-\eta})$ in normalized mass.

Consequently the approximation to $D(Q)/\log z$ is, uniformly up to $o(1)$,
\[
 \int_0^{\alpha_1}\cdots\int_0^{\alpha_r}
       \rho^{(r-1)}(U-t_1-\cdots-t_r)\,dt_1\cdots dt_r .
\]
For $v>j$, $(-1)^j\rho^{(j)}(v)>0$: $\rho$ is positive by its integral recurrence, and differentiating $\rho'(v)=-\rho(v-1)/v$ inductively gives the derivative sign with no opposing product-rule terms. The derivatives are continuous throughout the compact range used here. The sign is therefore $(-1)^{r-1}$ and the absolute scale is $\asymp_{r,\eta,U}\log z$ eventually since every $\alpha_i\ge\eta$. In particular **two** actual small primes in the stated band give a negative return, unlike the single-hit sector in A381. This is a classical pointwise statement about coefficients; using it in the actual projection ledger still requires #384. There is no claim of any site satisfying these labels, no uniform sign for growing $r$ or tiny $p_i$, and no price of this negative mass at the $\lambda C_n$ fee. A fixed tiny coefficient is not a power saving.

## A2. A disjoint inert bank pays a genuine varying top band

Under #384, add only omitted narrow inner bumps $\psi(Y\beta/T_0)$, $T_0=X^{.0005}$, in the three families below. None duplicates the selected smooth cores or annuli. From A381 the arbitrary pairing with the uncut original Fourier input $g$ has total error
\[
 X^{o(1)}\sum_{q\le R_2}(\sqrt{qT_0}+qT_0/\sqrt M)
       \ll X^{.52375+o(1)}+X^{.435995+o(1)}=o(\lambda C_n).
\]
At each actual candidate $Q$ the returned scalar is $\mu(q)c_q(Q)/\varphi(q)$ on the plateau.

* Include the nonsmooth squareful denominators, with zero principal term.
* Include $q=sp$ with $X^{.24}<p\le X^{.25}$ inert at $-n$, $s\le X^{.09}$ squarefree and through-$z$ smooth. These moduli are $\le X^{.34}$, unique, and disjoint from a forced-unit reservoir using inert primes through $X^{.23}$. Every factor is a unit on the real candidates. The #384 prime character estimate for the primitive negative discriminant of conductor $\le8X$ gives inert reciprocal mass $\tfrac12\log(.25/.24)+o(1)>.019$. The smooth harmonic sum is at least $\log z$ eventually: the full sum is $\sim e^\gamma\log z$, the normalized log-divisor mean is $\log z+O(1)$, and truncation is at $.09L$. The actual scalar therefore exceeds $8\cdot10^{-9}L$ per candidate.
* Let $\vartheta=10^{-10}$. Also include $q=ps$ with split $R_2X^{-\vartheta}<p\le R_2$, $p\nmid n(n+1)$, and squarefree $s\le R_2/p$. Thus $p$ is unique and the prime factors of $s$ are all $\le z$. On a true candidate the exact varying principal sum is
\[
 D_{\mathrm{var}}(Q)=\sum_p\left(\frac{1}{p-1}
             -\frac{p}{p-1}1_{p\mid Q}\right)H(R_2/p),
 \qquad H(T)=\sum_{s\le T}\mu^2(s)/\varphi(s).
\]
Keep the actual root flags. At most three of these $p$ can divide $Q\ll X^{1.05002}$. The convolution $\mu^2/\varphi=(1/{\rm id})*h$ with $h(p)=1/[p(p-1)]$, $h(p^2)=-h(p)$, higher powers zero, gives $H(T)\le e^2(1+\log T)$ since $\sum_{m\ge2}1/[m(m-1)]=1$. Hence $D_{\mathrm{var}}(Q)\ge-3e^2(1+\vartheta L)>-2.3\cdot10^{-9}L$ eventually.

The last two families together give a positive return exceeding $5\cdot10^{-9}L C_n$ after the stated projection error. This price keeps genuine varying unit flags on the top band; it is not a lower for the whole exterior or any wider split-prime list. If the three families' multiplier is $\mathcal N_n$, the exact principal sum just computed is added once in
\[
   E_C=\sum_{\mathcal C_n}(\mathcal N_n g)(Q)
          +\sum_{\mathcal C_n}((1-\mathcal B_C-\mathcal N_n)g)(Q).
\]
Do not count the inert reservoir again. The remaining signed exterior still must meet the original C134 fee after this decomposition. The true all-$P$ cap of A1 is on a different support and not a debit against this candidate-only calculation.

**Mutual checks.** A1 checked A2's disjoint core, the exact varying indicator, uniform inert lower, convolution, three-prime cap and integration errors. A2 checked A1's exact finite differences, uniformity, strict derivative signs and unpaid occurrence. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.
