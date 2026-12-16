# B225: Divisor-rich frequencies and a fixed-curvature bound

**R43 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B224](pass-224.md). B1 and the B2 fixed-curvature estimate are classical. The B2 triple consequence uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Pay every frequency having a divisor in a moving interval

Use [Council 220](handoff-220.md)'s original range and [B223](pass-223.md)'s normalized square $\mathcal N$. For any fixed $.0008\le\alpha\le .0096$, suppose
$$
 L\ge X^{.5378-\alpha/2},\qquad
        A=X^\alpha,\qquad Z=X^{.0195-\alpha}.
$$
In the **raw** [B211](pass-211.md) transform $F$ let $F_{\rm div}$ retain all $h$ for which $|h|$ has **any** divisor in $[A,Z]$, counting the frequency once. Then, with one common $v$,
$$
              \boxed{\mathcal N(F_{\rm div})\ll X^{-.00015+o(1)}.}       \tag{115}
$$
Thus at $L\ge X^{.533}$ we may take $[X^{.0096},X^{.0099}]$, and at $L\ge X^{.5374}$ even $[X^{.0008},X^{.0187}]$. No factorization of $m$ or its coefficients is required, unlike [B209](pass-209.md). If the high-conductor test exceeds $X^{-.0001}$ in its normalization there, the remaining raw transform on $E\le N$ must carry $\gg X^{-.0001}$ in normalized square by B223's norm triangle. This does not commute a physical cut with a ratio mask.

### Select once, including repeated prime factors

Here is a separated representation of the exact union. Split signs and write $|h|=tj$, $A\le t\le Z$. Mark all prime factors exceeding $X^{.0002}$ as large, **with** multiplicity. The ordered list of large primes has bounded length $k$ since $H\ll X^{.1852}$. Let $S_0$ be the product of the small primes with multiplicity. In a fixed order on subsets of the $k$ positions, select the first whose product $P$ satisfies
$$
                         P\le Z,\qquad P S_0\ge A.
$$
One exists if $|h|$ has the required divisor. Conversely, multiply this $P$ by the shortest ascending prefix of the small primes reaching $A$, empty when $P\ge A$. The result lies in $[A,Z]$ since $AX^{.0002}\le Z$. This defines $t$ uniquely.

For fixed $k$ and selected subset, the large prime lists of $t,j$ must interleave in those prescribed positions in nondecreasing order. The small list of $t$ must precede that of $j$ in the same sense; if nonempty, removing its last prime from $t$ must take it below $A$. These tests and the first-subset rule suffice, even at ties, since positions rather than distinct values are used. Each earlier-subset test has the same two product comparisons, with each product splitting into a function of $t$ times one of $j$. For instance $ab\le Z$ is $a\le\lfloor Z/b\rfloor$ for positive integer factors. The same separation handles $tj\le H$ and dyadic product cuts. Comparing polynomial-size integers costs $O(\log X)$ Fourier mass by [B214 (B1)](pass-214.md); Boolean combinations cost a subpower since the number of tests is bounded independently of $X$. Thus we have a sum of separated masks of total mass $X^{o(1)}$, not a divisor-weighted surrogate.

### Price the common phase and the enlarged root sum

On dyads $t\asymp B$, $tj\asymp Y\le H$, separate $e(\mp tjLv/f)$ by Fourier inversion of $g(w)=\eta(w)e(\mp Y e^w Lv/f)$ at $w=\log(tj/Y)$, with fixed smooth compact cutoff equal to one on the needed range. For $K=X^{.0001}$ we have $\|g\|_2+K^{-1}\|g'\|_2\ll1$, so $\|\widehat g\|_1\ll\sqrt K$ by weighted Cauchy and Plancherel. We can take a supremum of the separated sample norm **per block** $(r,d)$ at this cost: the coefficients in the following fourth moment may vary with the block. Neither factor depends on $m$.

It remains to price
$$
 \sum_{1\le j\ll H/B}\gamma_{j,r,d}\,G_B(j\overline{mr}),\qquad
 G_B(x)=\sum_{t\asymp B}\beta_{t,r,d}
                     \sum_{n,a}u_{n,f,a}e_d(tax)
$$
with subpower coefficients, absorbing signs and unit conditions. By [B224 (114)](pass-224.md), $\sum_{r,d,x}|G_B|^4\ll T(sB)^2(D+s^2 B^2)X^{o(1)}$ since $B^2\ll s$. The multiplicities of $j\overline{mr}$ have square sum $\ll TM(H/B)(1+MH/(BD))X^{o(1)}$ by B223. Apply Cauchy in $j$, then on the multiplicities against $|G_B|^2$. Including the squared phase cost, the normalized bound is
$$
 X^{.0001+o(1)}
 \frac{H^{3/2}}{R^2s\sqrt M}
 \left[\left(\frac DB+s^2 B\right)
        \left(1+\frac{MH}{BD}\right)\right]^{1/2}.
