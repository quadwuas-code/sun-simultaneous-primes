# B189: Adaptive descending truncation and a trilinear graph obstruction

**R36 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Cut the signed middle expansion without charging the tiny primes separately

Use [B188 (75)](pass-188.md)'s $r,s,Y,\beta$ and exact actual prime rows. For the middle part $w=d/d_0$, order its distinct primes by decreasing log exponent $u_1>\cdots>u_j$. Call $w$ retained if
$$
               \sum_{i=1}^l u_i+u_l\le c\quad(1\le l\le j).
$$
This includes $w=1$. Let $H_c$ be the part $r>\beta$ of (75), with **only the second term** $Y(s)$ multiplied by $1_{w\ {\rm retained}}$. Then on #003 an upper on the following finite range suffices for Council 185's $.00110$ non-gap test, with the usual limit order:
$$
\boxed{
\begin{array}{c|c|c|c}
 c&\text{largest possible }r\text{ in }H_c&
 \text{omitted signed upper}&
 \text{sufficient }\limsup_{\epsilon\downarrow0}\limsup_n H_c\\ \hline
 .405&.93475&.00128&.00104\\
 .375&.90475&.00202&.00030
\end{array}}                                                        \tag{78}
$$
These are alternatives. Neither last-column bound is proved. In particular no distribution theorem for primes to those levels is presumed.

### First crossings, including the remaining sieve

Expand the gap indicator by subsets of its actual prime factors, stopping each decreasing branch the first time the display fails. The remainder is a sum over such prefixes $w$ with coefficient $\mu(w)$ times the indicator of **no** further middle prime strictly below the last one, by summing all continuations. For $\ell=u_j$, $t=\log_n w$, we have
$$
                    c-\ell<t\le c.
$$
The preceding prefix satisfies the test and its last prime is at least as large as the new one. A singleton cannot fail. Thus $s+t>\beta$ whenever $Y(s)\ne0$ and no lower contribution changes. For retained nonempty prefixes $t\le c-b$, proving the upper ranges in (78).

Repeat [B185](pass-185.md)'s grouping of **all** primes through $n^b$ with its own first-success stop, $b=.00125$, $\delta=.03$. Call its level $v$, selected pattern product $m$, remaining selected part $h$, and disjoint witness extension $w'$ as there (this last symbol concerns the tiny stop, not a part of our middle prefix). The grouped difference is unchanged because the crossing depends only on middle primes and not on the selected subset of $m$. Include $w$ in the prescribed modulus $M=hmw'w$. Before including $w$, the log modulus is at most $.531$ at the first level with $m=1$, $.561$ there with $m>1$, and $.5635$ at later levels. Denote $.9999$ minus these bounds by $D=.4689,.4389,.4364$ respectively.

Sieve $P$ by B185's integer square and $Q$ through $n^v$ and on the middle range below $n^y$, where
$$
             y=\min\big(\ell,(D-t)/4\big)\ge b .
