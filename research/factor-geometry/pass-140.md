# C140: A short-minus-long variance and a sharp sign cost

**55/100 (+0).** A one-sided difference of short and long correlation averages now suffices near squares. In the long window the support versus logarithmic sign-cost tradeoff is sharp on universal binary inputs. Neither is a proof of the corresponding arithmetic bound.

## C1. Subtract the longer moment at unit coefficient, not as a substitute

Keep the unchanged [C130 (123)](pass-130.md) median. Use the **actual adaptive residual** $f$ of [C139](pass-139.md), $W=\lceil X^{.7405}\rceil$, $H=\lfloor\sqrt X\rfloor$, $h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor$, $\ell=\lfloor H/h\rfloor$, $g=\ell h$. Write
$$
  V(r)=\frac1{2W}\sum_{x\in\mathbb Z}
       \left|\sum_{x<i\le x+2W}f_i f_{i+r}\right|^2,\qquad
  p_s(r)=\frac1s(1-|r|/s)_+.
$$
We obtain a **one-sided** sufficient test
$$
 \boxed{\displaystyle
 \sum_{X^{.086}<|r|<g}\big(p_h(r)-p_g(r)\big)V(r)
                 \ll X^{1.5869}
       \quad\Longrightarrow\quad \text{C130 (123)}.}                    \tag{143}
$$
In particular all the lags $h\le |r|<g$ enter with **negative** weights. This is a variance comparison, not the assertion that a longer average bounds a shorter one. The arithmetic upper is open.

### An averaged operator estimate with no prime assumptions

On any frequency interval of length $1/g$ the squared operator norm of $R$ restricted to that interval is $\ll X^{-.120+o(1)}$ by C139's single-band proof: $g\asymp H$, so the row cost is $X^{.36+o(1)}$ before applying positivity. For $T_b$ translating a vector by the integer $b$ in physical coordinates, we claim for **every** vector $u$,
$$
 \frac1\ell\sum_{a=0}^{\ell-1}\|R T_{ah}u\|^2
                     \ll X^{-.120+o(1)}\|u\|^2.                         \tag{143a}
$$
It suffices to prove this on one frequency packet of length $1/h$. Indeed [C134](pass-134.md) gives support $|\xi-\eta|\le3/(4h)$ modulo one for the frequency kernel of $C=R^*R$. Translations preserve frequency support, so only boundedly many neighboring packets interact and Cauchy suffices.

Divide the packet into $\ell$ bins of length $1/g$ with left endpoints $\xi_j=\xi_0+j/g$, $0\le j<\ell$, and write $u_j$ for the restriction to bin $j$. On that bin the phase of $T_{ah}$ is, up to a common phase and a choice of sign,
$$
            e(aj/\ell)\sum_{b\ge0}\frac{(2\pi i)^b}{b!}
                       (a/\ell)^b \big(g(\xi-\xi_j)\big)^b .
$$
Use the triangle inequality over $b$ in the root mean square on the left of (143a), removing $(a/\ell)^b$ by its bound one. For each $b$ orthogonality in $a$ gives the sum over $j$ of the squared responses to the individual bin vectors multiplied by $\big(g(\xi-\xi_j)\big)^b$. This is $\ll X^{-.120+o(1)}\sum_j\|u_j\|^2$ uniformly in $b$. The factorial series is summable, proving (143a).

### Transpose the exact difference of Gram squares

Let $A^{[s]}_{ij}=s^{-1}\sum_{0\le t<s}f_{i+t}f_{j+t}$ and $w_{ij}=(1-|i-j|/(2W))_+$. Use [C134 (131)](pass-134.md)'s **original short inverse** $J$. For each $a=0,\ldots,\ell-1$ define
$$
             Z^{(a)}_{ij}=A^{[h]}_{i+ah,j+ah}-A^{[g]}_{ij}.
$$
Applying (131) to each common translate gives exactly
$$
 \frac1\ell\sum_a\sum_{i,j} J_{i+ah,j+ah} Z^{(a)}_{ij}
          =\|Rf\|^2-\frac1{\ell^2}\sum_{a,b}\|R T_{(b-a)h}f\|^2.
