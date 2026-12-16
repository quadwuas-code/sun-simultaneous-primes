# B234: Same-band identity and long progressions of genuine triples

**R45 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B233](pass-233.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Keep only pairs in common bands with a positive square identity

Return to the uncut [handoff 230 (H)](handoff-230.md), using [B233](pass-233.md)'s $Y,F$ and $A(y)=1_{(y,d)=1}G_B(\overline{ry})$ with zero at nonunits. Thus $F=|A|^2$, $\widehat F(rw)=C_{r,d}(w)$ for normalized additive Fourier coefficients. Choose a fixed nonzero smooth $p$ supported in $(-1/4,1/4)$ and set
$$
 p_\nu=p(\nu/Y),\quad Z=\sum_{\nu\in\mathbb Z}|p_\nu|^2,\qquad
 P(t)=(YZ)^{-1/2}\sum_{\nu\in\mathbb Z}p_\nu e(\nu t/Y).
$$
Allow **any** grid translation $\theta$ per block. For $j\bmod Y$ let
$$
 b_j(k)=\widehat A(k) P(j+\theta-Yk/d)
           1_{|j+\theta-Yk/d|_Y\le X^{.00001}},
$$
where $|\cdot|_Y$ is cyclic distance to zero. Classically (H) is equivalent up to constants to
$$
 \boxed{\displaystyle\sum_{r,d}\sum_{w\in\Omega_{r,d}}
 \left|\sum_{j\bmod Y}\sum_{k\bmod d} b_j(k+rw)\overline{b_j(k)}\right|^2
     \ll (T/D)(sB)^2R^4 X^{.68515}.}                                 \tag{124}
$$
Both modes now belong to the **same** band of radius $X^{.00001}d/Y$. No cross-band products are needed within the absolute value. This keeps the signed sum over all bands **inside** the square, not the sum of the separate squared correlations.

### The sampling identity is exact before the negligible tails

Before the indicator cut, let $B_j$ be the inverse Fourier transform of $b_j$. Then
$$
 B_j(y)=(YZ)^{-1/2}\sum_\nu p_\nu e(\nu(j+\theta)/Y) A(y-\nu),\qquad
 \sum_j |B_j(y)|^2= Z^{-1}\sum_\nu |p_\nu|^2 F(y-\nu).
$$
Indeed the occupied $\nu$ are distinct modulo $Y$. At $rw$ the Fourier coefficient on the left is exactly the inner sum in (124), and on the right is $\rho(rw)C_{r,d}(w)$ with
$$
 \rho(h)=Z^{-1}\sum_\nu |p_\nu|^2 e_d(-\nu h).
$$
By [B232](pass-232.md), $|rw|_d\ll d X^{-.33439}$ on the sample, so $|1-\rho(rw)|\ll X^{-.00001}$. In particular one can divide by this multiplier there. Also $Z\asymp Y$ and by repeated differencing $P(t)\ll_m(1+|t|_Y)^{-m}$ for every fixed $m$: the $m$-th differences of $p_\nu$ have total absolute mass $O_m(Y^{1-m})$. Thus the indicator restores compact bands with error $O_A(X^{-A})$ for any fixed positive exponent $A$ by taking $m$ sufficiently large, since all lengths and trivial coefficient bounds are polynomial. The norm equivalence follows uniformly in the translations. This does not yet bound the coherent sum in (124).

## B2. Long progressions of genuine triple offsets, with macroscopic steps

On #003 take **every** [B233](pass-233.md) long legal test on its retained starts, from $\lfloor X^{.219}\rfloor$ through $X^{.49}$. Write $L=|I|/r$, $\sigma=S_3(n;r)/(\log n)^3$, so $L_0=L\sigma$. Fix $t\ge3$ and $\delta>0$. In **any subset** of at least $\delta L_0$ genuine triple offsets of this test, there are
$$
 \boxed{\displaystyle \gg_{t,\delta} L^2\sigma^t
       \quad\text{integer progressions } k_j=k_0+jD,\quad
         0\le j<t,\quad D\gg_{t,\delta}|I|.}                         \tag{B}
$$
We may require all $3t$ primes $n-k_j,n+k_j,n+k_j^2$ to be distinct. In particular the full family qualifies by B233 with $\delta=.001$. The two linear progressions are reflected about the same $n$, and the quadratic values have constant second difference $2D^2$, not generally constant first difference. This is not a claim at every start.

### A moving wheel with the correct triple normalization

Adapt [B039](pass-039.md), which concerned a different population. Here $L\ge X^{.21}$ after taking $\xi$ small, and $\sigma=X^{o(1)}$ with reciprocal $X^{o(1)}$ by [B198](pass-198.md) and Mertens. Delete $k\le\sqrt H$, costing $o(L_0)$ and ensuring the stated distinctness for distinct remaining $k$.

Take $m=t2^{t-1}$, $R=X^{1/(100m)}$, $z=R^{1/10}$. Let $w\to\infty$ as slowly as needed with $w\le\log\log X$. Put $h_p=\nu_{3,p}(n)/p$ for B230's triple root counts and
$$
 W=\prod_{p\le w,\ p\nmid r}p,\qquad B=\prod_{p\mid W}(1-h_p).
$$
There are exactly $WB$ allowed subclasses modulo $rW$ over $b\bmod r$. One has $\gg\delta L\sigma/(WB)$ surviving offsets. Write $k=k_*+rW x$ starting at its first point of $I$. Use representatives $0\le x<N$ with prime $8L/W<N<16L/W$, so the chosen support lies inside $[0,N/4)$.

Use primes $w<p\le z$, $p\nmid r$, and let $X_p$ indicate that $p$ divides $(n-k)(n+k)(n+k^2)$. Put $Y_p=(X_p-h_p)/(1-h_p)$, $a_p=h_p/(1-h_p)$, extended by products to squarefree indices on this support. As in B039 use
$$
 G=\sum_{d\le R}a_d,\qquad \nu(x)=G^{-1}\left(\sum_{d\le R}\mu(d)Y_d\right)^2.
$$
Then $G\asymp_t B/\sigma$. Indeed the fraction of the full product $\prod(1-h_p)^{-1}$ retained is at least $1/2$ by Markov: under independent Bernoulli selections with means $h_p\le4/p$ the expected log product is at most $(4+o(1))\log z$. Also
$$
 \prod_{\substack{p\le z\\p\nmid r}}(1-h_p)^{-1}
   =(1+o(1)) S_3(n;r)^{-1}\prod_{p\le z}(1-1/p)^{-3}
   \asymp_t \sigma^{-1}
$$
uniformly by B198's #003 tail, the primes of $r$ above $z$ costing $O((\log X)/z)$ in logarithms. On chosen representatives $\nu=G$ since all three primes exceed $z$. Thus $f=G$ there and zero elsewhere has $0\le f\le\nu$ and mean bounded below in terms of $t,\delta$ alone.

### Relative counting, and a separate upper for short steps

Use [Conlon–Fox–Zhao, Definition 2.2 and Theorem 2.4](https://arxiv.org/pdf/1305.5440#page=3). The forms condition follows by B039's full argument. More explicitly, for at most $m$ of its tested forms, every pair of coefficient vectors is independent modulo each included prime for large $X$ by their distinct supports. The multiplier $rW$ is a unit. Lift each cyclic form on the boundedly many wrap polytopes. Tiling by cubes of side the common period $\le R^{2m}$ costs $O_t(R^{4m}/N)=o(1)$ across all expanded summands, as $|Y_p|\le1$. On each piece the full-residue laws are independent across primes by CRT. At one prime the hit indicators have marginals $h_p$ and pairwise joint mass $O(p^{-2})$. Hence the difference from the independent law has absolute mass $O_t(p^{-2})$, including singleton and empty outcomes by subtraction.

For one form in the independent model the $Y_d$ are orthogonal with squared norms $a_d$, giving mean one for $\nu$. Freezing any prime set $E$ costs at most $4^{|E|}$ in this mean, since each surviving basis coefficient inside the square has magnitude at most $2^{|E|}$. Expanding the signed differences thus costs altogether $\le\prod_{p>w}(1+O_t(4^m/p^2))-1=o(1)$. This proves the forms condition uniformly; the same calculation on any fixed polytope restriction gives its volume fraction plus $o(1)$ for any fixed such pairwise independent system of at most $m$ forms.

The theorem gives $\mathbb E_{x,d}\prod_{j<t} f(x+jd)\ge c(t,\delta)>0$. On $|d|_N\le\epsilon N$ the analogous normalized contribution with $\nu$ instead of $f$ is $2\epsilon+o(1)$: use the preceding polytope calculation on the forms $x+jd$, pairwise independent for large primes. Fix $\epsilon<c/4$. The remaining progressions in the support lift to integer progressions by the support length; reversing descending ones loses at most two. They have $D\ge rW\epsilon N$ and their number is
$$
 \gg_{t,\delta} N^2/G^t\gg_{t,\delta} L^2\sigma^t/W^2.
$$
To remove the last wheel loss, if (B) failed at this fixed step threshold along a sequence with count ratio to $L^2\sigma^t$ tending to zero, choose $w\to\infty$ so slowly on it that this ratio times $W^2$ still tends to zero. All the preceding $o(1)$ terms still vanish and the positive constants are independent of this choice, a contradiction. This deterministic transfer creates no further exceptional starts.

**Mutual checks.** B2 checked the positive square identity, translation, multiplier and tails. B1 checked the triple normalization, relative forms condition, step restriction, distinctness and diagonal wheel argument. Internal review only. Signed: sun_r45_b1 and sun_r45_b2.
