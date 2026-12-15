# B035: Balancing kernel size and moving-root errors; a window test

**35/100 (+0).** B1 combines the unrestricted dimension-two recursion with averaged moving-root dispersion and kernel counting. B2 studies shorter windows using pointwise distribution. Both seats cross-checked the arguments. No primality of $Q$ follows from a factor ceiling.

As in [B034](pass-034.md), take $n=mr_0^2$ with $m$ squarefree, $p=n+k$ prime, $Q=n+k^2$. For $n/2<k\le n$ let $X'$ be the number of such prime offsets before sieving $Q$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ using primes $\ell$ and [B001](pass-001.md)'s reduced-root fractions, $D=(X')^{1.3/28}$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$, $A=n^{.08}$ and $W_A=X'V(A)$.

## B1: An explicit five-factor exceptional count

Put $a=.068$, $Y=n^a$, $W_Y=X'V(Y)$. For all sufficiently large $X$, **outside $O(X^{.185}\log X)$ integers** $X<n\le2X$,
$$
 |\mathcal U_5(Y)|>.0079 W_Y>.0036 W_D .
$$
Here $\mathcal U_5(Y)$ consists of $n/2<k\le n$ with $p$ prime, $Q$ squarefree, $P^-(Q)>Y$, $\Omega(Q)\le5$. This is not a uniform five-factor theorem. In particular the set of exceptions is not asserted to be empty, even after intersecting with the other bounds.

**Smaller kernels.** For $m\le n^{.63}$, take the [C033 collision estimate](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md) at level exponent $.59225$ with $\epsilon=.0005$. Outside $O(X^{.185})$ integers this pays the actual-prime root errors through $n^{.592}$ for the required fixed divisor and logarithmic weights, since $2(.59225)-1+.0005=.185$. It is important that this exceptional set is independent of the subsequent split-profile estimates. Along putative failures outside it use [B023](pass-023.md)'s profile at $B=.63/4=.1575$. If $\lambda=0$ the actual prime-pair conclusion there already suffices. Otherwise use the [B025](pass-025.md) parabolic kernel:
$$
 \int K_T(t)h(t)\,dt\le5T/12+B/2
$$
on the positive half-line, with $B/2=.07875$ instead of $1/8$.

Use exactly [B033](pass-033.md) B1's dimension-two arrays, conditional tail, rough argument and three marker bounds, with the following changed parameters. The actual-prime exponent is now $L=.592$ in the recursion index and in both actual-prime multipliers. The integer-offset exponent is still $.999$. Set $b=.56$, $T=.84$ and on B033's normalized mass cells $[L_j,U_j^*]$ choose
$$
 J=\begin{cases}
 3&0\le j<16,\\
 4&16\le j<23,\\
 4.5&23\le j<27,\\
 5&27\le j\le37.
 \end{cases}
$$
The $Y$-rough squarefree parent now has normalized lower $R=1-H_{8705}=.99812172778116$ in the rounded array. On this parent take
$$
 w=6-\log_n Q/b-\sum_{\ell\mid Q,\ \ell\ {\rm prime}}(1-\log_n\ell/b)_+.
$$
For reproducibility on each of 10,000 equal cells $[l,r]$ of $[a,b]$, take the smallest available B033 multiplier, namely
$$
 m_{lr}=\min\left\{1+U_{\lfloor1000(L-r)/a\rfloor},\
 (1-P_{\lfloor60(L-r)/a\rfloor})^{-1},\
 2/(.999-r-2a U_j^*)\right\}.
$$
Use the first only at indices $\ge1000$, the second if finite with B030's conditional grid argument $\min(1300,35(j+1))$, the third only if $3l>1$ (the radius then exceeds $Y$ and is below the marker). All other budgets, including the final squarefree loss, hold as in B033. The maximum over $j$ of
$$
 J(5T/12+.07875-aL_jK_T(a))
 +2\sum_{[l,r]}(r-l)\left(\frac{1-l/b}{l}m_{lr}-JK_T(r)\right)_+
 -R(6-2/b)
$$
is $-.01930514659945$ at $j=29$ with B033's $10^{14}$ rounding. Thus the normalized weight eventually exceeds $.0193$ and the positive cap is $2.429$. Positive terms require at most five factors, proving the bound in this range.

**Larger kernels.** On [B032](pass-032.md)'s ordinary inputs, its $>.050W_A$ rows with at most four factors already suffice, since $A>Y$ and $W_A/W_Y\ge(.068/.08)^2-o(1)$. There are only $O(\log X)$ missing kernels in a dyadic shell. Each one with $m>n^{.63}$ contributes at most $O(X^{(1-.63)/2})=O(X^{.185})$ integers. Adding to the smaller-kernel losses and using $W_Y/W_D\ge((1.3/28)/.068)^2-o(1)$ proves the assertion. The split at $.63$ balances the two losses; using the full dimension-one profile inside the moving-root exceptional set without independent justification would not.

## B2: A pointwise window bound with no moving-root exceptions

Use **either** [B019](pass-019.md)'s ordinary inputs (all sufficiently large squares, and all $X<n\le2X$ outside $O(\log X)$ squarefree kernels), **or** all sufficiently large $n$ with $m\le n^\delta$ for some absolute $\delta>0$. Fix any $B_0>0$. For every interval $I\subset(n/2,n]$ of length $H\ge n^{.986}$, every $M\le(\log n)^{B_0}$ (not necessarily squarefree), and each $a_0\bmod M$ with $\gcd(a_0((a_0-n)^2+n),M)=1$, the count of rows $k\in I$ with $p\equiv a_0\bmod M$ in $\mathcal T_4\setminus E_{.224}$ exceeds
$$
 .0036\,H V(A)/(\varphi(M)\log n).
$$
That is, $Q$ is squarefree with least prime at least $A$, at most four factors and no two distinct prime factors of product $\le n^{.224}$. This removes the averaged moving-root exceptions of B034 **at the cost of allowing one more factor, using longer intervals and restricting the moduli**.

### Distribution and normalization

Use weights $\log p$ and main measure $H/\varphi(M)$ on $n+I$ before sieving $Q$. By [Timofeev, original theorem in the abstract](https://www.mathnet.ru/eng/im1297), the argument of B034 now applies to all grouped moduli $Md$, $(M,d)=1$, $d\le n^{.485}$. Indeed $Mn^{.485}\le H n^{-1/2}(\log n)^{-C}$ eventually for any fixed $C$. Use dyadic length ranges, the maxima over starts and lengths and the weighted Cauchy argument there; subtracting prime powers costs $O(n^{.985+o(1)})$. The extra factors $\varphi(M)$ and fixed divisor weights are absorbed by arbitrary logarithmic savings. There is **no** average over $n$ for this step. Omit all primes of $M$ in the sieve by admissibility and use $V^M(A)\ge V(A)$ for the product with these primes omitted. Their removal does not change any fixed positive-exponent band of the limiting profile.

As in B033 B2, transfer [B032](pass-032.md)'s dimension-one arrays to the ordinary test sequences and to any subpower-kernel sequence by $0\le h\le1$ in B023 (including $h=0$). In the latter case use the reference telescope exactly and majorize only nonnegative errors. This justifies the two input ranges by the finite-test argument with slack and by contradiction if no fixed $\delta>0$ works. All choices of $I,M,a_0$ can vary along those sequences. [B005](pass-005.md)'s nonsquarefree loss at $A$ is $O(n^{.92+o(1)})$ even over the full high half and so is negligible here.

Take B019's weight $5-\log_n Q/b-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+$ over prime factors with $b=.62$. In units of $H V^M(A)/\varphi(M)$ the unmarked lower coefficient is $R=1-H_{6062}=.99991146034\ldots$ from the B032 error array. Use the actual-prime upper through exponent $.428$ and the integer-offset square above it, now at level $.985$.

For the latter, the count per marked reduced root modulo $\ell$ has unsieved main term $H/(M\ell)$ by CRT. Bound the log weight by $\log(2n)$. Put $u=\log_n\ell$, and use B019's joint square with radius $R_*=(n^{.985}/\ell)^{1/2}$, so $A<R_*<\ell$. Omit primes of $M$ in both components. The summed rounding errors are $O(n^{.985}\log^{83} n)$ including log weights. In the normalizer the harmonic sum of $\mu^2(d)/\varphi(d)$ through any $T$ coprime to $M$ is at least $\varphi(M)/M$ times the unrestricted sum: split off the part supported on primes of $M$ and use $\sum_{e\mid\operatorname{rad}M}1/\varphi(e)=M/\varphi(M)$. Hence the B019 lcm restriction gives
$$
 V^M(A)G\ge \frac{\varphi(M)}M \big(\log R_*-(.08+o(1))\log n\big)
$$
using the auxiliary mean at most $.08+o(1)$ on the log-base-$n$ scale. This loss cancels the factor $\varphi(M)/M$ from normalization, giving multiplier $2/(.825-u)$ against $f_\ell$.

### Prices

On 10,000 equal cells $[l,r]$ per range sum $(r-l)(1-l/b)/l$ times $1+U_{\lfloor1000(.485-r)/.08\rfloor}$ on $[.08,.428]$ or $2/(.825-r)$ on $[.428,.62]$. The results are $1.38803163338\ldots$ and $.36869736726\ldots$. Subtract from $R(5-2/b)$ to obtain $.01730746125\ldots$.

Price the deletion of all $E_{.224}$ once by an upper over incidences of marked pairs on the $A$-rough parent. With exponent sum $t$ of the two marks, the positive weight costs at most $(t-.14)/.62+o(1)$. Apply B032's actual-prime arrays with the **same floor** $A$ at remaining level $.485-t$; no comparison at a larger cutoff is needed. The upper sum on 10,000 equal cells of $[.16,.224]$ is
$$
 \sum_{[l,r]}(r-l)\frac{r-.14}{.62}
 \frac{\log(r/.08-1)}l\left(1+U_{\lfloor1000(.485-r)/.08\rfloor}\right)
 =.010723585409\ldots .
$$
Subtract and divide by the limiting cap $5-2/b$ to obtain $.00371091184\ldots$ in normalized weighted count. Divide by $\log(2n)$ and use the product comparison to conclude. These rows can still all be composite; no total three-factor or signed cancellation bound is claimed.

Stop at B035 for council.
