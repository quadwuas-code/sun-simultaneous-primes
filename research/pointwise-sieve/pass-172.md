# B172: A three-case edge and an unrestricted polynomial test at the quadratic output

**R33 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** Use the [external #003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) as in [B150](pass-150.md), not #384 or a local replay. Neither [Council 170](handoff-170.md) test is settled. Notation is separate.

## B1. In the long part of the edge only zero or one wheel prime matters

Keep [B171 (43)](pass-171.md)'s actual prime rows, sharp interval, all marks, centered divisors, $x=x_h=D_1/h$, $g=(Q,\mathcal W)$ and $B$ sufficiently large. Put
$$
 R_z(y)=\sum_{\substack{r\le y\\(r,\mathcal W)=1}}\frac{\mu^2(r)}{\varphi(r)} .
$$
Throughout (43) replace $G_h(x,g)$ by
$$
\boxed{\displaystyle
\begin{cases}
 F_1(x,g)-1_{g=1}\dfrac{\mathcal W}{\varphi(\mathcal W)} R_z(x/T^2),
             &x<T^3,\\
 2\log T-\displaystyle\sum_{p\le z}\dfrac{\log p}p,&x\ge T^3,\ g=1,\\
 (1-1/p)\log p,&x\ge T^3,\ g=p\ {\rm prime},\\
 0,&x\ge T^3,\ \omega(g)\ge2 .
\end{cases}}                                                        \tag{44}
$$
The accumulated error remains $O(nL^{-10})$. This does **not** pay either remaining signed discrepancy or the short range $x<T^3$.

### Remove the large primes of the modulus

Omitting $(r,h)=1$ in $F_h$ costs
$$
 \ll L\,2^{\omega(g)}\sum_{p\mid h}1/(p-1)
 \ll L^2\,2^{\omega(g)}/z:
$$
separate the $g$ part of $r$, with each selected prime costing one in absolute value, then use the ordinary harmonic upper on the rest. For $y=x/T^2\ge1$ compare the series of $U_h(y)$ and $R_z(y)$ on $\Re s=1/L$, $|\Im s|\le n^2$:
$$
 \prod_{\substack{p>z\\p\nmid h}}(1+\alpha_p p^{-s}),\qquad
 \prod_{p>z}(1+p^{-s}/(p-1)),\qquad \alpha_p=p f_p/(p-1).
$$
Both absolute products are $L^{O(1)}$. The logarithm of their ratio is $O_D(L^{-D})$ for every fixed $D$. Indeed outside primes of $2n(n+1)h$ the linear coefficient difference is $\chi(p)/p+O(p^{-2})$ with [B150](pass-150.md)'s quadratic character. Apply [B168](pass-168.md)'s #003 twisted dyadic prime estimate starting at $z$ and partial summation; quadratic errors and the $O(L)$ exceptional primes above $z$ cost $O(L/z)$. Perron at $\lfloor y\rfloor+1/2$ at this height as in B168 costs $O(n^{-1})$ in truncation and $O(L)$ in vertical logarithmic length. Thus $U_h$ may be replaced by $R_z$ to arbitrary log accuracy. At $y<1$ both vanish.

### Sharp harmonic expansion, including the derivative

For $F_1$ and $(\mathcal W/\varphi(\mathcal W))R_z$, write the Dirichlet series as $\zeta(1+s)H(s)$ with ordinary local factors
$$
 H_p(s)=(1-p^{-1-s})(1+p^{-s}/(p-1)).
$$
For $F_1$ replace the factors at $p\mid g$ by $(1-p^{-1-s})(1-p^{-s})$; for the scaled $R_z$ replace those at $p\le z$ by $(1-p^{-1-s})/(1-1/p)$. At $\kappa=1/\log z$, the correction coefficients $H(s)=\sum_m a_m m^{-s}$ satisfy
$$
 \sum_m |a_m|m^\kappa\ll(\log z)^{O(1)} C^{\omega(g)} .
$$
The ordinary nonconstant terms cost $O(p^{-2+2\kappa})$, the modified $g$ factors cost a bounded factor each, and Mertens handles the wheel since $p^\kappa\le e$ there.

Convolution with $1/r$ gives each sharp sum up to $v\ge T$ as
$$
 H(0)(\log v+\gamma)+H'(0)+
 O\left(\kappa^{-1}v^{-\kappa}(\log z)^{O(1)} C^{\omega(g)}\right).
$$
Use the harmonic expansion with error $O(m/v)$ at $m\le v$ and $\log(m/v)\le\kappa^{-1}(m/v)^\kappa$ on the tail. The ordinary factors have value one and derivative $\log p/[p(p-1)]$ at zero. The modified wheel factors have value one and derivative $\log p/(p-1)$; each $g$ replacement has a simple zero with derivative $(1-1/p)\log p$. At $x\ge T^3$, subtracting the two sums at $x$ and $x/T^2$ with the indicator in (43) gives exactly (44)'s three constants. Finally $\sum_h(1_{h\mid Q}+f_h)|D_h|\ll L^{O(1)}2^{\omega(Q)}$ and $T^{-\kappa}=L^{-B}$. The moment of [B169](pass-169.md) pays all errors for large enough $B$.

## B2. The quadratic-output atom can have any fixed degree, with neither other input modeled

Use [B171 (B)](pass-171.md)'s $s,C,D$, tiles, label $b\bmod d$, extractor $f=f_{d,z}$ and **quadratic-output** atom convention: at most $W^C$ interval pieces on $J_Q$ with independent moduli up to $W^C$ and arbitrary polynomials of degree $\le s$ per residue cell. Off tiles totaling $O_{s,C,D,z}(XW^{-D})$ starts,
$$
 \boxed{\displaystyle
  \sup_{b,\ |A|,|u|\le1,\ v}
       |T_b(A;u,v)|\ll_{s,C,D,z} W^{-D},}                            \tag{B}
$$
where $v$ can be **any** combination of those atoms with coefficient absolute sum $\le W^C$. In particular $A$ remains entirely arbitrary and one may use the literal $u=r_P$ of [B170](pass-170.md). This strengthens B171 at this corner; it does not cover arbitrary $v$.

It suffices to treat $v=e(B(Q-Q_0))$ for any polynomial of fixed degree and arbitrary fixed saving, where $Q_0$ is the first point of $J_Q$. Indeed there are $\le W^{2C}$ cells per atom, the residue indicators have Fourier mass one and the interval cutoffs cost $O(\log X)$ by cyclic Fourier expansion on $J_Q$. These modulations add only linear terms. For degree at most one the assertion follows from [B167](pass-167.md)'s direct linear-output test with [B168](pass-168.md)'s tile-level anchor deletion. We induct on degree.

### The top coefficient must be major

Write $s\ge2$ for the current degree and $\beta$ for the coefficient of $(Q-Q_0)^s$. If the tile estimate fails at threshold $W^{-F}$, $F>0$ fixed, some $n$-chunk of length $H$ to $2H$ has normalized correlation at least this large. Expand $1_{k\equiv b\ (d)}$ with mass one and absorb a maximizing linear phase in $P,n$ via $k=P-n$. Divide $f$ by its fixed sup bound. Work on the resulting rectangle in $(n,k)$.

Difference $2s-1$ times along
$$
 (0,1),\quad (1,-1),\quad (1,1),\quad
 \underbrace{(0,1),\ldots,(0,1)}_{2s-4}.
$$
The first three directions preserve $n,P,M$ respectively. At each step group into $O(H)$ parallel lattice lines, discard the preserved one-bounded factor by Cauchy (use one after step three), and expand the square. An unnormalized sum $S$ thus satisfies $|S|^2\ll H\sum_{|h|\le H}|S_h|$ where $S_h$ has the remaining factors differenced by the indicated direction times $h$. Each translated rectangle intersection is again a rectangle. After dividing by $H^4$, this bounds the square of the normalized sum by a constant times the mean normalized absolute sum at the next step. Iterate by Jensen.

The only term of total degree $2s$ is $\beta k^{2s}$. Hence at the last step the phase is linear in $k$, with coefficient $\pm(2s)!\beta\prod_i h_i$, and independent of $n$. The geometric sum bound and the preceding lower force at least $H^{2s-1}/W^{O(1)}$ tuples with
$$
         \left\|(2s)!\beta\prod_i h_i\right\|\le W^{O(1)}/H .
$$
Here and below the fixed exponents may depend on $F,s,z$.

For clarity, if at least $H/W^a$ integers $|h|\le H$ satisfy $\|\alpha h\|\le W^a/H^j=\delta$ with fixed $j\ge1,a>0$, two close ones give $1\le q\ll W^a$ and $\eta_0=\|q\alpha\|\le2\delta$. If nonzero, along each residue modulo $q$ the progression crosses $O(1+H\eta_0)$ unit bands, each admitting $O(1+\delta/\eta_0)$ hits. Since $H\eta_0\le2W^a$, the assumed count implies $\eta_0\le W^{O(a)}H^{-j-1}$ for large $X$; the zero case already suffices. Slice the tuple set in one variable at a time, retaining a $W^{-O(1)}$ fraction of the other tuples with that many hits in relative terms, and pigeonhole the small denominator before the next slice. Incorporating the factorial gives
$$
          1\le q\le W^{O(1)},\qquad
          \|q\beta\|\le W^{O(1)}H^{-2s}.
$$

### Recurse on the whole tile

Write $\beta=a/q+\rho$ with this approximation. On the full output hull $Q-Q_0=O(H^2)$, the rational phase is periodic of period $q$ and the remaining top phase $e(\rho(Q-Q_0)^s)$ has variation $W^{O(1)}$. By Fourier expansion modulo $q$ and cyclic summation by parts on $J_Q$ their product has coefficient absolute sum $W^{O(1)}$, absorbing a logarithm. All remaining tests have degree at most $s-1$. Apply the inductive estimate on the **whole** tile with a sufficiently large fixed exponent to contradict the original lower. Thus only the base case needs exceptional tiles and its deletion can be chosen independently of all phases, masks and labels. This proves (B).

### Consequence for the literal shared models

Start with B170's allowed grids $A_{\rm grid}=10$ and models at $D=5$. In a secondary numerator reduction one can replace $r_Q=\pi-m_Q$ by $\pi-\widetilde m_Q$, where B170's **same local construction** uses all degree-$s$ polynomial tests on each $Q$ cell instead of just linear ones. The entropy argument is unchanged: compact phase parameters modulo one give maximizers, and finite products of phases preserve the degree bound. The grouped expansion still has mass $W^{o(1)}$ in these atoms. Thus (B) prices the difference of models against every one-bounded $A$ and $r_P$ to arbitrary fixed saving off a correspondingly small deletion. The new residual is one-bounded and shared, has the same exact cell mass cancellation and sparsity, and satisfies B170 (B)'s cell correlation bound with all degree-$s$ tests there. The richer model need not itself be a literal B170 model. This replacement is only inside the numerator, with no change to the original true denominators. A simultaneous estimate for the two remaining residuals is still needed.

**Mutual checks.** B2 checked the large-prime omission, sharp harmonic derivative signs, wheel normalization and accumulated errors. B1 checked the fiber differences, dense-multiples step, whole-tile recursion and secondary model scope. Internal checks only. Signed: sun_r33_b1 and sun_r33_b2.
