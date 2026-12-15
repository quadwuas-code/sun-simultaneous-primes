# B153: Cross the prime floor and control the full reflected sign on dense tests

**R29 Persistent. Team B 45/100 (+0) on the two-prime target.** The four-factor integral is priced even on arcs with nonunit factors. Individual-row masks are allowed for reflected cancellation at the dense scale, not yet with the true hit normalization.

## B1. Cross the factor floor: the rational denominator can share real marked primes

With exactly [B151 (7)](pass-151.md)'s $F,G,W_A,\kappa$ and its [additional #003 input](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not independently replayed, the major-arc formula holds on every start also for
$$
 \boxed{\displaystyle
 \mathfrak M_2=\bigcup_{q\le D=n^{.165}}\ \bigcup_{a\bmod q}^{*}
 \{\|\alpha-a/q\|\le B_q/n^2\},\qquad B_q=n^{.166}/q.}                 \tag{10}
$$
In particular the added band beyond [B152 (8)](pass-152.md) contributes $o(W_A)$ **with its signs**. Two distinct primes in an actual four-list can now divide the same denominator. Throwing out all such incidences by absolute values would not justify the main term.

### Mark the whole gcd before expanding the phase

At fixed $q$ split $F$ by $d=(y,q)$ and put $s=q/d$. The marked product $d$ is squarefree with $j$ distinct prime factors $\ge A$, $j\le2$, with $d=1$ allowed. On this component $y=dv$, $(v,q)=1$ by squarefreeness and the gcd, and $e(ay/q)=e(av/s)$. The principal coefficient on units modulo $s$ is $\mu(s)/\varphi(s)$. Expanding the rest in characters modulo $s$ and using [B152 (9)](pass-152.md) on the $4-j$ remaining variables gives a bound per nonprincipal twist
$$
                   (n^2/d)^{7/8} n^{o(1)} (1+n^2|\beta|)^{1/2}.
$$
Omit the primes of $q$ from each free variable: this changes each individual twisted prime sum by only $O(L)$ with $L=\log n$. The dyadic product is now $\asymp n^2/d$, so the same Mellin and repeated-block proof applies. Lifting the numerator norm from units modulo $s$ to those modulo $q$ repeats each value $\varphi(q)/\varphi(s)$ times. Thus Cauchy against $G$ still costs at most
$$
 n^{.75+o(1)}\sum_{q\le D}q^{1/2}B_q^{3/2}\sum_{d\mid q}d^{-7/8}
                    \ll n^{.999+o(1)}.
$$

For the principal part use the density $K_{\bf d}(u)$ obtained from B151's $K(u)$ by freezing the $j$ exponents at $\log_n p$ for $p\mid d$, **omitting** their denominators from the integrand and changing $4!$ to $(4-j)!$. Integrate in the remaining variables with one free exponent eliminated by the total $u$. These densities are uniformly bounded and Lipschitz in $u$ and the frozen exponents on their ranges: there are at least two free variables, and moving the last floor costs a slab of proportional volume.

The principal inversion on the row $Q=n+k^2$, before its coefficient, is now
$$
 \frac{1}{dL}K_{\bf d}(\log_n Q)+O(n^{-.0001}/d)
$$
except within $n^{2-.00025}$ of the two endpoints of $J$, where $O(1/d)$ suffices. Indeed [B152](pass-152.md)'s terms without a continuous singleton cost
$n^{-.25+o(1)}d^{-7/8}B_q^{3/2}\le n^{-.001+o(1)}/d$
since $d\le q$. The mixed-term argument gains the Jacobian $1/d$ and omitted-prime harmonic costs $O(L/A)$. In the continuous inversion $B_q\ge n^{.001}$, so the sinc tail at the stated distance fits the error. These costs are summable even before using that $P$ is prime, since
$$
 \sum_{q\le D}|c_q(Q)|\sum_{d\mid q}\frac1{d\varphi(q/d)}
       \ll n^{o(1)}
$$
by the divisor argument of B152. The exceptional endpoint strips contain $O(n^{1-.00025})$ rows, not an exceptional set of starts.

### Averaging reduced classes without incorrectly treating a marked prime as forbidden

In the remaining scalar
$$
 \frac1L\sum_{k\in I,\ P\ {\rm prime}}\sum_{q\le D} c_q(Q)
       \sum_{d}\frac{\mu(s)}{d\varphi(s)} K_{\bf d}(\log_n Q)             \tag{11}
$$
the inner sum is over the allowed $d\mid q$. Replace $c_q(Q)$ by its reduced-$P$ mean $\rho(q)$ using [B013](pass-013.md)'s weighted Bombieri-Vinogradov argument. Indeed after expanding $c_q$ the discrepancy at each common prime endpoint $t\asymp n$ is bounded up to constants by
$$
 \sum_{q\le D}\frac{\tau(q)2^{\omega(q)}}q
                  \sum_{b\mid q}b\,2^{\omega(b)}E_t(b)
   \ll L^{O(1)}\sum_{b\le D}\tau(b)4^{\omega(b)}E_t(b).
