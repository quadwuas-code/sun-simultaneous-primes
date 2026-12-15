# C039: Forward P2 in prescribed residue classes inside short windows

**55/100 (+0) on the pointwise rubric.** This is about genuine prime-$p$, squarefree $Q$ with at most two prime factors. It does not prove either primality of $Q$ or success for each input.

## C1. Short windows with a growing arithmetic restriction

Fix $K>0$, $0\le\sigma\le.036$, put $N=Y^{1-\sigma}$, $\Delta=N/Y$. For **every** squarefree $b\le Y^{.036-\sigma}$ and class $a\bmod b$ with $(a,b)\le\log^K Y$, a positive proportion of the inputs
$$Y<n\le Y+N,\qquad n\equiv a\bmod b$$
have $>.0005 X'V(n^{.19})$ rows as in [C038](pass-038.md). This includes every fixed class, not only reduced classes. No uniform assertion about growing $(a,b)$ exceeding the stated log power. All proportions are for sufficiently large $Y$ and are not effective.

### Local matching, including the primes omitted in the switch

Use $c=.19$, $y=.697$, $D_1=.4198,\ D_2=.3938$ and the same two bins of [B036](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ebfbb2eb96c463b08d9b9e4420e2f9e4e58e87b3/research/pointwise-sieve/pass-036.md). Write $f_s(a)$ for the reduced-root fraction at the input $a$ (taken modulo prime $s$), $\bar g,\bar V$ as in C036/B036, and put
$$
 J_b=\prod_{s\mid b}(1-f_s(a)),\qquad
 U_b=\prod_{s\mid b}(1-\bar g(s)),\qquad
 L_N=\frac{(Y+N)^2-Y^2}{4\log Y},\qquad
 Z_b=\frac{L_N}{b}\bar V(Y^c)\frac{J_b}{U_b}.
$$
Each product is bounded below by an inverse log power: $f_2=0,f_3\le1/2$, and $f_s\le2/(s-1)$ at larger primes. Always restrict to the given progression. In the integer triples of B036 impose **also** $(p,b)=1$, necessary for $p$ prime, and define $T_i(d)$ by adding $d\mid p$, $(d,b)=1$. We claim for all fixed $A,C>0$
$$
 \sum_{\substack{d\le Y^{D_i}\\(d,b)=1}}^\flat\tau(d)^C
 |T_i(d)-\bar g(d)T_i(1)|\ll \frac{YN}{b\log^A Y},\qquad
 T_i(1)\sim M_i L_N J_b/b .
$$
The multiplicative error in the second statement is uniform in the allowed progressions.

At $s\mid b$ the filter on $k\bmod s$ is
$$k^2=Q-a,\qquad k+a\ne0\pmod s.$$
As $Q$ ranges over units the sum of the root counts is exactly $(s-1)(1-f_s(a))$: count the $k$ with $a+k$ a unit and $a+k^2$ a unit. Thus the mean is $1-f_s(a)$ even at $2$. At $s\mid d$ we retain $k(k-1)=Q$ with mean $s\bar g(s)$. These independent CRT restrictions specify allowed $k\bmod bd$. Even $d$ give zero, and $q_1\mid d$ can be removed as in [C037](pass-037.md), since $Y^{2-c+o(1)}=o(YN/(b\log^A Y))$; all primes of $b$ are smaller than $q_1$.

### Arithmetic mode on this progression

Use C037's rectangles if $\sigma=0$, C038's displaced aperture otherwise. Their geometric bracketing is unchanged, the common volume now carrying the extra $J_b/b$ after arithmetic averaging. Work on a rectangle $m=q_2\asymp B$, $l=q_1q_3\asymp L$, $BL\asymp Y^2$. The constant Fourier mode has factor the interval length (in $k$ units) divided by $bd$; its arithmetic factor is the root count on the units modulo $bd$. The principal character coefficient is $J_b d\bar g(d)$.

