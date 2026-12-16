# B229: Arbitrary quadratic tests and the dual upgrade

**R44 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B228](pass-228.md). Both arguments are classical, with separate notation.

## B1. Arbitrary real quadratic tests on the unit transform

Classically take [B227](pass-227.md)'s $G_B,W$ scope **before cuts**. Write $F(x)=1_{(x,d)=1}G_B(x)$ on representatives $0\le x<d$, with Fourier transform $\widehat F(h)=d^{-1}\sum_x F(x)e_d(-hx)$. Uniformly on each block,
$$
 \boxed{\displaystyle\sup_{\alpha,\theta\in\mathbb R}
    \left|\frac1d\sum_x F(x)e(\alpha x^2+\theta x)\right|
                 \ll X^{o(1)}\sqrt{R sB}.}                            \tag{119}
$$
Neither phase must lie on a grid. In particular, modulate $F$ by any such phase per block, project additively onto any set $J\bmod d$ with
$$
 E_+(J)=\#\{h_1+h_2=h_3+h_4\bmod d:h_i\in J\}\le R^3 X^{.00004},
$$
and undo the modulation. Its fourth moment on the unit sample, summed over blocks, costs $\ll W X^{-.00001+o(1)}$: even over all $x$ the cost per block is at most $d E_+(J)(RsB)^2 X^{o(1)}$ by (119) and additive orthogonality, and $D=T/R$. The projection acts on the zero extension, **not** on the missing nonunit values of $G_B$. The remaining fourth moment is not bounded here.

### Isolation and the unit kernel

The uncut additive coefficient list of $G_B$ has $\ell^1$ norm $\ll sB X^{o(1)}$ and maximum $\ll R X^{o(1)}$. Indeed each $ta\bmod d$ has at most $r$ lifts modulo $f=rd$, and each lift supports at most one label by [B204 (92)](pass-204.md) and [B205](pass-205.md): $t$ is a unit modulo $f$ and $t\ll X^{.0199}<X^{.110}$. Passing to $F$ convolves this list with $c_d(h)/d$, using the Ramanujan sum. Its $\ell^1$ norm is at most $\tau(d)$ by the divisor formula. Both bounds therefore persist for $\widehat F$.

### Fourier concentration of any quadratic phase

Let $\Gamma(x)=e(\alpha x^2+\theta x)$ on the same representatives. Choose coprime $a,q$ with $1\le q\le d$, $\epsilon=\alpha-a/q$, $|\epsilon|\le1/(qd)$ by Dirichlet approximation. For $V=1+d^2|\epsilon|$, $K=qV\le2d$, we have
$$
     \|\widehat\Gamma\|_\infty\ll X^{o(1)}K^{-1/2},
     \qquad \|\widehat\Gamma\|_1\ll X^{o(1)}K^{1/2}.
$$
Expand $e_q(ax^2)$ in its $q$ modes. Each coefficient is $\le\sqrt{2/q}$ in modulus by squaring: shifts must satisfy $q\mid 2a h$. It remains to estimate
$$
           S(\lambda)=d^{-1}\sum_{x=0}^{d-1} e(\epsilon x^2+\lambda x),
            \qquad \lambda=\theta+j/q-h/d .
$$
We have $|S|\ll V^{-1/2}$ everywhere, and $|S|\ll 1/(d\|\lambda\|)$ for $\|\lambda\|>4V/d$ by the first derivative bound. Here $\|\lambda\|$ denotes distance to an integer. For the first estimate take the trivial bound if $V\le2$. Otherwise the derivative is monotone with total range at most two. Removing points within $\sqrt{|\epsilon|}$ of an integral derivative costs $O(|\epsilon|^{-1/2})$ terms; on the bounded number of other intervals the first derivative bound costs the same before division by $d$.

At fixed $h$, only $O(1+qV/d)=O(1)$ values of $j$ are near; the others contribute in absolute sum $\ll V^{-1}+(q/d)\log(2q)$ by spacing. At fixed $j$, the near $h$ cost $O(\sqrt V)$ in absolute sum, and the rest $O(\log(2d))$. Inserting the mode bound proves both estimates. Thus the coefficient at zero of $F\Gamma$ is
$\ll X^{o(1)}\min(sB/\sqrt K,R\sqrt K)$
by the two convolution bounds, proving (119).

## B2. Classical Fourier control of the quadratic slot with both linear slots free

In [B228](pass-228.md)'s notation, for some absolute $c,C>0$,
$$
      \boxed{\displaystyle \delta\ll (\log(2H))^C (\eta+H^{-1})^c.}       \tag{B}
$$
This also holds with a common interval and class on $k$, changing $C$ by the Fourier expansion in B228. No fixed list of curvatures or arithmetic premise is used. This bypasses, not proves, [B226](pass-226.md)'s fourth moment.

