# B152: Wider major arcs and a reflected Type II extractor

**R29. Team B 45/100 (+0) on the two-prime target.** The enlarged arcs keep the same mass on every high-half start. In the separate short window, a new extractor approximates the true reflected sign at the hit scale and resists polynomial twists on typical intervals. Neither result closes its signed remainder.

## B1. Simultaneous prime twists enlarge the actual major arcs

Keep [B151 (7)](pass-151.md)'s **actual** $F,G,\kappa,W_A$ and its [external #003 input](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not independently replayed. The same formula holds with the arcs enlarged to
$$
 \boxed{\displaystyle
 \mathfrak M_1=\bigcup_{q<A=n^{.08}}\ \bigcup_{a\bmod q}^{*}
 \{\|\alpha-a/q\|\le B_q/n^2\},\qquad B_q=n^{.166}/q .}                 \tag{8}
$$
In particular the **signed integral on the added band** is $o(W_A)$ for every start. The exponent $.166$ comes from $2(1-7/8)>.166(3/2)$, not from a distribution estimate for every twist of a single prime variable at the smallest floor. The complement of (8) still needs B151's bound.

### 1. A square mean at the rational centers

All four factors are units here. Expand $e(ay/q)$ on those units in Dirichlet characters, with principal term $\mu(q)/\varphi(q)$. Write $F_\chi(\beta)$ for the defining sum of $F$ weighted by $\chi(y)e(\beta y)$ in place of its original phase, and $B=1+n^2|\beta|$. For all nonprincipal $\chi$ we have
$$
                |F_\chi(\beta)|\ll n^{1.75+o(1)} B^{1/2}.             \tag{9}
$$
Indeed for any fixed $\epsilon>0$, throughout $|t|\le n^{50}$ a dyadic prime sum with weight $\chi(p)p^{it}$ at length $M\ge A/2$ is $O_\epsilon(M^{7/8+\epsilon}L^{O(1)})$, also on subintervals. This is [B150](pass-150.md)'s shifted Perron proof at $7/8+\epsilon$ (choose the logarithm disks strictly inside the strip). For a principal character the same holds after subtracting the integral $u^{it}du/\log u$ on that interval, by the pole term followed by partial summation. Equivalently apply Perron to $-L'/L(s-it,\chi)$ first to get the integral of $u^{it}du$ for the log-weighted sum; only then remove the log. At high twist take height between $M^2$ and $2M^2$ at distance at least one from $|t|$; if the pole is outside, its integral at the endpoint is itself $O(1)$.

On $J$ clip every factor to $[A,n^{1.28}]$. There the positive part in $w_4$ is unnecessary: any two exponents sum to $\le1.84+o(1)$ and three sum to $\le1.92+o(1)$. Thus one has a fixed sum of products of one-variable bounded-variation weights. Order the variables with factor $1/4!$ over all labelings and use inclusion-exclusion for equal primes. In each dyadic box of contributing sizes, a block repeated $h\ge2$ times costs at most $O(M)$ trivially, which fits $M^{7h/8}$. Singleton blocks take the twisted estimate. The product of lengths with multiplicity is $\asymp n^2$.

Separate the product cutoff and the residual phase by Fourier inversion in $\log(y/n^2)$. Use a smooth version of $1_J$ passing between the two neighboring integers at each boundary, with transition width $\asymp n^{-2}$ in log coordinates and exact values at every integer. Its transform after modulation by $e(\beta y)$ has absolute integral $O(B^{1/2}+L)$: up to $100B$ by Plancherel and Cauchy, then $O(1/|t|)$ pointwise by integrating the full nonstationary phase once, since the cutoff has bounded variation. Beyond $n^{50}$ successive integrations by parts make the tail $O(n^{-20})$. These facts prove (9).

By orthogonality in $a$, the nonprincipal part has squared norm $\ll q n^{3.5+o(1)}B$ on reduced numerators: the character coefficients of the unit phase have squares summing to one. On the same numerators $G$ has squared norm $\ll n^{2+o(1)}$. Indeed include all numerators and count $k^2\equiv k'^2\bmod q$; over complete residue pairs there are at most $2q\tau(q)$ solutions by using $k-k',k+k'$ and allowing the factor two at even $q$. Cauchy thus bounds the total integrated nonprincipal cost by
$$
 n^{.75+o(1)}\sum_{q<A}q^{1/2}B_q^{3/2}
                    \ll n^{.999+o(1)}=o(W_A).
