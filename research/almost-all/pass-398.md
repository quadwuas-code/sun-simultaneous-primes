# A398: True weighted 45-factor occupancy and exact paired moduli

**R63 Persistent · Almost-all 50/100 (+0).** The original fixed-start C134 true same-offset signed $\lambda C_n$ lower remains unproved. Both statements use external #384, not #003. The literal sieve guard in A1 and C390's actual high guard in A2 are distinct.

## A1. A positive true Richert sum forces at most 45 actual Q factors

Use the original native true linear prime P on V and C134's z, squarefree and gcd masks. Put $b=.00055,\tau=.02440,\delta=.02496$, $v=X^b,w=X^\tau$, and $\eta=46-1.05003/\tau=2.96598\ldots$. On literal v-rough rows, weight the actual Q by
\[
 W(Q)=\eta-\sum_{\substack{v<p\le w\\p\mid Q}}(1-\log p/\log w).
\]
For genuine squarefree Q with at least 46 prime factors, the omitted p>w terms are nonpositive and the displayed sum is at least $46-\log Q/\log w\ge\eta$, since $\log Q\le1.05003L$ eventually. Thus $W(Q)>0$ forces the actual factor count to be at most 45.

**Exact arithmetic before weighted subtraction.** Repeat [A397](pass-397.md)'s nested dimension-one method with true lower rough cut $z=X^{1/2200000}$, inner level $D_0=X^{.000024}$ at s=52.8, and outer level $D_1=X^\delta$. Do the exact small inclusion–exclusion through $L^{1/2}$, and use [Matomäki–Teräväinen §9 Lemma 9.1](https://arxiv.org/html/2301.07679v3) on the stripped integer at dimension 2, K=1.1. The fixed relative inner comparison cost is $\epsilon=e^{18-52.8}1.1^{10}<2\cdot10^{-15}$. For a fixed actual mark v<p≤w, the outer d satisfies $d\le D_1/p$: forced p, d, inner e and exact small period use actual true-P CRT, not independent events. Summing all genuine root residues and marks uses $X^{.5+.02496+.000024+o(1)}=X^{.524984+o(1)}$ by #384 (the p sum has only a harmonic loss). The unmarked term has the same budget. Remove the actual A388 squarefree/gcd anomalies once after forming the v-rough support, since every prime factor exceeds Y and W is uniformly bounded on this support.

For primes above z, the actual uniform #384 high-prime argument of A397 again establishes Iwaniec dimension one. The product ratio $V_n(z)/V_n(v)$ and the absolute outer product $\prod_{z<p\le v}(1+f_p)$ are each ≤1211 eventually (the respective asymptotic is 1210). The marked true prime harmonic mass is <3.81. Thus the complete absolute fixed inner model cost for both sides of the subtraction is $<2.1\cdot10^{-8} I V_n(v)$, not fee precision.

Let f,F be the dimension-one sieve functions. [Iwaniec's absolute-remainder form](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf=), Theorem 1, gives the lower f at $\delta/b$ and upper F on genuine marks at $(\delta-t)/b$, $t=\log_X p$. This last ratio exceeds 1.018 throughout. Summing the result on actual p and using the true #384 scaled harmonic $dt/t$ leaves the lower coefficient, in $I V_n(v)$ units,
\[
 \eta f(\delta/b)-\int_b^\tau(1-t/\tau)F((\delta-t)/b)\frac{dt}{t}
\]
minus the stated small fixed and vanishing errors. The [linear sieve equations](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/weighted-sieves-with-switching/986429394BA969687D48224E177E2F1C), (2.4)–(2.5), give $f(4)>.978$; $s(1-f(s))$ is decreasing above 4, so $f(s)\ge1-.088/s$ there. The first term exceeds 2.9602. Also $F(4)<1.025$ by the same equations (the 32-interval upper sum for $\int_2^3\log(t-1)dt/t$ is <.15080). For $c=\delta-4b=.02276$ use monotonicity F≤1.025 up to t=c, and F≤2eγ<3.563 afterwards. The integral is at most
\[
 1.025[\log(\tau/b)-1+b/\tau]+(3.563-1.025)(\tau-c)^2/(2\tau c)<2.8915.
\]
It follows on the actual v-rough candidate guard that $\sum W(Q)>.06 I V_n(v)$ eventually, uniformly across original admitted n. Since W<3 and W≤0 on true Q of rank ≥46, more than $.02 I V_n(v)$ genuine offsets have a true linear prime and a squarefree Q with at most 45 factors. This sharpens A397's same-window 88-factor result, not the P8/P9 results on different supports. It neither proves Q prime nor moves the original C134 signed comparison.

## A2. Two actual coprime moduli select the true product without a Mellin lift

Keep [A397](pass-397.md)'s separated actual split dyads $p\asymp X^{.400},r\asymp X^{.65002}$, now on literal C390 high guard. Write P=n+k, S=n−k, a=n(n+1). The actual P is prime, $0<S<P$, and both are odd, so (P,S)=1. The true gcd(Q,n+1)=1, true P and native k range imply (a,PS)=1: for S, use (S,n)=(k,n)=1 and (S,n+1)=(k+1,n+1)=1. Also the negative primitive discriminant conductor divides 4n and is coprime to PS.

Exactly $a-Q=PS$. Both the entire physical pr slot and actual Q lie in (0,PS), so congruences pr≡a both modulo P and S select exactly pr=Q; no narrow Mellin lift required. The full raw same-row coefficient (apart from its actual log Q) is
\[
 \frac1{(P-1)\varphi(S)}
 \sum_{\chi\bmod P,\psi\bmod S}\overline{\chi(a)\psi(a)}\,
       U_{\chi,\psi}V_{\chi,\psi},
\]
with true split prime slot polynomials and original smooth weights. True nonunit inputs cannot satisfy the congruence and are correctly omitted by characters. The actual C390 projector is unchanged.

For selections of at most $X^{.73747}$ characters per side, sum the full opposite side by orthogonality **before** taking absolute values. Its real congruence gives $O(Y_0/S+1)=X^{.05002+o(1)}$ allowable actual products on the full dyad (the same bound with P opposite); prime factorization gives at most one unordered pair per product, with ordering forced. The held character remains attached to actual p,r. Each full one-sided strip costs $X^{-.21251+o(1)}$ per actual row. The intersection is paid once: a nonprincipal CRT product on PS stays nonprincipal under the split twist by coprimality of its conductor, so true prime bounds under #384 give exponent $2(.73747)-2+.52501=-.00005$ per physical row. The both-principal term costs $X^{-.94998+o(1)}$. In general one-sided exponents $j_i<.94996$ with $j_1+j_2<1.47497$ suffice under this same proof. Thus both exact strips and their intersection fit the original fee after raw log weights. On the prime P side this includes all orders ≤$X^{.3687}$ by cyclic count; no such claim about S.

The actually remaining high×high statistic couples P and S by P+S=2n. Separate #384 absolute bounds still cost $M X^{o(1)}$ per row on that complement. Neither the signed raw total nor the original full semiprime exterior is bounded. This does not imply occupancy of the high guard.

**Mutual checks.** A2 checked A1's true nested error, actual weight and factor implication, exact strict constants. A1 checked A2's unit relation, raw uniqueness, held-character strip budgets and intersection. Internal only. Signed: sun_xr_a1 and sun_xr_a2.
