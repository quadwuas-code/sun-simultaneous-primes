# B217: Dispersed exact coincidences and larger translated boxes

**R42 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B216](pass-216.md). Where indicated use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. The unpaid exact coincidences need four dispersed slopes

In [B216 (104)](pass-216.md) keep the unit correction, coefficients and same $v$. From the circled sum we may omit all tuples for which the **rank distance** in the sorted $S$ of any two starts is at most $X^{.060}$, including repetitions. The total absolute cost is
$$
 \ll T N^2 sH^2 X^{.060+o(1)}\ll TD N^2 X^{.1042+o(1)},
$$
by B216's nonzero eliminant with $O(s^3X^{.060}H^4)$ choices, since $H^2/D\ll X^{.0002}TR/L^2\ll X^{-.2887}$. This omission is in the **excess**, with its subtraction retained.

The remaining error from the exact coincidences of (104) can be replaced by
$$
             \ll TD X^{o(1)}\left(N^2 X^{.1049}+\sum_q E_q\right),       \tag{105}
$$
where only $s_q>X^{.252}$ occur. Write $U=\sqrt{X/q}$. Here $E_q$ counts the ordinary integer equalities
$$
 h_1(x_1,x_1^2)+h_2(x_2,x_2^2)=h_3(x_3,x_3^2)+h_4(x_4,x_4^2)
$$
with **all** $0<h_i\le H$, $x_i>0$, $q x_i^2\in S$, subject to
$$
 \begin{aligned}
 h_i&>X^{.104},\qquad |h_i-h_j|>X^{.104},\qquad (h_i,h_j)<X^{.082}\quad(i\ne j),\\
 |x_i-x_j|&>U X^{-.0402} &&\text{on the same side,}\\
 |x_i-x_j|&>U X^{-.081}  &&\text{on opposite sides.}
 \end{aligned}
$$
Thus even a large single kernel contributes acceptably to this error if its starts lie in any interval of length $X^{.9598}$. This does not assume such localization in the actual $S$.

### Symmetrize only the exact coincidence count

B216 already pays the two-kernel case and the stated small kernels. For one remaining kernel, the four possible sign choices per label give reflections in the coordinate axes of the positive list $h(x,x^2)$. For any specified choices count zero sums by orthogonality on $(\mathbb R/\mathbb Z)^2$ and apply Hölder with powers four to the four transforms. Reflection preserves each fourth norm, so this is bounded by the positive-list energy before restrictions. This step counts the discarded exact coincidences in absolute value; it does **not** reflect the circled sum.

The four multipliers can now be restricted as stated. For example, after fixing two labels including $h_i$, the number of choices of $h_j$ violating any of the tests against $h_i$ or the size cutoff is $O(X^{.104}+H X^{-.082+o(1)})$, by summing over divisors of $h_i$. B216's divisor argument then gives subpower completions unless the target vector is zero, in which case two cancelling pairs cost $O((s_qH)^2)$ in all.

### Use the integer variance and its sign

Fix the two labels complementary to the pair under test. The unknowns obey $h x+k y=C$, $h x^2+k y^2=A$ with signs absorbed in $h,k$. Put $j=h+k$. Since $(h_i)$ on the positive list are separated, $j\ne0$ even on opposite sides. Then
$$
                   jA-C^2=h k(x-y)^2 .
$$
For $x=y$ the single repeated-slope pair has $O(s_q H^2)$ choices, the target is nonzero and B216 gives $O(H X^{o(1)})$ completions. Summing this cost over $q$ is acceptable since $H\ll s$. Otherwise for any fixed $j$ the nonzero right side has subpower factorizations, and $h,k,x-y,C$ fix $x,y$.

On the same side $|A|\ge |j|U^2$ and $|hk|\le H|j|$. Thus if $|x-y|\le U X^{-.0402}$, $j$ lies within $HX^{-.0804}$ of $C^2/A$. On opposite sides put $\delta=X^{-.081}$. For $|x-y|\le U\delta$ either $|j|\le 10H\delta$, or $A=jx^2+k(y^2-x^2)$ has $|A|\gg |j|U^2$ and $|j-C^2/A|\ll H\delta$. Either way there are $O(1+H\delta)$ choices on opposite sides. As $H\ll X^{.1852}$, the largest list costs $O(X^{.1048})$ per fixed complementary pair. These bounds imply (105), but do not yet control either the dispersed energy or the remaining modular excess.

## B2. A ratio split reaches translated boxes of width $X^{.799}$

On #003 let $U=X^{.799}$ and take $R$ from [B216](pass-216.md). Use either $F=\Lambda-C_R$ or
$$
 F=W-A C_R,\qquad W(m)=(\log m)1_{P^-(m)>z},\quad
 z=X^\lambda,\quad .251\le\lambda\le.330,\quad A=1+\beta_2+\beta_3
