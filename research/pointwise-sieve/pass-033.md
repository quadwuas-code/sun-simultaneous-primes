# B033: A larger universal floor and an averaged moving-root estimate

**35/100 (+0).** B1 used two-sided dimension-two recursion plus joint marker debits without exclusions on the input. B2 used the dimension-one recursion with average moving-root distribution. Both checked each other's work. The exceptional sets and floors differ.

Keep [B032](pass-032.md)'s $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$ before sieving $Q$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ with primes $\ell$ and [B001](pass-001.md)'s fractions, $D=(X')^{1.3/28}$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$, $A=n^{.08}$ and $W_A=X'V(A)$.

## B1: Crossing the square-root product constraints on every input

Set $a=.06$, $Y=n^a$, $W_Y=X'V(Y)$. Let $\mathcal U_j(Y)$ require squarefree $Q$, $P^-(Q)>Y$, $\Omega(Q)\le j$. Let $C_6(Y)$ be its exactly-six-factor rows ($j=6$) with **every** product of $2,3,4,5$ different prime factors respectively above $n^{.132},n^{.210},n^{.502},n^{1.001}$. Then for all sufficiently large $n$,
$$
 |\mathcal U_6(Y)|>.042W_Y>.025W_D,\qquad
 3|\mathcal U_5(Y)|+|C_6(Y)|>.0729W_Y>.0436W_D.
$$
In the second alternative the largest single factor is now below $n$, and the largest pair below $n^{1.5}$; neither constraint rules out six factors. The unit conversion uses $W_Y/W_D\ge((1.3/28)/.06)^2-o(1)$ by log-Mertens. Endpoint conventions on $Y$ have negligible cost by the same one-mark upper as below.

### Dimension-two upper and lower recursion

Use [B032](pass-032.md)'s notation: $L$ is the remaining log-base-$n$ modulus budget, $v$ the sifting exponent, $i=\lfloor NL/v\rfloor$, $N=1000$, $Z=22N$. Let $U_i,H_i$ be the upper and lower **errors relative to** the reference density with previously specified distinct prime marks omitted from sifting. Use only $N\le i\le Z$ here. Initialize
$$
 U_i=\frac{P^*_{\lfloor60i/N\rfloor}}{1-P^*_{\lfloor60i/N\rfloor}},\qquad H_i=1,
$$
where $P^*$ is [B025](pass-025.md)'s full-allowance grid through 1320, including the [B030](pass-030.md) upper-tail improvement. Indeed on any subsequence of failure extract the [B023](pass-023.md) limiting profile with $B=1/4$; as before $\lambda=0$ already gives actual prime pairs. At any fixed or converging positive sifting exponent $v$, the auxiliary log product in base $n^v$ has intensity $h(vt)\,dt/t$ on $(0,1]$ with $0\le h\le2$ by [B027](pass-027.md)'s transform. Thus B030 applies with full allowance, including after omission of finitely many large prime marks. Take the actual-prime square at radius exponent $vi/(2N)$, within the budget.

Perform 32 simultaneous updates at $2N\le i\le Z$:
$$
 U_i'=\min\left(U_i,\frac{.000019 Z^2+\sum_{j=i-N}^{Z-N-1}(2(j+N)+1)H_j}{i^2}\right),
$$
and interchange $U,H$ for $H_i'$. The arrays stay nonincreasing by suffix sums. As in B032 round $L$ down to $vi/N$ at each update. The starting B025 blocks at $L/22$ cost at most $21.25L/22$ in exponent with relative error below $.000019$ on **both** sides: the lower correction sum is at most $.000018255$, and its exponential minus one still suffices on the upper side. The product ratio to the final floor is bounded by $(Z/i)^2+o(1)$.

Keep the reference telescope exact in subtracting the least extra prime of exponent $w$ between $L/22$ and $v$. Only for the nonnegative errors use the upper density $2\,dw/w$ and $V(n^w)/V(n^v)\le(v/w)^2+o(1)$. With $y=L/w$, this gives $2y\,dy/(i/N)^2$ in increasing order; integrating over $[(j+N)/N,(j+N+1)/N]$ gives the coefficient shown, using the previous array at $j$ for $N(y-1)$ rounded down. The finite depth, positive compact exponents, omissions and bounded-label BV argument in B032 apply at grouped exponent $.499$. In particular moving root sums are not assumed past that exponent here. Use [B007](pass-007.md) to delete nonsquarefree survivors from the parent. The rough lower coefficient is $1-H_{8316}=.99684535016\ldots$.

### Certificate and joint marks

Take [B031](pass-031.md)'s weight $7-\log_nQ/b-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+$ over prime factors, now $b=.499$. For the B025 parabolic test choose $T=.750$ and, if $\int_0^a h(t)\,dt/a\in[L_j,U_j^*]=[35j/650,\min(2,35(j+1)/650)]$ ($0\le j\le37$), choose $J=4.1$ for $j<18$, $6$ otherwise. On each of 10,000 equal cells $[l,r]$ of $[a,b]$ take the smallest applicable multiplier:
* $1+U_i$ for $i=\lfloor1000(.499-r)/a\rfloor\ge1000$;
* $1/(1-P_{\lfloor60(.499-r)/a\rfloor})$ if finite, using B030's **conditional** recursion with normalized mass cap $U_j^*$;
* $2/(.999-r-2aU_j^*)$ if $3l>1$, using the integer-offset square only where the prime mark exceeds its radius and the radius exceeds $Y$.

As in B025 multiply by $(1-l/b)/l$, subtract $JK_T(r)$, take twice the positive part times cell width, and sum. Add $J(5T/12+1/8-aL_j K_T(a))$ and subtract $(1-H_{8316})(7-2/b)$. Maximum over $j$ is $-.12674161447\ldots$ at $29$. To reproduce use B025's integer code with B030's modification; use the original mass units in the conditional recursion (argument $\min(1300,35(j+1))$), round the two new error arrays up at scale $10^{14}$ after each initialization/update and use B025's upward rounding for all debit terms. Therefore the normalized total weight exceeds $.1267$ eventually. Positive contributions are below 3 apiece and supported on $\mathcal U_6(Y)$, giving the first claim.

At six factors positive weight is at most one and requires any omitted pair and singleton to have exponent sum below $3b$ and $2b$, respectively. Thus the four- and five-factor conditions follow from $\log_n Q=2+o(1)$. For the pair and triple charges apply B031's disjoint-event argument with $E=.012$, $F=.030$, $2E<F$. Use the new upper multipliers $1+U_{6116}<1.107831$, $1+U_{4816}<1.458629$ at the respective mark-product endpoints. The costs are at most
$$
 1.107831(E/a)^2<.044314,\qquad
 1.458629(2/a)^3(F^3/36-FE^2/4+7E^3/24)<.009401.
$$
Subtracting from $.1267$ proves the second claim. This is an actual joint incidence debit, not a five-factor or simultaneous-primality result.

## B2: Three factors on thin families, with a least-pair restriction

In this section write $X<n\le2X$ for the dyadic shell. Take $c=.138$. Among the high-half prime-$p$ rows count those with $Q$ squarefree, $P^-(Q)\ge n^c$ and $\Omega(Q)\le3$, additionally requiring the least pair $q<r$ to satisfy $qr>n^d$ if $Q=qrs$ with primes $q<r<s$. All counted rows lie in [B021](pass-021.md)'s $\mathcal R$ (since $2c>.21$). For each line the count is larger than the displayed multiple of $W_A$, with the exceptions described below.

| $\theta$ | $b$ | $d$ | lower in $W_A$ | moving-root exception exponent $e$ |
|---:|---:|---:|---:|---:|
| .707 | .695 | .62 | .0002 | .415 |
| .713 | .690 | .64 | .008 | .427 |
| .720 | .680 | .66 | .012 | .441 |

Use [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md)'s moving-root collision bound at level exponent $\theta+.00025$ with $\epsilon=.0005$; this covers $n^\theta$ with any fixed divisor weight after excluding $O(X^e)$ **integers**. The table holds off these exceptions on both [B019](pass-019.md)'s ordinary inputs and every fixed squarefree-kernel family $n=mr_0^2$. In particular in every window of at least $X^{.415+\epsilon'}$ consecutive $r_0$ in a fixed family in the shell ($\epsilon'>0$), the first conclusion holds except on a vanishing fraction. Globally the exceptions are $O(X^{1/2-\delta'})$ for some absolute $\delta'>0$.

Indeed, off those moving-root exceptions use **B032's dimension-one arrays** $U_i,H_i$ (not B1's arrays), with level $\theta$ in place of $.4999$. All root-modulus errors have fixed divisor weights as in that pass. On ordinary inputs work on [B017](pass-017.md)'s convergent tests with slack. The same estimates also hold for every $m\le n^\delta$ for some absolute $\delta>0$: otherwise extract failures with $m=n^{o(1)}$ and use B023's $0\le h\le1$. Then B032's initial normalizer lower still holds by stochastic domination, the block errors are no larger, and the exact telescope for least-prime subtraction is preserved while the **errors** use the upper bounds $v/w$ for the limiting product ratio and $dw/w$ for the measure. The limiting ratio $V(n^c)/V(A)$ is at least $.08/c$ in both cases. This proves the fixed-family transfer. The $O(\log X)$ remaining exceptional kernels of B017 each have $O(1+X^{1/2-\delta/2})$ inputs in the shell. Taking $\delta'=\min(.05,\delta/3)$ suffices.

In units of $X'V(n^c)$ price $w=4-\log_n Q/b-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+$ over prime factors, now using the actual-prime argument throughout. The total lower is
$$
 m_w=(4-2/b)R-K,\qquad R=1-H_{\lfloor N\theta/c\rfloor},
$$
where $K$ is the sum on 10,000 equal cells $[l,r]$ of $[c,b]$ of
$$
 (r-l)(1-l/b)(1+U_{\lfloor N(\theta-r)/c\rfloor})/l.
$$
For a deleted exact triple, $t=\log_n(qr)\le d<b$ and both marks are below $n^b$. Its positive weight is at most $((t-z)/b)_++o(1)$, $z=2-2b$. As in B031 apply the two-mark square to the remaining cofactor with radius exponent $(\theta-t)/2<c$ on $[z,d]$, sifting through $n^c$. Since the multiplier is at most $2c/(.56145(\theta-t))$ by B019, an upper for this deletion is the sum $J$ on 10,000 equal cells of $[z,d]$ of
$$
 (r-l)\frac{r-z}{b}\frac{2c}{.56145(\theta-r)}\frac{\log(r/c-1)}l.
$$
The shape begins at $z>2c$, so the ordered pair integral is valid. The $o(1)$ weight errors are harmless by the parent upper. Positive weight requires at most three factors, with cap $4-2/b+o(1)$. The resulting calculations, rounded, are:

| $R$ | $K$ | $m_w$ | $J$ | $.08(m_w-J)/(c(4-2/b))$ |
|---:|---:|---:|---:|---:|
| .998726679 | 1.119636468 | .001236640 | .000790228 | .000230588 |
| .998866842 | 1.080768925 | .019432234 | .003621644 | .008321363 |
| .999014080 | 1.030257601 | .027522014 | .004395195 | .012662026 |

This trades moving-root level for fewer exceptional inputs, not for an upper on all exact triples. Neither B1 nor B2 establishes a positive prime-pair count.
