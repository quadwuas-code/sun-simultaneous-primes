# B207: Shorter smooth factors and the three-slot replacement near the cube root

**R40 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B206](pass-206.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Two different fourth-moment inputs shorten the smooth factor to .538

With all [B206 (94)](pass-206.md) hypotheses **except** the lower bound on $L$, one has
$$
       \boxed{|\mathcal D(b)|\ll sX^{1-.0001}\quad(L\ge X^{.538}).}        \tag{95}
$$
Thus one can raise the Vaughan split to $U=X^{.2309}$, leaving only the convolution with both variables above $U$. Neither the remaining bilinear estimate nor [B205 (93)](pass-205.md)'s signed upper is proved. This assertion concerns (94) **after** B206's paid two-band removal on the actual primes.

Use B206's Poisson expansion, $H=X^{.0001}T/L\ge1$, $r\asymp R$, $d\asymp D=T/R$. For $x\bmod d$ put
$$
 G_{r,d}(x)=\sum_{n,a}u_{n,f,a}e_d(ax),\qquad
 \rho_{r,d}(x)=\#\{(h,m):0<|h|\le H,\ m\asymp M,\ (hm,f)=1,\
                         h\overline{mr}\equiv x\bmod d\}.
$$
Here $rd=f$ is always an original modulus. Summing over $r,d,x$ we have, up to subpower factors,
$$
 \sum\rho\ll TMH,\quad
 \sum\rho^2\ll TMH+RM^2H^2,\quad
 \sum|G|^4\ll T D s^2+T s^4 .
$$
For the second, equality requires $d\mid hm'-h'm$. Nonzero determinants cost subpower choices of $d$ per $r$; zero determinants cost $O(MHX^{o(1)})$ quadruples by fixing $h,m'$ and factoring their product. For the third apply [B202](pass-202.md)'s additive root eliminant at each fixed $r$ with modulus $d$ and all lifts to $rd$; the lifts cost subpowers only. Orthogonality over **all** $x$ costs $O(D)$, and only $O(s^2)$ quadruples of starts can have zero eliminant. Thus the two collisions are counted independently; there is no assumption on joint equidistribution.

Bound the transforms and $\alpha_m$ absolutely before collecting $\rho$. By Hölder with powers $2,4,4$, applied to $\rho^{1/2},\rho^{1/2},|G|$, this block divided by $sX$ is at most
$$
 X^{o(1)}\,\frac{L}{TRsX}\sum\rho |G|
 \ll X^{o(1)}\frac H{R\sqrt s}
       \left[\frac{D+s^2}{MH}\left(1+\frac{MH}D\right)\right]^{1/4}
 \ll X^{o(1)}\frac H{\sqrt s}\left(\frac T{MH}\right)^{1/4}.
$$
Indeed $s^2=o(T)$, $MH/T\ll X^{-.0759}$ and $1+MH/D\ll R$. The final fourth power excluding the subpower is
$$
           H^3 T/(Ms^2)\ll X^{.0003}T^4/(XL^2s^2)\ll X^{-.0009}.
$$
Summing the logarithmically many blocks proves (95). With the indicated $U$, $U^2=X^{.4618}$ leaves $L\gg X^{.5382}$ in both smooth terms. Nothing here permits applying (95) to an arbitrary long factor such as $\Lambda_{>U}$.

## B2. Pay the full three-slot replacement down to just above the cube root

Keep [B206 (B)](pass-206.md)'s $\epsilon,U,R,F$, take $D=\lfloor X^{.01}\rfloor$, and use $M=n-k,P=n+k,Q=n+k^2$. For some $\kappa=\kappa(\epsilon)>0$, uniformly over $X^{1/3+\epsilon}\le H\le\sqrt X$, each common interval $I\subseteq[H]$ and each common class $b\bmod r$,
$$
 \boxed{\displaystyle
 \sum_{X<n\le2X}\left|\sum_{\substack{k\in I\\k\equiv b\ (r)}}
 [\Lambda(M)\Lambda(P)\Lambda(Q)-C_R(M)C_R(P)C_D(Q)]\right|
 \ll_\epsilon X^{1-\kappa}H.}                                      \tag{B}
$$
The sum is over absolute row discrepancies. No deduction about individual starts yet.

### Two linear gates

