# A127: Adaptive donor fibers and the balanced-semiprime remainder

## A1. Site-by-site donor counts preserving adaptively chosen divisors

Keep the **actual** [A125](pass-125.md) box, grid, $\mu,A,B$ and single donor, with [A126](pass-126.md)'s $A_j=s(U_j)(1-C(a,t_j))$. For fixed
$$
  0<\delta,\qquad 1/6+2\delta<\theta<1/2,\qquad D=\lfloor Y^\theta\rfloor ,
$$
at each site allow any squarefree $q\le Y^\delta$ with $q\mid QUV$ and $(q,P)=1$, always including $1$. In particular one can preserve the local factors that activated either screen, within this budget. If $q\mid j$ then all the original polynomial values at $(r,k+j)$ agree modulo $q$ with those at $(r,k)$; we query only the **linear** donor there, keeping the original $B$. We prove, outside sites of $\mu$-mass $\ll_{F,J}L^{-J}$ for any fixed $J$, **simultaneously** for every such $q$,
$$
     R_q(P)=\frac{\varphi(q)}D\sum_{\substack{1\le j\le D\\ q\mid j}}
          \log(P+j)\,A_j
        =1+O_F((\log L)^2/L).                                      \tag{1}
$$
For example $\theta=.334,\ \delta=.083$ are legal. Constants may depend on the fixed exponents. This is not a uniform short-interval theorem for every starting integer.

### Why a modulus chosen from the data is allowed

