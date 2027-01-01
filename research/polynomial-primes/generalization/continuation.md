# Iterating the prime shifts

> [Audit update](audits/README.md) · The proposed advance is the branching at offsets comparable to the current prime. [The structural review](audits/structure.md) gives weaker constructions for shorter offsets.

**Research draft for independent checking.** The argument below takes [Grimmelt, Merikoski, Pandey and Pascadi (GMPP), Proposition 2.4, p. 6](https://arxiv.org/pdf/2610.41356v1#page=6) as an input, together with the explicitly detailed fixed-determinant estimate in §4. It does not use the factorable estimate Proposition 2.2 or Grand RH. This is a stronger error analysis than the original first moment. It needs independent review.

## 1. A proposed infinite continuation theorem

Fix a finite nonempty list of rules
$$
 Q_i(p,k)=k^2+b_i k+a_i p+c_i,\qquad
 b_i\in\{0,1\},\quad a_i\in\mathbb Z_{>0},\quad c_i\in\mathbb Z.
$$
For $b_i=1$ require $a_i+c_i$ odd. Other fixed integer coefficients of $k$ reduce to these by translation, with the offset interval translated accordingly. Let $X_0=X$, $X_{j+1}=X_j^2$, and $I_j=[X_j,2X_j]$. For all sufficiently large $X$ the proposed conclusion is the existence of subsets $\mathcal G_j$ of the primes in $I_j$ such that

* For every fixed $A>0$, at most $O_A(X_j/\log^A X_j)$ primes are missing from $\mathcal G_j$.
* For **each** $p\in\mathcal G_j$ and **each** rule there are $\gg X_j/\log^2 X_j$ different integers $1.05X_j<k<1.25X_j$ with $Q_i(p,k)\in\mathcal G_{j+1}$.

All bounds are uniform in $j$. Starting from any prime in $\mathcal G_0$ one may choose the next rule at each step, even in response to previous choices, and continue indefinitely. For $q=p+k^2$ all gaps are squares. For $q=p+k(k+1)$ they are products of consecutive integers. The steps can alternate. The conclusion permits exceptional initial primes and does not force a prime value for a specified small shift.

## 2. One-step statement with two different exceptional sets

Use $L=\log X$, $T=L^{1/10}$, $D=\exp(40T)$. For $t\asymp X$ consider $Q_t(k)=k^2+bk+t$ with $b=0$ or 1, restricting to odd $t$ in the second case. Set $\kappa=4^b$, $h=\kappa t-b$, so that $\kappa Q_t(k)=(2^b k+b)^2+h$. Write
$$
 S(h)=2^b\prod_{2<\ell<X^{1/8}}\left(1-\frac{(-h/\ell)}{\ell-1}\right),
$$
using Legendre symbols and prime indices. By Mertens, $L^{-1}\ll S(h)\ll L$.

For all except $O(X\exp(-cT))$ such $t$ and a separate collection described next, we prove
$$
 \#\{1.05X<k<1.25X: Q_t(k)\text{ prime}\}\gg X S(h)/L.              \tag{1}
$$
The separate collection, if present, satisfies
$$
               \gcd(h,d_*)>\sqrt{d_*},\qquad
 d_*\le D,\quad d_*\text{ odd and squarefree},\quad
 d_*\gg_A L^A\ \text{for every fixed }A.                         \tag{2}
$$
There is only one such possible modulus per scale. This separation is important. Iterating an arbitrary $O_A(X/L^A)$ error indefinitely would not be justified.

### Sieve weights

Take a fixed nonnegative smooth function of $(2^bk+b)^2/Y$ bounded by 1 and supported in a closed subinterval of $(1/2,1)$, not identically zero, with $Y=c_b X^2$ chosen to keep its support strictly inside the offset interval of (1). For example take $c_b=2\kappa$ and the function supported in $(0.60,0.74)$. Use a fixed $0<\delta<1/500$ and define
$$
 V=Y^{\delta/4},\quad Z=Y^{1/4-\delta},\quad U=Y^{1/2-\delta},
 \quad R=Y^{\delta/1000}.
$$
For $q$ in the support use the weight
$$
 w(q)=\mathbf1_{q\ {\rm odd}}\mathbf1_{P^-(q)\ge Z}
         \left(1-\sum_{Z\le\ell\le U,\ \ell\mid q}1\right).
$$
At a prime $w=1$. On composites $w\le0$ except possibly on products of two primes both exceeding $U$, as $U^3>q$. Those products have a smaller prime in $[U,\sqrt q]$. Section 4 bounds them by $O((\delta+1/L)X S(h)/L)$ uniformly, with constant independent of $\delta$.

Write $F(v)=f(v/Y)/(2\sqrt v)$ on $v>0$, zero otherwise, and
$$
 K_r(v)=\frac1r\sum_{u\bmod r}^{*}\sum_{x\bmod r}
             e^{2\pi i u(x^2-v)/r}.
$$
As usual the star restricts to units. Compare
$$
 A_h=\sum_{k\ge1} f((2^bk+b)^2/Y)\,w(Q_t(k)),\qquad
 B_h=\sum_q w(q)F(\kappa q-h)\sum_{r\le R}K_r(\kappa q-h).
$$
We have $\sum_h|A_h-B_h|\ll_\delta X^{2-\epsilon}$ for some $\epsilon>0$.

Here is the precise transfer. Select an arbitrary sign of modulus at most one on each $h$, in particular the dual sign of each error. Apply [the comparison for small divisors and bilinear sums in the earlier note](../audit/critical-scale.tex) with those signs as $\gamma_h$. In the notation of [GMPP §2](https://arxiv.org/pdf/2610.41356v1#page=5) use global scale $Y$, shift bound a sufficiently large constant times $X$ and $\eta=\delta/10$.
Expanding the roughness constraint by squarefree divisors $d$ on primes below $Z$, the part $d\le V$ has total prescribed modulus $d$ or $d\ell\le VU=Y^{1/2-3\delta/4}$. When $b=0$ use the difference of the progressions at odd modulus and twice that modulus (equivalently count the required parity of the root). The even kernel $K_2$ vanishes. When $b=1$ use the odd-square completion at modulus $8d$ or $8d\ell$, whose local coefficients at $1,2,4,8$ are $1,0,1,2$ and hence sum to 4. Explicitly, for the odd modulus $m$ the actual count has main term
$$
 \frac{\sqrt Y I_f}{2m}\sum_{s\mid m}K_s(-h),\qquad I_f=\int_0^\infty f(t^2)\,dt,
$$
with error $O_f(2^{\omega(m)})$. The model gives the same expression up to terms with $s>R/8$ and negligible Poisson tails, by completing progressions as in the note. After summation with the arbitrary shift signs these tails at $s\asymp T_1$ cost
$Y^{o(1)}\sqrt Y(X/\sqrt{T_1}+\sqrt{XT_1})$
by the additive large sieve applied to the unit Fourier frequencies of $K_s$. This and the rounding errors save powers.

For $d>V$, split off the shortest increasing prefix $u$ of its prime factors with product $>V$. Then $V<u\le VZ$, $u/P^+(u)\le V$. The remaining factor $d'$ has all primes strictly above $P^+(u)$. This comparison separates by finite Fourier expansion of a step function on a cyclic interval of length $>4Y$ with kernel cost $O(\log Y)$, taking an artificial value above $Y$ for $P^-(1)$. All other variables are on the large side, with divisor-bounded multiplicities. For a marked $\ell$ the condition $d\mid q/\ell$ introduces no cross-coprimality since $\ell\ge Z$.

Take the large variable to be $\kappa q/u$, carrying the restrictions $\kappa\mid \kappa q/u$ and oddness of $q/u$ in its coefficient. Proposition 2.4 places squarefreeness only on $u$ and the exponents $\delta/4$ and $1/4-3\delta/4$ lie strictly inside its range. This gives the stated power saving after dyadic subdivision. This argument uses no Type I-factorable estimate, leaving aside the issue in [GMPP (5.17) recorded in the previous audit](../audit/inputs.md).

## 3. An exponentially small exceptional fraction and the real character

We detail the extra uniformity needed for infinitely many steps. All error statements in this section are at a single scale. Write $F_0(q)=F(\kappa q)$. Replacing $F(\kappa q-h)$ by $F_0(q)$ costs $O(R^{3/2})$ per shift by differentiation and the Gauss bound. For $D<r\le R$, the same additive large sieve in $h$ and $q$ as in [the signed model calculation](../audit/critical-scale.tex) bounds the sum of absolute errors over $h$ by $O(X^2D^{-1/2})$. Indeed $w(q)=O(1)$, $\sum_q|w(q)F_0(q)|^2\ll1$, $R^2=o(X)$, and multiplying the frequencies by $\kappa$ introduces at most fourfold multiplicity. Apply the bound with the dual signs. Both errors, as well as the preceding transfer, are $o(X/L^2)$ per shift outside $O(Xe^{-T})$ shifts, for example at individual error threshold $X/L^4$.

### 3.1. The progression input used here

For $r\le D$, $Y^{1/5}\le v\le 2Y$, and any character modulo $r$, we use
$$
 \sum_{p\le v}\chi(p)
 =\mathbf1_{\chi\ {\rm principal}}\operatorname{li}(v)
    +O(v e^{-c\sqrt L})
$$
except for characters induced by at most one primitive real nonprincipal character $\chi_*$ of conductor $r_*\le D$.
For that one we use just the bound $\pi(v)$ and allow the actual prime sum to stand. The usual zero-free region to height $\exp(\sqrt L)$ and Landau–Page at scale $\exp(C\sqrt L)$ exclude all other zeros with $\Re s>1-c_1/\sqrt L$. The classical truncated formula at that height gives the displayed bound, using the reflected region near zero and partial summation (one can discard the part below $\sqrt v$ trivially). The principal case is the ordinary prime number theorem. Inducing a character costs at most $O(\log r)$ in the unweighted sum. See [Kedlaya, §§11.1–11.2](https://kskedlaya.org/ant/chapter-11.html) and [Maynard, discussion before (6.15)](https://arxiv.org/pdf/1405.2593#page=9). If there is an exception, Siegel's theorem gives $r_*\gg_A L^A$ for every fixed $A$, ineffectively. The odd part $d_*$ is squarefree and $r_*/d_*\le8$.

Expand $w$ into bounded combinations of ordered prime products with a bounded number of factors, dividing by factorials and distinguishing any marked factor. Repetitions at primes above $Z$ are negligible in this model by $\sum_{p\ge Z}Y/p^2$ and the absolute kernel bound $O(R^{3/2})$ after extracting $Y^{-1/2}$. All primes here exceed $D$. Fix all but the last factor (their product is $v_0$). Use character orthogonality on that last prime in the function $K_r(\kappa q-h)$ and partial summation against $F_0$ on the required intervals. The error per character before the kernel coefficient is $O(X e^{-c\sqrt L}/v_0)$. Reciprocal sums of the other prime factors are bounded on these fixed log ranges. The total cost including all characters, moduli and coefficients is at most $X D^{O(1)} e^{-c\sqrt L}$, smaller than $X/L^A$ for every fixed $A$.

### 3.2. Local factors, including the exception

For the principal coefficient, averaging over units $q\bmod r$ gives the product of local averages by CRT. For odd primes the average at $\ell$ is $-(-h/\ell)/(\ell-1)$ by removing $q=0$ from a full character sum, and at higher powers it vanishes. At 2 the averages in increasing powers from $2^0$ are $(1,0,0,\ldots)$ for $b=0$ and $(1,0,1,2,0,\ldots)$ for $b=1$. This follows from the root counts or averaging primitive additive characters. Their sums are $\kappa$.

When the induced exceptional character occurs, multiplication by $v_0$ on unit classes only changes its coefficient by a sign. At odd $\ell\mid d_*$ the local average is
$$
 \frac1{\ell-1}\sum_{q\bmod\ell}\left(\frac{q(\kappa q-h)}\ell\right)
 =
 \begin{cases}
 1 & \ell\mid h,\\
 -1/(\ell-1)&\ell\nmid h .
 \end{cases}
$$
The nonsingular equality follows by completing a square and counting $(u-v)(u+v)=c\ne0$. The coefficients at powers $\ell^j$, $j\ge2$, vanish: summing over the last digit of $q$ kills a primitive additive frequency and leaves the character unchanged. At 2 the conductor exponent is at most 3, and powers beyond $2^5$ vanish by the same frequency argument, allowing the multiplier $\kappa$. Hence the sum over $r\le D$ of absolute exceptional coefficients is
$$
 \ll \prod_{\ell\mid d_*,\ \ell\nmid h}(\ell-1)^{-1}
        \prod_{2<\ell\le D}(1+1/(\ell-1))
 \ll d_*^{-1/2+o(1)} \log D
$$
outside (2). It beats every fixed negative log power there. In particular this part is negligible even when the sign of the prime sum is unknown.

The sum of the principal coefficients through $D$ is
$$
 \kappa 2^{-b} S(h)+O(L^{-4})
$$
apart from $O(X e^{-cT})$ shifts. To avoid requiring uniform convergence of an infinite Euler product, in each 2-adic term compare the odd squarefree series through $D/2^j$ with the product through $B=\exp T$. Expand that product through degree $\lceil T\rceil$. Its higher-degree tail is bounded by the tail of the exponential series with argument $O(\log T)$, which is $O(e^{-T})$ for large $T$. All retained indices are at most $\exp(O(T^2))$. Every index through $B$ is identical in the two expressions. The mean square of their difference over $t\asymp X$ is $\ll B^{-1+o(1)}+X^{-1+o(1)}$. Indeed the Jacobi characters at distinct odd squarefree indices are orthogonal over a complete period since $h=\kappa t-b$ and $\kappa$ is a unit. The diagonal costs $\sum_{d>B}1/\varphi(d)^2$ and an incomplete period has length at most $\exp(O(T^2))$.

For the product beyond $B$ through $X^{1/8}$, its logarithm equals $-\sum_{B<\ell<X^{1/8}}(-h/\ell)/(\ell-1)+O(1/B)$. This sum has mean square $\ll1/B+X^{-3/4}$ by the same orthogonality, with incomplete-period cost $O(1/X)$ per distinct pair. Chebyshev at threshold $L^{-6}$ and the bound $S(h)\ll L$ give the claim, taking a smaller $c$ if necessary. All orthogonality statements hold on the odd $t$ progression when required.

### 3.3. Main mass in the minorant

The common principal integral is computed by summing the last prime with density $1/\log v$ and summing the others by their reciprocal-prime measures. For logarithmic sizes $s_i=\log p_i/\log Y$, the limiting ordered density is $ds_1\cdots ds_{j-1}/(s_1\cdots s_j)$ on $\sum_i s_i=1$, with $s_j$ determined by the others. Indeed, for fixed other product $v_0$, the last-prime integral uses $\log(v/v_0)/\log Y=1-\log v_0/\log Y+O(1/L)$ with $v\asymp Y$ and $\int F_0(v)\,dv=\sqrt Y I_f/\kappa$. All logarithmic sizes are bounded away from zero. Order boundaries are null, and the prime atom is counted with weight one. This uses only the ordinary prime number theorem and Mertens, as in [the previous model computation](../round4/moments.md). The common integral is multiplied by the **sum** of local means, so its relative $o(1)$ is not summed in absolute value over moduli.

For the limiting density the prime has weight 1, semiprimes have weight 0 or 1 as at most one factor can be at most $U$, and triples cost at most twice their mass. As $\delta\downarrow0$ this mass tends to at most
$$
 \int_{1/4}^{1/3}\int_s^{(1-s)/2}\frac{dt\,ds}{st(1-s-t)}
 \le 32/192=1/6 .
$$
Indeed the triangle has area $1/192$ and minimum product $1/32$. Four factors have $O(\delta)$ mass and there is no fifth. Thus the main term for $B_h$ is at least
$$
 \left(\tfrac23-O(\delta)-o(1)\right)
   \frac{S(h)\sqrt Y I_f}{2^b\log Y}.
$$
Thresholds may depend on fixed $\delta$. Combining with the transfer and taking $\delta$ sufficiently small once and for all proves (1), subject to the endpoint bound below.

## 4. The uniform endpoint estimate

We need a bound for semiprimes with **both** prime factors above $U$. Write $r=2^b k+b$, so $r^2+h=\kappa q$. A possible smaller prime $d$ lies in $[U,CX]$. For primes in $D_1\le d<2D_1$ in this range we claim a total bound
$$
 O(X S(h)/L^2) .                                                     \tag{3}
$$
In particular $D_1\gg X^{0.99}$ uniformly for the chosen $\delta$. There are $O(1+\delta L)$ dyadic ranges. The at most $O(1)$ such primes dividing $h$ force $d\mid r$ and cost $O(X/U+1)$ and can be removed.

Here are details of an adaptation of the [primitive determinant estimate, equations (3)–(8)](../round2/parity.md). This avoids appealing to a mean over a larger set of shifts when the input set is sparse. For each occurrence reduce the primitive matrix
$$
 \begin{pmatrix}d&r\\r&(r^2+h)/d\end{pmatrix}
 =G^\top \begin{pmatrix}a&b'\\ b'&c'\end{pmatrix}G,\quad
 |2b'|\le a\le c',\quad ac'-b'^2=h,\quad
 G=\begin{pmatrix}x&w\\s&y\end{pmatrix}\in {\rm SL}_2(\mathbb Z).
$$
It is primitive as a form since $d$ is odd and $(r,d)=1$. For a fixed reduced matrix set $P=\sqrt{D_1/a}$, $Q=\sqrt{D_1a/h}$, $t_0=\max(1,X/D_1)$. Then $P\gg Q$, $t_0PQ\asymp\sqrt X$, $1\le |s|\ll Q$. The lower bound holds because $s=0$ would force $d=a\ll\sqrt X$. Completing the square gives an interval for $x$ of length $O(P)$. The identity $sr=d y-(ax+b's)$ restricts $y$ to length $O(t_0|s|)$ since $|ax+b's|\ll\sqrt{aD_1}$.

Use enclosing rectangles of these lengths, enlarged by absolute factors to be at least $|s|$. The congruence $xy\equiv1\bmod |s|$ determines $w$. The trivial bound is $O(t_0P)$ per $s$ and $O(\sqrt X)$ per form. There are $O(B\log(2B))$ reduced forms with $a\le B$, as detailed in the cited determinant proof. Discard $a<X^{0.4}$, and then $|s|<X^{0.1}$, at a total cost $O(X^{0.92})$, since in the latter case $Q\gg X^{0.195}$.

For the rest sieve $d$ and $(r^2+h)/d$ by primes $\ell<X^{1/10000}$ not dividing $2s$, with squarefree level $X^{1/200}$. Both pass for the pairs being counted, since the cofactor is $\kappa$ times a large prime. At $\ell$ the fraction passing is
$$
 (1-e_a(\ell)/\ell)(1-e(\ell)/\ell),\quad
 e_a(\ell)=\#\{v\bmod\ell: av^2+2b'v+c'=0\},\quad
 e(\ell)=1+(-h/\ell).
$$
Indeed $d=ax^2+2b'xs+c's^2$ and when $\ell\nmid d$ the value $r$ is uniform as $y$ varies. The failure probability is at most $4/\ell$ and strictly below 1. By the [inverse-pair estimate (4)](../round2/parity.md), obtained from the Weil bound on Kloosterman sums, a fixed pair of residue classes modulo $j$ coprime to $s$ in the rectangle has main term its area times $\phi(|s|)/(j^2s^2)$ and error $O(t_0P |s|^{-1/2+o(1)})$. The Selberg upper bound with the two-dimensional class test costs at most twice the product density, since the expected log of a random selected divisor is at most $4L/10000+O(1)$ against threshold $L/400$.

Even charging $j^2$ class pairs and the factor $3^{\omega(j)}$ in the sieve error costs $O(t_0P X^{-0.035+o(1)})$ per $s$. Total errors are negligible. Restoring the factors at odd primes dividing $s$ costs at most $\prod_{\ell\mid s}(1+C/\ell)$ for fixed $C$, which has bounded average by expansion. By Mertens the product of $1-e(\ell)/\ell$ over odd primes below the sieve limit is $O(S(h)/L)$, since changing between fixed positive powers costs a bounded factor. Finally
$$
 \sum_{\rm reduced\ forms}\prod_{2<\ell<X^{1/10000}}(1-e_a(\ell)/\ell)
 \ll\sqrt X/L .
$$
This is exactly the form-sum bound from (7)–(8) of the determinant proof, with determinant $h\asymp X$. Its local count includes imprimitive discriminants. Multiplying by the $O(\sqrt X)$ rectangle contribution per weighted form gives (3). No assertion about the primality of the shift is needed.

## 5. Pruning to infinite depth

At each scale $Y_0=X_j$ call a prime in $I_j$ obstructed if (2) holds for one of the shifts $\kappa_i(a_i p+c_i)-b_i$. For a fixed rule the resulting set lies in a union over $d\mid d_*,\,d>\sqrt{d_*}$ of at most $O(1)$ residue classes modulo $d$ for each $d$, since the leading linear coefficient is fixed and nonzero. Thus the number of such primes, even counted as integers, is $O_A(Y_0/\log^A Y_0)$ for every fixed $A$. For every parent at scale $Y_0$ and every rule, the children at scale $Y_0^2$ that are obstructed also cost only $O_A(Y_0/\log^A Y_0)$ choices of $k$. Indeed the next obstruction is now a quadratic congruence in $k$, with nonzero fixed leading coefficient. It has at most $O(2^{\omega(d)})$ roots mod squarefree $d$, with a fixed allowance for primes dividing the coefficient.

In each case the bound for the excluded fraction is
$d_*^{-1/2+o(1)}+d_*^{o(1)}/Y_0$, with the appropriate modulus for the target scale. This is why a possible real zero was treated separately.

Remove obstructed primes permanently. Among the rest the union of the exceptional sets in (1) costs $O(Y_0 e^{-c(\log Y_0)^{1/10}})$ by injectivity of each shift. Before further pruning, every nonexceptional parent has at least $2b(Y_0)$ children per rule outside the obstructed sets, for $b(Y_0)=\lfloor c'Y_0/\log^2 Y_0\rfloor$ and $c'>0$ sufficiently small. The chosen children's intervals lie in $I_{j+1}$ for all large $X$. For each fixed rule there are only $O(1)$ parents and choices of $k$ leading to a given child. Indeed $k^2+b_i k$ ranges over an interval of length $a_i Y_0$ for fixed child as $p$ varies, and its consecutive spacings exceed $2Y_0$.

Stop at any finite depth $J$ and keep all nonobstructed, nonexceptional primes there. Proceed backwards, retaining a nonobstructed, nonexceptional parent if it has at least $b(Y_0)$ retained children for each rule. Put $d_j$ equal to the number of discarded **nonobstructed** primes divided by $X_j$. Bounded incoming multiplicity gives, for $j<J$,
$$
 d_j\le C e^{-c(\log X_j)^{1/10}}+C(\log X_j)^2 d_{j+1}.
$$
The last level satisfies this bound without the second term. Since $\log X_{j+1}=2\log X_j$, induction gives $d_j\le e^{-c(\log X_j)^{1/10}/2}$ for all large $X$, uniformly in $J$. For example the ratio of the second bound to the desired one is at most
$C(\log X_j)^2\exp[-(c/2)(2^{1/10}-1)(\log X_j)^{1/10}]$, tending to zero.

At every fixed level the retained sets decrease as the terminal depth increases. The intersection inherits the cardinality bound. Each parent has finitely many candidate children, so the intersections keep the required branching. Adding back the count of obstructed primes proves the stated size of the exceptional set. The lower bound on the number of children goes to infinity, so at each step one may additionally avoid any fixed finite list of individual choices. No claim about the least admissible $X$ is made.

## 6. A version that links nontrivial Sun rows

The proof also works with $X_{j+1}=X_j^2/16$ and the interval for $k$ divided by 4. Replace $Y$ in the one-step proof by $Y/16$. The shift and argument are still comparable up to fixed factors. The incoming multiplicity remains bounded. In the induction, $\log X_{j+1}=2\log X_j-\log16\ge1.9\log X_j$ for sufficiently large $X$, so the same argument with $1.9$ in place of 2 applies.

Take just $q=p+k(k+1)$, and put $u=k+1$, $n=p-u$. Then $2\le u<n$ and $n+u=p$, $n+u^2=q$. We can insist that $n$ and $n+1$ are composite. Indeed either unwanted prime condition joins $q$ to a linear prime $p-k-i$ for $i=0,1$. All outputs of these tests are large on the interval. Away from $2p(p+2)$ the additional test excludes exactly one more root at each prime, since $q$ at $k=p$ is $p(p+2)$ and at $k=p-1$ is $p^2$.

Sieve the product of the two polynomials over the input interval, omitting primes below 5. The CRT remainder is at most $3^{\omega(d)}$ per squarefree modulus. Use the Selberg upper bound with divisor cutoff $X^{1/100}$ and sieving primes up to $X^{1/1000}$. At most three roots per prime give expected log divisor at most $3L/1000+O(1)$ in the denominator argument, so Markov retains a fixed fraction. The remainder is $O(X^{1/50+o(1)})$. The quadratic survival product through this cutoff is $O(S(4p-1)/L)$ by Mertens. The extra linear root contributes at most another factor
$$
 \ll \frac1L \prod_{\ell\mid p(p+2)}(1-1/\ell)^{-1}
 \ll \frac{\log L}{L},
$$
by splitting the primes at $L^2$. This is negligible relative to (1), so the exclusions may be made before pruning, while keeping the stated branching order.

In particular, under the inputs of the note, the second prime on one row can serve as the first prime on the next, indefinitely, with both rows nontrivial. There is no way in this construction to prescribe the starting integers $n$ arbitrarily. For the separate rule $q=p+k^2$ alone, $\gcd(p,d_*)=1$ for large $X$, and the exceptional count even retains the stretched-exponential saving of the pruning recurrence.