$$
with [B215](pass-215.md)'s integrals at this $z$. Uniformly for $q\le R$, $a\bmod q$, $|T|\le X^{2.40}$ and fixed smooth $\psi$ compactly supported in $(1/2,4)$,
$$
 \boxed{\displaystyle
 \int_{T-U}^{T+U}\left|\sum_{m\equiv a\ (q)}
     \psi(m/X)F(m)m^{-1-iu}\right|^2du\ll_\psi X^{-.0001}.} \tag{B}
$$

**Inputs.** Use [B212](pass-212.md)'s six-factor decomposition and [B215](pass-215.md)'s ordered prime tuples. The latter still suffice since $z^4>4X$. Repeated-prime exceptions cost $\ll (U+X)X^{-2+o(1)}(\sqrt X\log X+X/z)$ in integrated square. For $|u|\le X^{.005}$ apply the same prefix arguments: the tuple replacement error before $q^3$ losses saves $.1\lambda\ge .0251$ in the exponent, so each discrepancy has normalized bound $X^{-.025+o(1)}(1+|u|)$. Separate smooth product weights above this range with extra shift $\le X^{.002}$ up to negligible tails.

For $.5 X^{.005}\le |v|\le 3X^{2.40}$ every individual reciprocal factor at scale $K\ge X^{.001}$ in one class has bound
$$
                      X^{o(1)}(K^{-.119}+1/|v|).
$$
Indeed in [B202](pass-202.md) use disks of radii $1.124,1.122,1.119$ in place of $1.11,1.105,1.09$. Their left edges lie strictly to the right of $7/8$. This gives the same subpower bounds on the pole-removed function and reciprocal through $.881$, and logarithmic derivative bound there by Cauchy. Shift Perron to $.881$ for $1,\log,\mu$ and also prime factors as in B215. Height $X^5$ still suffices, and extracting class gcd $g$ keeps the factor $1/g$ as in B212.

**Small factors.** If a factor $P$ has length $M=X^\mu$, $.001\le\mu\le.25$, let $B$ be the product of all others, of length $N\asymp X/M$. Up to $|v|\le X^{.13}$ the ordinary mean square on $B$ costs a subpower, and $P$ saves at least $.000119$ in norm up to subpowers. Above this range the integrated square of $P B$ is
$$
 \ll X^{o(1)} M^{-.238}(1+U/N)\ll X^{-.000238+o(1)},
$$
since $.238\mu-(.799-1+\mu)_+\ge .000238$. We allow the ordinary mean square to lose a power here.

**Two or more large factors.** In the absence of such a small factor let $P$ be the smallest factor above $X^{.25}$, with $M=X^\mu$, and again call its cofactor $B$; $.25<\mu\le .5+o(1)$. Put $L=1+U/M^2$. On $|B|\le X^{-.0001}L^{-1/2}|P|$ the integrated square of $P B$ costs $X^{-.0002+o(1)}$ by the ordinary fourth moment of $P$. On the complement divide into bands $W_0\le |B|<2W_0$ down to $X^{-1}$, paying the rest trivially. By [Guth-Maynard Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1), as in B212, each band has measure
$$
 \ll X^{o(1)}\big(W_0^{-2}+(N^{-.4}+U N^{-1.6})W_0^{-4}\big).
$$
For the first term use $|P|\ll X^{-.004}$; for the others use $|P|\le 2X^{.0001}\sqrt L W_0$. Thus the band costs
$$
 \ll X^{o(1)}\big(X^{-.008}+X^{.0002}L(N^{-.4}+U N^{-1.6})\big)
 \ll X^{-.0008+o(1)}
$$
because $\min(.4(1-\mu),1.6(1-\mu)-.799)-(.799-2\mu)_+\ge.001-o(1)$ by the two endpoints and concavity. **The ratio split lets the two large-value terms use different caps.**

**Lone smooth factor.** It is still of length $N\gg X^{.995}$, and we include the models by divisor expansion as there. In B212's differenced calculation the first derivative range starts at $X^{.005}/2$, the tiny shifts cost $X^{-.02+o(1)}$, and on $NX^{-.02}/U<|h|\ll N/U$, $X^{.95}/2\le|V_0|\le4X^{2.40}$ we have
$$
 \sqrt{|V_0 h|/N^3}+\sqrt{N/|V_0h|}\ll X^{-.06}.
$$
Restoring class or divisor losses of at most $R^{12}X^{o(1)}$ in integrated square proves (B). This is still a single-translate estimate, not an assertion for a different twist on each start.

**Mutual checks.** B2 checked the rank omission, reflections, variance identity and all slope and multiplier cases. B1 checked the ordered-prime ranges, contour shift, Guth–Maynard input, both ratio budgets and differenced curvature. Internal review only. Signed: sun_r42_b1 and sun_r42_b2.