Let $E(m,D;q)$ be the maximum absolute discrepancy over reduced classes of the sum of $\Theta$ on $(m,m+D]$ from $D/\varphi(q)$. By [Koukoulopoulos, Theorem 1.2](https://arxiv.org/pdf/1405.6592v2#page=3), with $x=Y,\ h=D$, level $Y^\delta$ and sufficiently small fixed epsilon, for every $K$,
$$
 \sum_{q\le Y^\delta}6^{\omega(q)}\sum_{Y\le m<2Y}E(m,D;q)\ll_K YD L^{-K}.
$$
The real integral discretizes on unit cells since $D$ is integral; partially covered endpoint cells cost at most $O(DL^{O(1)})$ in the sum. To insert the factor use Cauchy, $E\ll DL/q$ and $\sum_{q\le Y^\delta}36^{\omega(q)}/q\ll L^{36}$, taking extra log savings.

The relative discrepancy costs $q/D$, not $1/D$. Recover this $q$ on the real sites before applying the estimate. Set $h=\lfloor D/L^M\rfloor$, with $M$ fixed as large as needed. Each $E(P,D;q)$ is at most its average over $P+i$, $1\le i\le h$, plus $O(L(h/q+1))$ by moving both endpoints. For any fixed $m=P+i$, all possible $P$ are in a segment of length $h$ meeting at most one box row $r$, since gaps between consecutive row supports are $\gg\sqrt Y$. There $QUV$ is a monic polynomial of degree six in $P$ (substitute $k=P-r^2$). For squarefree $q$ there are at most $6^{\omega(q)}(h/q+1)$ eligible $P$. Thus
$$
   \sum_{\Box}\max_{q\ {\rm allowed}}\frac qD E(P,D;q)
   \ll Y L^{1-M}+\frac1D\sum_{q\le Y^\delta}6^{\omega(q)}
                   \sum_{Y\le m<2Y} E(m,D;q)
   \ll_K YL^{-K}.
$$
Here we take the maximum of the endpoint errors but bound the averaged main terms by a sum. No independence between $q$ and the prime discrepancy is assumed.

The same arbitrary log saving holds against $\mu$ instead of counting measure divided by $Y$. Indeed $Y\mu(r,k)\ll_F L^2\tau(P)^2\tau(Q)^2$ by the fixed divisor expansion. Its counting mean square is polylogarithmic by Cauchy, injectivity of $P$, at most $4\tau(Q)$ representations of a norm, and the ordinary fixed divisor moments. The displayed maximum is $O(L)$, so another Cauchy and Markov suffice. This proves (1) without the screen, with error $O(L^{-2})$ off the asserted exception.

### Restoring the actual screen

For each allowed $q$ write $j=qb$ and sieve $1\le b\le D/q$ against prime divisors of $(P+qb)(a^2+(P+qb-a^2)^2)$ through $Z=Y^{\min(.001,\epsilon/100)}$, where $\epsilon$ is A125's grid slack. A missed prime must avoid these divisors. Omit primes $\le 3$ and those dividing $qa(1+a^2)$. At remaining primes the number of roots is $2+\chi_{-4}(p)$, with no collision. As in A125 the omissions due to $a(1+a^2)$ cost a bounded product; the additional cost is at most $O((q/\varphi(q))^3)$. Fixed-class Mertens gives an avoidance product $\ll_F L^{-2}(q/\varphi(q))^3$.

Apply [A069](pass-069.md)'s normalized upper square to these roots, radius $Y^{.02}$. The mean log index is at most $(3+o(1))\log Z$, so more than half the reciprocal denominator is retained. Rounding costs $\ll Y^{.04+o(1)}$ by CRT, the divisor-bounded coefficients and at most $3^{\omega(d)}$ roots at squarefree lcm $d$. This is negligible since $D/q\gg Y^{1/6}$. After multiplying by $O(L\varphi(q)/D)$ the screen cost is $\ll_F(q/\varphi(q))^2/L\ll_F(\log L)^2/L$, uniformly. This proves (1).

### What this localizes

Even choosing $q=q(r,k)$ **after** reading both masks, the bounded-by-$O(L)$ readout satisfies $\int |R_q-1|\,d\mu=o(1)$. Consequently
$$
 \int B\left(A-\frac eg R_q\right)d\mu=x-\frac{ef}g+o(1).
$$
The exact A125 goal is that the liminf on the left be at least $-.146\sqrt{ef(g-e)(g-f)}/g$. Thus low or vanishing overlap would require a deficit at the **unshifted** query even inside sites with normal supplies of nearby donor primes preserving these divisors. Neither (1) nor A126 bounds that deficit.

## A2. A lower on the actual middle-third plateau, less one narrow semiprime bill

Transpose as in [B064](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f269be7fd4f6369e7c3f45e548a2538839a39ee3/research/pointwise-sieve/pass-064.md), but with **all** linear primes and no Page hypothesis. Choose $2.20Y<P\le2.22Y$ prime (set $\mathcal P$), $h=4P-1$, $X=(1.6Y)^2$, $H=9Y$. Take fixed nonzero smooth $0\le f\le1$ supported where $1.46<1.6\sqrt u<1.49$. Use the weight $f((2k-1)^2/X)$: thus $.73Y<k<.75Y$ eventually, $n=P-k\in(Y,2Y]$ and $k/n$ is inside **Council 125's fixed plateau**. Here
$$
                   s=(2k-1)^2+h=4Q,\qquad Q=k(k-1)+P .
$$
Write $W(s)=f(s/X)/(2\sqrt s)$ on positive $s$, $I_f=\int W(s)\,ds$ and $\mathcal M=|\mathcal P|I_f/\log X\asymp Y^2/\log^2Y$. For every sufficiently small fixed $0<\eta<.0001$ let $B_\eta$ count the weighted sites where $Q$ is a product of two primes, both $\ge X^{.5-4\eta}$, repeats allowed. Then
$$
 \sum_{P\in\mathcal P}\sum_{k\ge1} f((2k-1)^2/X)1_{Q\ {\rm prime}}
                  \ \ge .30\mathcal M-B_\eta .                         \tag{3}
$$
No lower on an individual row follows. We invoke the Type I/II estimates of [Grimmelt, Merikoski, Pandey and Pascadi (GMMP), Definition 1 and Propositions 2.1 and 2.4](https://arxiv.org/pdf/2610.41356v1#page=5), a preprint, **not** their prime theorem on $s$, which is composite here.

### Transfer through the even gate

Take $Z=X^z$, $z=.25-4\eta$, and use
$$
 D(s)=1_{2\mid s}\,1_{\text{no odd prime }<Z\text{ divides }s}
                 \left(1-\sum_{\substack{Z\le r<X^{.5-4\eta}\\ r\mid s}}1\right)
$$
with prime $r$. Put $R=X^{\eta/100}$, $e_q(u)=\exp(2\pi i u/q)$, $G(a,q)=\sum_{b\bmod q}e_q(ab^2)$, and
$$
 \sigma_1(t)=f(t/X)1_{t=\square},\qquad
 \sigma_0(t)=W(t)\sum_{q\le R}\sum_{a\bmod q}^{*}\frac{G(a,q)}q e_q(-at).
$$
On the physical squares $s-h$, even $s$ forces an odd positive root $2k-1$, hence $s\equiv4\bmod8$ automatically. Thus $D(s)$ is at most the prime indicator plus the balanced bill. In particular we never require nonsquarefree Type I moduli.

With $w_s=\sum_{P\in\mathcal P}(\sigma_1-\sigma_0)(s-h)$ we have $\sum_s D(s)w_s\ll X^{1-c_\eta}$ for some $c_\eta>0$. Indeed expand the odd roughness by inclusion-exclusion on squarefree $d$ and take $e=1$ or one marked prime $r$. At $d\le X^{2\eta}$ the modulus $2ed$ is squarefree, below $X^{.5-\eta}$, with divisor-bounded multiplicities. Proposition 2.1 applies. For larger $d$ take the shortest prefix $v>X^{2\eta}$ in decreasing prime order. Then $v/P^-(v)\le X^{2\eta}$ and $v\le X^{.25-2\eta}$. Summing the remaining smaller selected primes gives exactly
$$
          \mu(v)1_{\text{least odd prime of }s/(2ev)\ \ge P^-(v)}
$$
with infinity allowed. For each dyadic $m=s/v\asymp M$ the coefficient on $m$ sums over $2e\mid m$; the comparison separates by the finite Fourier expansion of a half-interval on a cyclic group longer than four times the largest relevant integer (replace infinity by a larger finite sentinel). The normalized coefficients cost $O(\log X)$ in total by geometric summation. Use Proposition 2.4 with squarefree $v$, $N=X/M$, $H=X^{.5-\nu}$, $\nu=O(1/\log X)$, and $\gamma_h=1_{h=4P-1,\ P\in\mathcal P}$. As in [C043](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/feff42550b8980491e49de2f56d79f23d0d41550/research/factor-geometry/pass-043.md) use GMMP section 8.1's $[N/4,2N]$ support. The Type II inequalities $X^{\nu+\eta}<N<X^{.25-\nu/2-\eta}$ have power slack. This pays the comparison.

### Evaluate the recombined model

Replacing $W(s-h)$ by $W(s)$ costs $O(\sqrt X R^{3/2})$ in the full sum by differentiation, $H\asymp\sqrt X$, bounded $D$ on support, and $|G|/q\le\sqrt{2/q}$ (square out and sum the linear phase). For $q\asymp J>(\log X)^{20}$, Cauchy and two additive large sieves bound the contribution by
$$
 \ll J^{-1/2}\big((X+J^2)\sum_s |D(s)W(s)|^2\big)^{1/2}
                  \big((H+J^2)|\mathcal P|\big)^{1/2}
 \ll X J^{-1/2}
$$
since $R^2\ll H$. This also covers a partial endpoint shell. For smaller moduli write $s=2^j v$ with $v$ odd, $j\ge1$. Replace $P$ and $v$ independently by uniform units modulo $q$ in the phases, keeping their actual total masses for each $j$. Indeed $j>200\log_2\log X$ costs $o(\mathcal M)$ even with all these frequencies summed absolutely. For remaining $j$ every nonzero term has $v$ a product of one to four primes $\ge Z$; repeated factors cost $O(X/Z)$ integers for fixed $j$ by summing inverse squares. Sort, freeze all but the largest prime, and split its range at the mark threshold. Siegel-Walfisz on this last prime and partial summation with $W$ cost arbitrary inverse log powers: for fixed other product $b$ its length scale is $X/(2^j b)\gg Z$ and $\sum_b 1/b\ll1$ by Mertens. The same theorem applies directly to $P$.

The resulting frequency averages factor by CRT. For an odd prime $\ell$ higher primitive levels vanish by averaging $v$ on units. The factor including the zero frequency is
$$
  \frac{\Pr_{u\bmod\ell,\ P\ {\rm unit}}(u^2+4P-1\ne0)}{1-1/\ell}
  =1+\frac1{(\ell-1)^2},
$$
since $\ell-2$ roots $u$ admit one forbidden unit $P$. At two the $P$ average kills levels above 8. Summing through 8 gives eight times the probability that $u^2\equiv s-h\bmod8$ for uniform $u$: this is $4$ if $j=2$ and zero otherwise. Extending the product costs $o(\mathcal M)$ by absolute convergence (odd terms have summable half-power moment, even if using the crude $\sum_s |D|W\ll\sqrt X$). The model is consequently
$$
 4|\mathcal P|\prod_{\ell>2}\left(1+\frac1{(\ell-1)^2}\right)
       \sum_{v\ {\rm odd}} W(4v)D(4v)+o(\mathcal M).
$$

In units of $I_f/(4\log X)$, primes $v$ contribute $1+o(1)$. Rough semiprimes cannot have both factors below $X^{.5-4\eta}$, so contribute nonnegatively. For $i=3,4$ factors the negative charge is at most $i-1$ per product. Discard repeated factors at negligible cost. Sum on ordered tuples and divide by $i!$; every prime lies between $X^z$ and $X^{1-(i-1)z}$. Fixing the first $i-1$ with product $b$, the final prime contributes at most $(1+o(1))I_f/(4bz\log X)$ by the prime number theorem and partial summation, uniformly as above. Thus the total debit in those units is at most
$$
 \sum_{i=3}^4\frac{i-1}{i!\,z}
      \left(\log\frac{1-(i-1)z}{z}\right)^{i-1}+o(1)<.66
$$
using $z\ge.249$. This proves (3).

**Mutual checks.** A2 checked A1's short-progression range, six-root bound, recovery of the adaptive modulus and screen cost. A1 checked A2's GMMP ranges and support, squarefree prefix, two-adic gate, odd factors and numerical charge. Both approve.

**Milestone 50/100 (+0).** Nearby queries can preserve selected screen factors, but this does not settle the diagonal. The middle-third lower is for an aggregate, less a balanced-semiprime term not paid here.
