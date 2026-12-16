# B218: Root energy and actual three-prime hits below exponent .282

**R42 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B217](pass-217.md). Where indicated use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Half-power conductor deletion in the unit fourth moment

In [B216](pass-216.md)'s exact unit moment let $F(y)=\sum_i c_i e_d(z_i y)$ on units, and $\Pi_{r,d}$ be multiplicative Fourier projection onto any subset of the following union, chosen separately per modulus and $v$:

* all characters modulo $d$ of conductor $\le X^{.500}$;
* any list of at most $X^{.257}$ further characters.

Then classically
$$
 \boxed{\displaystyle\sum_{r,d}\sum_y^*|\Pi_{r,d}F(y)|^4
          \ll TD(sH)^2 X^{.1045}.}                                  \tag{106}
$$
Thus it suffices by the fourth-norm triangle inequality to bound the residual projection. This is on the original fourth moment **without** inserting B217's cuts. It never adjoins $y=0$.

For each character write
$$
 A_\chi=\sum_{n,a}u_{n,f,a}\chi(a),\qquad
 B_\chi=\sum_{0<|h|\le H,\ (h,f)=1} e(-hLv/f)\chi(h).
$$
The coefficient of $\chi(y)$ is $\tau_d(\bar\chi)A_\chi B_\chi/\varphi(d)$ by changing the unit variable. As $d$ is squarefree, the Gauss sum has modulus $\sqrt c$ for conductor $c$: at an unramified prime the local Ramanujan sum has modulus one, elsewhere use the primitive Gauss identity.

With normalized measure on units the fourth moment of a projection on a set $J$ with $c\le C$ is bounded by
$$
 X^{o(1)}\frac{C^2}{D^4}\left(\sum_{\chi\bmod d}|A_\chi|^4\right)
                          \left(\sum_{\chi\in J}|B_\chi|^2\right)^2 .
$$
Indeed, expand its fourth power by character orthogonality. For four copies of the absolute coefficients $a_\chi$, Hölder on the product constraint with four exponents equal to four, each factor omitting one label and taking power $4/3$ of the other three coefficients, gives $(\sum_J a_\chi^{4/3})^3$. Apply Hölder once more to $A,B$. As in [B205](pass-205.md),
$$
 \sum_{r,d}\sum_{\chi\bmod d}|A_\chi|^4
        \ll X^{o(1)}TDs^2(1+s^2/D).
$$
Use the product eliminant modulo $d$ at fixed $r$ with subpower lifts to $rd$; no projected isolation is needed.

For the first set take $C=X^{.500}$. For each $c\mid d$ up to $C$, enlarge to all characters modulo $c$ on the original frequencies coprime to $f$. By orthogonality the squared $B$ sum is $\ll H(c+H)$, so the first projection's fourth moment divided by $TD(sH)^2$ is
$$
 \ll X^{o(1)} C^4 D^{-3}(1+s^2/D)\ll X^{.1044+o(1)},
$$
using $D\gg X^{.6403}$. For the arbitrary list take $C\ll D$. Orthogonality on products of four signed frequencies, grouping by their nonzero integer product and using the divisor bound, gives $\sum_{\chi\bmod d}|B_\chi|^8\ll X^{o(1)}(D H^4+H^8)$. Thus the corresponding relative cost by Hölder is
$$
 \ll X^{.3855+o(1)}D^{-1}(1+s^2/D)(\sqrt D+H^2)
 \ll X^{.1034+o(1)}.
$$
Indeed $H^2/D\ll X^{-.2887}$ and $s^2H^2/D^2\ll X^{.6656+.0002+.052-1}$. This proves (106), not the bound on the high-conductor bulk.

## B2. Actual triples from $.2809$ and both actual pair laws from $.202$

Assume #003. Use [B214](pass-214.md)'s $N_\pm,N_3,S_\pm,S_3$, $R=\lfloor X^{10^{-10}}\rfloor$, $D=\lfloor X^{.01}\rfloor$. For some fixed $\xi>0$ off $O(X^{1-\xi})$ starts $X<n\le2X$, **simultaneously** for every integer $H$ in the stated range, every interval $I\subseteq[H]$ and every class $b\bmod r$, $1\le r\le X^\xi$, legal for the product on the line in question,
$$
 \boxed{\begin{aligned}
 N_\pm&=\frac{|I|S_\pm(n;r)}{r(\log n)^2}+O(HX^{-3\xi})
                  &&(\lfloor X^{.202}\rfloor\le H\le X^{.49}),\\
 N_3&\ge .005L_0 &&(\lfloor X^{.2809}\rfloor\le H\le X^{.49}),\\
 N_3&\ge .015L_0 &&(\lfloor X^{.282}\rfloor\le H\le X^{.49}),
 \end{aligned}} \tag{B}
$$
where $L_0=|I|S_3(n;r)/(r(\log n)^3)$ and the last two lines require $|I|\ge H X^{-\xi/2}$. They hold even deleting $k=1$. The first line has genuine Sun pairs at sign $+$; the last two count triples at **one common offset per hit**. In particular the [Council 215](handoff-215.md) B2 test is met, not an all-start or triple asymptotic result.

### Single twist and short companion

For any of the three lower exponents $h$ in (B) take $H\ge\lfloor X^h\rfloor$ up to $X^{.49}$, $Y_0=5H$, and either discrepancy $F$ of [B217](pass-217.md). Uniformly for each **one** $|T|\le X^{2.40}$ the interval/class maximum of [B213](pass-213.md) for $F(m)m^{iT}$ is $\ll Y_0 X^{-.00001}$ off $O(X^{1-.00003})$ integer anchors. Indeed [B203](pass-203.md)'s smoothing now takes $\delta=Y_0 X^{-1-.0004}$ with $\delta X^{.799}\gg X^{.0006}$; B217 gives the same integrated square, and the $R^2$ class loss fits. No union over twists is used.

