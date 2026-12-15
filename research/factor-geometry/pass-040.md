# C040: All residue classes up to a subpower modulus despite a possible real zero

**55/100 (+0) on the pointwise rubric.** For every sufficiently large $Y$, every squarefree $b\le\exp((\log Y)^{1/4})$ and **every** class $a\bmod b$, a positive proportion of
$$
 Y<n\le2Y,\qquad n\equiv a\bmod b
$$
have $>.0005 X'V(n^{.19})$ genuine forward P2 rows: $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$ squarefree with at most two prime factors, each at least $n^{.19}$. This covers, in particular, all zero classes in this range, without [C039](pass-039.md)'s exceptional family of moduli or its logarithmic gcd restriction. It is a different uniformity assertion, not a larger modulus exponent than C039's. No special zero hypothesis, no effective threshold, no assertion for every input or for prime $Q$.

## The two prices and where a real zero can enter

Keep [B036](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ebfbb2eb96c463b08d9b9e4420e2f9e4e58e87b3/research/pointwise-sieve/pass-036.md)'s two bins and thresholds $c=.19$, $y=.697$. Use C039's $J_b,U_b$ and
$$
 Z_b=\frac{3Y^2}{4b\log Y}\bar V(Y^c)\frac{J_b}{U_b}.
$$
As in C039 the integer triples are restricted to the given progression and $(p,b)=1$. We will in one case make an additional common selection on $p$ in **both** samples. Until that case is specified the samples are unchanged.

The [C033](pass-033.md) moving-root estimate at $.9985$ with $\epsilon=.0005$ gives actual-prime level $.998$ off $O(Y^{.9975})$ integers. These and the ordinary-test exceptions cost $o(Z_b)$ even trivially, since $b=Y^{o(1)}$. C039's progression mean and bounded normalized second moment apply without a gcd restriction: those calculations omitted the local factors of $b$ before averaging and restored the exact $J_b/U_b$. The ordinary B036 actual-prime credit, before any selection, is $.18827418754\ldots$ in $Z_b$ units.

Use switched levels $D_1=.463,D_2=.437$. In [C038](pass-038.md)'s conic estimate $2.5D_i+\beta_i=1.9975$ for $\beta_1=.84,\beta_2=.905$, and $2D_i<1$. The factor $b=Y^{o(1)}$ in C039 is harmless. The estimated **principal** half-debit in $Z_b$ units is bounded above by
$$
 U+o(1),\qquad U=\frac{.19}{.56145}\left(\frac{.17942}{.463}+\frac{.02354}{.437}\right)
 =.14936835045\ldots.
$$
Thus $1.25 U<.186711$ is affordable. A doubling would not be. The proof below does **not** assert that C039's unweighted arithmetic-mode asymptotic holds for all these classes.

## C2. The exceptional character after the sieve, not before

### Separating the exceptional character

Use C037/C039's common geometric rectangles and $t$ intervals, with units modulo $bd$, $(b,d)=1$, $d$ odd and squarefree. Remove $q_1\mid d$ as there; the genuine incidence loss $Y^{2-c+o(1)}$ and the corresponding $1/d$-weighted model losses are negligible. Expand the zero mode multiplicatively as in C039. On the unmodified progression its principal factor is $J_b d\bar g(d)$, before multiplying by the interval length divided by $bd$. A primitive conductor is $q r$, $q\mid b,r\mid d$.

For $qr>\exp((\log Y)^{.35})$ the C039 large-sieve argument works even without its Jacobi saving. On dyadic $q\asymp Q_0,r\asymp R$ the normalized bound with coefficients at most one is
$$
 (\log Y)^{O(1)}(Q_0R)^{o(1)}
 \left(1/R+Q_0/\sqrt B\right),
$$
since $(Q_0R)^2\ll Y^{.926+o(1)}\ll L$ in C037's notation. Here $Q_0\le b\le\exp((\log Y)^{.25})$ and $R$ exceeds every fixed log power by an exponential margin. This gives arbitrary log precision including all box and divisor weights. As in C037 keep $(l,d/r)=1$ in the $l=q_1q_3$ sum for this step.

