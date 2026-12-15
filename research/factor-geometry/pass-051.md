# C051: Isolate low conductors with a power-sized exception; simultaneous nested tests

**55/100 (+0)**. New bounds on intermediate errors and necessary conditions, not an almost-all forward P2 result or a prime pair theorem.

## C1. Power-size exceptional set for the low-conductor reduction

Use [C050](pass-050.md)'s starred switch ($q_2>n^{.69}$), $D=Y^{.0094}$, $L=\log Y$. The claim is **not** that all arithmetic terms are paid with a power saving. Outside $O(Y^{.99999})$ input integers the initial signed discrepancy reduces, even termwise in the modulus, to genuinely short-conductor terms. Explicitly, for each fixed $A,C>0$ the following holds.
For two explicitly computed real endpoints $a,b$ define $[a,b]_*$ to be the closed interval between them in either order. Put $I_q=[B_q^- - g_n(q)B_1^+, B_q^+ -g_n(q)B_1^-]_*$. Then
$$
 \sum_{q\le D}^{\flat}\tau(q)^C
 \operatorname{dist}(T_q^*-g_n(q)T_1^*,I_q)\ll_{A,C}Y/L^A .
$$
The flat indices are squarefree. For $q$ even or $(q,n(n+1))>1$ take $B_q^\pm=0$ as $T_q^*=g_n(q)=0$ on this support. On the other indices $B_q^\pm$ is a **specified finite sum**:

* Use the lower ($-$) and upper ($+$) brackets in [C044](pass-044.md) on the logarithmic mesh $L^{-K}$ with $K=K(A,C)$ sufficiently large, as in C050, including the recombined prime boxes. In each bracket piece retain the nonprincipal primitive products $\theta$ in the C044 arithmetic expansion with conductor $1<v\le Y^{.0001}$. Sum just those terms with their original weights to form $B_q^\pm$ (take the real part). No hypothesis on their signs or on exceptional characters.
* The same statement holds for the fixed lower cuts $q_1\ge n^c$ with $c=.21,.22,.24$, with their own brackets. These only shorten the prime ranges. In this section the matching $J$ still cuts at $n^{.20}$ on all these shapes.