$$
Group $q=br$ and use the Euler product on $r$. The right side saves arbitrary log powers by the same Cauchy argument (the extra divisor factor in the squared weight still costs only log powers). Partial summation uses this bound under the integral at common $t$, since the densities have uniform Lipschitz constant $O(1/n)$ in the prime coordinate. No theorem for a prescribed moving root individually is required.

By [B013](pass-013.md)'s lifting, $\rho$ is multiplicative with $\rho(p)=p f_p-1$ and $\rho(p^h)=0$ for $h\ge2$. Consequently only squarefree $q=ds$ occur in this mean, and the coefficient of $K_{\bf d}$ becomes
$$
                         \frac{\rho(d)}d\,\lambda_s,
             \qquad (d,s)=1,\qquad ds\le D ,
$$
where $\lambda_s$ is exactly B151's coefficient. The $d=1$ term gives the entire $\kappa$ contribution by B151. For $d>1$ fix $s$ and all marked primes except one, say $p$, counting ordered prime lists divided by $j!$. On every interval in $[A,D]$,
$$
                    \sum_p\frac{\rho(p)}p\ll n^{-.007}.
$$
Indeed $\rho(p)=\chi(p)+O(1/p)$ away from $2n(n+1)$ for the negative discriminant character of B150. Use its $.90$ estimate and remove the anomalous primes at harmonic cost $O(L/A)$. The exclusions $p\mid s$ or $p$ equal to another mark cost the same or less. The range $ds\le D$ simply cuts an interval; the remaining density has bounded variation in $\log_n p$. Partial summation therefore saves the displayed power uniformly, and summing $|\lambda_s|$ and the other harmonic weight costs log powers. This proves (10). The cancellation here is a **signed average over the primes of the gcd**, not the still-missing estimate over $\mathfrak M_2^c$.

## B2. Qualitative short-progression cube uniformity for the full reflected sign

Use the notation of [B151](pass-151.md) and the [B152](pass-152.md) extractor, still taking the [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) as an external input, not a local replay. We prove a **qualitative** result on the untruncated $h_r$, not the $W^{-256}$ bound from B151. For $s=5,6$ and every fixed $C,A,\epsilon>0$, outside $O_{C,A,\epsilon}(XW^{-A})$ integer anchors $x\in[X/2,3X]$,
$$
 \boxed{\displaystyle
 \sup_{\substack{r\le R,\ \mathcal P\subset(x,x+20H]\\
      \mathcal P\text{ an arithmetic progression},\ |\mathcal P|\ge H/W^C}}
                  \|h_r\|_{U^s(\mathcal P)}\le\epsilon .}               \tag{B}
$$
The convention is the Gowers norm on the progression index interval, with zero extension divided by the norm of its indicator. No rate in $\epsilon$ is used.

### Fixed-complexity inverse tests

Fix $z$ as in B152 and $Y=20H$. For a fixed filtered nilmanifold $G/\Gamma$ and Lipschitz function $F$, and any fixed $B>0$, the B152 input $f=f_{r,z}$ satisfies
$$
   \sup_{g\in\operatorname{Poly}(\mathbb Z,G)}
      \left|\sum_{x<m\le x+Y} f(m)F(g(m)\Gamma)\right|^*
                     \le YW^{-B}                                      \tag{B1}