Below the split use [Drappeau–Fiorilli, Theorem 1.2 and (1.4)](https://arxiv.org/pdf/2003.02201#page=2). There is at most **one common** primitive real exceptional character $\psi_*$, of conductor $w$ and real zero $\lambda$, to retain for all three prime variables. Indeed take the Page parameters at $x_0=Y^{.09}$; the conductors in question are below $\exp(\sqrt{\log x_0})$. Any contributing exceptional zero at a larger endpoint also meets this threshold at $x_0$ for these conductors. When the common zero no longer qualifies at a larger endpoint its term is within the exponential error. Orthogonality on reduced residue classes, removal of prime powers and partial summation yield, for primitive nonprincipal $\psi$ in this range and $x$ between $Y^{.18}$ and $10Y^2$,
$$
 \sum_{p\le x}\psi(p)
 =-\mathbf1_{\psi=\psi_*}\int_2^x \frac{t^{\lambda-1}}{\log t}\,dt
 +O(x\exp(-c_1\sqrt{\log Y}))
$$
for some $c_1>0$. In partial summation bound arguments below $x_0$ trivially. The subexponential number of characters, residue classes and conductors below the split is absorbed by this error. For these modes the coprimality exclusion $q_1\mid d$ can also be removed in the separated model: summing $1/d$ with divisor weights over multiples of each $q_1$ saves $Y^{-c+o(1)}$ even including all the small conductors. The other prime variables exceed $d$.

On each product rectangle the three prime sums separate. The exceptional term is therefore **minus** a nonnegative product of three integrals. Each integral on a prime interval is at most the corresponding principal integral because $\lambda<1$. These products are independent of $d$ once the conductor divides $bd$. This observation alone would not suffice: the exceptional local multipliers at the primes of $d$ must also be tracked through the sieve.

For later use, at an odd $s\mid b$ the ratio of the quadratic-character coefficient to the principal coefficient of the C039 filter is
$$
 \frac{\sum_{k\bmod s}\chi_s(k^2+a)-\chi_s(a^2+a)}
 {(s-1)(1-f_s(a))}
 =\begin{cases}
 1&s\mid a,\\
 -(1+\chi_s(a^2+a))/((s-1)(1-f_s(a)))&s\nmid a,
 \end{cases}
$$
where $\chi_s$ denotes the Legendre symbol. For the second line count $(v-k)(v+k)=a$ to evaluate the complete quadratic sum. The magnitude is at most one by positivity, and at most $2/(s-3)\le1/4$ when $s\nmid a$ and $s\ge11$. There is no nonprincipal character at 2.

### An exact small-prime filter

In each bin pre-sieve $p$ by the primes $2<s\le z_0=(\log Y)^{.30}$ not dividing $b$, using exact inclusion-exclusion. Let $W$ be their product. On the remaining positive-density primes outside $b$ use [B004](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ebfbb2eb96c463b08d9b9e4420e2f9e4e58e87b3/research/pointwise-sieve/pass-004.md)'s Selberg square with radius and cutoff $R_i=(Y^{D_i}/W)^{1/2}$. The combined coefficients $\xi_d$ have $(d,b)=1$, $d\le Y^{D_i}$ and are divisor-bounded; the weight is nonnegative and one on the required prime rows. Since $\log W=o(\log Y)$ and omitting the primes of $bW$ changes the expected scaled log by $o(1)$, the B036 normalizer bound still gives
$$
 \mathcal M_i=\sum_d \xi_d\bar g(d)
 \le (1/.56145+o(1))\bar V(Y^{D_i/2})/U_b .
$$
Indeed the pre-sieve contributes exactly $\prod_{s\mid W}(1-\bar g(s))$; the large square omits precisely those factors as well as the ones from $b$, and $\bar V(R_i)\sim\bar V(Y^{D_i/2})$ by Mertens.

If the exceptional character can appear, $w=q r$ uniquely with $q=\gcd(w,b)$, $r\mid d$. Only odd squarefree primitive conductors occur. Write $\rho_b(q)$ for the product of the real coefficient ratios on $q$. At each $s\mid r$ the ratio for $k(k-1)=Q$ to the principal mean is
$$
 \frac{\sum_{k\bmod s}\chi_s(k(k-1))}{s-2}=-\frac1{s-2}
$$
by the same quadratic identity. Thus the multiplier accompanying the **negative** integral product, apart from the common $J_b/b$ and the aperture, is
$$
 \rho_b(q)\prod_{s\mid r}\frac{-1}{s-2}\ \sum_{r\mid d}\xi_d\bar g(d).
$$

To control the signed projection let $X_s$ be independent Bernoulli variables of means $g_s=\bar g(s)$ on the sieve primes, and $\mathcal W(X)=\sum_d \xi_d\prod_{s\mid d}X_s\ge0$ the exact filter times the square. Then
$$
 \sum_{r\mid d}\xi_d\bar g(d)
 =\mathbb E\left[\mathcal W(X)\prod_{s\mid r}\frac{X_s-g_s}{1-g_s}\right].
$$
Independence kills all monomials missing any required prime. Its magnitude is at most $\mathcal M_i$ since $g_s\le1/2$. If $r$ includes any prime not in the support the projection is zero. If any $s\mid r$ exceeds $z_0$ the ratio product itself gives $O(1/z_0)$, hence a negligible fraction of the principal price. Otherwise $r\mid W$ and the filter forces all its $X_s$ to vanish; the projection is exactly $\mathcal M_i\prod_{s\mid r}(-g_s/(1-g_s))$. Its signs cancel the signs of the $d$-side ratios. When $r>1$ the ratio and projection together cost at most
$$
 \mathcal M_i\prod_{s\mid r}\frac{1}{s^2-2s+2}\le\mathcal M_i/5 ,
$$
regardless of sign. This proves that mixed exceptional conductors cost a factor at most $1.2+o(1)$ on the principal price. It remains to handle the empty $r=1$ projection; here the conductor lies entirely in $b$ and the sign can matter.

## C1. A common prime selection absorbs the pure progression bias

Suppose $w=q\mid b$. If $(q,a)=1$, then at least one prime of $q$ is $\ge11$ for large $Y$: bounded conductors cannot remain exceptional, by nonvanishing at one and the shrinking Page region. The coefficient ratio above is therefore at most $1/4$ in magnitude for the product on $q$, so the factor $1.25$ suffices without changing either sample.

If $(q,a)>1$, choose $s_0\mid(q,a)$ prime. It is odd, since $q$ is squarefree and a primitive real character has no local conductor 2. In both samples require additionally
$$
 \psi_*(p)=-1,\qquad t=Y^{\lambda-1}\in[0,1].
$$
The switched filter is still periodic on $k\bmod b$, with no additional modulus. On the admissible pairs of the arithmetic mode at $s_0$, $k$ runs over all units, $p\equiv k$, $Q\equiv k^2$. Hence both the average of $\chi_{s_0}(p)$ and that of $\chi_{s_0}(p)\chi_{s_0}(Q)$ vanish. This is an average over $k$, not an assertion about the two square roots of each fixed unit. By CRT and $\mathbf1_{\psi_*(p)=-1}=(1-\psi_*(p))/2$ on units, both the principal and the exceptional multiplicative Fourier coefficients in the switched count are exactly halved. Every other coefficient remains bounded by the principal mean, and the trivial root bounds at $b$ in the conic argument remain valid. The high-conductor and nonexceptional estimates therefore persist.

The ratio of the exceptional product integral to the principal one is at most $t^2(1+o(1))$ because throughout the rectangles $q_1q_2q_3\asymp Y^2$ and $\lambda\to1$ in the exceptional case. Indeed the ratio of the integrands is $(x_1x_2x_3)^{\lambda-1}$ at the three integration variables. Thus the selected half-debit is at most
$$
 \left(U\frac{1+t^2}{2}+o(1)\right)Z_b.
$$

### Actual-prime side of the selection

On $I_n=(3n/2,2n]$ the selected prime count $X'_{-}$ is $((1+t)/2+o(1))X'$ uniformly in the progression by the same prime-character estimate: the exceptional sign is negative, and $p\asymp Y$. We must justify the B036 sieve for this selected prime sequence, not just its size.

On the progression $s_0\mid n$ we have $f_{s_0}(n)=0$ and $Q\equiv p^2\not\equiv0\bmod s_0$. It suffices to use squarefree sieve moduli $d$ coprime to $s_0$; they need **not** be coprime to all of $b$. Replace the prime coefficient in [C031](pass-031.md) by $\mathbf1_{\psi_*(p)=-1}$ and the reference by $X'_{-}/\varphi(d)$. The large-conductor maximal primitive large sieve there only uses the squared norm of the prime coefficients on dyadic intervals, which cannot increase. The monic collision count of C033 is unchanged for the subset of inputs. Thus the same $O(Y^{.9975})$ exception budget holds for this fixed test once the small conductors are handled. The constants are uniform; we do not need one exceptional set common to all tests.

For small conductors the untwisted part is already paid by C031. For the twist, expand over primitive characters $\xi\bmod e$, $1<e\mid d$, $e\le Y^{.251}$ (this includes the C031 split for level $.9985$). The character $\xi\psi_*$ cannot be principal because its local component at $s_0$ survives, and cannot induce $\psi_*$ because $\xi$ is nonprincipal. Its primitive part has conductor at most $eq$. The map from primitive $\xi$ to these primitive parts is injective: multiply again by the fixed quadratic character and take the primitive part. On primes $p\in I_n$ no induced-character corrections are needed.

After summing over multiples $d$ the cost per $e$ is bounded, apart from fixed log powers, by
$$
 \frac{\tau(e)^C}{e}\sum_{\xi\bmod e}^{*}
 \left|\sum_{p\in I_n}\xi(p)\psi_*(p)\right|
$$
for a suitable fixed $C$: use the at most $\tau(d)$ roots and sum divisor weights divided by $\varphi(d)$. Below $e\le\exp((\log Y)^{.35})$ the prime-character estimate applies with no exceptional main, since multiplying the conductor range by $q\le b$ is still $\exp(o(\sqrt{\log Y}))$. Above that cutoff, on $e\asymp S$, use [Akbary–Hambrook, Theorem 1.2, (1.1)](https://arxiv.org/pdf/1309.2730#page=2) with $x=4Y$, conductor bound $2Sq$. By injectivity and partial summation the total on this dyadic block is at most
$$
 S^{o(1)}(\log Y)^{O(1)}
 \left(Y/S+Y^{1/2}Sq^2+Y^{2/3}S^{1/2}q^{3/2}+Y^{5/6}q\right).
$$
Removing prime powers costs an additional $S^{1+o(1)}\sqrt Y(\log Y)^{O(1)}$ using the original number of characters. Every term saves arbitrarily many logs since $S\le Y^{.251}$, $q\le\exp((\log Y)^{.25})$ and $S$ exceeds the stated cutoff up to a constant factor. This completes the selected distribution proof. B032's recursion now has the same local fractions and the common new reference; squarefree deletion can still use the unrestricted upper. The credit is therefore at least $(.18827(1+t)/2+o(1)) Z_b$.

## Closing the comparison

The Fourier approximation and geometric brackets can be applied before the signed sum: use upper and lower approximants according to the sign of each coefficient on a common rectangle. The $O(1/H)$ constant errors are paid in absolute value by the arithmetic calculation, since the principal and the sole possible exceptional terms on each rectangle are bounded by twice the principal integral scale in total, plus arbitrarily log-small errors. For the geometric boundary terms also use absolute coefficients: their weighted arithmetic cost is at most the common volume error times $\sum_d|\xi_d|/d\ll\log^{O(1)}Y$ and the normalization, plus the same errors. Choose the mesh as in C037 after fixing these log powers. The nonzero modes are paid absolutely by the conic estimate above. Thus neither an \(n\)-dependent weight nor an equidistribution statement obtained by discarding a real zero has entered the bound.

Use B036's prime-product volume $M_i\,3Y^2/(4\log Y)$ in the principal price. In the unselected cases the lower margin in $Z_b$ units is at least $.18827-1.25 U+o(1)>.0015$. In the selected case the margin is at least
$$
 .18827(1+t)/2-U(1+t^2)/2+o(1)\ge(.18827-U)/2+o(1)>.019
$$
since $t^2\le t$. In every case the counted rows are genuine P2 rows. Removing exceptional inputs and those with at most $.0005 X'V(n^{.19})$ such rows leaves $\gg Z_b$ successful rows. The C039 normalized second moment and unmarked upper force $\gg Y/b$ distinct inputs. This proves the assertion.

**Limit.** The zero-class conclusion concerns multiples of $b$, not the squarefree kernel of $n$. No per-input signed bound, and we cannot exclude the possibility that all the P2 rows counted here are semiprimes. Both C1 and C2 researched and checked the result. Stop at C040 for council.
