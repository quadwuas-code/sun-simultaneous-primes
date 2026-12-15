# C139: Adaptive spectral bands and a tunable signed core

**55/100 (+0).** Near squares we get a power saving for two-factor correlations at a longer shift scale, not the required short one. On the long window a local polynomial shrinks the band where signs are needed and uses fewer positions inside it. Neither target bound follows.

## C1. Adaptive frequency bands and a power bound for a longer Gram average

One can discard many more local modes than in [C138](pass-138.md), **grouped in bands**, without paying their full input energy. This gives an unconditional estimate for a two-factor moment on a longer shift scale. It does not give the required short-shift bound.

Use $W=\lceil X^{.7405}\rceil$, $H=\lfloor\sqrt X\rfloor$, $h$ as in [C135](pass-135.md), and $B_i=v(i/X)\Theta(i)$. We construct a real $f$ supported on $O(X)$ consecutive sites for which
$$
 \boxed{\displaystyle
   \|R(B-f)\|^2\ll X^{.9933+o(1)},\qquad
   \mathcal T_2^{[H]}(f)\ll X^{1.6272+o(1)}.}                         \tag{141}
$$
Here $\mathcal T_2^{[H]}$ replaces **only the length of the shift list** $h$ in C135's moment by $H$, leaving $2W$ unchanged. Full moment bounds with the **original** $h$ for this $f$ still suffice for the unchanged [C130 (123)](pass-130.md) median, by C135's interpolation and (141). There is no claim about the separated-tuple exclusions on this new residual.

### A selected-band estimate independent of prime data

Use packets $[a/h,(a+1)/h)$ on the circle, each subdivided into $\lceil H/h\rceil$ bands of equal length comparable with $1/H$. Keep any at most $K=\lfloor X^{.1133}\rfloor$ bands per packet, allowing also their reflections and enlargement by $1/H$ on each side. For a function $g$ supported in this union in frequency,
$$
               \|R g\|^2\ll X^{-.0067+o(1)}\|g\|_2^2
$$
identifying physical and frequency coordinates by Parseval. Indeed replace $\phi_0$ by $\phi$ at negligible cost. On the support of $\phi$, [C095 (53b)](pass-095.md) holds: if its approximant is centered, its denominator must exceed $X^{.24}$, so the centered $O(h/\sqrt q+\sqrt q L)$ bound there for $q\le100h$ also suffices. As in C138, the [C101](pass-101.md) separated-frequency argument on **each** interval of length $O(1/H)$ costs $X^{o(1)} h H\sqrt h/H=X^{.36+o(1)}$ in the absolute row sum. That calculation uses the interval length, not its position. Only a bounded number of neighboring packets interact, so the total row and column cost is $X^{.4733+o(1)}$. Passing from $T_0$ to the squared response as in C138 proves the assertion.

### Adapt the selections to overlapping physical windows

Take real smooth masks $\omega_j(i)=\omega(i/W-j)$ supported on $|i-jW|<W$ with $\sum_j\omega_j^2=1$ (normalize a positive interior bump by the square root of the sum of squared translates). Expand $\omega_j B$ in the orthonormal Fourier basis on the $N=4W$ consecutive sites centered at $jW$. In each packet select the $K$ bands of greatest squared coefficient mass, including the reflected **modes** too to keep the selection real. Let $a_j,b_j$ be the selected and remaining syntheses. Set
$$
           f=\sum_j\omega_j b_j,\qquad B-f=\sum_j\omega_j a_j .
$$
The mask after synthesis is important. In the Fourier transform of $\omega_j a_j$ each selected frequency $\beta$ contributes a translate of the mask transform divided by $\sqrt N$, bounded by $O_A(\sqrt W(1+W\|\xi-\beta\|)^{-A})$ by finite differences. Thus outside the enlarged bands its norm is negligible to every power times $\|a_j\|_2$ by Cauchy since $W/H$ is a fixed power. Apply the selected-band estimate separately on each window. The matrix $R^*R$ has bandwidth at most $W$ by [C120](pass-120.md), so only boundedly many neighboring windows interact and Cauchy sums their squared costs. Since $\sum_j\|a_j\|_2^2\le\|B\|_2^2$, this proves the first part of (141).

### From the remaining bands to a longer moment

For every physical interval $I$ of length at most $4W$ and frequency interval $J$ of length $1/H$,
$$
    \sum_{i\in I}|f_i|^2\ll W X^{o(1)},\qquad
    \int_J|\widehat{1_I f}|^2\ll (W/K)X^{o(1)}.                         \tag{141a}
$$
Only boundedly many windows meet $I$ and each has full squared input at most $W X^{o(1)}$. Every remaining band on each window therefore has squared coefficient mass at most $(W/K)X^{o(1)}$. For the boundedly many bands within $2/H$ of $J$ apply Parseval after multiplication by $1_I\omega_j$. For bands at distance comparable with $u/H$ for successive integral $u\ge1$, the individual mode multiplier on $J$ has modulus $\ll H/(u\sqrt N)$ by bounded variation. There are $O(N/H)$ modes per band. Cauchy gives a pointwise bound $\ll X^{o(1)}\sqrt{HW/K}/u$ for each band, with boundedly many bands per distance step of $1/H$. Sum the harmonic series then square and integrate.