$$
outside $O_{B,z,G,F}(XW^{-B})$ starts. The star allows any subprogression. Here is the dimension reduction, with the exceptional-set quantifier made explicit. We use [MRSTT, proof of Theorem 4.8, pp. 48-51](https://arxiv.org/pdf/2411.05770v2#page=48), **not** a union over the pointwise supremum over Archimedean twists in their (4.19).

If a correlation $YW^{-O(1)}$ occurs on $XW^{-O(1)}$ starts for a common manifold and test of fixed dimension and degree and complexity and Lipschitz norm $\le W^{O(1)}$, use the following steps. All exponents in this paragraph are fixed but may increase after each step.

* The constant part is covered by B152 (B3). As in MRSTT's Proposition 2.11 and Lemma 2.10, decompose into central frequencies with uniform approximation sufficiently accurate for the original lower bound ($f$ is bounded for fixed $z$). There are $W^{O(1)}$ pieces, so one common frequency retains both lower bounds up to fixed powers of $W$. A zero frequency or center of dimension greater than one allows descent by the connected kernel in the center. The one-dimensional abelian case reduces to a polynomial phase, already covered by B152 (B3).
* In the remaining case use [their Theorem 4.2(ii)](https://arxiv.org/pdf/2411.05770v2#page=40) with parameter $W^{-B'}$ for $B'$ fixed sufficiently large, on comparable dyadic shells. We have their single Type II convolution with $A^-_{\rm II}=X^a,\ A^+_{\rm II}=X^b$ as in B152. The short-length alternative is impossible. A horizontal character of size $W^{O(1)}$ has smooth projection on $XW^{-O(1)}$ of the starts. Their Lemma 2.14 and (4.24)-(4.25) write the polynomial orbit as smooth times a polynomial in a proper rational subgroup times a rational sequence. Cut into $W^{O(1)}$ progressions fixing the rational coset and varying the smooth term by an arbitrarily small fixed power of $W^{-1}$; make the **sum** of the freezing errors smaller than half the lower before selecting a progression. Intersecting with the witnessing progression still gives progressions. As in their pp. 50-51, the subgroup data, rational representative and a sufficiently fine net for the smooth left translate cost $W^{O(1)}$ choices in fixed dimension. Pigeonhole these, conjugate by the rational representative, and get a common lower-dimensional manifold and test with both lower bounds still of the indicated form. This step does not require a net over all Lipschitz functions of growing norm.

At fixed original dimension this ends after finitely many descents, contradicting B152 (B3) at a sufficiently large fixed saving. This proves (B1).

For a fixed threshold on $\|f\|_{U^s(\mathcal P)}$, divide by its fixed sup bound and use [Green-Tao-Ziegler, Theorem 1.3 and formulation 1.2](https://arxiv.org/pdf/1009.3998#page=3). The manifolds form a finite list, and the bounded Lipschitz functions have a finite sup norm net at half the guaranteed correlation. This net is at **fixed** precision on the progression itself. On $\mathcal P=m_0+q[|\mathcal P|]$ the linear orbit $g^i y$ extends to $g^{(m-m_0)/q}y$ on integer $m$ by the real one-parameter subgroup in the simply connected nilpotent group. This is an allowed polynomial orbit for (B1). Taking $B>A+C+3$ and summing over the fixed net and $r\le R$ proves (B) for $f$ with any fixed threshold.

### Remove the extraction on progressions before returning to either prime gate

For each such progression the step is at most $20W^C$, coprime to every selected prime for sufficiently large $X$ at fixed $z$. With $Z,\mu$ as in B152, CRT gives
$$
       \mathbb E_{\mathcal P}(Z-\mu)^{64}\ll z^{32}+o_z(1).
$$
Indeed the expanding tuples have at most $X^{64b}$ choices and each centered product differs in mean from the independent Bernoulli model by $O(2^{64}/|\mathcal P|)$. In that model singleton labels vanish and each repeated label costs $O(1/p)$, leaving at most 32 labels. Repeated prime squares divide a negligible fraction by the one-class bound. Thus $\|h_r-f\|_{L^{64}(\mathcal P)}\ll z^{-1/2}+o_z(1)$, using the fixed $z$ sup bound on the square exceptions. Hölder on the cube bounds the $U^s$ norm by $O_s(1)$ times this norm: each vertex has marginal bounded by $O_s(1)/|\mathcal P|$ after restriction to contained cubes. Choose $z$ large at fixed $\epsilon$, then $X$ large. This proves (B) for the **full sign**.

### Consequence with an arbitrary row mask, but on the dense scale

For any $D,T>0$ integral with $DT\le H$, $T\ge H/W^C$, (B) bounds the following anchored box by $O_s(\epsilon)$ at each retained $x$:
$$
 \mathbb E_{u_i^0,u_i^1\in[T]}
   \prod_{\omega\in\{0,1\}^s}
    \mathcal C^{|\omega|} h_r\!\left(x+D\sum_i u_i^{\omega_i}\right).
$$
The same holds with indicators of arbitrary individual residue classes on the $2s$ variables. Indeed fix the $u_i^1$ and single out the all-zero vertex. All other factors miss at least one variable among $u_i^0$, including each one-variable restriction since $s\ge2$. Extend the $u_i^0$ to a cyclic group of order $2^{s+2}sT$ with interval cutoffs, at constant cost. By $s$ Cauchy steps in the missing directions the bound is the cyclic $U^s$ norm of the zero extension of $i\mapsto h_r(x+Di)$ on $[sT]$, at most the interval norm in (B).

In [B151 (B1)](pass-151.md) this gives $o(XH)$ on **every** bounded companion test, now also with an arbitrary one-bounded multiplier on $k$ alone. To include that multiplier without a logarithmic Fourier loss, use a sixth translation $(D_h,0)u_6$ preserving $k$ and increasing $n-k$ by $D_hu_6$, keeping the cutoff and the two shifted multipliers as a single sixth factor. Use the same support enlargement, the six-direction box above and discard the few bad anchors. Equivalently one may take $J=\lfloor L^8\rfloor$ here. All $r$ and bounded masks are allowed. This dense-scale conclusion is **not yet** $o(N)$ on actual hits: the genuine denominator is smaller by at least the prime-density factors. The next issue is to keep nonnegative sieve weights through the Cauchy steps, rather than divide an unspecified $o(1)$ by the prime densities.

**Mutual checks.** B2 checked the gcd split, repeated numerator norm, nonunit Jacobian and power savings, root lifting, grouped progression loss and last-mark cancellation. B1 checked the common-test descent, inverse theorem on progressions, 64th moment, anchored box and sixth translation. Internal checks only. Signed: sun_r29_b1 and sun_r29_b2.