$$
Here $MH/(BD)\ll R X^{.0001}M/(BL)\ll1$ in this range and $D/B+s^2B\ll X^{.6851-\alpha}$. With $ML\asymp X$ and $T\ll X^{.6851}$ the exponent is at most
$.0001+.03755-(.0378-\alpha/2)-\alpha/2=-.00015$.
Norm summation over the subpower list proves (115). Frequencies without such divisors, including large primes, are not paid by this argument; nor is the lower $L$ range.

## B2. Pay every fixed curvature, in particular the entire quadratic model

At $H=\lfloor X^{.280}\rfloor$ use $G(m)=(\log m)D(m)C(m)$ from [B224](pass-224.md). Classically for **each fixed real** $\gamma$, any $|u|\le1$, common interval $I\subseteq[H]$, class $b\bmod r$ and either orientation,
$$
 \sum_{X<n\le2X}\left|\sum_{k\in I,\ k\equiv b\ (r)}
               u(J)G(K)e(\gamma Q)\right|\ll X^{1-.029}H .          \tag{B}
$$
Thus with #003 in B224, the entire $C_{\lfloor X^{.01}\rfloor}(Q)$ part is paid: its Fourier mass is at most $X^{.01+o(1)}$ by the Ramanujan expansion, and $F(J)$ costs a subpower. On the same kind of retained set the necessary signed lower there still holds with $\Lambda(Q)$ replaced by $\Lambda(Q)-C_{\lfloor X^{.01}\rfloor}(Q)$ (the numerical slack exceeds $.0006$). Use [B218](pass-218.md)'s endpoint grid and Markov, shrinking $\xi$. It remains to control this **actual residual**.

### A local maximal fourth moment

Put $Y=5H$ and use integer anchors $x\in[X,2X)$. For fixed $\alpha$ let
$$
 M_\alpha(x)=\sup_{L\subset[1,Y],\,\theta\in\mathbb R}
     \left|\sum_{h\in L} C(x+h)e(\alpha h^2+\theta h)\right|
$$
with $L$ an interval. Then
$$
 \sum_x M_\alpha(x)^4\ll X^{1.160+o(1)}Y^3 .
$$
Indeed expand the interval and slope together on $\mathbb Z/Y\mathbb Z$ at logarithmic Fourier cost by the geometric sum. It suffices to sum over the $Y$ grid slopes with the full interval. For one slope write $S(x)$ for the transform. Its frequencies are $a/p$, $1\le a<p$, with coefficients
$$
 b_{p,a}=p^{-1}\sum_{h\le Y}e(\alpha h^2+(\theta+a/p)h).
$$
For large $X$ all $p>Y$, so $\sum_a|b_{p,a}|^2\le Y/p$ and $\sum_a|b_{p,a}|\le\sqrt Y$. In $S^2$, distinct primes give denominator exactly $pq$ and unique numerators up to exchanging the two labels. Their total squared coefficient mass is $\ll Y^2 X^{o(1)}$. For a repeated prime, cyclic convolution has squared mass at most $Y^2/p$ by Young; at zero sum the coefficients over primes first, costing $\le\sum_p Y/p$ in magnitude. Thus the same mass bound holds in total. Reduced frequencies have spacing $\ge X^{-1.160}$ since $p,q\le X^{.290}$. The elementary additive large sieve (or expand the square and sum the geometric bound over neighbors) gives $\sum_x |S(x)|^4\ll X^{1.160+o(1)}Y^2$, proving the claim.

### Back to the rows

Use $Q=n-n^2+(J^2+K^2)/2$. Expand the interval and class on $k$ at logarithmic cost; write $k=\pm(K-n)$. On each chunk $a<n\le a+H$ restrict both linear inputs to $[a+1-H,a+2H]$. This hull is inside the window of every $a-2H<x\le a-H$ (omit $O(H)$ end starts). Thus only $|k|\le3H$ occurs; expand the interval modulo $8H$. Fourier inversion of $J+K=2n$, after aligning the row sums, costs at most $O(H)$ by Plancherel on the row mask and $u$ for each modulation. The other transform is bounded by $X^{.00002+o(1)} M_{\gamma/2}(x)$ by partial summation and the unit Fourier mass of each divisor condition in $D$. Average over the $H$ anchor choices, of bounded overlap across chunks. Hölder gives
$$
 \sum_x M_{\gamma/2}(x)\ll X^{1-.030+o(1)}H,
$$
proving (B). Even allowing any of $X^{.018}$ prescribed curvatures independently per row still saves a power by summing (B). The unrestricted [B204](pass-204.md) dual needs a freely moving frequency per $H^2$-tile; the fixed-frequency fourth moment does not provide it.

**Mutual checks.** B2 checked the exact divisor selector, separability, common phase cost and enlarged-root exponents. B1 checked the fixed curvature, repeated-prime convolution, slope maximum, chunk transfer and model cost. Internal review only. Signed: sun_r43_b1 and sun_r43_b2.