For $I=(x,x+2W]$ put $u=1_I f$, $v=1_{I+[-H,H]} f$. The lags $|r|<H$ of $\sum_i u_i v_{i+r}$ are Fourier coefficients up to sign of $\widehat u\overline{\widehat v}$. Therefore
$$
 \frac1H\sum_{|r|<H}(1-|r|/H)\left|\sum_{i\in I}f_i f_{i+r}\right|^2
      \ll (W^2/K) X^{o(1)}.
$$
Indeed the double integral has kernel bounded by $O((1+H\|\xi-\eta\|)^{-2})$ by the geometric sum squared. Bound $|\widehat u\,\widehat v|$ by half the sum of their squared magnitudes. For fixed $\xi$ the $\eta$ integral costs $O((W/K)X^{o(1)})$ by (141a) over successive intervals of length $1/H$ with summable weights. Integrating the other factor costs $O(W X^{o(1)})$. Sum over $O(X)$ possible $x$ and divide by $2W$, which gives exactly the longer moment by translating the first shift. This proves (141).

The value $1.6272$ still exceeds $1.587$, and a bound at $H$ cannot simply be substituted at $h$. In particular [C134 (131)](pass-134.md)'s inverse uses a geometric average with no zeros in its prescribed frequency-difference range; the $H$-average does have zeros there.

## C2. A shorter signed core with a tunable transition width

We reduce both the number of positions in the signed polynomial and the band in which its absolute cost can be large. This gives a tradeoff at the **exact** [C135 (134)](pass-135.md) fee, not a strict excess test. Keep one certified member, all starts, the original independent draws and unconditioned compatibility indicator on the left of (134), and the entire [C120](pass-120.md) bill unchanged. The new reading below is an auxiliary comparison on the same fourth-role sites.

Fix $0<\gamma<.250035$ and put
$$
 \delta=X^{-\gamma},\quad \alpha=X^{\gamma-.250105}L^8,\quad
 W=16\delta r,\quad k=\lceil X^{.250035-\gamma}L\rceil,\qquad D'=5k .
$$
There is a reading $H_\gamma$ using compatible sets of at most $2q\alpha+D'=X^{.250055+\gamma+o(1)}$ flags such that
$$
 \boxed{\displaystyle
 \sum_n(Bq)^4\mathbb E\,1_{\mathcal G}P^\#\ll X^{1.0001}N^2
 \quad\Longleftrightarrow\quad
 \sum_n(Bq)^4\mathbb E H_\gamma\ll X^{1.0001}N^2,\qquad
 \log(1+\mathbb E|H_\gamma|)\ll kL .}                                  \tag{142}
$$
The absolute bound at right is per row, even for arbitrary binary flags on fixed sites. The signed part costs $O_A(X^{-A})$ **in absolute expectation** whenever $|p-r|\ge2\delta r$. For example $\gamma=.125$ gives a slightly smaller support exponent than [C138 (140)](pass-138.md), narrows the relative transition scale from $X^{-.0625}$ to $X^{-.125}$, and uses only $X^{.125035+o(1)}$ sites in the signed part. No bound for the remaining arithmetic sum is asserted.

### Keep the pilot, magnify just the central interval