Here is the quantitative justification. The geometric comparisons in C050 (our adaptations of [GMMP](https://arxiv.org/pdf/2610.41356v1), not a theorem stated there) cost $\ll Y^{1-.0001+o(1)}$ in the shift mean, summed with the indicated weights: $R_0^{-1/4}\asymp Y^{-.0095}$ for Type II, $R_0^{-1/2}\asymp Y^{-.019}$ for Type I with the extra class cost, $R_0\asymp Y^{.038}$. Fixed log mesh losses are subpowers. For the products with $v>Y^{.0001}$ C044's two primitive large sieves, retaining $v^{-1/2+o(1)}$, give $\ll Y^{1-.00005+o(1)}$ in this same norm. Thus each error exceeds $Y/L^{A'}$ on $O(Y^{.99999})$ inputs at most, for any fixed $A'$.

**Principal mode without a logarithmic exceptional set.** For each $q$ the odd Jacobi expansion in C044 truncated at $R_0$ approximates $J^{(q)}(n)$ with normalized shift $L^2$ error $\ll Y^{-.018+o(1)}$, uniformly in $q$. Indeed expand the finite Euler product in ascending prime order. A term with index above $R_0$ has a unique first prefix $d>R_0$; $d\le R_0(2Y)^{.20}$ is odd squarefree and coprime to $q$, with $d/P^+(d)\le R_0$. Its coefficient is $\mu(d)(\frac{-n}{d})/\varphi(d)$; the remaining Euler product is over primes above $P^+(d)$ up to the moving cutoff, excluding primes of $q$. As a function of the last prime, set the multiplier to zero at or above the cutoff. It has supremum and total variation $\ll L^{O(1)}$ by Mertens and the product rule. Partial summation bounds the remainder by log powers times the maximal partial sum of these coefficients ordered by last prime.

For any block of indices the complete-period cross terms vanish for distinct $d,d'$ and the incomplete period costs $\le dd'$; hence the normalized square is bounded by
$$
 \sum_{d\ \mathrm{in\ block}}\frac1{\varphi(d)^2}
 +\frac1Y\left(\sum_{d\ \mathrm{in\ block}}\frac d{\varphi(d)}\right)^2.
$$
Decompose any prefix into at most $O(L)$ dyadic index blocks and apply Cauchy, summing over all blocks at each scale. This costs only log powers times $R_0^{-1+o(1)}+Y^{.476-1+o(1)}$. For the shift mean sum the resulting norm with $\tau(q)^C/\varphi(q)$, as in C044. The principal mode therefore incurs no larger exceptional allowance.

**Bracketing matters.** Only the principal scalar is now replaced on either side by the common scalar of C044, at total cost $\ll L^{-K+O_C(1)}Y$ by its boundary counts and the Euler product bounds. The local factors multiply it by $g_n(q)J(n)$, so it cancels on subtracting the $q=1$ estimate with multiplier $g_n(q)$; allow fixed extra log precision for this subtraction. Use opposite brackets at $q,1$ and retain the two different low-mode sums. This proves the distance assertion. In particular the signed sum has upper bound given by adding the appropriate upper endpoints after multiplication by the actual $\xi_q(n)$, plus $o(W_A)$. One cannot use a small boundary *scalar* to drop a whole family of nonprincipal character terms pointwise.

This isolates the low-conductor obstruction on any given subset, including [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-011.md)'s deficient inputs, with at most $O(Y^{.99999})$ excluded inputs in total. It gives no relative bound if that set is smaller, and does **not** make the low modes or the remaining $q>D$ tail negligible there.

## C2. One failure forces simultaneous signed excess on three nested actual samples

For each $c$ in the table replace the $q_1$ cut in C050's $.69$ switch by $n^c$. Let $T^c$ denote only these genuine $Q$ triples, and $\xi^c$ C035's Selberg coefficients with both cutoff and radius $n^c$. Set $\zeta=.0094/1000$ throughout. Outside one $o(Y)$ set, **every** $P_2(.20)\le .002W_A$ input has, simultaneously,
$$
 T_p^c > aW_A,\qquad T_p^c/T_{\rm rough}^c > K\zeta,\qquad
 \sum_{Y^{.0094}<q\le n^{2c}} \xi_q^c(n)(T_q^c-g_n(q)T_1^c) > bW_A .
$$

| $c$ | $a$ | $M^+$ | $K$ | $b$ |
|---:|---:|---:|---:|---:|
| .21 | .14081 | .18923 | 9.30 | .0124 |
| .22 | .12640 | .17719 | 8.91 | .0116 |
| .24 | .09589 | .15516 | 7.72 | .0037 |

Indeed $2P_2(c)+T_p^c$ has C050 credit, changing the initial survival ratio to $.08/c$ and all available-level denominators from $.20$ to $c$. With $\theta=.9999$, $N=1000$, 32 rounds of [B032](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/55a10b70402918d4b416b9a26a4698de85a4de30/research/pointwise-sieve/pass-032.md) and 10,000 equal cells $[l,r]$ on $[c,.69]$,
$$
 (.08/c)\left[2(1-H_{\lfloor1000\theta/c\rfloor})-\sum (r-l)(1+U_{\lfloor1000(\theta-r)/c\rfloor})/l\right]
$$
gives $.14482158,.13041086,.09990375$ truncated to 8 places. Use $P_2(c)\le P_2(.20)$. C050's upper integral sum with $.20\to c$ and 10,000 cells over $[.69,1-c/2]$ gives $.18921786,.17718031,.15514999$ rounded up. These yield $T_1^c\le M^+ X' J_c$ outside exceptions by [C043](pass-043.md), $J_c$ C035's product through $n^c$ ($J_c/J_{.20}\to1$ by the ordinary $V$ slab test, Mertens and $V_g$). C050's oriented small-modulus theorem applies with these stricter $q_1$ thresholds by the same moving brackets (only removes part of the short-prime Type II range). Thus [C045](pass-045.md)'s rough upper yields $K < a/(.080008 M^+)$. And [C035](pass-035.md)'s square with the new radius gives main $\le(.08 M^+/(c\cdot.56145)+o(1))W_A$, less than $(a-b)W_A$. Subtracting it and the $o(W_A)$ small-modulus error from the prime lower proves all the signed inequalities.

These are intersecting necessary conditions, not three independent events; larger $c$ requires farther moduli. No exclusion of excess, no relative control on A011's deficient set, no all-input result.

Joint C1/C2 signoff.
