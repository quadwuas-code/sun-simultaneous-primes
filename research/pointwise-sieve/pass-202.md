# B202: Trimming determinant ranges and paying translated Mellin boxes

**R39 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B201](pass-201.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A fourth moment for the actual quadratic roots

Keep the notation and failure hypothesis of [B201 (89)](pass-201.md), and write $l=ht'-h't$. Replace the sum in (89) by the restricted sum below, with the same lower at exponent precision:
$$
 X^{.3326}< |l|,\qquad (t,t')<X^{.038},\qquad
 X^{-.039}\sqrt s/T\le |B_{t,h}|,|B_{t',h'}|\le X^{.039}\sqrt s/T.      \tag{90}
$$
Thus neither singular denominators nor the largest individual Fourier coefficients can produce the required signal. This does not show cancellation among the remaining terms.

For weights as in B201 we have
$$
 \sum_{t,h}|B_{t,h}|^4\ll X^{o(1)}(s^2/T^2+s^4/T^3)
                   \ll X^{o(1)}s^2/T^2 .
$$
Extend to all $h$ before expanding. Orthogonality costs $O(T^{-3})$ times the total number of root quadruples with $a_1+a_2=a_3+a_4\bmod t$, up to subpowers. For fixed starts $n_i$ each such squarefree $t$ divides the integer
$$
 \prod_{\epsilon_i=\pm1}\left(n_1+n_2-n_3-n_4+
                       \sum_{i=1}^4\epsilon_i\sqrt{-n_i}\right).
$$
This is a polynomial in the starts by sign symmetry, and at each prime of $t$ a factor vanishes by the root congruences. Its magnitude is $O(X^{16})$. Unless zero, only $X^{o(1)}$ moduli and lifts occur. If zero, both the sums of starts and suitably signed sums of their positive square roots agree. Squaring then gives equal products of starts, hence the two unordered pairs coincide. These $O(s^2)$ choices cost at most $TX^{o(1)}$ each. Finally $s^2<T$ here.

For each fraction and each nonzero $l$, $t'$ is fixed modulo $t$, hence there are $O(1)$ partners. The whole matrix with entries bounded by $O(X)$ has row and column degrees $\ll X^{.3703}$, since $T\le X^{.6851}$. The first deletion in (90) has degree $O(X^{.3326})$; the second has degree $\le X^{.3323+o(1)}$ since a common divisor divides $t,l$. By Cauchy and B201's squared norm $sX^{o(1)}$ both deletions are negligible. The fourth moment and, at the small end, the $O(T^2)$ count give combined discarded squared norm $\ll s X^{-.078+o(1)}$. Terms meeting either discarded endpoint thus cost $\ll X^{1+.3703-.039+o(1)}s=o(X^{1-.001}s^2)$. These bounds are uniform in the dyad.

## B2. Pay the full translated frequency box on the strip

Let $H=\lfloor X^{.49}\rfloor$, $U=X^{.512}$, $2\le R\le X^{10^{-8}}$, $F=\Lambda-C_R$ from [B201](pass-201.md), and $\rho$ smooth with compact support in $(1/2,4)$. On #003, uniformly in $|T|\le X^{1.54}$ and $a\bmod q$, $q\le R$,
$$
 \boxed{\displaystyle\int_{T-U}^{T+U}
 \left|\sum_{m\equiv a\ (q)} \rho(m/X)F(m)m^{-1-iu}\right|^2du
                   \ll_\rho X^{-.0004}.} \tag{B}
$$
We need a power in the *integral*, not just a sup estimate for the long polynomial. This will allow a single unknown Archimedean twist from the short-interval inverse theorem.

**Small ordinates.** At $|u|\le X^{.03}$ use [B150](pass-150.md)'s #003 Perron estimate: on each progression and each prefix the prime weight has main density $1_{(a,q)=1}/\varphi(q)$ with error $O(X^{.90+o(1)})$. Nonunits cost at most $O((\log X)^2)$. By B201 the main terms cancel, so the sum is $\ll X^{-.10+o(1)}(1+|u|)$ by partial summation. This pays the whole small range.

**Reciprocal saving on a single factor.** For all characters of modulus at most $X$, both $L_*(s,\chi)$ and its reciprocal are $X^{o(1)}$ on $.91\le\Re s\le2$, $|\Im s|\le X^6$, where for principal characters we multiply $L$ by $(s-1)/(s+1)$ to define $L_*$, and otherwise leave it unchanged. Indeed on the disk of radius $1.11$ around $2+it$ it is nonvanishing by #003, polynomially bounded by partial summation (subtract the principal pole), and has a logarithm fixed by its bounded Euler branch at the center, including the rational correction. Borel–Carathéodory bounds that logarithm by $O(\log X)$ on radius $1.105$; it is $O(1)$ on radius $.95$. Three circles at radius $1.09$ gives $o(\log X)$, as claimed.

Thus at $X^{.03}/2\le |v|\le 3X^{1.54}$ for a dyad $N<m\le2N$ in any one class modulo $q$, $X^{.003}\le N\ll X$, with $b=1,\log$ or $\mu$,
$$
 \left|\sum b(m)m^{-1-iv}\right|
 \ll X^{o(1)}\left((N/q)^{-.09}+|v|^{-1}\right).                \tag{B1}
$$
Extract $g$ equal to the gcd of the class with $q$. For Möbius, return zero unless $g$ is squarefree and then use $\mu(gj)=\mu(g)\mu(j)1_{(g,j)=1}$. Expand the remaining unit class by characters modulo $q/g$, inducing also away from primes of $g$ for Möbius. The coefficient mass is at most one. In Perron for the twisted prefixes of $1,\mu$ use $L(s+iv,\chi)$ or its reciprocal, start at $1+1/\log X$, height $X^5$ and half-integer endpoints; shift to $.91$. Horizontal and truncation errors are negligible, and a principal $L$ pole costs $O((N/g)/|v|)$. Partial summation with the twist already included restores the reciprocal and optional logarithm.

**Heath-Brown boxes.** For the remaining ordinates use [MRSTT Lemma 2.17](https://arxiv.org/pdf/2411.05770v2#page=24) with parameter $3$ on $\Lambda$. In each of logarithmically many (up to fixed powers) convolutions, at most six dyadic factors of the forms in (B1) have scales with product $\asymp X$; every Möbius scale is $\ll X^{1/3}$. Split each into classes modulo $q$ and retain tuples with product $a$, at cost at most $q^6$ in norm. Separate $\rho$ by Fourier inversion in $\log(m/X)$, truncating the additional height at $X^{.01}$ by rapid decay and trivial bounds. Thus (B1) applies at the translated $v$. All squared-norm estimates on these boxes below are before the $q^{12}$ loss.

* If one scale is in $[X^{.003},X^{.486}]$, (B1) saves $X^{-.000269}$ in norm there for large $X$. The remaining product of length $D\gg X^{.514}$ costs $X^{o(1)}$ in squared norm: its coefficients before the reciprocal are divisor-bounded up to logs, and integration of pairs gives $\ll X^{o(1)}(1+U/D)$ on any translate by the harmonic sum over differences.
* Otherwise if two scales exceed $X^{.486}$, apply (B1) to the smaller, saving $X^{-.03+o(1)}$ in norm. Its size is $O(X^{.5})$, so the cofactor costs only $X^{.012+o(1)}$ in squared norm.
* Otherwise one scale $N\gg X^{.985}$ remains; it carries $1$ or $\log$. Bound the others trivially. The following estimate also handles $C_R$ directly: sum B201's divisor expansion, on each $d$ keeping the simultaneous conditions as a single class of step $\le R^2$ in the original variable on $O(1)$ dyads $\asymp X$. Its $RX^{o(1)}$ norm loss is harmless.

**One long smooth factor.** On a dyad $N\gg X^{.985}$ in a class of step $l\le R^2$, write the reciprocal-weighted polynomial as $A(v)$. Up to $X^{o(1)}$, it is bounded by $1/|v|$ for $|v|\le X^{.95}$ by the first derivative test, since the log phase along the class has monotone derivative of order $l|v|/N=o(1)$. Integrate from $X^{.03}/2$ upwards to spend $X^{-.03+o(1)}$ in squared norm. For $X^{.95}\le |v|\le X^{1.17}$ the second derivative estimate gives
$$
 |A(v)|\ll X^{o(1)}\left(\sqrt{|v|}/N+1/\sqrt{|v|}\right),
$$
sufficient even on length $2U$. Indeed the phase curvature along the progression is $\asymp\lambda=l^2|v|/N^2$, so the unweighted bound on any subinterval of length $J$ in progression indices is $O(J\sqrt\lambda+1/\sqrt\lambda)$: split where the derivative is within $\sqrt\lambda$ of an integer, and use the first derivative test on the other pieces. Restore the smooth weights by partial summation.

Finally on a translated box centered at $V$ meeting $|v|>X^{1.17}$, Plancherel gives
$$
 \int_{V-U}^{V+U}|A(v)|^2dv
 \ll U^2\int_{\mathbb R}\left|
       \sum_{y<\log m\le y+1/U} a_m m^{-iV}\right|^2dy,\qquad
 A(v)=\sum a_m m^{-iv},
$$
since the interval multiplier has modulus $\gg1/U$ on $[-U,U]$. The support in $y$ has bounded length. Apply the same curvature estimate now with $J\ll N/(lU)$: the inner sum times $U$ is
$\ll X^{o(1)}(\sqrt{|V|}/N+U/\sqrt{|V|})\ll X^{-.07}$.
This proves (B), after the indicated residue costs and the integral triangle inequality. The bound has not yet been transferred to varying local phase tests or triples.

**Mutual checks.** B2 checked the root eliminant, all singular cases, degree counts, fourth-moment normalization and endpoint powers. B1 checked the #003 reciprocal bound, translated prefixes, dyadic sizes, long-factor estimates and summed losses. Internal checks only. Signed: sun_r39_b1 and sun_r39_b2.