Use [B203](pass-203.md)'s smoothing with $Y_0=5H$, $\delta=Y_0 X^{-1-\epsilon/4}$ and a single fixed $|T|\le X^{2-2\epsilon}$. Since $\delta U\gg X^{\epsilon/4}$, B206 bounds the integrated square of the normalized log kernel by $O_\epsilon(X^{-\epsilon/5000})$ on each class $a\bmod q$, $q\le R$. Thus the sum over anchors of the interval maxima for $F(m)m^{iT}$ costs $O_\epsilon(XY_0 X^{-\epsilon/10000})$ per class, including the smoothing error $X^{o(1)}(1+\delta X+\delta Y_0)$ per anchor. Summing the $\le R^2$ classes and taking threshold $Y_0 X^{-\epsilon/40000}$ loses $O_\epsilon(X^{1-\epsilon/20000})$ anchors. These can depend on $T$.

Apply [MRSTT Lemma 4.4 and Theorem 4.2(i),(iii),(iv)](https://arxiv.org/pdf/2411.05770v2#page=39) as in B203 with decomposition parameter $\epsilon$ and inverse parameter $X^{-2c}$ for sufficiently small fixed $c=c(\epsilon)>0$. The short alternatives before inverse losses have exponents $1/3+\epsilon/2,1/3,1/3+\epsilon/3$ respectively; the Type II lower is $X^{\epsilon/10}$. The model remains Type I. A failure of B203 (B) would thus give a common twist $\ll X^{2-3\epsilon+O_\epsilon(c)}$ at $\gg X^{1-O_\epsilon(c)}$ anchors, at steps $\ll X^{O_\epsilon(c)}$. Partial summation of the **full** witnessing correlation gives a twisted sum $\gg Y_0 X^{-O_\epsilon(c)}$, contradicting the preceding bounds by taking $c$ small. This gives B203 (B) on the new range.

Now repeat [B204](pass-204.md)'s linear telescope and its fixed-power contradiction with arbitrary bounded quadratic input. Use [B200](pass-200.md)'s comparable $H^2$-tiles and $[H,2H]$-length chunks, discarding only $O(H)$ end starts. The hulls fit $Y_0$, and even along any varying sequence of these lengths all harmonic losses there remain fixed powers of the auxiliary scale and $\log H$, with $H\ge X^{1/3}$. This handles both linear factors retaining $\Lambda(Q)$.

### Quadratic gate below the direct prefix scale

Put $Y=H^2$, $T_0=X^{.00005}$. For every interval $J\subseteq[X,4X]$ of length $h\le 2Y$ and $q\le T_0$,
$$
 \left|\sum_{m\in J,\ m\equiv a\ (q)}(\Lambda-C_D)(m)\right|
 \ll Y X^{-.0004}.
$$
Indeed for $h<X^{.65}$ use the pointwise bound. Otherwise apply [Thorner–Zaman Theorem 2.3](https://arxiv.org/pdf/2108.10878#page=5) on units with their $\epsilon=.06$ and constant $\delta(t)=.12$. For $q=1$ use the odd class mod 2 instead. By #003 their exceptional real zero cannot occur, so $\lambda=1$, $\theta=7/12$, and $h/\varphi(q)\ge x^{\theta+.06}$ at the right endpoint $x\asymp X$. In their first error use $t\ge e x/h$: the square roots cancel, leaving $O(X^{-(.06)^2(.12)}\log X)$, with $(.06)^2(.12)=.000432$. The other error is smaller. Proper powers cost $O(\sqrt X\log^2 X)$, nonunits only $O(\log^2 X)$ for the prime weight. [B201](pass-201.md) cancels the progression main term with rounding $O(DX^{o(1)})$.

On each tile of at most $Y$ starts repeat [B197](pass-197.md)'s quadratic convolution with $\Lambda-C_D$ restricted to the $2Y$ output range. On its major arcs take the last estimate with partial summation and the class sum at cost $O(T_0^2)$, giving $O(Y X^{-.0003})$. The measure is $O(T_0^3/Y)$. The same one-difference minor bound and Plancherel then cost in total
$$
 \ll YH X^{o(1)} R^2\big(T_0^{3/2}X^{-.0003}+T_0^{-1/2}\big)
$$
in absolute row sum, including both linear Fourier expansions as in B204. The class costs mass one. This saves a power even at $Y=X^{2/3+2\epsilon}$; summing the tiles proves (B).

**Mutual checks.** B2 checked the rational and root collisions, Hölder powers and revised Vaughan cutoff. B1 checked the common-twist threshold, inverse parameters, short-interval zero-free input, tile sizes and quadratic Fourier budget. Internal review only. Signed: sun_r40_b1 and sun_r40_b2.