An additional estimate is needed for characters on the growing modulus $b$. For an odd $s\mid b$ the local root count at the unit $u$ is
$$1+\chi_s(u-a)-1_{u=a^2+a},$$
where $\chi_s$ is the Legendre symbol. For $s\nmid a$ its nonprincipal multiplicative coefficients are $\ll s^{-1/2}$: dilating by $a$ reduces the character term to a Jacobi sum divided by $s-1$. For completeness, the product of the two nontrivial Gauss sums equals this unnormalized Jacobi sum times the Gauss sum of the product character when the product is nontrivial (group by the sum of the two variables and scale). Nontrivial Gauss sums have modulus $\sqrt s$ by orthogonality. If the product is trivial the ratio substitution gives Jacobi modulus $1$. The deleted singleton costs at most $1/(s-1)$. For $s\mid a$ use the trivial bound $1$ from the mean. The character modulo 2 is principal. Therefore for primitive conductors $q\mid b,\ r\mid d$ the joint coefficient is
$$\ll q^{-1/2+o(1)}\log^{K/2} Y,$$
using $(a,b)\le\log^K Y$ and the trivial mean bound on $d$. Characters principal at the omitted primes cause no loss.

For $q\asymp Q_0,\ r\asymp R$ and fixed $t=d/r$, use the two primitive large sieves of C037 at conductor $qr\ll Q_0R$, retaining $(l,t)=1$. Primes of $b$ never divide $ml$ here. Each primitive character in the sum occurs at most once for fixed $t$ since $(qr,b)=q$. Excluding $q=r=1$, the normalized cost after summing $t$ with the $1/d$ and divisor weights is
$$
 \ll (\log Y)^{O_{C,K}(1)} (Q_0R)^{o(1)}
 \left(\frac1{\sqrt{Q_0}R}+\frac{\sqrt{Q_0}}{\sqrt B}\right).
$$
Indeed $(Q_0R)^2\ll Y^{2(.036+.4198)}\ll L$. Use this when $Q_0R$ exceeds a sufficiently large log power and Siegel–Walfisz on $m$ otherwise. This proves arbitrary log precision at the correct scale $\Delta Y^2/b$. Without the nonprincipal coefficient estimate at primes of $b$ one cannot simply use the earlier averaging over $d$.

### Oscillatory modes

Write $E=b/\Delta\le Y^{.036}$. In C038 use modulus $bd$, degree $H\asymp dE\log^J Y$ and coefficient $O(\Delta/(bd))$ before root weights. For $\sigma=0$ use C037's ordinary $t$ intervals and phase as in C038's first part. For $\sigma>0$ the phase is $h\sqrt{ml-Y}/(bd)$ and the coefficient comes from the displaced aperture. The same bins work: the derivative must be below $1/(2bd)$ and the displacement contributes $O(H/(bdL))$ with $H=o(L)$. Smooth completion in $l$ retains the conic gain at primes of $d$; at primes of $b$ simply use the trivial bound $4^{\omega(b)}=Y^{o(1)}$ for the complete product average. The kernel bound $\min(1,H/(Yx))$ remains valid. C038's spacing count on $d\asymp R$ gives for the **square** of the weighted absolute sum relative to $(\Delta BL/b)^2$
$$
 \ll Y^{o(1)} R^2(1+R E B/Y)
 \left(\frac{E}{BR}+R^{-1/2}E^2(B^{-2}+Y^{-1})\right).
$$
This saves a power: $2D_i+2(.036)<1$, $D_i+.036<.697$, $2.5D_i+\beta_i+3(.036)=1.9975$ for $\beta_i=.84,.905$. For the constant approximation error use the **mean** root bound on each rectangle from the arithmetic calculation (or its principal plus the proved errors), not a supremum depending on $b$. Indeed $1/H\ll\Delta/(bd\log^J Y)$, so this extra term has arbitrary log saving. C037/C038's two brackets and their radial prime-product integrals now prove the claimed estimates, including the cases $d=1$.

### Genuine prime side and density

Over the progression $\sum X'V(n^c)\sim Z_b$. Remove the primes of $b$ from both products, leaving the factor $J_b/U_b$. Apply B036's normalized moment argument to the remaining primes in the variable $(n-a)/b$, whose complete periods have the old means by invertibility of $b$. The sample length is $\asymp N/b\ge Y^{.964}$ up to rounding, so the short period $Y^{.2}$ and the incomplete-period costs $Y^{4c}$ and $Y^{.8}$ times log powers in the fourth and eighth moments of B036/C038 are admissible. In particular
$$
 \sum_{n\text{ in progression}}\left(\frac{V(n^c)}{\bar V(Y^c)J_b/U_b}\right)^2\ll N/b.
$$
For the first moment weighted by $X'\sim n/(2\log Y)$, partition into fixed proportional subintervals when $\sigma=0$; otherwise $n/Y\to1$ uniformly.