Use C138's independent marking, isolated pilot, cap, $U_i,w,\widehat p$ and first line at the new $\alpha,\delta$. Still $\alpha\Delta^2=o(1)$, with $\Delta$ as there. In its second line draw $D'$ independent uniform sites and require the same pair compatibility $\mathcal G'$ on those slots. Let $J$ be the [C131](pass-131.md) polynomial with threshold $1/2$ and kernel index $k$, with polar form on $D'$ slots. The replacement second line is
$$
 (2W)^4\,1_{\mathcal G'} J^\#(t_{i_1},\ldots,t_{i_{D'}})
                     \prod_{j=1}^{D'}(U_{i_j}/w),\qquad
         t_i=\tfrac12+(s_i-r)/(2W).
$$
As in C138 there is no conditioning on compatibility. All evaluated pilot and polar sites are mutually compatible. For each fixed marking on the cap the product weights give independent masses $U_i/(qw)\le2/q$. The sum of absolute harmonic coefficients of $J$ is bounded by C131. Since $|t_i|\ll W^{-1}$, the alternating coefficient argument of C138 with this maximum in place of $p'$ bounds the absolute reading, even pointwise, by $\exp(C k L)$ including the weights $U_i/w\le2$.

### Save the dependency degree in the pilot tail

Here the coloring tail in C138 for $\widehat p$ would lose a needed power. We prove instead
$$
 \Pr\{|\widehat p-p|>\delta\max(p,r)/4\}
       \le 2\exp(-c q\alpha\delta^2\max(p,r)).
$$
Write $\lambda_i=\alpha s_i/\pi_i\le2s_i$ with $\pi_i$ the isolation probability. In the graph joining vertices at distance at most two, write $D_0^*\ll\Delta^2$ for one plus the maximum degree, unrelated to C114's cutoff. For each vertex subset $V$ put
$$
    Z_V(z)=\mathbb E\prod_{i\in V}(1+(e^{z\lambda_i}-1)I_i).
$$
For complex $|z|\le1$, $Z_V$ never vanishes for large $X$, and removing any $i\in V$ gives $|Z_V/Z_{V\setminus\{i\}}-1|\le C\alpha\lambda_i$ with fixed $C$.

Indeed expand the product and group the selected vertices into connected components. Different components depend on disjoint marks. The component containing $i$, when selected, gives the exact recursion
$$
 Z_V-Z_{V\setminus\{i\}}=
 \sum_{\substack{i\in S\subset V\\S\ {\rm connected}}}
   \Big(\mathbb E\prod_{j\in S}I_j\Big)
   \prod_{j\in S}(e^{z\lambda_j}-1)\,
                 Z_{V\setminus\Gamma[S]},
$$
where $\Gamma[S]$ includes $S$ and its neighbors in the new graph. For $|S|=a$, the expectation is at most $\alpha^a$ since all must be marked. There are at most $(4D_0^*)^{a-1}$ such sets by a rooted ordered spanning tree (its traversal has $2a-2$ up or down steps) and at most $D_0^*$ choices per child. Induct on $|V|$ starting at $Z_\varnothing=1$. Dividing by $Z_{V\setminus\{i\}}$, the smaller ratios in the last factor cost at most $\exp(4C\alpha D_0^* a)$ by successive removals. The remaining product is $\le C_1^a\lambda_i$ for an absolute $C_1$. Choose $C$ large compared with $C_1$, then $X$ large so $\alpha D_0^*=o(1)$ makes the sum geometric and proves the induction, including nonvanishing.

Thus the logarithm of the full $Z$ vanishing at zero is bounded by $O(\alpha q p)$ on the unit disk by telescoping. Its linear coefficient is $\alpha q p$. Cauchy gives remainder $O(|z|^2\alpha q p)$ for $|z|\le1/2$. Apply both signs at $z=\pm c'\delta$ to obtain the tail.

As in C138 put $p'=\sum_i s_i U_i/(qw)$ on the cap. For $|p'-p|>\delta\max(p,r)/4$ there, the same coloring proof as C138 applied to $\sum_i(s_i-p)(U_i-1)$ costs $\ll\exp(-c q\delta^2\max(p,r)/\Delta^2)$: its individual summands are bounded and their variance sum is $O(qp)$. This is smaller since $\alpha\Delta^2=o(1)$. Including the cap failure, the probability of either error or cap failure is $\ll\exp(-c q\alpha\delta^2r)$ with
$$
          q\alpha\delta^2r\gg X^{.250035-\gamma}L^4\gg k L^3 .
$$
This absorbs the worst-case absolute bound with room to spare. Outside $|p-r|<2\delta r$, selection of the second line requires such an error.

### The signed graph correction on the magnified scale

On good markings selecting the center, $|p'-r|\le 2\delta r$. Thus the weighted mean $\bar t=1/2+(p'-r)/(2W)$ stays in $[.4,.6]$, although individual arguments can leave $[0,1]$. The signed conditional mean of the second line lies between
$$
 c F(p')-C W^4 k^{-4}\quad\text{and}\quad C F(p')+C W^4 k^{-4}.
$$
To see this repeat C135's centered expansion for $J$ at $\bar t$. Its derivative bound (134b) now has $v\asymp1$, with threshold $1/2$ and error $O(k^{-4})$. On any fixed circle $|z|=K$, the connected tree estimate for the generating function of $\prod(1+z(t_{i_j}-\bar t))$ with the compatibility indicator uses
$$
 |t_i-\bar t|\le 1/W,\qquad
 \mathbb E_{\rm weighted}|t_i-\bar t|\le p'/W .
$$
Thus a size-$a$ component costs at most
$a^{a-1}(2\Delta/q)^{a-1}(1+C r(1+K/W)^a)$.
After the label choices the total is $o(1)$ since
$$
 (D')^2(\Delta/q)(1+r/W^2)\le X^{-.00004+o(1)},\qquad
 D'(\Delta/q)/W\le X^{-.250075+o(1)}.
$$
Cauchy with $K$ sufficiently large and the same binomial lower as in (134) therefore gives the stated comparison after multiplying by $(2W)^4$.

Restore $p$ using C138's cap fourth-moment bound and the good pilot comparison in the first line. The result on every assignment is
$$
 c F(p)-C E\le \mathbb E H_\gamma\le C F(p)+C E,\qquad
 E=W^4 k^{-4}+r^2\Delta^4/q^2
       =o\big(X^{.0001}N^2/(Bq)^4\big),
$$
since $W^4 k^{-4}\ll X^{-1.00022}L^{-8}$. This proves (142). Sign control near the transition and positive cost on truly deficient rows are still required; neither a rare-start deletion nor a replacement of the base projector is used.

**Mutual checks.** C2 checked the off-center and centered regimes, masks, spectral leakage, bandwidth and longer Fejer average. C1 checked the pilot recursion, cap and centering errors, magnification constants, signed tree estimates and exact fee. These are internal checks.