$$
The subtracted term is $O(X^{.880+o(1)})$ by (143a) at each fixed $a$ and $\|f\|^2\ll X^{1+o(1)}$. On the other hand,
$$
 \frac1\ell\sum_a\sum_{i,j} w_{ij}|Z^{(a)}_{ij}|^2
   =\mathcal T_2^{[h]}(f)-\mathcal T_2^{[g]}(f)
   =\sum_r(p_h(r)-p_g(r))V(r).
$$
The first identity is the variance formula since the long matrix is the mean of the short translates and $w$ is translation invariant. The second is C139's lag expansion. In particular the full difference is nonnegative. By (141a), $V(r)\ll X W X^{o(1)}$ for $|r|\le X^{.086}$, so restoring these lags costs only $X^{1.5865+o(1)}$.

Under (143), Cauchy in $a,i,j$ with $w\ge1/2$ on the bandwidth of $J$ and $\|J\|_{\rm HS}^2\ll X^{.400+o(1)}$ gives $\|Rf\|^2\ll X^{.99345+o(1)}$. By (141) and C130 this proves the implication. Also $\mathcal T_2^{[g]}(f)\ll X^{1.6272+o(1)}$ by C139 since $g\asymp H$ and $g\le H$. Thus even
$$
 \mathcal T_2^{[h]}(f)
       \le (1+X^{-.041})\mathcal T_2^{[g]}(f)+O(X^{1.5869})
$$
would suffice. Neither this comparison nor the original signed median is proved; no guarantee at the square centers is inferred.

## C2. The sharp width versus sign cost, even near the threshold

[C139 (142)](pass-139.md) permits a longer pilot to shorten the signed core. We prove that its exponent tradeoff is **sharp for universal comparisons**. Even shrinking the region where cancellations are needed cannot remove the exponential price on every binary input. This is not an obstruction proved on actual primes near the threshold. The separate [C137 (138)](pass-137.md) obstruction on genuine prime data concerns the original polar form on rich rows, not this new reading.

Freeze a row's sites, graph and $a_i=(\log Q_i)/B\in[1/2,1]$ as in [C136](pass-136.md). For arbitrary bits $x_i$ put $s_i=a_i x_i$, $p=q^{-1}\sum_i s_i$,
$$
 F(p)=(r-p)_+^4,\qquad \epsilon=\frac{X^{.0001}N^2}{(Bq)^4},
 \qquad D_*=\sqrt r\,\epsilon^{-1/4}.
$$
Fix $0<\gamma<.250035$, $\delta=X^{-\gamma}$, and use C139's $\alpha,k$, with
$$
 m=\lceil2q\alpha\rceil+5k=X^{.250055+\gamma+o(1)},\qquad
 \ell=D_*^2/m=X^{.250035-\gamma+o(1)}.
$$
Let $H=\sum_j H_j$ be any real signed sum with each term using at most $m$ bits, and put $\mathcal A(x)=\sum_j|H_j(x)|$. Normalized weights of randomized readings are included in the terms. Splitting on decision leaves allows adaptive tests with that many flag queries. Assume on **every** assignment
$$
              cF(p)-C\epsilon\le H(x)\le C F(p)+C\epsilon
$$
with fixed $0<c<C$. Then
$$
 \boxed{\displaystyle
       \max_x\log(1+\mathcal A(x))\gg_{c,C}\ell .}                         \tag{144}
$$
If that maximum is at most $X^{.250035-\gamma+o(1)}$, then (144) holds even with the maximum restricted to $|p-r|\le r\delta/L^6$. In particular this applies to C139 with $\mathcal A=\mathbb E|H_\gamma|$. Thus at the indicated widths its **logarithmic** absolute cost has the best possible exponent. There is no assumption that arbitrary bits preserve the arithmetic certificate; the assertion is about the comparison once the sites are fixed.

### Complex continuation of the bit average

For independent Bernoulli bits of parameter $z\in[0,1]$ let $A(z)=\mathbb E_z H$, a polynomial of degree at most $m$, and $\mu=q^{-1}\sum_i a_i$. C136's centered fourth estimate and Jensen give the same two-sided comparison with $F(\mu z)$ in place of $F(p)$, changing constants. For complex $\theta$ write $z=\sin^2(\theta/2)$. Expanding each expectation on its own bits and taking absolute values gives
$$
     |A(z)|\le (\cosh(\Im\theta))^m\,\mathbb E_{z_*}\mathcal A,\qquad
     z_*=\frac{|z|}{|z|+|1-z|}.