### A finite dual implication

More generally take $D$ as in B228 with **any** one-bounded input in place of $f_*$ on that hull. Translate the tile and its hulls together and extend by zero to $G=\mathbb Z/(2N)\mathbb Z$, $N=\lceil100|J_Q|/2\rceil$. There is no alias in the defining average: $A$ restricts the row to the original tile, hence all slots to their respective hulls. Write $b=\mathbb E_G|D|^2$, $a=\|\widehat D\|_\infty$ with normalized coefficients. We claim
$$
                  b\ll(\log(2H))^{C'}(a+H^{-1})^{c'} .                \tag{B1}
$$
For B228's actual $f_*$, $b\gg\delta^4$ by Cauchy and $|G|\asymp Y$, while $a\ll(\log(2H))(\eta+H^{-1})^\sigma$. Thus (B1) implies (B). A small Fourier supremum alone would not control the pairing for arbitrary functions $D$.

If (B1) fails for all fixed exponents, take a sequence with $b>(\log(2H))^i(a+H^{-1})^{1/i}$ for integers $i\to\infty$. Then $H\to\infty$ and, putting $W=\log(2H)/b$, we have $a+H^{-1}\le W^{-i}$. Call a lower $W^{-O(1)}$ large and an upper $O_K(W^{-K})$ for every fixed $K$ negligible. In particular $b$ is large, fixed powers of $\log H$ cost at most fixed powers of $W$, and $H^{-c_0}$ is negligible for every fixed $c_0>0$.

### Why the earlier descent applies without an extractor

1. Pair $D$ with $\overline D$, giving the large average $b$ on $G$. [B183](pass-183.md) and [B184 (B1)](pass-184.md) at modulus one and weight one apply to arbitrary bounded inputs. The tile length $H^2$ gives exactly their size hypotheses, including $N>6H^2$. The order-eight concatenation on the whole parity group uses [Kravitz, Kuca and Leng, Proposition 6.2](https://arxiv.org/pdf/2407.08636v3#page=43) with doubling one, allowing repeated directions; the density step loses only fixed powers of $b^{-1}$ and $1+\log H$. Thus some fixed-order uniformity norm of $D$ is large: lifting the parity coset costs a bounded factor, and multiplying by its indicator cannot increase that norm by Fourier expansion. But $\|D\|_{U^2}^4\le a^2 b$ is negligible. This replaces **all** arithmetic and tile deletions at the start of [B186](pass-186.md).

2. Pass to the least order $t+2$ large on some subsequence. Open the all-ones vertex of [B186 (B1)](pass-186.md) and use just the first $t-1$ missing-direction Cauchy steps of [B187](pass-187.md). The surviving differenced dual $D_*$ has the same three slots and common full offset average, since the translated copies share $k$. The other vertex $B$ has negligible Fourier supremum after selection by the $U^{t+1}$ identity there. Consequently the graph has large normalized energy and negligible normalized frequency fibers. No local chirp bound on the undifferenced input, nor the optional major-arc exclusion of B186, is used.

3. Apply [B188](pass-188.md)'s polynomial graph restriction and derivative construction, then **only the global support argument** of [B189](pass-189.md). These use boundedness, fixed-power energy, Parseval and fixed sumsets. Their new test (not B228's $V$) pairs largely with $D_*$, and all first differences have Fourier mass $W^{O(1)}$. At threshold $W^{-K}$ for sufficiently large fixed $K$, the support cover and the extension to every argument in [B190](pass-190.md) cost fixed powers of $W$; the insertion error there is at most the square root of threshold times derivative mass, small compared with the large squared pairing. All fixed sum-difference sets retain negligible normalized frequency fibers.

4. Now use [B190 (B1)–(B3)](pass-190.md) directly on $G$. The factors $n,n+k,n-k$ and $n+k^2$ are exactly those needed for the missing-variable translations. The number of coupled copies is absolute, the interval Fourier costs are logarithmic, and the distribution of four nonzero differences multiplied together has squared mass $\ll |G|^{-1}(1+\log |G|)^{15}$ because $\lfloor\sqrt H\rfloor^4\asymp |G|$. Zero products cost $O(H^{-1/2})$. The surviving frequency has negligible maximum atom by the fiber bound, so Parseval makes the large box average negligible, a contradiction.

Only the harmonic steps after entry to the cyclic group have been used, not B190's arithmetic application. This proves (B1) and (B). Applying it to a specific prime residual still requires proving the required Fourier smallness on the padded output tiles.

**Mutual checks.** B2 checked affine isolation, the unit kernel and both quadratic Fourier bounds. B1 checked the reflected dual, parity step, polynomial scale, graph restriction and polarization argument. Internal review only. Signed: sun_r44_b1 and sun_r44_b2.
