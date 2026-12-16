# B213: Moving exceptional frequencies and shared phases in the two linear slots

**R41 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B212](pass-212.md). Where indicated we use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Delete a moving set of completed frequencies without losing the pair cuts

Use [B211 (99)](pass-211.md) with [B212 (100)](pass-212.md). For each $r,d$ in each surviving block choose a set of nonzero integers $\mathcal K_{r,d}\subseteq[-K,K]$ of size at most
$$
             J=X^{-.0016}sR^2/H .
$$
Suppose its indicator on $\mathbb Z/d\mathbb Z$, extending by zero, has Fourier coefficient mass at most $X^{.0002}$. We may additionally impose
$$
                    k\notin\mathcal K_{r,d}                         \tag{101}
$$
in the completed kernel, retaining the error of (99). In particular we may require $(k,d)\le X^{.040}$. These deletions retain arbitrary original coefficients, no separated factor and the whole $.500$ to $.538$ test. The remaining frequencies are not estimated here.

### Use the absolute square before excluding any pairs

Start from B211's nonnegative square, already restricting to $R<X^{.026}$. On completing $m$ but **before** cutting the root or frequency pairs, the inner sum for each dual $k$ is
$$
 \sum_{x\bmod d}^* e_d(kx)
 \left|\sum_{h,n,a}e(-hLv/f)u_{n,f,a} e_d(ha\overline{rx})\right|^2.
$$
Drop the first phase in absolute value. Complete the inverse variable to all residues by positivity. Orthogonality costs $O(D)$ times the subpower-weighted count of $ha=h'b\bmod d$. Summed over $r,d$, that count is
$$
 \ll X^{o(1)}\{TsH+R s^2H^2\}\ll X^{o(1)}TsH .
$$
Indeed use B211's product over signs: zero requires $h=h'$ and $n=n'$; every other choice costs subpower moduli per $r$. Also $sH\ll D$. Restoring $M/d$, the normalization and $J$ costs $\ll X^{o(1)}JH/(sR^2)$, enough even for entirely arbitrary sets of that size if no pair cuts are required.

### Why the other cuts still work

In the retained sum undo the completion, using the indicator of the removed set periodically in $k$. The repeated copies are in the negligible tail since $2K=o(d)$. By Fourier inversion the new physical weight is a linear combination of translates $V((m-c)/M)$ with total coefficient mass at most $1+X^{.0002}$. For each modulus one may take its own worst translate for an absolute deletion bound.

For every such choice [B210](pass-210.md)'s rectangle estimate still bounds the numerator collision moment: in its collinearity argument the **denominator** interval may move too, since only differences are used. The restricted numerators $j\mid h$ in B211 remain a unit dilation, or give an empty sum. The complete fourth moment of the roots is unchanged. Thus B211's two frequency deletions and B212's sparse relation deletion hold on the translated weights. The reduced-modulus completion of $K_d(w)$ after opening $(m,g)=1$ likewise has unchanged Fourier magnitudes after translation, so both later absolute deletions hold. For large frequency gcd use the full sum $\sum_{j\ge X^{.080}}j^{-3/2}\ll X^{-.040}$; hence that deletion costs $X^{-.00239+o(1)}$ before the translation mass. The large-root-gcd deletion costs at most $X^{-.0015+o(1)}$. All still fit $O(X^{-.001})$. Now return to the masked completion and apply B212's absolute zero and dagger deletions directly. This proves (101).

Finally $KH/(sR^2)\ll X^{.0377}$, so the nonzero $|k|\le K$ with $(k,d)>X^{.040}$ number $\ll KX^{-.040+o(1)}\le J$. Their indicator has subpower Fourier mass: expand the gcd test by divisor inversion on $d$, and intersect each subgroup with the two integer intervals at cost $O(\log d)$ by the finite geometric sum. This example need not have $k$ coprime to $d$ after deletion.

## B2. A shared phase lets the inverse theorem run on either partner

On #003 use [B211](pass-211.md)'s $H,R,\rho,M,P,Q$, $F=\Lambda-C_R$. Let $G=\alpha*\beta$ be Dirichlet convolution, with both lists supported up to $4X$, bounded by $X^{o(1)}$, in either of these ranges:

* I: $\alpha$ supported up to $X^{.299}$, $\beta$ of total variation $X^{o(1)}$;
* II: $\alpha$ supported in $[X^{.0001},X^{.299}]$.

For some fixed $\kappa>0$, uniformly given the envelopes, for either ordering $(J,K)$ of $(M,P)$, each common interval $I\subseteq[H]$, class $b\bmod r$, $r\le X^{\rho/4}$, and arbitrary one-bounded $v$,
$$
 \boxed{\displaystyle
 \sum_{X<n\le2X}\left|\sum_{k\in I,\ k\equiv b\ (r)}F(J)G(K)v(Q)\right|
 \ll X^{1-\kappa}H.} \tag{B}
