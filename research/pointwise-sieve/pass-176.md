# B176: A stretched wheel and exact discontinuous bracket tests

**R34 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** Both lanes use the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate. Neither lane yet concludes its [Council 175](handoff-175.md) test.

## B1. The completed filter on a stretched wheel

Keep [B165 (36)](pass-165.md)'s exact $S$, [B168 (39)](pass-168.md)'s primitive variable, marks, $L=\log n$, $D_0=n^{.499},D_1=n^{.531}$ and sharp prime rows $P=n+k$, $n/2<k\le n$, $Q=n+k^2$. For any fixed $0<\eta<1$ set
$$
 w=L^\eta,\quad z=e^w,\quad T=e^{Bw\log L},\quad \mathcal W=\prod_{p\le z}p.
$$
For each fixed $A_0>0$ and sufficiently large fixed $B$, [B169 (40)](pass-169.md) holds with these substitutions, including in $Z_j,\mathcal E_s$ and the two ranges of the squarefree $s$ coprime to $\mathcal W$. Thus, denoting its **first** and **second** sums by $\mathcal B$ (including the multiplier) and $\mathcal R$ respectively,
$$
                  LS=\mathcal B(z,T)+\mathcal R(z,T)+O(nL^{-A_0}).          \tag{52}
$$
This includes the requested $\eta=.03$. This step does not bound either signed sum.

Here are the size checks for the generalization. At $\kappa=1/w$, $p^\kappa\le e$ on the wheel, $T^{-\kappa}=L^{-B}$ and $T^j=n^{o(1)}$ for every fixed $j$. Thus both Rankin tails in B169 still cost $L^{-B}w^{O(1)}$ before fixed moments, and the lower-edge estimate still uses only $D_0T<n^{.4995}$. More explicitly the wheel component $r>T$ of $f=sr$ on $s\le D_0$ is paid using B169's $nC^{\omega(f)}/f$ moment and $\sum_{r\mid\mathcal W,r>T}C^{\omega(r)}/r\le L^{-B}\prod_{p\le z}(1+Ce/p)$. For $s>D_0$ restore all $r$; no mark lies on the wheel as $z<n^{.08}$. Combining $r$ with the wheel part of the complementary variable gives the unchanged $\mathcal E_s$ by the same two local alternatives.

In the first range $s\le D_1/T^2$, truncate its $j$ at $T$ by the same estimate on $sj\le D_1$. Now $y=D_1/(sj)\ge T$. On B168's Perron rectangle with left edge $-1/\log L$ and height $n^2$, the log of the remaining product over $p>z$, $p\nmid s$, is $O(L^{O(1)}z^{-.1+1/\log L})$ by its #003 twisted dyadic estimate, including the $O(L)$ exceptional primes and quadratic errors. Also $y^{-1/\log L}\le e^{-Bw}$. These save arbitrary log powers, so the sharp inner sum is one to this accuracy. On completing $j$ without any size cutoff, B169's tail bound $L^{-B}w^{O(1)}(1+e)^{\omega((Q,\mathcal W))}$ still fits after its fixed divisor moment on actual $Q$. This yields exactly $(\mathcal W/\varphi(\mathcal W))1_{(Q,\mathcal W)=1}$ there. All log costs have exponents independent of $B$; the size of the integer $\mathcal W$ itself was never used as a progression modulus.

## B2. Exact bracket orthogonality of the reflected extractor

Keep [Council 170](handoff-170.md)'s $H,d,W$, $f=f_{d,z}$ from [B152](pass-152.md) at fixed $z\ge4$. For fixed $r,s\in\mathbb N$ and $A>0$, outside $O_{r,s,A,z}(XW^{-A})$ integer anchors $x\in[X/2,3X]$,
$$
 \boxed{\displaystyle
 \sup_{B,\alpha,\gamma,\beta,\delta}
 \left|\sum_{x<m\le x+20H} f(m)e\left(B(m)+
       \sum_{j=1}^r(\alpha_jm+\gamma_j)\lfloor\beta_jm+\delta_j\rfloor\right)\right|^*
      \ll_{r,s,A,z} HW^{-A}.}                                      \tag{B}