$$

### 2. Return the principal term to the genuine prime rows

For $k\in I$, define
$$
 T_q(k)=\int_{|\beta|\le B_q/n^2} F_1(\beta)e(-\beta Q)\,d\beta ,
$$
where $F_1$ denotes the principal term before its coefficient. It is independent of the character modulus in the unit range. Uniformly, replacing $F_1$ by B151's continuous integral $\mathcal F$ here costs $O(n^{-.0005})$.

To verify this, expand each untied prime measure as its continuous measure plus its difference from it. Treat ties by inclusion-exclusion as above, keeping each forced repeat block as a single discrete variable. Terms with **no** continuous variable obey (9), including the all-difference term. For products involving continuous measures the adjusted cutoff instead of $1_J$ costs $O(n^{o(1)})$ before integration: at fixed product $m$ of the other variables, the affected intervals have lengths $O(1/m)$ and their harmonic sum costs log powers. Integrating (9) costs $\ll n^{-.25+o(1)}B_q^{3/2}\le n^{-.001+o(1)}$.

For a mixed term with a continuous singleton use that singleton to change variables to the output $y$. Its measure becomes $dy/(m\log(y/m))$ restricted to the allowed singleton range. The integrated kernel $\int_{|\beta|\le B_q/n^2} e(\beta(y-Q))\,d\beta$ has absolute integral $O(1+L)$ over $J$. At fixed $y$ a repeat block saves at least $A^{-1}$ in the harmonic sum; otherwise take a remaining difference variable and apply partial summation on each dyadic interval against the harmonic factor and the two bounded-variation weights (its own and that of the eliminated singleton). The range condition cuts an interval, and the prime discrepancy above at $t=0$ thus saves at least $A^{-.1}$ up to log powers. All other harmonic sums cost log powers. This proves the uniform replacement.

The continuous integral after inversion is $K(\log_n Q)/L+O(n^{-.01})$ unless $Q$ is within $n^{2-.02}$ of an endpoint of $J$, and is $O(1)$ everywhere. Indeed the constant part of this density in the sinc kernel costs $O(n^{.02}/B_q)$ in tail error. For its Lipschitz remainder in the scaled variable $y/n^2$, bound the part within $B_q^{-1/2}$ absolutely and integrate by parts elsewhere, costing $O(B_q^{-1/2}+L/B_q)$. Here $B_q>n^{.086}$. There are $O(n^{.98})$ endpoint rows.

After summing over $a$ the coefficient on each prime row is $\mu(q)c_q(Q)/\varphi(q)$, $c_q$ the Ramanujan sum. Its absolute sum over $q<A$ is at most $n^{o(1)}$, by $|c_q(Q)|\le(q,Q)$ and the divisor bound. This pays all the preceding inversion errors even at endpoints. Now expand $c_q(Q)=\sum_{d\mid(q,Q)}d\mu(q/d)$ and use the prime progression estimate at $.90$ of B151, including partial summation for the Lipschitz density. There are $\le2^{\omega(d)}$ reduced roots, and $\sum_{d\mid q}d/\varphi(q)\le n^{o(1)}$, so the total error is $\ll n^{.90+.08+o(1)}$. Thus one may replace the scalar by its reduced mean $\lambda_q$ **before** replacing $K(\log_n Q)$ by $K(2)+o(1)$. The product evaluation in B151, with cutoff $A$ instead of $D$, gives (8). Moduli containing one of the four actual primes need a separate analysis.

## B2. A fixed-power extraction and local cancellation against every ordinary polynomial phase