$$
The new point is that **only the companion** needs a short factor. The full prime discrepancy need not have one.

### Transfer a twist between the linear slots

Set $Y_0=5H$. For each single $|T|\le X^{2.11}$, off $O(X^{1-.00003})$ integer anchors $x\in[X,2X)$,
$$
 \max_{q\le R,\ a\bmod q,\ L\subseteq(x,x+Y_0]}
 \left|\sum_{m\in L,\ m\equiv a\ (q)} F(m)m^{iT}\right|
 \ll Y_0 X^{-.00001}
$$
with $L$ an interval. Use [B203](pass-203.md)'s smoothing with $\delta=Y_0X^{-1-.002}$; $\delta U\gg X^{.003}$ in [B212](pass-212.md). Its integrated square gives summed interval maxima $\ll XY_0X^{-.00005}$ per class after Cauchy and desmoothing. Sum $\le R^2$ classes and apply Markov. The bad set may depend on $T$.

Write $\lambda=a/r+\theta$ with $|\theta|\le X^{.000001}/H$. For some small fixed $c>0$, off $O(X^{1-c})$ anchors one has
$$
 \left|\sum_{m\in L}F(m)e(g(m)+\lambda m)\right|
 \left|\sum_{m\in L'}G(m)e(g(m))\right|\le Y_0^2 X^{-c} \tag{B1}
$$
for arbitrary intervals $L,L'$ in the same anchor window, arbitrary real polynomials $g$ of degree at most two and all such $\lambda$. If not, both factors exceed $Y_0X^{-2c}$ on the chosen witnesses. Apply [MRSTT Theorem 4.2(i),(iii)](https://arxiv.org/pdf/2411.05770v2#page=39) to **$G$ only**, with parameter $X^{-2c}$ and Type II lower exponent $.0001$ as applicable. As in B203 the moment conditions follow by subpower bounds, and $X^{.299+O(c)}=o(H)$. Thus on $\gg X^{1-O(c)}$ of the same anchors, $e(g(m))m^{-iT}$ has variation $\ll X^{O(c)}$ along step $q\ll X^{O(c)}$ on the full window, for **one** common $|T|\ll X^{2.10+O(c)}$ (zero for Type I). Pass to classes modulo $qr\le R$ and use partial summation on the $F$ factor. The rational modulation is constant there, the slow one costs $O(X^{.000001})$ in variation, so that factor is $\ll Y_0 X^{-.000009+\rho/4+O(c)}$ off the preceding exceptional set. Taking $c$ sufficiently small gives a contradiction.

### Preserve the phase equality at the offset boundary

Use [B204](pass-204.md)'s padded $H^2$-tiles and dual, putting $F(m)e(\lambda m)$ and $G(m)$ in the two linear positions, normalized by subpower sup bounds enlarged to at least one. For a dual frequency $\gamma$, absorb $Q=n-n^2+(P^2+M^2)/2$ and integrate the relation $P+M=2n$ with frequency $t$. The two phases are then **the same** $g(m)=\gamma m^2/2+tm$ apart from the explicit $\lambda$.

Here do **not** expand the original $[H]$ cutoff into arbitrary linear frequencies. Within each $H$-chunk having a good anchor for its combined hull as in B204, divide starts into $O(X^{c/4})$ pieces of length at most $HX^{-c/4}$. On each piece freeze $n$ at its first value $n_0$ only in the cutoff, using $P\in n_0+[H]$. Retain the original combined hull for both slots. The error costs $O(HX^{-c/4})$ per start by counting the symmetric difference. On each piece, at every $t$, one of the two transforms is $O(HX^{-c/2})$ by (B1). Split by that choice and use Plancherel on the other transform and the row mask, costing $O(H)$ together. Thus even summed over the pieces the normalized Fourier bound saves a fixed power. The missing-anchor deletion costs a power as in B204.

Now [B204](pass-204.md)'s first-large-order and polarization argument gives a uniform power against arbitrary $v$, restoring subpower weights. To impose $I$, convolve its indicator modulo $4H$ with the probability Fejér kernel of degree $\lfloor X^{.000001}\rfloor$. The total absolute error is $O(H X^{-.000001}\log H)$ by the first absolute moment of this kernel (at cyclic distance $j>0$ its mass is $O(\min(X^{.000001}/H,HX^{-.000001}/j^2))$). Fourier mass is $O(\log H)$ and the class indicator costs one. Each modulation splits between the row mask and $J$ by $k=\pm(J-n)$, fitting the stated $\lambda$. Align the rows to get (B). This does not allow an arbitrary long-factor companion.

**Mutual checks.** B2 checked the uncut square, collision bound, translated denominators, masked completion and exponent margins. B1 checked the inverse hypotheses, common phase and twist, cutoff freezing, Plancherel split and modulation budget. Internal review only. Signed: sun_r41_b1 and sun_r41_b2.
