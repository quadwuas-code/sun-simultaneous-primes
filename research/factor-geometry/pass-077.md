# C077: Supply of rough candidates and a positive tapered projection on their outputs

**55/100 (+0).** We distinguish two assertions. First, a linear-prime estimate supplies rough quadratic candidates on rows passing a specified AP test; its failures are charged to the spacing of the actual mask. Second, **every** rough medium output has a positive projected prime weight, even with an exceptional real zero. The second assertion needs no AP test. Neither one forces the true quadratic prime weight to be positive on any specified candidate. We keep $k=0$ in the short mask $F_s^0$ throughout; the new window uses only positive $k$.

## C1. Candidate availability at level D, with the missing rows charged to local occupancy

Use [C076](pass-076.md)'s notation. For $z=D$ or $R$ set
$$
 S_z(n)=\sum_k W_2(k)\Theta(P)1_{p\mid Q\ \Rightarrow\ p>z},
 \quad I_2=\int_{\sqrt{2X}}^{\sqrt{5X/2}} W_2(t)\,dt\asymp H,
$$
where $p$ denotes a prime. For uniform $t\bmod p$ subject to $p\nmid n+t$ let $g_n(p)$ be the probability $p\mid n+t^2$; write $G_z(n)=\prod_{p\le z}(1-g_n(p))$. We show simultaneously
$$
 .99 I_2 G_z(n)\le S_z(n)\le 1.01 I_2 G_z(n),\qquad G_z(n)\gg L^{-2},                 \tag{2}
$$
outside a single **linear AP** set. There are no additional CRT or quadratic-zero exclusions. For every $E\subseteq F_s^0$ the number outside (2) in $E$ is
$$
 \ll \min\big\{|E|,\ X^{.49999002}\sup_u |E\cap[u,u+r]|\big\},
 \qquad r=\lfloor H X^{-2\cdot10^{-9}}\rfloor.                                      \tag{3}
$$
This can be relative on a spread-out sparse mask, **not** on an arbitrary singleton. In particular (2) simultaneously handles zero linear mass and total rough-filter rejection wherever it holds.

**Linear input.** Take $D'=D^{300}=X^{9\cdot10^{-11}}$, $b'=10^{-9}$. Use the explicit formula, joint bounds and discarded-wave proof in [C066](pass-066.md), [C067](pass-067.md) (3) and [C068](pass-068.md) (A), now at moduli $\le D'$ and on the medium interval. The length is still $O(H)$; replace $300\sigma$ by $9\cdot10^{-11}$ throughout the linear estimates. In particular the two Mellin exponents remain below $-.00004$ and $-.00003$, $99\log D'/L<.94$, and C068's two discarded-wave exponents remain above $10^{-5}$ (the second count exponent $.035+.95A+(\log D')/(2L)$ stays below $1.90A$ for $A>.05$). No change of quadratic list is needed for this step. The same prefix grid of mesh $HX^{-2b'}$ and threshold $C H X^{-b'}$ costs
$$
 O(X^{1-10^{-5}+4b'}(D')^2)=O(X^{1-.00000999})
$$
starts for all target prime residues and prefixes.

