# B232: Character menus on differences and shorter padded anchors

**R45 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B231](pass-231.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Delete large moving character lists from the signed inverse differences

Keep [handoff 230 (H)](handoff-230.md) and [B231](pass-231.md). After dropping its large gcd slices, fix any remaining $g\mid d$, $c=d/g$, and view
$$
             A_g(y)=C_{r,d}(gy),\qquad y\in(\mathbb Z/c)^* .
$$
Let $P_J$ be the multiplicative character projection on this group, taking an arbitrary list per $r,d,g$ of size
$$
           |J|\le c X^{-.0407} R^8/(1+X^{.01632}/(Rg)).
$$
Then classically
$$
 \boxed{\displaystyle\sum_{r,d,g}\sum_{gy\in\Omega_{r,d}}
       |P_J A_g(y)|^2\ll (T/D)(sB)^2 R^4 X^{.68511}.}                 \tag{122}
$$
In particular even for prime $d$, any $\lfloor d X^{-.0571}R^8\rfloor$ characters may be removed. This projects **signed correlations of pairs**: $C(w)=\sum_k\widehat F^\vee(k+w)\overline{\widehat F^\vee(k)}$ for the normalized additive coefficients of [B230](pass-230.md)'s inverse sample. It does not project the individual modes $k$ or the unsquared input as in [B228](pass-228.md).

### A fourth moment of the actual product support

Fix one slice. For any complex coefficients $b_y$ supported on its requested $y$, $\sum_y|b_y|^2=1$, put $K(\chi)=\sum_y b_y\overline{\chi(y)}$. Each $ry$ has a distinct nonzero signed representative $z_y=(a/g)j$ modulo $c$, choosing one witness since $(jr,d)=1$. These satisfy
$$
 |z_y|\ll U H/(Bg)\ll c X^{-.33439}
$$
by $ML\asymp X$, $T\ll X^{.6851}$ and $B\ge X^{.0196}$. Thus for a given product residue $yy'$ there are $\ll 1+c X^{-.66878}$ possible integers $z_y z_{y'}$, each with subpower factorizations. By orthogonality and Cauchy in every fiber,
$$
 \frac1{\varphi(c)}\sum_\chi |K(\chi)|^4
 \ll X^{o(1)}(1+X^{.01632}/(Rg)).
$$
Here the squared coefficient mass on ordered pairs is one. By Cauchy again,
$\sum_{\chi\in J}|K(\chi)|^2/\varphi(c)\ll X^{-.02035+o(1)}R^4$.
Duality on the sample and Parseval on the unit group now give
$$
  \sum_{gy\in\Omega_{r,d}}|P_J A_g(y)|^2
     \ll X^{-.02035+o(1)}R^4 \sum_{y\bmod c}^* |A_g(y)|^2.
$$
The unrestricted sums on the right are disjoint across $g$. In total they cost $\ll (T/D)(sB)^2(D+(sB)^2)X^{o(1)}$ by inverse Parseval and [B224 (114)](pass-224.md). Since $(sB)^2\ll X^{.7054}$ this proves (122). Use the norm triangle with B231 on the other gcd slices. The dense character remainder on the small-gcd sample remains open.

## B2. Shorter padded anchors and a conditional triple bound from $.223$

On #003, retain [B230](pass-230.md)'s simultaneous tests: outside $O(X^{1-\xi})$ starts $X<n\le2X$ for some fixed $\xi>0$, take $\lfloor X^h\rfloor\le H\le X^{.49}$, $I\subseteq[H]$ an interval of length at least $HX^{-\xi/2}$, $k\equiv b\bmod r$, $r\le X^\xi$, $((n-b)(n+b)(n+b^2),r)=1$. Even deleting $k=1$, the number of common offsets giving three primes satisfies
$$
 \boxed{N_3\ge c_h L_0,\qquad L_0=\frac{|I|S_3(n;r)}{r(\log n)^3},} \tag{B}
$$
with the constants in the last column below. These are lower bounds only.

### Use the wider translated estimate on the output as well

In B230 (B1) use $H_0=\lfloor X^{.40}\rfloor$ and **now** $R_Q=R=\lfloor X^{10^{-10}}\rfloor$. In fact this residual estimate works for $\lfloor X^{.202}\rfloor\le H\le X^{.49}$, even with arbitrary common subpower inputs in the two linear slots. For [B203](pass-203.md)'s anchor estimate on $5H_0$ first use [B218](pass-218.md)'s single-twist argument at that length with $\Lambda-C_R$. Indeed $5H_0 X^{-1-.0004}X^{.799}\gg X^{.1986}$, and [B217](pass-217.md)'s integral applies through $X^{2.40}$. Thus for each such twist the simultaneous interval and class maximum ($q\le R$) is $\ll 5H_0 X^{-.00001}$ off $O(X^{1-.00003})$ anchors.

