# B263: Fewer exceptional starts for the high-grid test, and the rough cofactor cost

**R50 Persistent. Team B 45/100 (+0) on every-start genuine pairs.** [Council 260](handoff-260.md). The new count concerns an actual necessary sign on part of the high window. It does not place an individually selected start in that part.

## B1. Many-bad bins give the $.397$ exponent on the actual strict rows

Use [B261](pass-261.md) and [B262](pass-262.md) unchanged, with $\theta=.6485$. For each obstructing name $n$ in the shell choose one strict witness cell, even if several qualify. This means that the AP-good significant low-true bins occupy less than $.09$ of the original taper, not that a single active interval was bad. For each fixed grid bin $I$ let $S_I$ consist of distinct such names for which it is a bad significant low-true full bin. Count them using their chosen dyadic modulus $D$ and odd class; $s_I=|S_I|\le s$, the total number of obstructing names. For $q=Dd$ and a unit $u\bmod q$ let $N_{I,q,u}$ be the number of $n\in S_I$ using that $D$, whose prescribed residue agrees with $u$ and whose genuine polynomial satisfies
\[
                          (u-n)^2+n=0\bmod d.
\]
There are no weights from choices of offending prefixes in $N$; those maxima are in $Z$.

By [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4524ec239ff1c8d74f5083b4b7b3b2d07b4b62a0/research/factor-geometry/pass-033.md), on each bin
\[
 \sum_{q,u}^{\times}\tau(d)^{2B}N_{I,q,u}^2
 \ll X^{o(1)}(s_I X^\theta+s_I^2).
\]
In detail, first split the names by $D$, then group each part by $n\bmod d$ with multiplicities $m_b$. Any $u$ sees at most $\tau(d)$ groups by the monic quadratic in $n$. Each name sees at most $\tau(d)$ units $u$ by the monic quadratic in $u$ and its single prescribed odd class. Thus summing the squared counts costs at most $\tau(d)^2\sum_b m_b^2$ before the divisor weight, **even when the odd class varies by name**: within a group use $\sum_u m_{b,u}^2\le m_b\sum_u m_{b,u}\le\tau(d)m_b^2$. Summing over $d$ charges each diagonal at most $X^\theta$ times and each distinct pair at most $\tau(|n-n'|)$ times. The split by $D$ is disjoint and $d$ odd ensures uniqueness of $q=Dd$'s decomposition. There are $O(X^{.10})$ full grid bins in the total band.

Apply Cauchy to $\sum_{I,q,u}\tau(d)^B N_{I,q,u}Z_{I,q,u}$. Its lower is $sX^{1-o(1)}$ by (159) after the uniform small-conductor removal, while its square is bounded by (160) times the total collision cost. Hence
\[
 s^2 X^{2-o(1)}\ll X^{1+\theta+.10+o(1)}(sX^\theta+s^2),
 \qquad s\ll X^{.397+o(1)}. \tag{161}
\]
The quadratic coefficient on the right has exponent $1.7485<2$, and $2\theta-.90=.397$. No profile restriction entered this count. It does **not** improve [XR020 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md)'s stronger all-interval criterion; it improves the exceptional count for the weaker, mass-based conclusion needed here.

**Transfer on the same physical bins.** On a fixed squarefree kernel, or on the ordinary variable profiles of XR020, use the actual $\Theta(P)$ root input (159) on each retained bin. For that proof take $B$ above the fixed grouped divisor multiplicity and $A$ sufficiently large for $J$, the fixed small-prime split and the survival loss. Prefix control supplies partial summation with the old normalized taper and $\log(Q/d)/L$, and the full grouped exponent is $\le.6484+o(1)<\theta$. Thus the [XR021 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-021.md) lower $>.0240 LV_D$ applies to $D_{.502}$ with fixed slack before the $o(LV_D)$ proper-power cost. With $T_I\le.020LV_D$, the untouched $R(Q)=\sum_{d\mid Q,\,d>X^{.502}}\mu(d)\log(Q/d)$ has $\mathcal L_I[R]<-.0040LV_D$. The allowed taper mass is at least $.09$, giving an adverse contribution
\[
                    >.00036\,(LV_D/Z_c)\, B_n
\]
in high-loss orientation. This uses **only** the high reweighting in [XR016](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-016.md)'s exact compatible restoration with the same original positive soft long $B_n$. Variable-profile exclusions are counted separately as kernels, not inside (161). Neither a particular name nor the remaining mixed product is controlled.

## B2. Price the original residual candidates and locate the first lost lower bound

Keep the **same** [B262](pass-262.md) covered subcell with $h=0$ in its mark-dependent sense, $x=\log_X v\in(.504,.540]$, $Y=X^{.648}/v$. Write $D_0=1.3/28$, $\theta_0=.64835$, $z=.0464$. The following absolute prices hold before deciding the primality of the rough quotient:
\[
 0\le C_1\le U_1<.1817 LV_D,\qquad
 0\le C_2\le U_2<.322 LV_D,\qquad W_I>-.1817LV_D.
\]
These are true upper bounds, but too weak for the requested $-.0005$.

Mark the actual prime or two distinct prime factors of $v$ and sift **the quotient** $r$ through $Y$. Sieve primes dividing $v$ must be omitted; a marked prime of a two-factor $v$ can itself be below $Y$. The omission changes the model by $1+o(1)$ since both factors exceed $X^z$. The squarefree cleanup is the same as B261; in an upper bound we may simply drop squarefreeness while omitting marked primes from the sifting congruences. With actual reduced roots at every disjoint marked and sieve prime, the nominal remaining exponent is $\theta_0-x$. Use fine fixed rectangles with level taken at the upper mark endpoint and sifting at the **smaller** cutoff in the rectangle for the upper. The variable ordinary block and the dyadic loss together cost $<.00015$ in exponent, by the [B258](pass-258.md) split with sufficiently small fixed error. Thus grouped errors remain inside $.6485$.

The limiting upper sieve multiplier in $V_D$ units is bounded by
\[
 F\!\left(\frac{\theta_0-x}{.648-x}\right)\frac{D_0}{.648-x}
 \le \frac{3.563D_0}{\theta_0-x}.
\]
Here the survival ratio concerns only fixed positive bands and keeps the actual small-prime product. With B261's two mark densities the common integral bound is
\[
 J=\frac{3.563D_0}{\theta_0}\log
 \frac{.540(\theta_0-.504)}{.504(\theta_0-.540)}<.09081.
\]
For the prime mark use $(2+o(1))J$; for the two-prime mark use $(1.496+o(1))\log(.540/z-1)J$. The two logs are below $.35587$ and $2.365$ by reducing arguments by powers of two to $[1,2]$ and using the first 30 positive odd-power log terms with the geometric tail. The displayed strict prices allow the fine rectangles, small block errors and true taper restoration.

Crucially the new depth ratio is **below $1.004$ everywhere**. The lower linear-sieve function vanishes there. The old AP price does not recover even a positive gross two-mark lower by this calculation after the detected dropouts are canceled. This is a limitation of that directed sieve, not a proof that the actual $U_2$ is zero. The $C_2-C_1$ contrast would remain due even if $U_2-U_1$ were proved positive.

**Mutual checks.** B2 checked the per-bin collision, global exponent, taper mass and one-sided compatible transfer. B1 checked the quotient-sieve direction including the omitted marks, the ordinary-profile multiplier and the two integral prices. Internal checks only. Signed: sun_r50_b1 and sun_r50_b2.
