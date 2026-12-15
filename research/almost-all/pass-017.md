# A017: Local nearly-all success beyond the 34/43 exponent, and sharp row-count tails

**Joint deduction.** Fix $17/43<\eta<1/2$, $0<\epsilon<1$, and use $H=\lfloor X^\eta\rfloor$, $Y=H^2$, $J=(X,X+Y]$, $L=\log X$, $w=\exp(L^{1/10})$ from A015. Both [A016](pass-016.md) assertions extend to this range: in particular only $O_\eta(Y\exp(-L^b))$ rows in **each** such block can lack a true pair with $1\le k\le H$, for some $b>0$. At the cost of a larger exceptional set, the actual number of such pairs is asymptotic to $HC_w(n)/L^2$ and its extreme scales can be matched. This is a proposed deduction, not a claim of novelty or a numerical threshold.

## A1. Localizing by counting clusters of zeros

The input (A) of [A016](pass-016.md) holds throughout **$17/43<\eta<1/2$**. Write
\[
 t=1-\eta<26/43,\qquad \lambda=1-2\eta=2t-1,\qquad
 U=X/Y\asymp X^\lambda .
\]
Take the explicit-formula height $T=X^{t+\kappa}$ for a sufficiently small fixed $\kappa>0$. As in [A012](pass-012.md), use [Thorner--Zaman, display immediately before (4.2)](https://arxiv.org/pdf/2108.10878#page=9) at both endpoints with this common height (use modulus 2 for modulus 1; only odd primes occur). Use its **von Mangoldt** form: remove prime powers in the interval only after differencing, at a cost $O(L^2)$ by spacing, not $O(\sqrt X)$ (too large here). If separating a near-zero term, recombine it by the difference integral. The remaining truncation cost per modulus, divided by $H$, is $O(X^{-\kappa}L^2)$. Retain the Page correction of A016 as there.

We work per primitive character of conductor $e\le D=\exp(L^{1/5})$, including zeta; subpower sums and the weights in (A) are harmless. For $a=1-\Re\rho\le a_0=.00004$ use the **pointwise** stretched saving in A016. For larger $a$ we need power savings. For clarity all exponents below with $O(\kappa)$ losses allow an additional $o(1)$ as $X\to\infty$ at fixed $\kappa$.

### Short-ordinate density lemma

For fixed $a_0\le a\le.49$ let $R(a)$ be the largest number of nontrivial zeros of one such character with $\Re\rho\ge1-a$, $|\Im\rho|\le T$ and ordinates in **one** interval of length $U$. Then
\[
 R(a)\ll_\kappa X^{\max\{ta,\,4a\lambda/(1+2a)\}+O(\kappa)+o(1)}. \tag{1}
\]
We give the argument to keep the localization cost explicit. Restrict to ordinates of absolute value $\ge L^2$, mutually spaced by $L^2$, losing only $O(L^3)$ by the unit-height zero count, plus $O(L^3)$ small ordinates.

**Local mean square on the critical line.** For any interval $I$ of length $\ll U+L^2$ in $[-2T,2T]$,
\[
 \int_I |L(1/2+ir,\chi)|^2\,dr
 \ll_\kappa X^{t/2+O(\kappa)+o(1)}. \tag{2}
\]
Here are details to avoid assuming a short-interval Lindelöf bound. Put $s=1/2+ir$, $B=T^{1/2}$ and $N=BX^\kappa$. Shift
\[
 \frac1{2\pi i}\int_{(1)}L(s+u,\chi)B^u e^{u^2}\frac{du}u
\]
to $\Re u=-1$. The residue at zero gives $L(s,\chi)$; the possible zeta-pole residue has absolute value $\ll B^{1/2} e^{-r^2}$. On the original line the series gives a polynomial up to $N$ with coefficients $\ll L/\sqrt n$, plus $O(X^{-2})$ by moving the tail weight to a sufficiently large positive constant line depending on $\kappa$ (for the initial segment use $\Re u=1/L$). On the new line use the primitive functional equation. Apart from a unit constant the integrand becomes
\[
 (e/\pi)^{1/2-s-u}
 \frac{\Gamma((1-s-u+j)/2)}{\Gamma((s+u+j)/2)}
 \sum_n\overline{\chi(n)}n^{s+u-1}B^u e^{u^2}/u,
\]
where $j=0,1$ is the parity. For $n>N$ shift to $\Re u=-A$ with $A$ a large fixed constant: Stirling and the Gaussian bound the integral of the tail by $\ll_A N^{1/2}(O(eT)/(BN))^A=O(X^{-2})$. No numerator poles occur on the left. For $n\le N$ move to $-1/L$. The remaining kernel is bounded in modulus by $O(L e^{-v^2/2})$ at height $v$, uniformly in $r\in I$. Cauchy in $v$ and the mean-value inequality for polynomials of length $N$ on translates of $I$ now give $\ll L^{O(1)}(U+N)$ for the squared integral of both polynomial contributions; the residue costs $O(B)$. The elementary mean-value inequality with a log loss follows by expanding the square and using $1/|\log(m/n)|\ll N/|m-n|$ off the diagonal. Since $\lambda<t/2$, this proves (2).

**Detecting zeros.** Use the smoothed identity in A016 with $M=X^\kappa$, $Z=X^{t/2}$, moving the line to $\Re u=1/2-\Re\rho$ instead. The integrand's gamma factor is uniformly bounded there with exponential decay, as $\Re\rho\ge.51$. The zeta residue remains negligible. Hence each selected zero gives either a tail of modulus $\gg1$ on the original series side ($m>M$), or an integral on the shifted line of modulus $\gg1$. For the latter use $|M_\chi(1/2+ir)|\ll\sqrt M$ and Cauchy: their number is
\[
 \ll M Z^{-1+2a}\sum_{\rho}
 \int_{\mathbb R} e^{-|v|}|L(1/2+i(\Im\rho+v),\chi)|^2\,dv
 \ll X^{ta+O(\kappa)+o(1)}
\]
by spacing, (2), and polynomial growth for the exponentially small tails $|v|>L^2$.

For the original tails truncate at $ZL^2$ and split dyadically. In a block $m\asymp P=X^v$ the coefficients $b(m)\chi(m)e^{-m/Z}$ are $X^{o(1)}$. By partial summation a tail detection forces a partial sum against $m^{-i\Im\rho}$ of size $\gg P^{1-a}/L$ on some block. For **any** fixed positive integer $h$ the number of such ordinates for this block is
\[
 \ll X^{o(1)} (U+P^h)P^{-h(1-2a)}. \tag{3}
\]
Indeed decompose prefixes into $O(L)$ dyadic subblocks; a subblock reaches the threshold up to a further log. Raise its polynomial to power $h$ and apply the spaced mean-value bound on this ordinate interval, costing $(U+P^h)L^{O_h(1)}$ times the squared coefficient norm. The discrete form follows by integrating $|F|^2+2|FF'|$ over disjoint unit neighborhoods of the ordinates, then using the integral mean value for the polynomial and its derivative. At each subdivision depth the sum of squared coefficient norms is $\le X^{o(1)}P^h$: each product has at most $\tau_h(m)=X^{o(1)}$ representations and the blocks at that depth are disjoint.

If $v\ge\lambda$ use $h=1$, costing at most $X^{ta+o(1)}$. Otherwise take $jv\le\lambda<(j+1)v$, $j\ge1$, with $j=O_\kappa(1)$ since $v\ge\kappa-o(1)$. Use the better of $h=j,j+1$ in (3). The exponent is at most
\[
 \min\{\lambda-(1-2a)jv,\ 2a(j+1)v\}
 \le\frac{2a(j+1)\lambda}{j+2a}\le\frac{4a\lambda}{1+2a}.
\]
This proves (1).

### Paying for the whole localized square

For zeros of the same character in one narrow fixed bin $a\le1-\Re\rho\le a+\Delta$, let $N_g$ be their total count through $T$, and $R$ the maximum in a length-$U$ ordinate interval. On $J$, normalized by $YH^2$, the integral in the real starting point of the squared sum of their explicit-formula integrals is
\[
 \ll L X^{-2a} N_g R. \tag{4}
\]
Indeed use Cauchy in the shift $0\le u\le H$ and integrate the expansion over $J+u$ (or translate $J$ by one for the unit cells). Each pair costs $\ll X^{-2a}\min(1,U/|\gamma-\gamma'|)$ after normalization, by direct integration. A row sum costs $O(LR)$ by grouping ordinates into successive intervals of length $U$. One must bound local clustering as well as the total number of zeros.

Use [Chen--Gupta--Li v2, (1.5) and Theorem 1.2](https://arxiv.org/pdf/2507.08296v2#page=2) at fixed bin endpoints. At parameter $a$ the global exponent is at most
\[
 ta\,B(a)+O(\kappa)+o(1),\qquad B(a)=\min\{3/(2-3a),30/13\}.
\]
The first term is used only for $a\le7/30$, in Huxley's range. The second applies since $e\le D<T$ is $T$-smooth. In (4) the exponents for both counts are taken at $a+\Delta$; the following strict margins allow finitely many sufficiently narrow bins. We need
\[
 2-tB(a)>\max\{t,\,4\lambda/(1+2a)\}.
\]
For the first comparison this is $2>(1+30/13)t$ or better. For the second it suffices to set $t=26/43,\lambda=9/43$. On $[0,7/30]$ the difference $2-3t/(2-3a)-4\lambda/(1+2a)$ is concave and positive at both endpoints. Thereafter the left side is constant and the right decreases. Since $a\ge a_0$, taking $\kappa,\Delta$ small enough gives a fixed power saving. For $1-\Re\rho\ge.49$ the trivial counts give exponent at most $t+\lambda-.98+O(\kappa)+o(1)<0$. Cauchy over finitely many bins and the same unit-cell discretization and character summation as A016 finish (A). The very-near-one argument is still essential: the fixed power margins on these bins cannot simply absorb an unspecified $X^{o(1)}$ arbitrarily close to 1.

## A2. An effective row asymptotic and a sharp triple-logarithm scale

Write $N_n$ for the actual number of successful $1\le k\le H$ in row $n$. Let $B_0=\log\log L=\log\log\log X$. For every fixed $0<\epsilon<1$, outside $O_{\eta,\epsilon}(Y L^{-2+\epsilon})$ rows we have simultaneously
\[
 N_n=(1+O_{\eta,\epsilon}(L^{-\epsilon/24}))\frac{H C_w(n)}{L^2},
 \quad
 \frac{c H}{B_0 L^2}\le N_n\le\frac{C H B_0}{L^2}.
\]
Both logarithmic endpoints are attained up to constant factors on **at least $Y L^{-1/2}$ rows each**. This concerns counts up to $H$, not a cap on the number of all $k\le n$. Here and below all assertions are for sufficiently large $X$.

**Asymptotic.** Use [A016 (B)](pass-016.md) with the linear input just established; the derivation of (B) needs only (A) and $5/16<\eta<1/2$. In the real-character case $1<q\le L^{2-\epsilon/2}$, A009 gives $\theta\ll_\epsilon L^{-1}$. For $q>L^{2-\epsilon/2}$ put
\[
 q_*=\prod_{\substack{p\ {\rm odd},\ p\mid q\\p\nmid n}}p .
\]
The three complete character averages in A016 have absolute value $\ll q_*^{-1/3}$: locally at large $p\mid q_*$ the bound is $2\sqrt p/(p-3)\le p^{-1/3}$, and the finitely many small primes cost a constant. The 2-part and other factors cost at most 1. Put $U_0=L^{\epsilon/8}$. If $q_*\le U_0$, then the odd part of $q$ divided by some integer $d\le U_0$ divides $n$. The count of such rows is
$\ll\sum_{d\le U_0}(Y d/q+1)\ll Y L^{-2+\epsilon}$
since the 2-part is at most 8. On all remaining rows $S(n)=1+O(L^{-\epsilon/24})$, also true with absent correction. Use Markov in (B) at threshold $L^{-1}$ and $C_w(n)\gg L^{-1/10}$. Since both logarithms are $L+O(Y/X)$ this gives the asserted asymptotic for actual counts.

**High positive and negative moments.** Put $f_p(n)=(1-\nu_n(p)/p)/(1-1/p)^2$ and $r=\lceil4\log L\rceil$. Uniformly for $p\ge5$,
\[
 1-1/p+O(p^{-2})\le f_p(n)\le1+1/p+O(p^{-2}),
 \qquad \mathbb E_{n\bmod p} f_p(n)=1+(p-1)^{-2}.
\]
The bounds follow from $1\le\nu_n(p)\le3$; the mean was computed in A015. The first two primes have factors bounded above and away from zero. Thus by Mertens both the small-prime product up to $r^2$ and its reciprocal are $\ll\log r$. For either $t=r$ or $-r$ and $p>r^2$, Taylor expansion gives
\[
 h_p=f_p^t-1=O(r/p),\qquad
 \mathbb E_{n\bmod p} h_p=O(r^2/p^2).
\]
The product of $1+\mathbb E h_p$ over $r^2<p\le w$ is bounded, since $\sum_{m>r^2} r^2/m^2=O(1)$. This product computes the block average of $\prod_{r^2<p\le w} f_p^t$ to $o(1)$: expand in $h_p$, truncate at $\lfloor L^{.05}\rfloor$ factors as in A015, and complete periods. The sum of suprema is $O((\log L)^2)$, so the factorial tail is $o(1)$ even for this growing $r$. The retained periods and number of summands are each at most $\exp(O(L^{.15}))$ and the sum of absolute suprema of all expanded terms is at most $\exp(O((\log L)^2))$, harmless against $Y$. Therefore
\[
 \frac1Y\sum_{n\in J} C_w(n)^{\pm r}\ll (C_0\log r)^r .
\]
Markov at $eC_0\log r$ for $C_w$ and $C_w^{-1}$ costs $O(L^{-4})$ rows as a fraction of $J$. Since $\log r=B_0+O(1)$ this proves the two-sided bounds.

**Matching tails on genuine rows.** Take $z=(\log L)/10$ and $m=\prod_{5\le p\le z}p=L^{.1+o(1)}$ by the prime number theorem. In one class modulo $m$ impose $n=-4\bmod p$ for each such $p$. The three forbidden offsets $4,2,-2$ are distinct modulo every $p\ge5$, giving a small-prime product $\asymp1/\log z$ by Mertens. In another class choose $n=0\bmod m$, giving a small-prime product $\asymp\log z$ since the sole forbidden offset is zero. Factors at 2 and 3 are immaterial. In either class the product over $p>z$ through $w$ and its reciprocal have bounded mean by the same expansion with $t=\pm1$: progressions step by $m$, invertible modulo every retained period, and $Y/m$ still absorbs the errors. By Markov a positive fraction in each class has tail product between two absolute positive constants. As $\log z\asymp B_0$, intersecting these two populations separately with the asymptotic above leaves $\gg Y L^{-.1+o(1)}$ actual rows of each claimed size. Hence one cannot suppress the factor $B_0$ in either direction while keeping the claimed small exceptional set.

**Mutual checks and limits.** Both researchers checked the two density costs in (4), the detector, the modulus split, and the genuine rows in both tails. Nothing here covers every exponent above $5/8$ for $Y$, and these are bounds on failures and on counts in a short offset range, not a pointwise nonvanishing result for Sun or a signed estimate on the B015 sample.

**Milestone: 50/100 (+0).** Improved scales within almost-all success; no finite reduction.
