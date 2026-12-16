# B204: Root support and the full three-input replacement

**R39 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B203](pass-203.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Many large projections with no small affine coincidences

Under [B201](pass-201.md)'s failure hypothesis use the original $S,T,I,F$ of its B1 argument (so $F$ here is the unweighted prime discrepancy with a rational model). For each squarefree $t$ on the selected dyad let
$$
 E_t(a)=\frac1t\sum_{h\bmod t}^{*} e(-ha/t)\sum_{m\in I} F(m)e(hm/t),\qquad J=\lfloor X^{.110}\rfloor .
$$
There are $\ge sT X^{-o(1)}$ triples $(t,n,a)$, $n\in S,a\in R_t(n)$, satisfying
$$
 |E_t(a)|\ge X^{1-o(1)}/T,\qquad
 ja-j'b\not\equiv c\pmod t                                          \tag{92}
$$
for **every** $n'\in S,b\in R_t(n')$, $1\le j,j'\le J$, $(jj',t)=1$, $|c|\le J$, except $n=n',a=b,j=j',c=0$. Thus even the full neighboring input set cannot explain the obstruction by short affine collisions with unit multipliers. The classes at one modulus are distinct, not repeated labels for one large value.

Indeed expanding the Ramanujan sum gives $E_t(a)=\sum_{d\mid t}\mu(t/d)(d/t)\sum_{m\in I,\,m\equiv a\ (d)}F(m)$, so $|E_t(a)|\le X^{1+o(1)}/T$. Choose the higher dyad in B201 by its original pairing with $F$, before applying Cauchy for the final norm. Then $|\sum_{t,n,a}w_{n,t,a} E_t(a)|\ge sX^{1-o(1)}$. Since there are at most $sT X^{o(1)}$ triples and the weights are subpower, the size conclusion follows by thresholding (the vanishing losses can be chosen slowly).

A forbidden congruence forces $t$ to divide the product over the four signs of
$$
 jn-j'n'-c\ \pm j\sqrt{-n}\ \pm j'\sqrt{-n'}.
$$
As in [B202](pass-202.md), a nonzero product costs at most $X^{o(1)}$ moduli and lifts per choice, giving $s^2 J^3 X^{o(1)}=o(sT X^{-.003})$ triples. If zero, then $j^2n=(j')^2n'$ and $c=jn(1-j/j')$. Unequal multipliers would give $|c|\ge X/J$, impossible. Thus $j=j',n=n',c=0$. Since the multipliers are units, $a=b$. No exclusion for nonunit multipliers is claimed.

## B2. A power error for the complete three-input replacement

Keep [B201](pass-201.md)–[B203](pass-203.md)'s notation and strip, $R=\lfloor X^{10^{-9}}\rfloor$, and set $D=\lfloor X^{.01}\rfloor$. For some fixed $\kappa>0$, uniformly in a common interval $I\subseteq[H]$ and a common class $b\bmod r$ (including no restriction),
$$
 \boxed{\displaystyle
 \sum_{X<n\le2X}\left|
 \sum_{\substack{k\in I\\ k\equiv b\ (r)}}
 \left[\Lambda(M)\Lambda(P)\Lambda(Q)-C_R(M)C_R(P)C_D(Q)\right]
 \right|\ll X^{1-\kappa}H.}                                          \tag{B}
$$
This is a summed **absolute row error**. There is no intersection of separate exceptional sets for the three primes.

### Linear slots: preserve a fixed power through the harmonic reduction

Repeat [B196](pass-196.md) with $F=\Lambda-C_R$ as either distinguished input and arbitrary other one-bounded inputs. Normalize the distinguished input by its sup bound enlarged to at least one, $X^{o(1)}$ by B201. On padded $H^2$-tiles the dual
$$
 D_0(x)=\mathbb E_{k\in[H]} A(x-k^2)f_+(x-k^2+k)f_-(x-k^2-k)
$$
has Fourier supremum $\ll X^{-\gamma}$, uniformly in the other linear input and row mask, outside tiles totaling $O(X^{1-\gamma})$ starts for some fixed $\gamma>0$. Indeed [B203](pass-203.md) pays the distinguished transform on each $H$-chunk with a good anchor among the preceding $H$ integers of its linear hull. The identity $Q=n-n^2+(P^2+M^2)/2$ and $P+M=2n$ give the normalized bound $\ll X^{-c}\log H$ as in B196. Missing chunks consume $H$ bad anchors each with bounded overlap. Delete tiles with missing fraction $>X^{-c/2}$, and the $O(H^2)$ end starts.

Here is the quantifier step for the upgrade. If the pairing of such duals against one-bounded quadratic inputs had no uniform power saving, there would be a sequence of retained tiles with pairing $\delta=X^{-o(1)}$ in modulus. Use the **auxiliary** parameter
$$
             W=\exp(\sqrt{\log X})/\delta=X^{o(1)}
$$
in place of the large/negligible scale in [B186](pass-186.md)–[B190](pass-190.md), not in place of the arithmetic cutoff $R$. Then the pairing is $\ge W^{-1}$, and the Fourier supremum saves every fixed power of $W$. As in B196, [B184 (B1)](pass-184.md) at modulus one on the dual itself forces a large fixed-order norm while $U^2$ is negligible. The first-large-order reduction, difference graph and eight-variable polarization then contradict one another: their losses are fixed powers of the large threshold and $\log H$, and $H^{-c'}$ for any fixed $c'>0$ is negligible on this new scale. In particular all fixed iterated sumsets and the fixed number of coupled copies are still allowed. This gives a uniform fixed power, not a specified numerical exponent.

Undoing the normalizations costs $X^{o(1)}$ only. A common interval and class cost $O(\log H)$ in Fourier mass by $k=P-n$; an added linear modulation on the distinguished slot is allowed in B203. Align the rows by $A$ and telescope both linear inputs, keeping the true $\Lambda(Q)$.

### Quadratic slot: pay the entire linear frequency mass

Put $Y=H^2$, $T=X^{.005}$. On each tile of at most $Y$ starts use [B197](pass-197.md)'s quadratic convolution with $F'=\Lambda-C_D$ restricted to its output interval of length $2Y$. If $\|q\alpha\|\le 2T/Y$ for some integer $1\le q\le T$, then
$$
 \left|\sum_m F'(m)e(-\alpha m)\right|
     \ll T^2(X^{.90}+D)X^{o(1)}\ll YX^{-.069}.
$$
Indeed B201 matches the #003 prime main term on every class since $q\le D$; sum classes and use partial summation for the slow phase. These arcs have measure $O(T^3/Y)$. Elsewhere B197's one-difference bound gives $\left|\sum_{k\in I} e(\alpha k^2+\theta k)\right|^2\ll H^2(\log X)/T$ for every $\theta$. By Plancherel, B201's pointwise bound and Cauchy on the tile, the absolute row sum for this single $\theta$ is
$$
 \ll YH X^{o(1)}\left(T^{3/2}X^{-.069}+T^{-1/2}\right).
$$
Expand the two linear models together. Their combined coefficient mass is at most $R^2$; their phases in $n$ have modulus one and their frequencies in $k$ are independent of $n$. The offset class costs mass one. Hence even after summing the frequencies we save a power. Summing tiles proves (B). A lower still requires controlling the **signed** model on each row.

**Mutual checks.** B2 checked the projected Ramanujan sum, threshold count, affine eliminant, equality case and unit condition. B1 checked the dual scale, harmonic transfer, endpoint costs, quadratic major arcs and full expansion. Internal checks only. Signed: sun_r39_b1 and sun_r39_b2.
