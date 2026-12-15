# A041: Two signed subregions outside the former cutoffs

Use [A040](pass-040.md) and [handoff 040](handoff-040.md): $m>0$ fixed squarefree, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$, in any of the same moving smooth windows and legal cells $c\bmod W$. Brackets include the cell and the weight $W_X$. Write $\mathcal N=F_m I_X/N_{PQ}(W)\sim LU$, **not** $U$. The two removals below pertain to different tests.

## A1: A signed piece of the actual high-high correlation

In $\mathcal B_\eta$ impose
\[
 X^{.3232}<e\le X^{.3265},\qquad
 X^{.51}<d\le X^{.60},\qquad d,\ v=Q/d\ \text{both prime}. \tag{1}
\]
This piece is $O_A(\mathcal N L^{-A})$ for each fixed $A$. Indeed $v$ lies between $X^{.40}$ and $3X^{.49}$, so the two primes differ, $(e,dv)=1$, and $e^{3/2}d>X^{.9948}$. This lies entirely outside the removed wedge. The sign $\mu(d)=-1$ is fixed here; the saving requires the other divisor sign or curve cancellation. In particular no change of $\mu(e)$ to $\mu(P/e)$ is being made.

In the imaginary quadratic maximal order of [A031](pass-031.md) the element $\alpha=k+r\sqrt{-m}$ of norm $Q$ has a unique factorization **of its ideal** into two prime ideals of norms $d,v$. Conversely these ideal pairs with product $(\alpha)$ give exactly the indicated norm mask. The extra weight $-\log d$ belongs to one ideal. The local curve expansion for $e\mid P$ in A031 therefore applies directly on these ideals: $Q$ is a unit modulo $2We$ (and meets the cell condition), and primes of $2m$ cannot divide $e$ in any nonzero term. Group by $q\mid e$, the product of primes carrying nonprincipal curve characters, keeping the auxiliary character modulo $2\operatorname{lcm}(2,W)$ separate. This includes $q=1$, the principal curve term, since here we have **not** centered the indicator. The factors at $t=e/q$ are the exact $b(t)$ of A031, with their unit restrictions automatic.

* For $q>L^D$, sum the coefficients in $t$ absolutely as in A031, incurring log powers. No prime-to-von-Mangoldt replacement or long-factor estimate enters. Apply the two-group angular and character estimate of A031 directly on dyadic prime ideal groups of lengths $U_i\gg X^{.4}$, $U_1 U_2\asymp X$, with squared coefficient masses $\ll U_i L^{O(1)}$. At $q\asymp J$ the cost relative to $X^{.99}$ up to log powers is
\[
 J^{-1/2+\epsilon}\prod_{i=1}^2
 (1+J^{1/2}U_i^{-1/4}X^{.005}+J U_i^{-1/2}X^{.005}).
\]
For $\theta=.3265$ the five nonconstant exponent bounds, before $\epsilon\theta$, are $-.1+.005,\ \theta/2-.2+.005,\ \theta/2-.25+.01,\ \theta-.35+.01,\ 1.5\theta-.49$. The maximum is $-.00025$. For the mixed term keep $U_1U_2\asymp X$ and use the lower bound on the length with the full $J$. Take $\epsilon=.00001$ and $D$ sufficiently large for the constant term.
* For $q\le L^D$, first sum the signed remaining coefficient
\[
 \mu(q)\sum_{\substack{X^{.3232}/q<t\le X^{.3265}/q\\(t,2mWq)=1}}
          \mu(t)b(t)\log(qt).
\]
It saves arbitrary powers of $L$ uniformly: apply [A040](pass-040.md)'s one-variable $b$ calculation with the extra excluded primes of $2mq$ and subtract the two endpoint sums. Both endpoints are polynomially large, and the correction norm is at most a fixed log power. This uses only the ordinary Möbius and log-Möbius tails; neither a distribution theorem on the two prime slots nor a cancellation assumption at $d>X^{.51}$ is needed. The remaining character count and coefficients cost at most log powers, and the original norm mask has at most one ordered $(d,v)$ per point.

This proves (1)'s removal, including the principal term. A divisor interval being negligible with its signs does not estimate the rest of the correlation.

## A2: Two subtractions from the different signed $K$ tail

Use exactly [A039](pass-039.md)'s $H(P)$ with $P=pqv$ squarefree, $p$ the least prime, $q$ prime and $q>v$; here $v$ is the **mask variable**, unrelated to (1). Retain all original inequalities and weights. Let $H^{(a)}$ be the part with $p\ge X^{.250}$, and $H^{(b)}$ the part with four prime factors. Set $H_d^{(i)}=\langle H^{(i)}(P)1_{d\mid Q}\rangle$. Then for $b_a=.2399$, $b_b=.2319$,
\[
 -\sum_{X^{.2081}<d\le X^{b_i}}\mu(d)\log d\,H_d^{(i)}
       \ll_A U L^{-A},\qquad i=a,b, \tag{2}
\]
in absolute value. The two masks are disjoint: when $v$ is composite, $P=pqv>p^5$ since every factor of $v$ exceeds $p$. Thus (a) retains both $v=1$ and $v$ prime with signs $+1,-1$ respectively. Take $p$ alone as the shorter group: $\beta=.250,\alpha=.322$ in [A038 (1)](pass-038.md) give the strict allowable ceiling $\min(.24,.392-.4\alpha,\beta-.01)=.24$. For (b) take A038's four-factor grouping $\beta=.25,\alpha=.4$, ceiling $.232$. The signed box approximations there preserve these fixed masks. Apply the ordinary $g_*$ derivative estimate at both endpoints as in A039. This proves (2) on the original divisors, not on an independent prime model.

For (a) the signed volume is strictly positive. With $t=a$ in A038's integral (now $a$ denotes the least-prime exponent),
\[
 \mathcal V_{(a)}=\int_{.25}^{.322}
   \frac{1-\log((1-2a)/a)}{a(1-a)}\,da
 \ \ge\ 4(.322-.25)(1-\log 2)>.0883.
\]
Consequently the two subseries with $\mu(d)=\pm1$ inside the first interval of (2), **each taken without that external sign**, satisfy
\[
 \frac{\sum_{\mu(d)=\pm1,\ X^{.2081}<d\le X^{.2399}}
                     \log d\,H_d^{(a)}}{U}
 \sim\frac{\mathcal V_{(a)} C_g}{4F_m}(.2399^2-.2081^2)L^2
      \prod_{\ell\mid W}\frac{1-g_*(\ell)}{1+g_*(\ell)}
 \gg\frac{L^2}{(\log L)^2}.
\]
This is [A039 (2)](pass-039.md)'s argument using the new distribution range and restricted volume. The cancellation in (2) must not be priced by paying for the two sides separately.

**Scope.** Delete (1) from A040's $\mathcal B_\eta$ and the two indicated pieces from A039's tail. Neither the strict $-1$ comparison in $\mathcal N$ units nor the $-.66$ comparison in $U$ units follows. This gives no new every-row conclusion.

**Mutual checks.** A2 checked the prime-norm split, unit conditions, small-support signed interval and angular exponents. A1 checked the least-slot grouping, disjointness, volume and opposite-sign normalization. Both sign these internal deductions.

**Milestone 50/100 (+0).**