Take actual-prime level $.981$ in [C033](pass-033.md), using $.9815$ and $\epsilon=.0005$, hence $O(Y^{.9635})$ exceptional integers globally. These and the ordinary-test exceptions cost $o(Z_b)$ even trivially. The [B032](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/55a10b70402918d4b416b9a26a4698de85a4de30/research/pointwise-sieve/pass-032.md) credit in B036 (same 32 rounds, 10,000 cells on $[.19,.697]$, replacing $.998$ by $.981$) is $.16702071826\ldots$ in units of $Z_b$. For the switch omit all primes of $b$ from the Selberg square. The omitted expected scaled log is $o(1)$ by splitting at $\log Y$ and using $\sum_{s\mid b}\log s\le\log b$. Thus the normalizer comparison is unchanged, with $\bar V(Y^{D_i/2})/U_b$ in place of $\bar V(Y^{D_i/2})$. The $J_b$ already present in the switched main terms supplies **exactly** the same $J_b/U_b$ as on the genuine prime side. The normalized half-debit is at most
$$
 \frac{.19}{.56145}\left(\frac{.17942}{.4198}+\frac{.02354}{.3938}\right)+o(1)
 <.16487 .
$$
Hence there are $>.0021 Z_b$ successful rows. As in C038 discard exceptional inputs and those with at most $.0005 X'V(n^c)$ such rows; the last second moment with the B032 unmarked upper gives $\gg N/b$ distinct remaining inputs by Cauchy.

## C2. All classes outside a sparse family of moduli

For every fixed $A_0>0$ the restriction on $(a,b)$ can be dropped **simultaneously for all classes** outside a family $\mathcal E(Y)$ of allowed squarefree moduli satisfying
$$
 \sum_{b\in\mathcal E(Y)}\frac1b\ll_{A_0}\log^{-A_0}Y.
$$
The family is upward closed under divisibility within the allowed range. In particular $\ll H/\log^{A_0}Y$ moduli in $[H,2H]$ are exceptional. This is a statement about the additional all-class guarantee; C1's uniform assertion still applies to its classes on exceptional moduli.

Only the arithmetic mode needs replacement. On the common rectangles, independently of $a,b$, define the nonnegative quantity
$$
 F(q)=\sum_{\substack{rt\le Y^{.42}\\qr>1,\ (q,r)=1}}
 \frac{\tau(rt)^C}{rt\,BL}
 \sum_{\psi\bmod qr}^{*}
 \left|\sum_{m\text{ prime}}\psi(m)\sum_{(l,t)=1} b_l\psi(l)\right|.
$$
Sum these quantities over the common rectangles and both bins, keeping the name $F$. Use the fixed divisor exponent needed by the Selberg square. For every character, even on the singular classes $s\mid a$, the multiplicative Fourier coefficient has modulus at most its principal mean, at most one. Thus, apart from the common $O(\Delta Y^2/b)$ factor, the nonprincipal arithmetic cost is bounded by $\sum_{q\mid b} F(q)$ **uniformly in $a$**.

For any fixed $J$,
$$\sum_{q\le Y^{.036}}F(q)/q\ll_J \log^{-J}Y .$$
Indeed group by $u=qr\le Y^{.456}$, with at most $\tau(u)$ decompositions. The coefficient is at most $\tau(u)^C\tau(t)^C/(ut)$ before this multiplicity and the $BL$ normalization. For $u\asymp U$ the C037 large-sieve argument gives $U^{o(1)}(\log Y)^{O(1)}(1/U+1/\sqrt B)$ including the $t$ and box losses, since $U^2\ll L$. Use Siegel–Walfisz on $m$ for the remaining small conductors. Hence
$$
 \sum_{b\le Y^{.036}}\frac{1}{b}\sum_{q\mid b}F(q)\ll_J\log^{1-J}Y.
$$
Declare a modulus exceptional if the inner divisor sum exceeds $\log^{-J_0}Y$ for a fixed $J_0$ sufficiently large to absorb the normalizations and all losses in the P2 deduction. Take $J>A_0+J_0+2$. Positivity gives the divisibility closure. We need this estimate for fixed error precision for the P2 assertion, not a simultaneous choice of exceptional set for every possible precision.

**Limit.** Even the all-class conclusion for a modulus asserts many inputs per class, not every input; it does not test a single thin kernel or imply a genuine prime pair. Both workers contributed to the result and checked both arguments.