Call a row bad if some discrepancy exceeds **twice** this threshold. Retain its prime residue and prefix, translating the entire interval. A shift by at most $r$ changes the discrepancy by $O((1+r)L^8)$: the prime sum changes at the endpoints, as does the integral after changing to the prime variable, by the joint wave bound. This is $o(H X^{-b'})$. Each bad row in $E$ therefore charges $\gg r$ of the preceding exceptions inside the shell; any exception is charged by at most $2\sup_u |E\cap[u,u+r]|$ rows. This gives (3) once (2) is proved for good rows.

**Pointwise sieve inequalities.** Write $g=g_n$, extended multiplicatively to squarefree indices. We have $g(2)=0$, $g(3)\le1/2$ (for two roots one is deleted), $g(p)\le 2/(p-1)\le1/2$ for $p\ge5$. The elementary estimates
$$
 \sum_{p\le y}\frac{\log p}p\le2\log y,\qquad
 \sum_{p\le y}\frac1p\le\log(1+\log y)+2
$$
follow by counting prime multiples in $\lfloor y\rfloor!$ and comparing to $\log\zeta(1+1/\log y)$, using $1-p^{-1/\log y}\le\log p/\log y$. Hence $G_z\gg L^{-2}$ and $\prod_{p\le z}(1+g(p))\ll L^2$ by $\sum_p g(p)^2=O(1)$.

In each nonempty block $z^{2^{-i-1}}<p\le z^{2^{-i}}$, $i\ge0$, truncate inclusion-exclusion for $p\mid Q$ at even order $m_i=110+2i$, obtaining $U_i$. Write $J_i$ for the elementary symmetric sum of order $m_i+1$ in those indicators. If $A_i$ denotes exact block survival, then $0\le A_i\le U_i$ and $U_i-A_i\le J_i$ by the alternating binomial identity. Thus
$$
 \Lambda^+=\prod_i U_i,\qquad
 \Lambda^-=\Lambda^+-\sum_i J_i\prod_{j\ne i}U_j
$$
bracket the exact survival indicator by telescoping. Both have expansions $\sum_{d\mid Q}\lambda_d^\pm$ with squarefree $d\le z^{\sum_i (111+2i)2^{-i}}=z^{226}\le D'$ and $|\lambda_d^\pm|\le1$ by disjoint block degrees.

Now take the product probability measure on the unit classes $n+t\bmod p$ over $p\le z$. Each block satisfies $\sum g(p)\le12$ by $g(p)\le3/p$ and the first elementary estimate. Therefore
$$
 \frac{\mathbb E J_i}{\mathbb E A_i}
 \le e^{24}\frac{12^{m_i+1}}{(m_i+1)!},\qquad
 \sum_i\frac{\mathbb E J_i}{\mathbb E A_i}<10^{-8}.
$$
The last bound follows already from $m!\ge(m/e)^m$ and the ratio between successive terms. Independence gives $\mathbb E|\Lambda^\pm-\prod_i A_i|\le10^{-6}G_z$, so also $\mathbb E|\Lambda^\pm|\le(1+10^{-6})G_z$. We use this **absolute difference** for the possible small exceptional wave, not an assumption of unbiased prime residues.

**Transfer to the true linear primes.** For a good $n$, insert each polynomial in the sum defining $S_z$ and use (3) of C067 with partial summation for the smooth weight. The total error is $\ll H X^{-b'}(D')^2=o(HL^{-2})$ even counting every residue for every modulus. Nonunit prime classes are empty. The constant main term is $I_2\mathbb E\Lambda^\pm$. A primitive linear wave of conductor $j$ enters only at $j\mid d$, with coefficient in the model
$$
 \sum_{j\mid d}\lambda_d^\pm\,
 \mathbb E[1_{d\mid Q}\bar\chi(n+t)].
$$
For a squarefree $j$ supported at $p\le z$ this is exactly $\mathbb E[\Lambda^\pm\bar\chi(n+t)]$, by vanishing on a missing prime; otherwise it is zero. Its integral factor has modulus at most $I_2 X^{-a_\rho}$.

* For $j>L^{100}$, the absolute coefficient is at most $g(j)\prod_{p\le z}(1+g(p))\ll j^{-1/2}L^2$ in the nonzero case, since $2/(p-1)\le p^{-1/2}$ for $p\ge7$. The joint $O(L^8)$ wave budget makes this contribution $o(I_2G_z)$.
* For $j\le L^{100}$ use C068's small-conductor argument: the total weighted mass is $o(1)$ except possibly one real primitive wave with $j>L$. For this last wave the coefficient differs by at most $10^{-6}G_z$ from the exact survival coefficient. Dividing that exact coefficient by $G_z$ gives a product of character averages on legal units. Each nonprincipal local factor is $O(1/p)$ by deleting at most two classes from a balanced sum, hence their product is $O(j^{-1/2})$. This excludes no row.

Combining the two sieve inequalities proves (2). In particular $S_D\le S_R$ and $S_D\gg S_R$ on these good rows, since $\sum_{R<p\le D}g(p)\ll1$ by the log-weighted estimate and $D=R^3$. This is a supply of **candidates**, not primality of their quadratic outputs. If the actual failures cluster inside the linear AP exceptions, even (3) can still charge the entire mask.

## C2. A floor for the actual tapered prime projection on every rough output

Here the estimate is pointwise on the **output**, with no regularity requirement on its originating row. Let $A_D(x)$ indicate that no prime $\le D$ divides $x$, and put $g(x)=v_2(x/X)\Theta(x)$ with $0\le v_2\le1$ as in [C076](pass-076.md). Write $\Pi_D$ for the **tapered multiplier**, not an orthogonal projection, of [C073](pass-073.md) with all reduced rational centers $q\le D$, width $D/X$ and inner half-width $D/(2X)$. Choose its smooth taper $\omega$ so $\|\widehat\omega\|_1\le3$: convolve the indicator of $[-3/4,3/4]$ with the uniform probability density on $[-1/8,1/8]$ and an even smooth probability density supported inside $(-1/8,1/8)$. Plancherel and Cauchy on the first two transforms give $\sqrt{6}$. Then, uniformly for $3X<x\le4.5X$ with $A_D(x)=1$,
$$
 \boxed{\quad \log L\ll (\Pi_D g)(x)\ll \log D,\qquad L=\log X.\quad}                  \tag{4}
$$
The lower bound improves to $\gg\log D$ except possibly on a suppressed quadratic sign. This does not bound $\Theta(x)$ from below.

**Coefficient deficit.** Set $a(d)=\mu^2(d)/\varphi(d)$, $C(y)=\sum_{d\le y}a(d)$ and
$$
 C_w(D)=\frac w{\varphi(w)}\sum_{\substack{r\le D/w\\(r,w)=1}}a(r),\qquad 1\le w\le D.
$$
By $w/\varphi(w)=\sum_{h\mid w}a(h)$ and the unique decomposition of squarefree $d=hr$ into its factors on and off $w$, this is exactly the part of $C(D)$ with $r\le D/w$. In particular $0\le C_w(D)\le C(D)$ and
$$
 C(D)-C_w(D)=(1+o(1))\log w\qquad(w\to\infty,\ D\ge w) .                         \tag{5}
$$
To see the size, $C(y)=\log y+O(1)$ uniformly for $y\ge1$: factor the Dirichlet series as
$\zeta(1+s)\prod_p(1+(p^{-s}-p^{-2s})/(p(p-1)))$.
The second factor has coefficients absolutely summable with a logarithmic moment and value one at zero; convolve with the harmonic sum. All $d\le D/w$ are included in $C_w(D)$, and the excess is at most
$$
 \sum_{h\mid w} a(h)\sum_{D/(wh)<r\le D/w}a(r)
 \ll \frac w{\varphi(w)}\left(1+\sum_{p\mid w}\frac{\log p}{p}\right)
 \ll (1+\log\log(3w))^2.
$$
Use the same harmonic estimate even if the lower endpoint is below one, then expand the squarefree divisor product with one marked prime. The last estimate follows from the elementary Mertens bounds up to $\log(3w)$; for larger prime divisors $\sum\log p/p\le\log w/\log(3w)$ and $\sum1/p=O(1)$. Subtraction proves (5).

**Projection formula and zero budget.** [C073](pass-073.md)'s projected-primes calculation with $v_2$ on the enlarged fixed support applies verbatim: the error integrated over the arcs is $O(D^{-5}L^2)$, since $D^{10}=X^{3\cdot10^{-12}}$ is the common height and $D^{3}/X$ bounds the total measure up to a constant. At a rough output $c_r(x)=\mu(r)$ for $r\le D$. The primitive coefficient for a wave of conductor $w\le D$ after summing **all** numerators and moduli is therefore precisely $\bar\chi(x)C_w(D)$, not $C(D)\bar\chi(x)$. Explicitly
$$
 (\Pi_Dg)(x)=C(D)I_1(x)
 -\sum_{\chi,\rho} C_{w_\chi}(D)\bar\chi(x)I_\rho(x)+O(D^{-5}L^2),
\quad
 I_\rho(x)=\int J(x-y)v_2(y/X)y^{\rho-1}\,dy ,
$$
with $J(z)=(D/X)\widehat\omega(-Dz/X)$, $w_\chi\le D$, $|\Im\rho|\le D^{10}$ and $a_\rho=1-\Re\rho<.00004$. We have $|I_\rho|\le 3X^{-a_\rho}$ and, for real $\rho$ in this range including $1$, $I_\rho=x^{\rho-1}+O(D^{-1})$ by the first absolute moment and $\int J=1$.

For clarity, the repulsion estimate must be renewed at $F=D^{10}=X^\tau$, $\tau=3\cdot10^{-12}$, not taken from the smaller quadratic list. Enlarge conductors to $F$ **only in the bound**. [McCurley's region and Benli–Goel–Twiss–Zaman, Corollary 1.1](https://arxiv.org/pdf/2410.06082v3#page=1) with the common modulus $400001[w_1,w_2]\le400001F^2$ as in [C066](pass-066.md) give at most one occurrence with $a_\rho<1/(50\log F)$, simple real quadratic if present. Set $\eta=1-X^{\beta-1}$ for this occurrence, else $\eta=1$. On the rest take $a_*=1/(50\log F)$ if $\eta\ge1/2$ and $a_*=\log(1/(704\tau\eta))/(22\log F)$ otherwise: the latter follows since $(1-\beta)L\le2\eta$ and $10\log(400001F^2)+\log F+107\le22\log F$ eventually. The [Thorner–Zaman Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2) count and [C068](pass-068.md)'s $1/L$ bins bound remaining mass by $10^{90}\exp(-a_*L/2)<10^{-4}\eta$ in either case. These are estimates for the enlarged family, not a claim that an outlier exists.

Thus all remaining waves cost at most $.0003\eta C(D)$. An outlier of conductor $w>D$ is absent from the formula. If it occurs in the formula, the lower bound even in the worst sign is
$$
 .9997\eta C(D)+(1-\eta)(C(D)-C_w(D))-O(C(D)/D+D^{-5}L^2).
$$
For $w\le L$, [Bennett–Martin–O'Bryant–Rechnitzer, Proposition 1.11](https://arxiv.org/pdf/1802.00085#page=9) gives $1-\beta\ge40/(\sqrt w\log^2 w)$, so $\eta=1-o(1)$. For $w>L$ use (5). The upper bound is immediate, proving (4). In particular the floor does not inherit the potential power loss of $B_*$ in C076. It comes from the **missing denominator mass** in the exceptional coefficient, not a stronger zero-free region.

**Exact signed obligation.** For $E\subseteq F_s^0$ let $R_E^D$ deposit $W_2(k)\Theta(P)A_D(Q)$, $S_E=\|R_E^D\|_1$, and $M_E^\Pi=\langle R_E^D,\Pi_Dg\rangle$. Then
$$
 (\log L) S_E\ll M_E^\Pi\ll(\log D) S_E,\qquad
 \sum_{n\in E}T_2(n)=M_E^\Pi+\langle R_E^D,(1-\Pi_D)g\rangle .
$$
This uses that $D$-roughness never removes a genuine pair. A zero row with $S_E>0$ on a singleton forces exact adverse equality in the exterior. Erasing one genuine quadratic flag while keeping $E$ fixed changes $M_E^\Pi$ by $O(S_E L D^3/X)$, but the full sum by $-R_E^D(Q_0)\log Q_0$. Thus, unlike a fixed model, the projected model does move under erasure, but only by $o(M_E^\Pi)$ on the original positive-mass mask. This does not pay the exterior pairing or a row with $S_E=0$.

**Mutual checks.** C2 checked the enlarged linear level, occupancy exponents, signed block-sieve errors and small-conductor exception in C1. C1 checked the common-numerator inversion, conductor deficit including nonsquarefree conductors, enlarged repulsion budget, smoothing and erasure in C2. Both approve the separate scopes.
