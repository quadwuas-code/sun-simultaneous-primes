# C216: Visibility jumps and a joint gradient test

**R42 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 compresses a fixed list of observables in trees of growing depth. C2 uses both lattice planes in both further differences. Neither sufficient test is closed.

## C1. Jump only when a leading character product becomes visible

Use [C215 (293)](pass-215.md) with arbitrarily many strictly nested questions, considering the geometric reference first. Fix a list of $J$ monomials in [C211 (285)](pass-211.md), including mixed products. Along a path write $u_d$ for its vector of visibility bits on this list. A bit which is one stays one at every multiple. Starting at $d=1$, retain precisely the questions changing this vector, then the terminal modulus even if unchanged. Pad by repetitions. There are at most $J+1$ steps. The final answers, actual fees and all wave evaluations there remain exact. This compression by itself is **not** an observable policy.

For a retained step denote its previous retained modulus by $d$, its next choice by $e$, and the actual last modulus before that choice by $a$. For the terminal step without a change take $a=e$ equal to the terminal modulus. Thus $d\mid a\mid e$ and $u_a=u_d$. For any function $B$ of the full stopped history through $a$ and the choice $e$ (not the as yet unseen answer at a change), and any polynomial $P$ spanned by the list and constants,
$$
 \boxed{\displaystyle \mathbb E_G B P(z)=\mathbb E_G B w_d(z)(P).} \tag{295}
$$
Indeed the first proposed change is recognized before its answer, so the full stopped histories partition the reference into ordinary cylinders. On each, $w_a(z)$ is the current law by C215's independent legal-offset construction, and it agrees with $w_d(z)$ on the list by (285). This works also for the padded steps. With $|B|\le1$ the error for any continuous wave test is at most twice its uniform distance to that span. Thus as the lists exhaust the monomials, this last error tends to zero for each fixed test, independently of the original depth.

The terminal lcm comparison against any fixed-depth observable comparator still uses just the two terminal moduli as in [C214 (291)](pass-214.md). But (295) is not its missing zero-set cover: a test selected after compression can vary with $J$, and visibility agreement on a finite list does not give total variation control.

## C2. Two joint translations, then a four-dimensional proximity test

Use the original [C212 (288)](pass-212.md) parameters, including $s=R-.0005045$, $\delta>0$ and all its dyadic cutoffs. Put $x=(w,d)$ and
$$
 \mathscr P=(W\rho)^{-1}\mathscr L\times \mathscr C_\gamma,\qquad
 l=\log_X(UW),\quad c=\log_X(C\sqrt\eta),\quad y=\log_X Y .
$$
Thus the density of $\mathscr P$ is comparable to $X^{2(l+c)}$. Take $h_i$ to be the difference of two independent uniform shifts from $\mathscr P$ in the product of planar disks of radius $P_i$, independently in the two steps, where
$$
 P_1=X^{(\delta-l-c)/2},\qquad P_2=X^{\delta-(l+c)/2},
 \qquad T=Y P_1P_2,\qquad Z=(Tm^{-5})^{1/2}.
$$
Use additive differences of the real phase, $F_h(x)=Y\Delta_{h_1}\Delta_{h_2} Q(x)$. It suffices for (288) that
$$
 \boxed{\displaystyle
 \mathbb E_h1_{h_1,h_2\ne0}\frac1{m^2}
  \int_{\mathcal U}\left(1+
      \frac{\operatorname{dist}(\nabla F_h(x),\mathscr P^*)}{Z}
       \right)^{-12} dx
 \ll X^{-4\delta+o(1)} .}                                      \tag{296}
$$
Here $\mathcal U$ is the stationary support enlarged by a sufficiently small constant times $m^2$, on the relevant branch. One may use boundedly many local chart pieces with bounded overlap. No distribution of these gradients modulo the dual lattice is assumed.

### Margins

With $t=\log_XT=y+1.5\delta-l-c$ we have
$$
 P_i\ll X^{-.043}m^2,\quad t>.044,\quad
 \min(l,c)-\beta-\log_X Z>.0043,\quad
 2(l+c)-4\log_X Z-4\delta>.0257 .
$$
For the first, third and fourth inequalities use [C196](pass-196.md)'s vertices clipped at $q=.0005045$ and endpoints of $a,b_0,\beta,j$ in C212, with $c=1-\sigma+(\tau-\sigma+b+e)/2+o(1)$. For the second use $y>.1697$, $l<.06582$, $c<.05966$, $\delta>0$. In particular $1/Z=o(m^2)$. The dual spacing is $\gg X^{\min(l,c)-\beta}$ by [C211](pass-211.md)'s planar distortion and rotation in each plane. The fraction of a dual fundamental cell within $Z$ of the dual lattice is therefore $\asymp Z^4 X^{-2(l+c)}$, smaller by a power than the right side of (296). This last calculation is only a volume benchmark.

### Why this suffices

Use a smooth angular partition as in C215. The support and its enlargement have volume $O(m^2)$ by C212's angular estimate in $w$ for each $d$ and smooth variation of the limiting fold rays on compact parameter charts. The needed branch extends over these small neighborhoods: [C209](pass-209.md)'s gradient margin is $\gg m^2$ and the root moves at speed $O(m^{-1})$, so a sufficiently small multiple of $m^2$ preserves the least singular value $\gg m$, root separation and chart margins. On these charts all joint derivatives in $x$ of order $i\ge2$ of $Q$ are $O_i(m^{3-2i})$. Indeed C209's implicit derivative induction applies equally to the smooth cofactor shear and multiplier, then use the envelope identity. The normalized amplitude $m^{1/2} b$ has derivatives of order $i$ bounded by $X^{o(1)}m^{-2i}$ as in C215.

Normalize each sum by $m^2 X^{2(l+c)}$ and use that normalized amplitude. There are $O(m^2 X^{2(l+c)})$ sites even in the enlarged support by the fundamental cell diameter $O(X^{\beta-\min(l,c)})=o(m^2)$. Apply [C179](pass-179.md)'s two Cauchy translations now in the product lattice. The two shift sets contain $\gg P_i^4 X^{2(l+c)}$ sites by multiplying the planar lower counts, even if one disk is very small. Thus in the fourth power the zero-difference terms cost $O(X^{-4\delta+o(1)})$: square the first diagonal probability and take the second once. The remainder is bounded by the average of the absolute normalized twice-differenced sums for nonzero differences.

Poisson summation on $\mathscr P$ cancels the lattice density. In each integral partition smoothly at side $1/Z$. After subtracting the linear phase, every rescaled derivative of order $i\ge2$ is bounded: the unscaled derivative of $F_h$ is $O_i(Tm^{-5}m^{-2(i-2)})$ by the parallelogram formula. The gradient varies by $O(Z)$ on each box. As in C215, integration by parts at dual frequency $\zeta$ thus gives a bound up to subpowers of
$$
 m^{-2}\int_{\mathcal U}(1+|\nabla F_h(x)-\zeta|/Z)^{-24}\,dx
$$
after normalization. By the spacing margin one may sum twelve powers at bounded cost and keep twelve for the nearest dual distance. This proves the reduction. Take fourth roots and restore $m^2 m^{-1/2}$ to recover (288). Applying C212's conversion would keep the full [C205](pass-205.md) signed square and its shared-prime convolutions. Neither (296) nor the small-gcd mean has been established.

**Mutual checks.** C2 checked the stopped-history conditioning, padding and finite-list limitation. C1 checked the joint translation counts, affine margins, chart scales, normalization and Poisson reduction. Internal only. Signed: sun_r42_c1 and sun_r42_c2.