Thus B213 (B) holds for this $F$ against companions $G=\alpha*\beta$ of Type I or II as there but with upper cutoff $X^{h-.00004}$ and Type II lower cutoff $X^{.00002}$, for common $r\le X^{10^{-10}/4}$. Here are the parameters behind this reuse. If B213 (B1) fails with sufficiently small fixed $c>0$, on at least $X^{1-c}$ witnessing anchors both transforms are at least $Y_0X^{-2c}$ by the subpower bounds. Apply [MRSTT Theorem 4.2(i),(iii)](https://arxiv.org/pdf/2411.05770v2#page=39) **only to the companion**, degree two, parameter $X^{-2c}$, lower exponent $.00002$ when needed, with coefficients cut as in B213. The upper length times $X^{O(c)}$ is $o(Y_0)$ and
$$
             (X/Y_0)^3 X^{O(c)}\ll X^{2.394+O(c)}\le X^{2.40}.
$$
So on $\gg X^{1-O(c)}$ of these anchors one common twist makes the shared phase of bounded variation $O(X^{O(c)})$ along some step $\ll X^{O(c)}$ per anchor (zero twist for Type I). After adjoining $r$ the step is $\le R$. The slow modulation adds $O(X^{.000001})$ in variation. Taking $c$ small also against the preceding single-twist gains contradicts the large discrepancy transform. The rest of B213 uses only that paired Fourier bound: freeze the cutoff in $O(X^{c/4})$ pieces per chunk before taking matched transforms, use the [B204](pass-204.md) padded-tile upgrade, and impose the interval by the same Fejer approximation. The end cost $O(H^2)$ starts saves a power uniformly. This yields a summed absolute row error $\ll X^{1-\kappa}H$ for some fixed $\kappa>0$, keeping $\Lambda(Q)$ by absorbing logs.

### Use one rough population and one retained set

For the first line choose $G=1$; for the last two take respectively $\lambda=.2808,.2815$ and $z=X^\lambda$. The rough $W$ of B217 fits as companion by [B214 (B1)](pass-214.md)'s stopped inclusion-exclusion with $D_0=X^{.00002}$: the ascending first crossing ends at most at $D_0 z\le X^{h-.00004}$. Its prime-factor comparison costs logarithmic Fourier mass as there. Also $C_R$ fits Type I. Thus [B215](pass-215.md)'s population with prime $Q$ and both linear slots rough, and its two subpopulations requiring one specified linear prime, admit the replacements by $A C_R$ on rough slots and $C_R$ on prime slots. Replace the prime first in each subpopulation, then freeze $A$ factors at $n$ with $O(H/X)$ error per factor. For the population without a specified linear prime either order works. Only now use [B216](pass-216.md) on the quadratic. This also applies to the two actual pairs with one linear model.

Complete the models by [B205](pass-205.md) and B214, with CRT rounding $O(R^2 D X^{o(1)})$ and conditional mean tail $\ll R^{-1/3}X^{o(1)}+X^{-.0007}$. Choose $0<\xi<\min(\kappa/30,10^{-13})$. For each $h$ use [B208](pass-208.md)'s doubling list starting at $\lfloor X^h\rfloor$ capped at $\lfloor X^{.49}\rfloor$, with grid spacing $\lfloor HX^{-4\xi}\rfloor$ and both ends. Markov at $H X^{-3\xi}$ on $O(X^{10\xi})$ tests per listed scale, then moving endpoints at subpower cost per offset and using the next larger scale, gives all errors simultaneously. Remove $O(X^{.99}\log X)$ starts meeting any proper prime power at the largest scale. The logarithmic weights differ from the appropriate power of $\log n$ relatively by $O(X^{-.02})$. Therefore the first line follows, and on each triple test the common population is $A(n)^2 L_0$ and each subpopulation $A(n)L_0$, up to $O(HX^{-3\xi})$. Their intersection satisfies
$$
 (1-\beta(n)^2)L_0-O(HX^{-3\xi})\le N_3\le(1+\beta(n))L_0+O(HX^{-3\xi}).
$$

### A tighter triangular integral

For $a=\log z/\log n=\lambda+O(1/\log X)$ let $d=1-3a$. With $(t_1,t_2,t_3)$ uniform on the unit simplex, $w=\prod_i(a+d t_i)$ lies between $m=a^2(1-2a)$ and $M_*=1/27$ by B215 and AM-GM. Direct integration gives
$$
 E w=a^3+a^2d+ad^2/4+d^3/60,\qquad
 \beta(n)\le \log((1-a)/a)+\frac{d^2}{12}\frac{m+M_*-Ew}{m M_*},
$$
using the secant upper bound for $1/w$. At $a=.2808,.2815$ the right sides are respectively below $.997451,.992451$: set $x=1-2a$ and sum $2\sum_{i=0}^{12} x^{2i+1}/(2i+1)$ with remainder at most $2x^{27}/(27(1-x^2))$ for the logarithm. The strict limits give $1-\beta(n)^2>.00508,.01503$ respectively for large $X$. The power errors and one deleted offset are $o(L_0)$ by [B198](pass-198.md), giving the two lower bounds.

**Mutual checks.** B2 checked the Gauss coefficient on units, projection inequality, root and frequency moments and both deletion exponents. B1 checked the inverse hypotheses, common twist, tile upgrade, grid costs, rough margins and both triangular bounds. Internal review only. Signed: sun_r42_b1 and sun_r42_b2.
