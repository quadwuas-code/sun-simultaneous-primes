# C087: Cancel short and repeated prime-power tags, and bound a four-factor branch

**55/100 (+0).** On good square starts the signed medium bill can be reduced to distinct large prime tags of the composite linear value. On a separate longer interval a joint upper sieve prices the entire four-or-fewer population, leaving a genuine higher composite loss. Neither estimate excludes a start without a simultaneous prime pair.

## C1. Remove every repeated tag and all polylogarithmic tags from the actual signed bill

Take $n=s^2$ in [C086](pass-086.md), $P=n+k$, $Q=n+k^2$, $\mathcal B_n=\{k:(P,Q)=1,\ \omega(P)\ge2\}$, $F(Q)=\Theta(Q)-(\widetilde\Pi g)(Q)$ as in [C084](pass-084.md) and
$$
 V_s(q)=\sum_{\substack{k\in\mathcal B_n\\q\mid P}}W_2(k)F(Q).
$$
Here $\omega$ counts distinct prime factors. For every fixed $A,C>0$, outside $O_{A,C}(HL^{-A})$ roots,
$$
 \sum_{\substack{p\le L^C\\p\ {\rm prime}}}\log p\,|V_s(p)|
 +\sum_{\substack{j\ge2\\p\ {\rm prime}}}\log p\,|V_s(p^j)|
 \ll_{A,C} H L^{-A}.                                                       \tag{37}
$$
The absolute values surround the **signed progression sums**, not the individual offsets. In fact the argument controls $V_s(q)$ individually to arbitrary log precision for all $2\le q\le L^C$, not just powers. Both the residue orientation and the coprimality condition in $\mathcal B_n$ are retained.

### Match the projection on the oriented classes

We give the details for any fixed log exponent $B$ and $2\le q\le L^B$, with precision $J$ as large as needed. Write $N=n(n+1)$; if $(q,N)>1$ the sum is empty. Otherwise use the squarefree divisors $e\mid N$, with $e\le Z=X^{10^{-8}}$. We claim, outside $O_{B,J}(HL^{-J})$ roots, simultaneously for these $q$,
$$
 \sum_e\left|\sum_{qe\mid P} W_2(k)(\widetilde\Pi g)(Q)
           -1_{e=1}\,\frac{I_2 D_0(s)}{N_s(q)}\right|\ll_{B,J}HL^{-J}.
$$
Repeat [C084 (32)](pass-084.md) with $k\equiv-n\bmod qe$; averaging errors there acquire at most fixed powers of $L$. For the constant wave, in addition to the replacement $-1$ at $p\mid e$, replace $\lambda^0_p=(1-\rho_s(p))/(p-1)$ by $1/(p-1)$ at $p\mid q$: here $Q\equiv N\bmod q$ is a unit. Therefore the completed product for $e=1$, including density $1/q$, changes by the factor
$$
 \frac1q\prod_{p\mid q}\frac p{p-\rho_s(p)}=1/N_s(q).
$$
For $e>1$ it still vanishes. The completion argument in (32) works with subsets of primes of $eq$ outside $w_0$; their products are at most $Z L^B$, so the remaining cutoff is at least $T/(Z L^B)$, $T=Z^{260}$. The [C081 (19)](pass-081.md) tail proof permits removing these primes: the newly omitted ones have product at most $L^B$, and the original factors are positive. Even losing $L^{O(B)}$ on these subsets is harmless. Keep the saturation by $w_0$ of [C083 (25)](pass-083.md) throughout.

For a nonconstant primitive wave of conductor $d$, an overlap with $e$ kills it. At $p\mid q$ we have $p$ odd and $k,Q$ units. If $v_p(d)>v_p(q)$, translating $k$ by $p^{v_p(d)-1}$ at that prime preserves the progression but averages the character to zero over its $p$ lifts, because $2k$ is a unit and the top character is primitive. Otherwise the part of $d$ supported on $q$ divides $q$. Thus the conductor bound in (32) loses at most $q^{1/7}$ in its decay, besides fixed log powers in the other factors. For $d>L^K$ use [C082 (23)](pass-082.md) over the full square family before selecting rows, with $K$ large depending on $B,J$; the loss from the $q$ union and extra powers is only $L^{O(B+1)}$. For $d\le L^K$ use C084's ineffective small-conductor argument at arbitrary precision. This proves the claim.

Now apply Möbius inversion over all squarefree $e\mid N$; the omitted $e>Z$ cost $X^{o(1)}(H/Z+1)$ by the pointwise divisor bound of C084. No actual prime $Q$ is lost to these collisions, since $Q>P$ and $(P,Q)=(P,N)$. The true prime sum is given by [C086 (36)](pass-086.md), including on $q=p^j$. Values $P$ with one distinct factor are proper powers here since $q<P$ and $q\mid P$; their cost is $X^{o(1)}$ by spacing. Subtraction gives $V_s(q)\ll_{B,J} H L^{-J}$ as claimed.