Retain [B151](pass-151.md)'s $X,L,H,R,W,r$ and [B150](pass-150.md)'s additional [external Dirichlet input](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not independently recompiled. We change the extraction so that a short-interval Type II inverse theorem applies. This gives an estimate even for unknown, interval-dependent quadratic twists of the reflected input. A polynomial phase estimate is **not** the full five-direction estimate in B151.

### A raw linear extractor, without a moving cofactor denominator

Fix $z\ge4$, then take $X\to\infty$. Put
$$
 K=\lceil\sqrt z\rceil,\quad b=10^{-5}/K,\quad a=be^{-z},\quad
 \mathcal S=\{p\ {\rm prime}:X^a<p\le X^b\},\quad
 \mu=\sum_{p\in\mathcal S}1/p=z+o(1).
$$
With $h_r(m)=(-1)^{\#\{p\mid m:p\ {\rm prime},\ p\nmid2r\}}$, set
$$
 f(m)=f_{r,z}(m)=-\frac1\mu\sum_{p\in\mathcal S,\ p\mid m}h_r(m/p).
$$
Then $|f|\ll_z1$ on the shell and a fixed enlargement. On every [B125](pass-125.md) simultaneous good start, uniformly for its legal classes and intervals, writing $\mathbb E_N$ for the actual two-prime hit average,
$$
           \boxed{\mathbb E_N|h_r(M)-f(M)|\ll z^{-1/2}+o_z(1)}
             \qquad (M=n-k).                                          \tag{B}
$$
The implied leading constant is independent of $z$. The primes of $n(n+1)$ are absent automatically on hits. Here and below any limit $z\to\infty$ follows the limit in $X$.

Let $Z$ count distinct primes of $\mathcal S$ dividing $M$. We first prove
$$
 \mathbb E_N (Z)_K\le C\mu^K,\qquad
 \mathbb E_N e^{-\tau Z}\le C e^{-(1-e^{-\tau})\mu},
                       \quad \tau=\mu^{-1/2},                          \tag{B1}
$$
where $(Z)_K$ is the falling factorial. To see the first inequality, impose each ordered distinct product $d=p_1\cdots p_K\le X^{.00001}$ by $k\equiv n\bmod d$. The simultaneous offset progression now has length $\asymp |I|/(rd)$. Use [handoff 150](handoff-150.md)'s one-index upper square to sieve $P,Q$, omitting primes dividing $6rd$. Its local-product upper relative to the B125 lower for the original class is $\ll 1/d$: the missing $p\mid d$ cost $1+o_z(1)$ by $p>X^a$, and the fixed exponent cutoff change costs an absolute constant. The same radius $X^{.001}$ and cutoff $X^{.0001}$ have ample rounding room even at the reduced length, so this is a uniform bound per tuple. Summing proves the first inequality. For the second, independently sample each $p\in\mathcal S$ with probability $1-e^{-\tau}$. Sieve additionally against $M=0\bmod p$ for each sampled prime, now on the original progression. These primes lie below the cutoff. Each contributes a relative factor $1-1/(p-\nu_p(n))\le 1-1/p$ unless $p\mid 2rn(n+1)$, whose reciprocal mass here is $o_z(1)$. The same uniform upper holds for every sample since the number of forbidden residues is at most four. Averaging gives (B1).

Since $Z\le K+(Z)_K^{1/K}$, Jensen gives $\mathbb E_N Z\le\mu+O(\sqrt z)+o_z(1)$. Also $\mathbb E_N(\mu-Z)_+\le\tau^{-1}\mathbb E_N e^{\tau(\mu-Z)}\ll\sqrt z$ by (B1). Hence $\mathbb E_N|Z-\mu|\ll\sqrt z$. Except when a selected prime square divides $M$, one has $f(M)=h_r(M)Z/\mu$. The squares cost $o_z(1)$ by summing $O(|I|/(rp^2)+1)$ over these primes and using the actual lower as in B151. This proves (B). In particular no equidistribution theorem to these power moduli was assumed.

### A single unknown Archimedean twist

Let $X^{.04}\le Y\le X^{.06}$ be an integer, and $C,A>0$ fixed. For each fixed real $|t_0|\le X^C$, outside $O_{z,C,A}(XW^{-A})$ integer starts $x\in[X/2,3X]$ one has
$$
  \sup_{J'\subseteq(x,x+Y],\ q\le W^C,\ u\bmod q}
        \left|\sum_{\substack{m\in J'\\m\equiv u\ (q)}} f(m)m^{it_0}\right|
                      \le YW^{-A},                                    \tag{B2}
$$
where $J'$ is any interval. The constants are uniform in $t_0$; the exceptional set can depend on $t_0$.

Indeed repeat the smooth log-kernel estimate [B150 (B1)](pass-150.md) with $\delta=Y/(XW^D)$ for any fixed $D>0$, replacing $g_r(m)$ by $f(m)m^{it_0}$. We detail the changes. With $d=(u,q)$ the twisted cofactor series at $s$ is now simply
$$
    L(s,\chi)^{-1}
    \prod_{\ell\mid 2rd}(1-x_\ell)^{-2}
    \prod_{\ell\nmid 2rd}\frac{1-2x_\ell}{(1-x_\ell)^2},
                   \qquad x_\ell=\chi(\ell)\ell^{-s},
$$
up to the constant $h_r(d)$, with $\chi$ on the units modulo $q/d$; $p\in\mathcal S$ exceeds $2rd$. The absence of the moving denominator is essential to this formula. The kernel still restricts $|t|\le X^{.97}$ up to a power-saving tail by $Y\ge X^{.04}$. At $|t-t_0|\le E=\exp(L^{.20})$ the shift by $-L^{-.70}$ costs at most $O_z(\exp(b L^{.30}))$ on the prime polynomial. The remaining bound of B150 is $\exp(-L^{.30}+O_{C,D,z}(L^{.20}))$, so this range is negligible.

When $|t-t_0|>E$, the dyadic prime sum at frequency $t-t_0+\tau'$ with $|\tau'|\le\sqrt E$ is $\ll_{C,z} L^{O(1)}(X^{-.1a}+E^{-1})$ by B150's shifted Perron estimate, as the height is still at most a fixed power of $X$. The cofactor length is $\gg X^{1-b}/W^C\gg X^{.97}$, so its mean square over the translated height interval costs at most $O(L)$, uniformly in the extra Mellin translate $\tau'$, including for the omitted tail. This gives the same integrated square bound $\exp(-c L^{.20})$ for the smoothed sums. To remove smoothing, integrate the smoothed expression in its center over $J'$: as in B150 the error is $O_z(1+\delta X+\delta Y)$ by the bounded coefficients and kernel mass $1+O(\delta)$. The integral of its absolute value on $(x,x+Y]$ controls all subintervals. Summing this over $x$ costs $\ll XY\exp(-c' L^{.20})$ by bounded overlap multiplicity $Y+1$ and Cauchy. Choose $D>A+2$, sum the $W^{2C}$ progression choices and use Markov. This proves (B2).

### Allow the polynomial to vary with the interval

For any fixed integer $s\ge1$ and any fixed $A>0$, outside $O_{z,s,A}(XW^{-A})$ starts in the same range,
$$
 \boxed{\displaystyle
   \sup_{\deg B\le s}
    \left|\sum_{x<m\le x+Y} f(m)e(B(m))\right|^{*}\le YW^{-A}.}       \tag{B3}
$$
Here $B$ is any real polynomial and the star allows any subprogression of the interval. This holds simultaneously in $r\le R$ by increasing $A$ before the union.

Use [Matomäki, Radziwiłł, Shao, Tao and Teräväinen, Theorem 4.2(iii), pp. 39-40](https://arxiv.org/pdf/2411.05770v2#page=39) on finitely many comparable dyadic shells. This is their Type II inverse theorem, **not** an extension of their prime theorem down to $Y=X^{.04}$. Here $\alpha(p)=-1_{\mathcal S}(p)/\mu$ on primes, zero elsewhere, $\beta=h_r$, so $f=\alpha*\beta$ meets Definition 4.1(ii) by boundedness, with the smaller side between $X^a$ and $X^b$. One may take their $\epsilon=a/2$, circle test $e(t)$ of mean zero, and inverse parameter $W^{-A-2}$. Integer bad starts give bad real intervals of equal total measure by constancy on unit cells. The short-length alternative fails since $Y\ge X^{.04}$. Failure of (B3) on $\gg XW^{-A}$ starts would therefore give **one** $|t_0|\le X^{O_s(1)}$ and $\gg X W^{-O_{s,z,A}(1)}$ starts on which $e(B(m))m^{-it_0}$ has total variation $\le W^{O_{s,z,A}(1)}$ along a step of that same upper size. The witnessing progression itself has step $\ll_z W^A$ by the trivial bound on $f$. Split it modulo the variation step and apply partial summation on the resulting progressions, using (B2) with sufficiently large fixed constants for their least common multiple and the variation cost. This contradicts the lower. No union over a continuum of $t_0$ is involved.

This pays in particular the explicit quadratic obstruction from B151 on the extracted input. Neither (B3) nor the absolute replacement debit (B) licenses an expansion of the genuine quadratic prime indicator with unbounded Fourier mass, and neither by itself proves sign balance on an individual start.

**Mutual checks.** B2 checked the simultaneous Mellin bounds, unit orthogonality, continuous singleton and Ramanujan costs in B1. B1 checked the sampled and factorial bounds, low and high Mellin translates, and the Type II hypotheses and single common twist in B2. Internal review only. Signed: sun_r29_b1 and sun_r29_b2.
