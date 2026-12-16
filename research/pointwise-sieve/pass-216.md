# B216: The unit fourth moment and averaged quadratic replacement

**R42 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [Handoff 215](handoff-215.md). Where indicated use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Separate genuine algebraic coincidences from modular excess

In the [Council 215](handoff-215.md) fourth moment put $y=\overline{rx}\bmod d$ and $c_i=e(-h_iLv/f)u_{n_i,f,a_i}$, $z_i=h_i a_i$, with all input restrictions of [B211](pass-211.md) **before** its pair cuts. For $q$ squarefree put $s_q=\#\{n\in S:n/q\text{ is a square in }\mathbb Z\}$, $\kappa=\sum_q s_q^2/s^2$. Write $N=sH$, $Z=z_1+z_2-z_3-z_4$. Then
$$
 \sum_{r,d}\sum_y^*\left|\sum_i c_i e_d(z_i y)\right|^4
 =\sum_{r,d}\sum_{i_1,i_2,i_3,i_4}^{\circ} c_1c_2\overline{c_3c_4}
    \sum_{e\mid(d,Z)} e\mu(d/e)
 +O\big(TDN^2(1+H\kappa)X^{o(1)}\big).                         \tag{104}
$$
The circle requires **no** exact complex coincidence
$$
 \sum_{j=1}^4\sigma_j h_j(n_j+i\epsilon_j\sqrt{n_j})=0,
 \qquad \sigma=(1,1,-1,-1),\quad \epsilon_j=\pm1 .
$$
This is a classical reduction. The error fits the requested $X^{.105}$ allowance, for example, when every $s_q\le X^{.252}$ since $H\ll X^{.1852}$. Concentration in one squarefree kernel is not excluded. The unit restriction is exact by the Ramanujan sum formula; in particular on prime $d$ the kernel is $d1_{d\mid Z}-1$, not just the first term.

To bound the excluded tuples, write $n_j=q_j x_j^2$, taking the sign of $x_j$ from $\epsilon_j$, and absorb $\sigma_j$ into the signed multipliers. The distinct squarefree radicals are linearly independent over the rationals (average against the sign characters in their multiquadratic extension). Thus the kernels are either all equal or occur in two pairs. For two pairs, the two products $h_i x_i$ within each pair are opposite, so the second label has subpower choices by factoring the first. This costs $O(N^2 X^{o(1)})$ tuples.

For one kernel fix the first two labels. The other two must satisfy
$$
                 h x+k y=C,\qquad h x^2+k y^2=A
$$
with prescribed integers $C,A$. When both vanish, each cancelling pair has equal signed coordinates and opposite multipliers, costing $O(N^2)$ choices in all. Otherwise fix $h$. The nonzero $k y$ divides
$$
             hA-C^2=k y\{h(y-x)-C\}.
$$
If the left side is nonzero, factoring chooses $k,y$ and fixes $x$. If zero, then $C\ne0$, $y=x+C/h$ and $(k+h)y=2C$, again a divisor count. Thus there are $\ll H X^{o(1)}$ completions, costing $\ll H^3\sum_q s_q^2 X^{o(1)}$ tuples. Root choices per modulus cost subpowers. Bounding each discarded Ramanujan sum by $d$ proves (104).

In the circled part any $e\mid(d,Z)$ divides the **nonzero** integer product over the sixteen signs in the complex test. Indeed each prime dividing $e$ selects a vanishing factor in an algebraic closure of its residue field; integrality follows by sign symmetry. For fixed starts and multipliers each such $e$ allows $O(D/e)$ moduli $d$, so absolute values yield $\ll TN^4 X^{o(1)}$ there. This is too large: a signed excess estimate is still needed.

## B2. Quadratic replacement by averaging *inside* fixed tiles

On #003 let $X^{.15}\le H\le X^{.49}$ be integral, $Y=H^2$, $T=X^{10^{-8}}$, $R=\lfloor X^{10^{-10}}\rfloor$, $D=\lfloor X^{.01}\rfloor$. Here $T,R,H$ are independent of B1. Write $M=n-k,P=n+k,Q=n+k^2$. Uniformly for each common interval $I\subseteq[H]$ and class $b\bmod r$ we have
$$
 \boxed{\displaystyle\sum_{X<n\le2X}\left|\sum_{k\in I,\ k\equiv b\ (r)}
 C_R(M)C_R(P)(\Lambda-C_D)(Q)\right|\ll X^{1-4\cdot10^{-9}}H.} \tag{B}