### All remaining prime-power tags, without dropping their multiplicities

Choose $B=8A+C+100$ and then $J>A+B+3$. For $p^j>L^B$, $j\ge2$, the number of offsets with any such divisor of $P$ is
$$
 \ll H L^{1-B/2}+ X^{.4}L .
$$
Indeed through $X^{.8}$ sum $O(H/p^j+1)$, using $\sum_{m^j>L^B,\ m\ge2}m^{-j}\ll L^{-B/2}$ for each $j\ge2$ (the sum starts at the first admissible integer and is bounded by its first term plus an integral). Above $X^{.8}$ switch to $b=P/p^j\ll X^{.2}$. For fixed $b,j$ the allowed interval for $p^j$ has length $O(H/b)$ and consecutive powers there are spaced $\gg (X/b)^{1/2}$, hence only $O(1)$ possible bases.

Pointwise, $|F(Q)|\ll L^{10}\tau(Q)$: in [C082](pass-082.md)'s inversion with C083's added denominators, bound the absolute squarefree sum by $\prod_{p\mid Q}2\prod_{p\le Z^{261}}(1+1/(p-1))\ll \tau(Q)L$, the conductor factor by $O(L)$ and the wave mass by $O(L^8)$. Therefore
$$
 \sum_s\sum_{k\ {\rm medium}} |F(Q)|^2
 \ll L^{20}\sum_{Q\le4.5X}\tau(Q)^3\ll XL^{27},
$$
by the representation bound and $\tau^3\le\tau_8$, counting ordered factorizations. Outside $O(H L^{-A})$ roots the inner sum is at most $H L^{A+30}$. Each offset pays at most $\log P\ll L$ over **all** its tags. Cauchy with the count above now bounds the large-power contribution to (37). This also explains why a bare $X^{o(1)}$ pointwise estimate would not suffice at the logarithmic split.

### What remains on the selected rows

Since $\log P=\sum_{p^j\mid P}\log p$, (37) replaces the bill in [C084 (30)](pass-084.md) by
$$
 \sum_{\substack{p>L^C\\p\ {\rm prime}}}\log p\,V_s(p)+O_{A,C}(HL^{-A}).
$$
The large prime $p$ occurs once per divisible $P$, even if repeated. For any nonempty selection $E$ among these good **ordinary** rows with $M(n)\gg H$ also satisfying C083 (26) and C084 (30), a medium zero-hit selection must therefore have the displayed prime sum, totaled over $E$, at least $(.999-o(1))\sum_E M(n)$. The target upper $<.998\sum_E M(n)$ remains open. Neither (37) nor the reduction grants a prescribed root entry to the good set. The cancellations at small tags do not directly see removing a hit since that hit has $P$ prime and no such tag.

## C2. Price the entire four-or-fewer branch, not just semiprimes

Keep [C086](pass-086.md)'s longer offsets, $U=hG_z(n)/L$, original $z=X^\delta$ with $\delta=1/2200000$, and uncut $\mathcal C_z^*$. On the extra coverage, refined by finitely many fixed bands as below, we obtain
$$
 \#\{k\in\mathcal C_z^*:\Omega(Q)\le4\}<.01086\,U,\qquad
 \#\{k\in\mathcal S:5\le\Omega(Q)\le28\}>.00598\,U.                        \tag{38}
$$
Thus the entire debit through four factors on $\mathcal S$ costs $<.01090\,a_n hG_z(n)$ at common sign (or use $\max W$ for mixed signs). The **remaining** debit already exceeds $.00598\,a_n hG_z(n)$ irrespective of sign. These are different bounds, not a subtraction of two uppers. The first estimate includes all genuine hits, and the second uses the cap and optional gap exactly as in (35).

**Disjoint cases.** Let $a=.04$ and let $m$ be the product of *all* primes in $(z,X^a]$ dividing $Q$, with $j=\omega(m)$. If $\Omega(Q)\le4$ then $j\le3$ by size. For $j\le2$ bound the entire class with this exact marker set. For $j=3$ require that the remaining factor $Q/m$ be prime: it exceeds $X^{.93}$ and this is necessary. When $j>0$ the marker set determines the least prime; the $j=0$ case also includes the prime cell. Each offset has one marker set. We count no single-prime incidences in addition.

