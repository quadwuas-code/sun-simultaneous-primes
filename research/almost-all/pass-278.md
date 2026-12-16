# A278: Short prime plus at most three factors and an exact two-small-divisor switch

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A277](pass-277.md). A1 uses the tested short distribution and kernel strip; A2 works independently on the native candidate graph, without its own start exclusions. The scopes do not combine into a prime-pair proof.

## A1. Actual short prime plus squarefree three-factor outputs with least prime above $X^{.24995}$

On every row satisfying [A277](pass-277.md)'s two linear tests and [A264](pass-264.md)'s kernel strip, use the original short $P=n+k$, $Q=n+k^2$, $W$, $I$. Write $G(t)=\prod_{p\le t}(1-g_p)$ with A277's unit proportions. Set
$$
 \alpha=.24995,\quad b=.25005,\quad \theta=.499958,\quad
 z=X^\alpha,\quad \eta=.000199 .
$$
Then for sufficiently large $X$
$$
 \sum_{\substack{k:\ Q\ {\rm squarefree},\ P^-(Q)>z\\ \Omega(Q)\le3}}
            W(k)\Theta(P) \ \ge\ .00005\,I G(z).                      \tag{278.1}
$$
This uses no output-wave condition. Since $G(z)\gg L^{-2}$, even an A011-deficient row passing these tests must have $\gg H_s/L^3$ true $P$ with such $Q$ **composite**, hence two or three factors, not a proof of two primes.

**Dimension after a short preliminary sieve.** Put $w=e^T$, $T=L/(\log L)^2$. Uniformly for $w\le u<v\le 4X$,
$$
 \sum_{u<p\le v}g_p=\log(\log v/\log u)+O(e^{-c\sqrt T}).
$$
Indeed off $2n(n+1)$, $g_p=(1+\chi_m(p))/p+O(p^{-2})$; the other primes cost $O(L/w)$ above $w$. Apply the A264 contour to $\log L(1+s,\chi_m)$ itself. Its coefficients on prime powers are bounded by $1/d$, so A262's half-integer truncation at height $e^{\sqrt T}$, abscissa $1/L$, still costs $O(L e^{-\sqrt T})$. A264's continued log bound $T^{1/3+o(1)}$ on the shifted rectangle gives the same residue at both endpoints up to exponential error. Prime powers above $w$ of exponent at least two cost $O(L/\sqrt w)$ through $4X$. Use the classical prime theorem with zero-free-region error on the ordinary primes. Thus the dimension-one product bound with factor $1+O(1/\log u)$ holds on this range; set the sieve density to zero outside $(w,4X]$ for that application.