$$
Exclude prescribed primes. The mean auxiliary log cost is at most $v+y-b+o(1)\le y+o(1)$ and the survival ratio to $V(A)$ is $(1+o(1))(a/y)(b/v)$ by [B150](pass-150.md), uniformly by squeezing the positive endpoints. Hence in place of (72) use
$$
       \frac b v\, f_h f_m f_{w'} f_w\, \mathcal L_D(t,\ell),\qquad
       \mathcal L_D(t,\ell)=\frac{2a}{y(D-t-2y)}
$$
up to vanishing error. For fixed $\epsilon$, lengths and multiplicities are bounded in terms of $\epsilon$ and the grouped CRT errors still sum to $o_\epsilon(W_A)$. The upper applies only to positive parts after grouping. The crossing variables are disjoint from the others, so their limiting integral, independent of the remaining pattern once $D$ is fixed, is bounded above by
$$
 B_D(c)=\int_b^a \frac{d\ell}{\ell}
          \int_{c-2\ell}^{c-\ell}
          F_{\ell,a}(x)\,\mathcal L_D(x+\ell,\ell)\,dx .
$$
Here $F_{\ell,a}$ is B186's nonempty renewal density with lower endpoint $\ell$. We relaxed the earlier-prefix tests. The density sorts the preceding larger primes by its factorial; no atom occurs since $c-2a>0$.

### Directed bounds and real-row costs

In order of the three values of $D$ above, upper bounds for $B_D$ are
$$
      (.448,.966,1.065)\quad(c=.405),\qquad
      (.807,1.250,1.310)\quad(c=.375).
$$
To reproduce let $N=16000$, $C=Nc$. For the cell $i/N\le\ell<(i+1)/N$, $Nb\le i<Na$, bound the density by using the smaller lower endpoint $i/N$. As in [B186](pass-186.md), put $U_j=0$ for $j\le0$, then take
$$
        U_j=\left(1_{i\le j<Na}+
              \sum_{k=j-Na}^{j-i} U_k\right)/j
$$
rounded up to $10^{-22}$ at each positive index. Use $NU_j$ on the $j$th cell in $x$. Sum $U_j\mathcal L_D((i+j+2)/N,i/N)/i$ over $i$ as above and $C-2i-2\le j<C-i$. The multiplier increases with $t$ and decreases weakly with $\ell$, since $y(D-t-2y)$ increases up to $y=(D-t)/4$. Rounding each summand up to $10^{-22}$ gives bounds before relaxation $(.447886,.965903,1.064765)$ and $(.806685,1.249947,1.309522)$.

For $m=1$ on the first level, either sign of the eligible coefficient has density at most $1.98$ by B185, since the prefix sign can switch the desired one. For $m>1$ the two separate suprema sum to at most $3.33$ and the translated difference has zero integral. Later levels cost $<10^{-9}$ by B185's last series with its multiplier $8$ replaced by $1.310$. Thus the omitted upper is at most
$$
  1.98\frac{.03125(.051)}2 B_{.4689}
       +\frac{3.33}2\big(.0625 b+34(5.17)b^2\big)B_{.4389}+10^{-9}.
$$
This is $<.001275$ and $<.002008$, respectively, giving (78) with B188's negative lower contribution. It bounds a signed first-crossing remainder, not the absolute cost of arbitrary selected moduli above the cutoff.

## B2. A trilinear obstruction with independently sampled graph points

Suppose the [B186](pass-186.md) target fails as before, and write $M=|G|$. For a large fraction of integers $1\le t<H$ there is a set $E=E_t\subset [H]\times\widehat G$ with $|E|/H$ large, all fixed iterated sum-difference sets of size $\le H R^{O(1)}$, each first-coordinate fiber of size $\le R^{O(1)}$, and every second-coordinate fiber of size negligible times $H$. For **three independent differences** $(a,A),(b,B),(c,C)$ of pairs sampled uniformly from $E$, we have
$$
 \boxed{\displaystyle \mathbb E\,e\big(2(Abc+Bac+Cab)\big)\text{ large}.}          \tag{B}
$$
The same holds if each pair is sampled from its own large subset of $E$ (size$/H$ large). The mean is nonnegative by averaging one difference last. Frequencies are in $\frac1M\mathbb Z/\mathbb Z$, first coordinates are integers.

### Global support for large derivative coefficients

Use [B188](pass-188.md)'s $V,\Gamma,B$ and $c_\ell(\xi)=\widehat{\Delta_\ell V}(\xi)$. At any threshold $\tau=R^{-C}$ with $C$ fixed, put $\mathcal P=\{(\ell,\xi):|c_\ell(\xi)|\ge\tau\}$. This set is contained in $R^{O(1)}$ translates of $2\Gamma-2\Gamma$. Indeed B188's identity and $|\widehat g_{j,\beta}|\le1$ force at least $\tau M/2$ points of $(\ell,\xi)-(\Gamma-\Gamma)$ in the set where $|\widehat{\Delta_u B}(v)|\ge\tau/2$: the discarded part costs at most $\tau/2$ since $\sum_\beta |\widehat g_{j,\beta}(\xi)|\le1$. The latter set has size at most $4M/\tau^2$ by Parseval. Take a maximal disjoint family of these translates, then intersect every other translate with a selected one.

Every fixed sum-difference set of $\mathcal P$ therefore has at most $MR^{O(1)}$ elements, by [Plünnecke–Ruzsa, Petridis Theorem 1.2](https://arxiv.org/pdf/1101.3507#page=2) with $\Gamma,-\Gamma$. Over a fixed first coordinate its fiber has size $\le R^{O(1)}$; over a fixed frequency it has size negligible times $M$. Indeed add $\Gamma$ to the fiber: multiplicity is at most one in the former case, and at most the largest frequency fiber of $\Gamma$ in the latter. Use [B187](pass-187.md) and the same sumset bound.

### Localize and remove all weights

Apply Cauchy in $n$ to B188 (B) to drop the row mask and expand the square, writing the two offsets as $k+t,k$. The diagonal is negligible and the two orientations conjugate. Thus for a large fraction of positive $t$ the following is large in modulus, with $U,F$ the corresponding differences of the two linear inputs, $h(k)=2tk+t^2$:
$$
 H^{-1}\sum_{k=1}^{H-t}\mathbb E_n U(n+k)F(n-k)\Delta_{h(k)} V(n+k^2).
$$
Set $E=\{(k,\xi):1\le k\le H-t,\ (h(k),\xi)\in\mathcal P\}$. By the global fiber bounds all fixed sum-difference sets of $E$ have $O(H)$ possible first coordinates with at most $R^{O(1)}$ choices each (the affine intercept is fixed for each sum type). Also a frequency fiber of size $m$ gives at least $m-1$ nonzero differences $a$, $|a|<H$, with $(2ta,0)\in\mathcal P-\mathcal P$. The average of $(m_{\max}-1)_+/H$ over $t$ is negligible: apply Cauchy to the multiplicities of the products $2ta$ modulo $M\asymp H^2$, whose squared sum is $O(H^2\log H)$. Indeed there are boundedly many lifts, and for $ta=t'a'$ on positive inputs write $t/t'=p/q$ reduced; there are at most $(H/\max(p,q))^2$ choices per ratio. Hence we may demand a negligible maximal normalized frequency fiber by discarding a negligible fraction of $t$.

In the Fourier expansion insert
$$
 w=1_{E-E}*1_E/|E|
$$
with counting convolution on $\mathbb Z\times\widehat G$ (zero if $E$ is empty). This is one on $E$, in $[0,1]$ elsewhere. The loss in the average is at most $(\tau\sup_\ell\|c_\ell\|_1)^{1/2}$ by Cauchy and Parseval in $n$. Choose $C$ sufficiently large using B188. Even with just $1_E$ the same error holds, so $|E|/H$ is large. The Fourier mass of $w$ is at most $(|E-E|/|E|)^{1/2}$ by Parseval. Include $1_{[H-t]}(k)$ in the weight at cost $O(\log H)$ by the geometric sum. Opening the Fourier coefficient now gives the weighted sum over $(k,\xi)$ divided by $H$ of
$$
 \mathbb E_{n,y} U(n+k)F(n-k)V(y+h(k))\overline{V(y)}e(\xi(n+k^2-y)).
$$

Translate $(k,\xi)=p+r+s+q$, averaging independently over $r,s,q$ in the three chosen subsets. Sum $p$ over $2E-4E$, which suffices by the weight support. Expand the weight in characters. By the cardinality and Fourier mass bounds we can fix $p$ and one character preserving a large average over $r,s,q,n,y$. Shift $n\mapsto n-r_1+s_1$, $y\mapsto y-2ts_1$ with subscripts denoting first coordinates. Each bounded input misses $r$ or $s$. All phase terms except the trilinear part of $\xi k^2$ are sums of functions missing one of $r,s,q$. Fix $n,y$ retaining a large average and apply box Cauchy in these three independent variables. The alternating cube of the phase is precisely (B) up to overall sign. The three terms can interact; this is not yet decay of (B) or the tile bound.

**Mutual checks.** B2 independently reproduced all six renewal sums and checked the first crossing, remaining sieve, supports, signs and final thresholds. B1 checked the graph cover, Plünnecke–Ruzsa hypotheses, product multiplicities, count convolution, three independent translations and box phase. Internal checks only. Signed: sun_r36_b1 and sun_r36_b2.
