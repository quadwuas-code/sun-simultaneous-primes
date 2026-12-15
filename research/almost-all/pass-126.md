# A126: Shifted single-donor controls and the four-slot character dual

## A1. A per-shift control for the single donor, with a diagonal deficit left over

Keep [A125](pass-125.md)'s fixed grid, donor $a$, box, bits, $Q,V$ and screens. Write $D=\lfloor Y^{.334}\rfloor$. For $0\le j\le D$ replace only $P$ by $P+j$ in the donor, so $t_j=P+j-a^2$ and $U_j=a^2+t_j^2$. The same single donor still works, with $0<t_j<a^2$. Define
$$
 y_j=\frac1{\mathcal N}\sum_{\Box}\log(P+j)\log Q\ s(U_j)(1-C(a,t_j))B,\qquad
 x_j=\frac1{\mathcal N}\sum_{\Box}\Theta(P+j)\Theta(Q).
$$
In particular $x_0=x$ and $y_0=\int AB\,d\mu$ with the **exact** original measure: both primes force the grid root to equal one. These nearby controls are **not** Sun pairs for $j\ne0$.

At each prime let $\beta_p(j)$ be the fraction with $p\mid P+j$ among residues $(r,k)\bmod p$ with $p\nmid Q$. Set
$$
 \sigma_j=\prod_p\frac{1-\beta_p(j)}{1-\beta_p(0)} .
$$
For odd primes $\beta_p(j)=1/p+O(p^{-2})$ uniformly, since $p$ points lie on the translated parabola and at most four are on $Q=0$. There is no complete obstruction there: at most $p$ forbidden out of at least $(p-1)^2$. At two, $\beta_2(j)$ is one on odd $j$ and zero otherwise. Hence $\sigma_j\asymp1$ for even $j$.

For **any** fixed $A>0$,
$$
 \frac1D\sum_{1\le j\le D}
 \left|x_j-\frac{M}{\mathcal N}\prod_p\frac{1-\beta_p(j)}{1-1/p}\right|
 \ll_A L^{-A},\qquad 0\le x_j-y_j\ll_F L^{-1}.                 \tag{1}
$$
Here $M=\sum_\Box\Theta(Q)$ as in [A066](pass-066.md); the second estimate includes zero. In particular for all but $O_A(D L^{-A})$ **even** shifts, $y_j/\sigma_j=1+o(1)$, by A066's norm marginal and its product $G'(0)$. The screen estimate follows by [A123](pass-123.md)'s positive triple sieve with $P+j,Q$ and either $U_j$ or $V$. Use primes $11<p\le Y^{\min(.005,\epsilon/100)}$ and radius $Y^{.06}$. For $U_j$ omit $p\mid2a(1+a^2)$ as in A125: its component parabolas are disjoint from $P+j=0$; all other relevant intersections have bounded size. For $V$ substitution gives $(r^2+j)^2+r$, never identically zero. Thus the same first-order local counts, summable overlap errors, fixed loss on omitted primes and rectangle rounding apply uniformly. No independence of the bits is used.

### Transfer actual linear primes against the fixed quadratic column