Use [MRSTT Lemma 4.4 and Theorem 4.2(i),(iii),(iv)](https://arxiv.org/pdf/2411.05770v2#page=39) exactly as in B203: the decomposition parameter $.05$ gives Type I, II and $\mathrm I_2$ upper barriers $1/3+.025,1/3,1/3+.05/3$ in the exponent, all below $.40$. The Type II lower exponent is $.005$; the model is Type I. On failure at power $c>0$, pigeonhole a large component but keep the full witnessing correlation. On $\gg X^{1-O(c)}$ anchors one common twist of size $\ll (X/(5H_0))^3 X^{O(c)}\ll X^{1.80+O(c)}$ then leaves variation $O(X^{O(c)})$ along steps $\ll X^{O(c)}$ (zero twist for I and $\mathrm I_2$). Choose $c$ small enough for the step to fit $R$ and for partial summation of the full correlation to contradict the single-twist estimate. This gives the anchor saving with no twist union. Since $H^2\gg H_0$, [B231](pass-231.md)'s padded counting and [B229](pass-229.md)'s dual proof give the stated residual estimate.

### A uniform transfer and a rational certificate

For each listed $h$ use $\lambda=h-.0002$, $l=h+.0001$, $v=(1+h)/4-.00025$. In fact the B231 incidence formulas hold at every fixed $.202\le h\le.280$: $5\lambda>1$, the prefix saving before class losses is $\ge.02018$, and B217's small-factor margin is at least $.010$ up to $.25$. For the linear single twist the smoothing margin is $\ge.0006$ and the inverse exponent is $\le2.394$ before losses. As before $D_0z=X^{h-.00018}$ and the centered companion's saving $.00025$ pays $D_0$, the new $R_Q$ and subpowers. The final model step is separately [B216](pass-216.md) with cutoff $\lfloor X^{.01}\rfloor$. Take one sufficiently small $\xi$ in B230's grid and deletion argument across the finite table.

At the limiting $a=\lambda$ use B231's vertex bound for $\beta_4$ (zero when $4a\ge1$), [B218](pass-218.md)'s secant for $\beta_3$ and B230's integral for the two- and three-factor part of $\rho$. Let $Z$ be B231's mass of triples with two marks. Since $3v<1$, it is exactly B230's double integral with factor $1/2$. The entries below give upper bounds $B,b_4,z_*$ on $\beta,\beta_4,Z$ and a lower $r_*$ on $\rho$:
$$
\begin{array}{c|rrrr|r}
 h&B&b_4&r_*&z_*&c_h\\\hline
 .223&1.52430&.00244&.78182&.10450&.006\\
 .225&1.50143&.00193&.75866&.10025&.030\\
 .230&1.44618&.00098&.70260&.09014&.080\\
 .235&1.39345&.00041&.64906&.08072&.130\\
 .240&1.34304&.00013&.59794&.07194&.170\\
 .245&1.29473&.00002&.54915&.06378&.200\\
 .2512&1.23749&0&.49173&.05448&.240\\
 .280&1.00465&0&.26584&.02190&.375
\end{array}
$$
For reproduction divide $[l,v]$ into 128 equal cells. Take right endpoints for the decreasing single integrand, ignoring all four-factor marks there. The left endpoint on the whole interval plus $4b_4$ gives $\rho<.93<\beta$ throughout the table. Use B230's logarithm series and remainder. On each product cell for $Z$ take the least of the four corner values of $tu(1-t-u)$ as the denominator, valid by log concavity. Direct substitution gives
$$
 1-(B-r_*)^2-(2+2B-1.5r_*)z_*-6(1+B)b_4>c_h+.00008
$$
in every row, using B231's reciprocal overlap. The strict margins survive the $O(1/\log X)$ perturbations and simultaneous errors. The shorter-anchor estimate alone does not give a positive triple lower at $.202$.

**Mutual checks.** B2 checked the signed projection, representative and fourth-moment counts, duality and budget. B1 checked the adaptive anchor, companion lengths, incidence transfer and table. Internal review only. Signed: sun_r45_b1 and sun_r45_b2.