Through $w$ use ordinary alternating inclusion-exclusion of even order $2\lceil50\log L\rceil$ and one more term for the lower. Since $\sum_{p\le w}g_p\le2\log L+O(1)$, the gap in complete mean is $\ll L^{-200}$ by the factorial bound. This uses divisors $\le w^{O(\log L)}=X^{o(1)}$. For the second stage use the [linear beta sieve, (32)–(33) and Lemma 2.5](https://arxiv.org/pdf/1809.10008#page=17), with [initial functions before Lemma 8](https://arxiv.org/pdf/1908.08816#page=10):
$F(s)=2e^\gamma/s$ for $1\le s\le3$, $f(s)=2e^\gamma\log(s-1)/s$ for $2\le s\le4$. Combine upper factors $U_i$ by multiplication and lower factors $L_i$ by $L_1 U_2+U_1 L_2-U_1 U_2$, a pointwise lower. The complete means factor since the prime sets are disjoint. At level $X^\theta$ in the second stage the combined support fits $X^{.49996}$. [A277](pass-277.md) therefore gives
$$
 \sum_{P^-(Q)>z} W(k)\Theta(P)\ge I G(z)(f(\theta/\alpha)-o(1)).
$$

**Charge only the narrow band needed to exclude fourth factors.** On these survivors the nonsquarefree outputs cost $o(I G(z))$ by [A273](pass-273.md)'s physical square-divisor estimate. For a remaining $Q$ with at least four prime factors,
$$
 \sum_{z<p\le X^b,\ p\mid Q}(b-\log_X p)
    \ \ge\ 4b-\log_X Q\ \ge\ \eta
$$
eventually. Upper bound the total such charge divided by $\eta$ using the same two-stage upper sieve separately at each mark $p=X^t$. Its second level is $X^\theta/p$; decrease its sifting endpoint to $\min(z,X^\theta/p)$ so the linear sieve argument never drops below one. The mark is outside the sifted primes. If a strict-endpoint convention changes one sifted prime at a bound, charge that event separately by (277.1) (including the marked modulus for the upper) at negligible cost. Modulus support including $p$ still fits A277 and mark multiplicity costs at most $\tau(d)$ per final modulus. By the preceding product estimate the upper factor relative to $I G(z)g_p$ is at most $2e^\gamma\alpha/(\theta-t)+o(1)$, apart from the separately pooled progression errors. Thus the total normalized loss is at most
$$
 \frac{2e^\gamma\alpha}{\eta}\int_\alpha^b
       \frac{b-t}{t(\theta-t)}\,dt+o(1)
 \ \le\ \frac{2e^\gamma (b-\alpha)^2}{2\eta(\theta-b)}+o(1).
$$
The last constant is below $.000359$ whereas $f(\theta/\alpha)>.000413$. This proves (278.1) with slack. The two true prime labels have not been assumed independent. The full signed complement of A276, including all other sample strata, remains open.

## A2. An exact half-divisor identity without a complementary Möbius label

Stay on the **actual** [A271](pass-271.md) candidates. For squarefree $x=Q_k>1$ write
$$
 A(x)=\sum_{d\mid x,\ d<\sqrt x}\mu(d),\qquad D(x)=D_{\sqrt x}(x).
$$
There is a stronger alternative to [A277](pass-277.md)'s parity switch:
$$
 \boxed{\displaystyle
 g(x)=2A(x)D(x)
     =\sum_{\substack{d,e\mid x\\d,e<\sqrt x}}\mu(d)\mu(e)\log\frac{x}{de}.}      \tag{278.A2}
$$
Indeed if $x$ is prime then $A=1$, $D=\tfrac12\log x$. For even $\Omega(x)$, pair complementary divisors in $\sum_{d\mid x}\mu(d)=0$ to get $2A=0$. For an odd composite, [A276](pass-276.md)'s complement gives $2D=\Lambda(x)=0$. Symmetrization gives the last formula. It is exact in **both** original fee slots, not a replacement by two independent linear conditions. In particular the full hit–hit term is retained.

**What remains above one square root?** The lcm $r=[d,e]$ is strictly below $x$, hence $r<x/z$ on these candidates. For each $r<\sqrt x$ dividing $x$ its coefficient is exactly $\mu(r)\log x$. In fact all pairs at that lcm are present, and for fixed $d\mid r$ the sum of $\mu(e)$ over $[d,e]=r$ is zero unless $d=1$, when it is $\mu(r)$. This also cancels the $\log d,\log e$ terms by symmetry.

Thus the low lcm part is $A(x)\log x$. The **entire** high lcm part vanishes unless $x$ is a composite with odd $\Omega(x)\ge3$ and $P^+(x)<\sqrt x$: it vanishes on primes and on even parity by (278.A2); for a dominant prime $>\sqrt x$ every small divisor divides its complementary factor. On a balanced triple $A=1-3=-2$, and the high lcm part is $+2\log x$. This support statement requires summing the high terms, not discarding an arbitrary subband.

For an explicit high term let $c=x/r$, $w=(d,e)$, $d=wu$, $e=wv$. The contribution is
$$
 \mu(u)\mu(v)\log(c/w),\qquad
 x=cwuv,\quad z<c<\sqrt x,\quad w<c,\quad w/c<u/v<c/w.
$$
All four factors are pairwise coprime by squarefreeness. The conditions follow in both directions from $d,e<\sqrt x$. At $c=P^-(x)$ one must have $w=1$; then $\sqrt x/c<u,v<\sqrt x$. No claim of $w=1$ for an arbitrary prime $c$ is needed.

**A smoothed version at pooled precision.** Put $t=X^{.0249}/M$, $D_\pm=D_{\sqrt x\exp(\pm t)}(x)$. Also
$$
                      g(x)=(D_+^2-D_-^2)/(2t).
$$
For primes this is the difference of two squared logs; for composites $D_+=\mu(x)D_-$ by the same radical substitution. In the expansion by lcm discard just $r=x$. The minus square has none. In the plus square these terms have $(d,e)=1$ since $de/x\le\exp(2t)<2$, hence $d,e$ are complementary and both within $O(X^{.0249})$ of $\sqrt x$. Each product of logarithms divided by $2t$ costs $O(t)$; the removed site weight is $O(t X^{o(1)})$ and the resulting site weight is $X^{o(1)}$. By the moving-divisor count of A277 only $O(Xt)$ starts per offset can incur this error. Summing over all original edges gives
$$
             \ll H M X^{1+o(1)} t^2=HM X^{-.00022+o(1)}
$$
even in absolute value over **all** starts. Here the smoothed cutoffs move with the site; this is an alternative to A277, not a claim that its frozen cutoffs also give these exact squares. Only (278.A2) is used for the exact high-block support statement.

The payment removes a boundary, not the signed correlations of the proper lcm blocks. In particular two small divisors can have lcm above one square root. Neither the A1 short distribution nor a one-site estimate on a moved sample supplies the required native pair upper.

**Mutual checks.** A2 checked A1's two-stage pointwise inequality, dimension estimate, linear-sieve inputs and levels, four-factor charge and both numerical margins. A1 checked A2's two parity cases, proper lcm coefficients, complementary-factor inequalities, balanced triples and absolute price of smoothing. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.