Let $R=\exp(L^{1/10})$, $W(n)=1_{P^-(n)\ge R}\prod_{p<R}(1-1/p)^{-1}$. By [Matomaki et al., Theorem 1.1(ii)](https://arxiv.org/pdf/2411.05770#page=4) as used in [A099](pass-099.md), replacing $\Theta(P+j)$ by $W(P+j)$ in (1) costs arbitrary inverse-log powers on average in absolute value. Here are the details of the different averaging. Set $f(P)=\Theta(Q)$ on the box, zero elsewhere; $P$ is injective. Divide its interval into blocks of length $D$. For any $|c_j|\le1$ on $[1,D]$ the contribution of one block to $\sum_{P,j} f(P)c_j(\Lambda-W)(P+j)$ is bounded by
$$
 \|f_{\rm block}\|_2\,\|c\|_2
 \sup_\alpha\left|\sum_{n\ \mathrm{in\ the\ doubled\ block}}(\Lambda-W)(n)e(\alpha n)\right|
$$
by Fourier inversion and Parseval. The first two norms cost at most $O(DL)$ together. The supremum is $\ll_J DL^{-J}$ outside blocks of total length $O_J(YL^{-J})$, for arbitrary fixed $J$: use the theorem at length $2D$, thickening left endpoints as in A099 and using extra log savings. The trivial bound suffices on the remaining blocks and proper prime powers cost $O(Y^{1/2+o(1)}DL)$. Choose $c_j$ by the signs of the full sums, then divide by $D\mathcal N$.

### The translated wheel, including its tail

Truncate the product for $W$ by Bonferroni through depth near $(\log L)^2$. This costs arbitrary log savings even uniformly in $j$ by injectivity and the ordinary integer count: the tail bound uses the elementary symmetric function of the $1/p$ at that depth, with $Y^{o(1)}$ in rounding. The same truncation is valid in the model with independent local law uniform on $Q$-units, using $\beta_p(j)$ instead. Expand the truncated function in reduced additive fractions. Its coefficient $b_q$ at each $a/q$ is bounded by $L^{O(1)}/q$ (sum $1/d$ over supported $d$ divisible by $q$, including the normalizer); $q\le Y^{o(1)}$ is squarefree.

On $q\le L^B$ transfer each frequency to the $Q$-unit law with arbitrary log savings by [A066 (2)](pass-066.md)'s **small-character argument**, expanding the additive phase of $P$ on Gaussian units mod $q$, not using an unshifted divisibility probability. There are at most $q^2$ multiplicative characters, and $\Theta(Q)$ is supported on units. The principal coefficient is the complete average; the factor $e(aj/q)$ has modulus one. In that complete average each nontrivial frequency mod $p$ costs $O(1/p)$: the plane sum vanishes by the $k$ sum and the excluded norm points number $O(p)$. Thus the normalized model tail above $L^B$ is $\ll L^{O(1)}\sum_{q>L^B}q^{-2+o(1)}$ **after grouping** by the local residue of $P$: indeed the distribution at each of the $p$ residues is $1/p+O(1/p^2)$, giving Fourier coefficients $O(1/p)$, and summing all nonzero frequencies with the phase $e(aj/p)$ gives $p\beta_p(j)-1=O(1/p)$, not $O(1)$. Factor this grouped sum by CRT.

For the physical tail on $q\asymp J>L^B/2$ use the additive large sieve twice. Fractions are $\gg J^{-2}$ apart. For $\widehat f(a/q)=\sum_P f(P)e(aP/q)$,
$$
 \sum_{j\le D}\left|\sum_{q\asymp J}\sum_a^* b_q\widehat f(a/q)e(aj/q)\right|^2
 \ll (D+J^2) L^{O(1)} J^{-2}(Y+J^2)Y .
$$
Since $J=Y^{o(1)}$, Cauchy and dyadic summation give arbitrary log savings with $B$ sufficiently large. Extending the model product past $R$ costs $O(1/R)$ by the local counts. This proves (1).

### What is still needed

For the concrete fixed grid write $d_*=(ef-.146\sqrt{ef(g-e)(g-f)})/g$. Then
$$
 \liminf\rho\ge-.146\quad\Longleftrightarrow\quad
 \limsup\left(\frac1{\lfloor D/2\rfloor}\sum_{1\le h\le D/2}
                  y_{2h}/\sigma_{2h}-y_0\right)\le1-d_* .              \tag{2}
$$
The right side is a **one-sided diagonal deficit** on positive readouts of the same donor against the same norm bit, not a bound proved by (1). All nearby shifts except zero could pass their tests without establishing (2).

## A2. A four-slot dual for the exact middle-third signed statistic

Use [A123 (3)](pass-123.md) with **unchanged** $I,P,Q,p,w,d,Z,\mathcal D,B_*$ and the fixed smooth $\Phi$ of [Council 125](handoff-125.md). On every sufficiently large start,
$$
 \boxed{\quad\sum_p |T_p(w)-B_* N_p(w)|\ll_\Phi n^{.778}.\quad}      \tag{3}
$$
Thus the signed sum is $\ge-O_\Phi(n^{.778})$ unconditionally. Its **positive** lower $n^{.779}$ would already force $\gg_\Phi n^{.779}/\log n$ genuine pairs on that row. We do not prove that lower or Council 125's $n^{.793}$. The new estimate is for this smooth test, not the sharp maxima.

As in A123, a true pair gives $Z=B_*$, so that subtracting $B_*N_p$ removes the quadratic prime indicator exactly. The centered product on the genuine linear primes forces only primitive conductors $a,pa$ for $a\in\mathcal D$. Repeated $a$ has total extra cost $\sum_p1/(p-1)\ll\log n$; a $pa$ decomposition is unique. Prime powers cost $\ll n^{.751}$, so, with $F=n^f,\ .24997\le f\le.25005$, it suffices to bound
$$
 \sum_{q\asymp F}\frac1{\varphi(q)}
 \sum_{\chi\bmod q}^{*}
 \left|\sum_{s}\Lambda(s)\chi(s)\Phi(s/n-1)\right|
 \ll_\Phi n^{.7779}
$$
with a fixed power margin below $.778$. We give a grouping proof.

Take A123's convolution identity with **ten** slots in the power, $U=(2n)^{1/10}$. The convolution $(\delta_1-\mu_{\le U}*1)^{*10}$ vanishes as a combined coefficient through $2n$ because every surviving input to each copy exceeds $U$. On expanding $\Lambda*(\delta_1-(\delta_1-\mu_{\le U}*1)^{*10})$ and using $\Lambda*1=\log$, the short Moebius variables have exponents $\le.1+o(1)$, and the other slots are free, with at most one log. Use a smooth dyadic partition on the free variables, ordinary dyadic boxes elsewhere. For boxes meeting the physical support the length exponents sum to $1+o(1)$. Mellin inversion separates the smooth weight; for arbitrarily small fixed $\xi>0$ we may take $|t|\le n^\xi$ in the resulting twists $s^{it}$ with negligible error, by rapid decay and trivial summation.

* If there is a group with exponent in $[4/9,5/9]$ up to $o(1)$, Cauchy and the two [multiplicative large sieves](pass-122.md) as in A123 cost at most
$$
  n^{\max(1-f,\,1-2/9,\,1/2+f)+o(1)} .
$$
* Otherwise some **at most four** free slots have collective exponent $s_0>5/9$ up to $o(1)$. Indeed take the four largest among slots exceeding $1/9$, or all of them if fewer. With four, their sum is at least $4/9$; with fewer and sum below $4/9$ one could add small slots to the first crossing, obtaining the previous case. Write $h\le4$ for the number chosen. Complete these $h$ slots together, not one by one in absolute value.

In detail, a free sum of length $R$, after extracting a log factor if needed, equals
$$
 \frac{R\,\tau(\chi)}{q}\sum_{m\ne0}\bar\chi(m)
                       \widehat W_t(mR/q) ,
$$
where $W_t$ is a smooth bump on a fixed compact subinterval of $(0,\infty)$ times the Mellin twist, with a possible normalized log. This is Poisson summation in residue classes; primitivity gives $|\tau(\chi)|=\sqrt q$ and kills $m=0$. Cut at $|m|\le 3Fn^{2\xi}/R$ with negligible error by arbitrarily many integrations by parts. If the cutoff is less than one the term is negligible. All cutoff lengths are independent of $q$. To remove the residual $q$-dependence in the weight, write each coefficient as its value at $q/F=1$ plus the integral of its derivative against $1_{v\le q/F}$ on $1\le v\le2$. On the retained range this costs $O(n^{2\xi})$ per slot since $\widehat W_t$ and its first derivative are bounded. The scalar indicator can be dropped after taking absolute values of the two grouped polynomials.

The uncompleted product has length $n^{1-s_0+o(1)}$ and the dual product has length at most $n^{hf-s_0+2h\xi+o(1)}$. Both are below $F^2$ for small enough $\xi$, since $4(.25005)-5/9<.445$ and $2(.24997)>.499$. The untwisted and dual coefficients after grouping are bounded by fixed divisor powers times $n^{O(\xi)+o(1)}$; separate the two signs of each frequency. One large sieve on each side (conjugate characters on the dual side) therefore gives after Cauchy the exponent
$$
   -f+(s_0-hf/2)+2f+\tfrac12(1-s_0+hf-s_0)
       +O(\xi)+o(1)=\tfrac12+f+O(\xi)+o(1).
$$
Here the parenthesized prefactor is the product of the Poisson normalizations. Taking $\xi$ sufficiently small, both cases beat $.778$, as required.

**Mutual checks.** A2 checked A1's even local ratio, small-character transfer, CRT grouping, large-sieve tail and diagonal direction. A1 checked A2's box crossing, free-slot completion, both grouped lengths and power margins. Both approve.

**Milestone 50/100 (+0).** The mean over nearby shifts does not bound the original diagonal. The signed middle-third error drops from $.792$ to $.778$ in exponent, but the positive lower on each required start is still missing.