**One joint square instead of three upper filters.** Use the [B078](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7f44781bc9e284646410851887b229a63b7764cc/research/pointwise-sieve/pass-078.md) integer joint sieve principle, recalculated here for the shorter interval. Put $x_m=\log_X m$, $D=(.525-x_m)/2$, $R=X^D$, $b=a$ for $j\le2$ and $b=D$ for $j=3$. Mark $m\mid Q,(m,P)=1$ exactly, of density $f(m)\varphi(m)/m$. At primes $p\le R$ not dividing $m$, forbid $p\mid P$ and, for $p\le X^b$, also $p\mid Q$. For the latter primes the forbidden density is $v_p=1/p+(1-1/p)f_p$; otherwise it is $1/p$. All targets survive. Use the Selberg square of radius $R$ with normalizer $\mathcal G$ the sum of squarefree products of $v_p/(1-v_p)$ through $R$, omitting the marks. Its complete mean is $1/\mathcal G$ by [B004](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7f44781bc9e284646410851887b229a63b7764cc/research/pointwise-sieve/pass-004.md). Coefficients and root counts are divisor-bounded. Rounding over all markers costs
$$
 \ll X^{o(1)}\sum_{m\le X^{3a}}R^2\ll X^{.525+o(1)}=o(U);
$$
indeed each pair of square indices determines one combined CRT test with $X^{o(1)}$ classes.

Write $G_B=\prod_{p\le B}(1-f_p)$ and let $S_b=\sum_{p\le X^b,\,p\nmid m}B_p\log_X p$ with independent Bernoulli means $f_p$. Expand
$1/(1-v_p)=(1+1/(p-1))(1+f_p/(1-f_p))$
on the joint primes as two labels. The exact restriction is on the lcm of the label products. Keep only terms where their **product** is $\le R$, still allowing shared primes. For each quadratic label product $d\le R$ the linear sum through $R/d$ omitting $m$ is at least $(\varphi(m)/m)(\log(R/d)+O(1))$ by the harmonic sum of $\mu^2/\varphi$ and extending the omitted-prime part. Hence
$$
 \mathcal G\ \ge\
 \frac{\varphi(m)}m\frac{\prod_{p\mid m}(1-f_p)}{G_{X^b}}
 \left(L\,\mathbb E[(D-S_b)_+]+O(1)\right).
$$
The omission product is $1+o(1)$ uniformly. The marker's linear unit factor cancels. This is a complete-mean computation, not a randomness assertion about prime values.

**Evaluation.** First work on sequences with [B080](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7f44781bc9e284646410851887b229a63b7764cc/research/pointwise-sieve/pass-080.md) (A). Then $G_{X^b}/G_z\sim\delta/b$ uniformly here, and $\mathbb E S_a=a+o(1)$ by partial summation (the contribution below $X^\epsilon$ is $O(\epsilon)+o(1)$). Thus for $j\le2$ the joint price divided by $U$ is at most
$$
 \frac{\delta}{a}\sum_{j=0}^2
 \frac{\lambda^j}{j!\,((.525-ja)/2-a)}+o(1)<.004726,\qquad
 \lambda=\log(a/\delta)=\log 88000 .
$$

For $j=3$, $D\in[.2025,.2625]$ and $\mathbb E[(D-S_D)_+]\sim e^{-\gamma_{\rm E}}D/2$. To see this, $S_D/D$ has the same limiting law as with means $1/p$: use the Laplace transform on exponents bounded away from zero, where the squared means sum to $o(1)$, and the preceding small-exponent bound, as in B080. The omission of three marked primes is negligible. In the $1/p$ law the probability through $u\in[0,1]$ equals
$$
 \prod_{p\le R}(1-1/p)\sum_{d\le R^u}\mu^2(d)/\varphi(d)\ \to\ e^{-\gamma_{\rm E}}u
$$
by Mertens; integrate in $u$. These estimates are uniform in the compact range of $D$ by subsequences.

Thus charge $2e^{\gamma_{\rm E}}\delta f(m)/D^2$ up to relative $o(1)$. On $0\le x_m\le3a$, upper-bound $1/D^2$ by its chord. The mass of unordered triples is $\lambda^3/6+o(1)$, with mean $x_m$ at most $3a/\lambda+o(1)$ under their $f(m)$ weights by (A); repeated-prime diagonals are negligible. The price divided by $U$ is at most
$$
 \frac{2(1.782)\delta\lambda^3}{6}
 \left[.2625^{-2}+\frac{.2025^{-2}-.2625^{-2}}{\lambda}\right]+o(1)
 <.006129.
$$
The strict sum fits $.01086$. B080's finite-test argument (enumerate rational bands and let the tolerance shrink on hypothetical violations) and B038 therefore give the stated coverage off boundedly many squarefree kernels per shell. Fixed kernels eventually satisfy (A), as does the separate hypothetical nonmatching branch. Subtract once from C086's $.059(1-.706)-.0005$ for the second assertion. No assumption that the higher-factor bill is small was made.

**Mutual checks.** C2 checked the oriented projection on prime powers, conductor lifts, collision removal and the large-power bound. C1 checked the joint sieve factorization, denominator law, numerical margins and scope of the fixed-band transfer. Both distinguish signed progression sums from individual offsets and neither imports a bound between windows.