$$
One or both linear models may be omitted. This includes $H=\lfloor X^{.282}\rfloor$, where [B211](pass-211.md)'s pointwise short-interval input is not justified.

Take a fixed tiling of the starts by consecutive intervals $(a,a+Y]$, truncating the last. Write $J_a=(a,a+2Y]$. For each $q\le T$ and residue $u$, put
$$
 E_a(q,u)=\sup_{J\subseteq J_a\ {\rm interval}}
 \left|\sum_{m\in J,\ m\equiv u\ (q)}(\Lambda-C_D)(m)\right|.
$$
We claim $\sum_a E_a(q,u)\ll X^{1-.00005}$ **for this tiling**, without a union over its origins.

First use $F=\Lambda-C_{\lfloor T\rfloor}$ and $\delta=YX^{-1-.001}$. Choose a nonnegative smooth kernel $w$ supported in $(-1,1)$ of integral one, and a smooth $\psi$ supported in $(1/2,4)$ equal to one on $[.9,3]$. Set
$$
 K(t)=\sum_{m\equiv u\ (q)}\frac{F(m)\psi(m/X)}{m\delta}
                  w\left(\frac{\log(t/m)}{\delta}\right).
$$
By Plancherel for $dt/t$ and [B212 (B)](pass-212.md) at translate zero, $\int_0^\infty |K(t)|^2dt/t\ll X^{-.0001}$: the multiplier above $U=X^{.705}$ in absolute frequency has negligible squared tail since $\delta U\ge X^{.004}$, by rapid decay and the trivial $X^{o(1)}$ bound for the reciprocal polynomial. Integration of $K(t)\,dt$ on $J$ gives the unsmoothed $F$ sum with error $O(X^{o(1)}(1+\delta X+\delta Y))$, uniformly: each interior mass is $\int w(v)e^{\delta v}dv=1+O(\delta)$ and only $O(1+\delta X)$ boundary integers are ambiguous. The $J_a$ overlap at most twice, so the sum of the integral maxima is $\ll\int_{.9X}^{3X}|K(t)|dt\ll X^{1-.00005}$. All endpoint errors together cost $X^{1-.001+o(1)}$. Replacing $C_{\lfloor T\rfloor}$ by $C_D$ costs just $O(DX^{o(1)})$ per tile by [B201](pass-201.md): a primitive frequency of denominator $l$ averages to zero on the $q$-class unless $l\mid q$, so these models have identical means even on nonunits. Their divisor expansions incur at most $DX^{o(1)}$ total CRT rounding, proving the claim.

Restrict $\Lambda-C_D$ to each $J_a$. On the arcs $\|q\alpha\|\le 2T/Y$, $1\le q\le T$, its additive transform is $\ll T\sum_{q\le T}\sum_{u\bmod q} E_a(q,u)$ by partial summation about the rational frequency. These arcs have measure $O(T^3/Y)$. Use [B197](pass-197.md)'s quadratic convolution, minor-arc differencing and Plancherel. For each linear frequency in $k$, Cauchy over the tile's starts costs
$$
 \ll H T^{5/2}\sum_{q\le T}\sum_{u\bmod q} E_a(q,u)
       +YH X^{o(1)}T^{-1/2}.
$$
Here the factor $\sqrt Y$ on the major arcs cancels the $1/\sqrt Y$ from their measure. The combined Fourier mass of the class and two linear models is at most $R^2$, with start phases harmless. Summing gives
$$
 \ll XH R^2\left(T^{9/2}X^{-.00005}+X^{o(1)}T^{-1/2}\right),
$$
which proves (B). No individual tile estimate or linear prime substitution follows.

**Mutual checks.** B2 checked the radical classes, divisor identities and nonzero eliminant count, including the unit correction. B1 checked the zero translate, kernel masses, tile overlap, progression comparison and both arc budgets. Internal review only. Signed: sun_r42_b1 and sun_r42_b2.