$$
Indeed $|z|+|1-z|=\cosh(\Im\theta)\ge1$; unused bits need not be expanded.

Put $\theta_0=2\arcsin\sqrt{r/\mu}$ and
$$
      G(t)=\epsilon^{-1}A\big(\sin^2((\theta_0+t/D_*)/2)\big).
$$
Take a small fixed $\kappa>0$ and $R_0=\kappa\ell$. Throughout $|t|\le R_0$ we have
$$
       \frac{R_0}{D_*\sqrt r}
          =\frac{\kappa\epsilon^{-1/4}}m\ll\frac{\delta}{L^7},
       \qquad |\mu z_*-r|\ll r\delta/L^7.
$$
The first uses $m\ge2q\alpha$, $B=2L$ and $N\asymp X^{.50016}$; the second follows by differencing the squared sines near $\theta_0\asymp\sqrt r$ and using the cosh identity.

Suppose $\mathbb E_{z_*}\mathcal A\le \exp(\kappa^2\ell)$ for every point of this disk. Then
$$
       |G(t)|\le\epsilon^{-1}\exp(\kappa^2\ell+mR_0^2/(2D_*^2))
                    \le\exp(2\kappa^2\ell)
$$
eventually since $\ell$ beats all log powers. The Taylor polynomial $P$ through degree $d=\lceil5\kappa^2\ell\rceil$ at zero approximates $G$ within one on $[-R_0/2,R_0/2]$ by Cauchy's geometric tail. Write $U=R_0/2$. On this real interval the derivative of $\mu\sin^2(\theta/2)$ in $\theta$ is comparable with $\sqrt r$. Therefore
$$
       c_1(-t)_+^4-C_1\le P(t)\le C_1(1+(-t)_+^4)
                       \qquad(|t|\le U)
$$
with constants independent of $\kappa$.

### Why this Taylor degree cannot suffice

Set $a=U/d\sim1/(10\kappa)$ and $J(s)=a^{-4}P(U\sin(s/d))$. For $a\ge1$ this is a trigonometric polynomial in $s/d$ of degree at most $d$, bounded by $C_2(1+|s|)^4$ on the whole real line. Thus $|J^{(5)}(s)|\ll1$ on $|s|\le1$, uniformly in $a,d$, by [C132](pass-132.md)'s reproducing kernel: multiply each frequency $j/d$ by $(ij/d)^5\psi(j/d)$ with a smooth cutoff equal to one through absolute frequency one. Twelve finite differences give kernel decay $O((1+|s|)^{-12})$ on a centered period, which integrates against the given growth bound.

For small fixed $b>0$, $|J(jb)|\ll a^{-4}$ for $j=0,\ldots,4$, but $J(-b)\ge c_1(b/2)^4-C_1a^{-4}$. The fifth difference from $-b$ to $4b$ is $O(b^5)$. Choose $b$ sufficiently small and then $\kappa$ sufficiently small; the last three estimates contradict each other. Some real Bernoulli law $z_*$ in the indicated range therefore has $\mathbb E_{z_*}\mathcal A>\exp(\kappa^2\ell)$, proving (144).

Finally on that law the probability of $|p-r|>r\delta/L^6$ is at most
$$
             2\exp(-c' q r\delta^2/L^{12})
$$
by the independent bounded-summand exponential estimate used in C138, since the mean is within $O(r\delta/L^7)$. The exponent $.50014-2\gamma$ is strictly greater than $.250035-\gamma$. Under the stated global cap the contribution of these assignments is negligible. This proves the localized claim. At no point does a lower bound for **absolute** cost bound the signed expectation in (134), or remove a single deficient start from the unchanged C120 target.

**Mutual checks.** C2 checked the packet expansion, phase orthogonality, operator support, inverse transpose, variance identity and lag costs. C1 checked complex Bernoulli normalization, the local Taylor window, fifth difference and concentration exponents. Both checks are internal; council follows separately.