$$
Here $B$ is any real polynomial of degree at most $s$, all the other coefficients are arbitrary reals, and the star permits any single subprogression. This concerns one reflected interval, not the tile sum with two bounded companions. In particular the parameters are not fixed prior to discarding the bad anchors.

### Concentration at a floor boundary

Put $E=A+4$, $\epsilon=W^{-E}$. For each $\beta$ choose coprime $a,q$ with $1\le q\le\lfloor H\epsilon\rfloor$ and $|q\beta-a|\le2/(H\epsilon)$ by Dirichlet.

* For $q\le1/\epsilon$, on each residue modulo $q$ the floor of $\beta m+\delta$ equals an integer affine function of the progression index plus a floor with total drift $O(1/(q\epsilon))$. Split wherever the latter changes; altogether $O(1/\epsilon)$ progression pieces suffice. Intersecting the partitions for all such factors and the witnessing progression gives $O_r(\epsilon^{-r})$ progressions on each of which these terms are ordinary polynomials of degree at most two in $m$.
* For $q>1/\epsilon$, in any consecutive $q$ integers the fractional parts are within $2/(H\epsilon)\le 2/q$ of a translate of the full $q$-grid, by subtracting the approximation error at the first integer. Thus at most $O(1+q\epsilon)$ lie within $\epsilon$ of an integer. Summing the blocks including a padded last one costs $O(H\epsilon)$ in the **whole** interval. We will charge these points only once, not on every refined progression.

### Use only fixed Lipschitz tests

Use one real Heisenberg group per remaining factor, with law
$(u,v,t)(u',v',t')=(u+u',v+v',t+t'+uv')$, integer lattice on the right and standard degree-two filtration. The function
$$
        F(u,v,t)=\|v\|_{\mathbb R/\mathbb Z}\ e(t-u\lfloor v\rfloor)
$$
is lattice invariant: right multiplication by $(a,b,c)\in\mathbb Z^3$ changes the exponent by $c-a(\lfloor v\rfloor+b)$. It is Lipschitz on the compact quotient, since on bounded local lifts it is piecewise Lipschitz and vanishes at each seam. Evaluate it along $u=-\alpha m-\gamma$, $v=\beta m+\delta$, $t=0$, a polynomial sequence (linear horizontal and at most quadratic central coordinates). Adjoin a circle of degree $\max(s,2)$ carrying the ordinary polynomial phase.

For each remaining factor multiply by $1/\max(\epsilon,\|v\|_{\mathbb R/\mathbb Z})$. The corrected product has modulus at most one and agrees with the exact phase off the small boundary set just counted. Approximate each reciprocal by its Fejer mean of order $N=\lceil\epsilon^{-5}\rceil$. Its uniform error is $O(\epsilon^{-2}\log N/N)=O(\epsilon^2)$ by the Lipschitz bound and the first absolute moment of the Fejer kernel (integrate $\min(N,1/(N\|v\|^2))\|v\|$). The corrected product still has error $O_r(\epsilon^2)$ relative to the preceding corrected product in **absolute** value, by telescoping with $|F|\le1$. The integrated error in the sum, including boundary points, is $O_{r,z}(H\epsilon)$ by boundedness and disjointness.

The total Fourier mass costs at most $O_r((N/\epsilon)^r)$, with each mode absorbed into the circle phase. Thus [B153 (B1)](pass-153.md), based on [MRSTT, Theorem 4.2 and the descent on pp. 48–51](https://arxiv.org/pdf/2411.05770v2#page=39), applies on all progressions with a **fixed** test (product of the displayed functions and the circle character). There are only $r+1$ possible product dimensions; no net over changing tests is needed. Use exponent $A+10(r+1)E$ there to absorb the Fourier and subdivision costs. This proves (B), including exact integer boundaries.

**Mutual checks.** B2 checked the two Rankin tails, lower cutoff, shifted Perron estimate and unrestricted wheel completion. B1 checked the small-denominator partitions, displaced grids, right-lattice seam, fixed Lipschitz test, Fourier cost and uniform anchor quantifier. Internal checks only. Signed: sun_r34_b1 and sun_r34_b2.
