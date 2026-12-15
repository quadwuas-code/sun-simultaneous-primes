# C041: Paid mixed terms for an actual same-input P2 test

**55/100 (+0).** Unconditional mixed terms and local moments; the off-diagonal **upper bound is open**. C1 replaces the moving square by a fixed small-prime filter and a pooled square; C2 proves inverse and truncation estimates. Both checked both parts. The resulting sufficient test concerns almost all inputs in the forward high half, not all inputs or prime pairs.

## C1. Keep the original triple shape, not the original coefficients

Use [C035](pass-035.md)'s second credit with $c=.20,\ y=.667,\ Y<n\le2Y,\ n/2<k\le n,\ p=n+k,\ Q=k^2+n$. The target $P_2(.20)$ counts genuine prime $p$ with $Q$ squarefree, at most two prime factors, all $\ge n^{.20}$. Set $R=Y^{.20}$. For the **upper** switch enlarge to $Q=q_1q_2q_3$, distinct increasing primes with $q_1\ge R,\ q_2>Y^{.667}$, retaining integer offsets. Take fixed $z\ge3$ and $b=\prod_{s\le z}s$ over primes. Restrict the switch by $(p,b)=1$, necessary on the prime rows for large $Y$.

Use [C039](pass-039.md)'s
$$
 \bar g_s=(s-2)/(s(s-1)),\quad \bar V(t)=\prod_{s<t}(1-\bar g_s),\quad
 u_s(n)=(1-f_s(n))/(1-\bar g_s),\quad
 F_b(n)=\prod_{s\mid b}u_s(n),\quad U_b=\prod_{s\mid b}(1-\bar g_s),
$$
where $f_s$ is C035's reduced-root fraction. Take the [B004 square](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef2d6e3d0a241b490a8182f8133f0d0ed8ec1eb8/research/pointwise-sieve/pass-004.md) at radius and cutoff $R$ with $\bar g_s$ **omitting** $s\mid b$, normalizer $G_b$. On the switched rows set $w(n,k)=(\sum_{a\mid p}\lambda_a)^2$, zero elsewhere. Define
$$
 S_n=\sum_k w(n,k),\qquad L=\frac{Y\bar V(R)}{2\log Y},\quad
 \kappa=\frac{M U_b}{G_b\bar V(R)},\quad
 \mu_n=\kappa(n/Y)L F_b(n),
$$
with C035's **actual integral** $M<.24489$. For fixed $z$, $\kappa<.4363$ eventually by C039's canonical normalizer bound $G_b\bar V(R)/U_b\ge.56145-o(1)$. The switched prime count in C035 is $\le S_n$. The weights on integer $p$ need not be bounded by one.

For fixed $a\bmod b$ and fixed $1\le u<v\le2$ we have
$$
 \sum_{\substack{uY<n\le vY\\n\equiv a\bmod b}} S_n
 =\frac{M U_b F_b(a)}{b G_b}\frac{(v^2-u^2)Y^2}{4\log Y}+o_z(YL).
$$
Indeed apply C039 with **these** thresholds, one bin, $D=.4$, fixed $b$. For clarity, the radial measure from [C035](pass-035.md) on the full high-half region now integrates to $(v^2-u^2)/4$: at $\rho=\sqrt Q/Y$ write $x=2\rho\{\sqrt Q\}$, so $2\rho\,d\rho\,d\{\sqrt Q\}=d\rho\,dx$ and $x/2<\rho\le x$ up to vanishing boundary strips. Keep the $Y$ cuts unchanged. The [C037](pass-037.md) rectangles have $Y^{.667}\ll B\ll Y^{.9}$ for $m=q_2\asymp B$, companion length $\asymp Y^2/B$. The C039 arithmetic large-sieve condition holds since $(bY^{.4})^2\ll_z Y^{.8}$; removing $q_1\mid d$ still costs $Y^{1.8+o(1)}$. The [C038](pass-038.md) conic exponents have $2(.4)<1,\ .4<.667,\ 2.5(.4)+.9<2$. The principal $b$ factor is exactly $U_b F_b(a)$, and B004 diagonalization gives $1/G_b$ on summing the other main terms. The grouped coefficients $\ll\tau(d)^4$ are independent of $n$ at fixed $Y,z$. This is **not** inserting pooled distribution into C035's $n$-dependent coefficients.

Write $\mathbb E_b$ for uniform averaging modulo $b$. By partition and positivity the same first moment with continuous multiplier $n/Y$ holds. Consequently
$$
 \frac{\sum_n S_n\mu_n}{YL^2}
 =\frac{\sum_n\mu_n^2}{YL^2}+o_z(1)
 =\tfrac73\kappa^2\mathbb E_b F_b^2+o_z(1).
$$
The actual diagonal $\sum_{n,k}w(n,k)^2\le Y^{2+o(1)}$ by B004 and divisor bounds. Thus, with **both rows at the same $n$**,
$$
 \frac{\sum_n(S_n-\mu_n)^2}{YL^2}
 =\frac{\sum_n\sum_{k\ne k'}w(n,k)w(n,k')}{YL^2}
   -\tfrac73\kappa^2\mathbb E_b F_b^2+o_z(1).
$$
This pays the mixed term without replacing either actual factor in the off-diagonal. There $Q-Q'=k^2-k'^2$ is compulsory.

## C2. Small local products and the limits in the right order

Let $F_n=V_n(n^{.20})/\bar V(R)$ with $V_n(t)=\prod_{s<t}(1-f_s(n))$. Then
$$
 \frac1Y\sum_n F_n^{\pm2}\longrightarrow\prod_s\mathbb E_s u_s^{\pm2}<\infty,\qquad
 \lim_{Y\to\infty}\frac1Y\sum_n |F_n-F_b(n)|^2
 =\prod_s\mathbb E_s u_s^2-\mathbb E_b F_b^2\ll 1/z .
$$
Indeed $u_2=1,\ u_3\ge1/2$, and for $s\ge5$, $u_s^{\pm1}\le1+1/s+O(1/s^2)$. The mean of $u_s$ is one by the count of $k$ with $k(k-1)\ne0$ at a unit $p$; both indicated local moments are $1+O(1/s^2)$. Freeze the top cutoff at $R$ with uniform relative error $o(1)$ by Mertens. Both signs of the product are $O(\log Y)$. Through $T=.1\log Y$ the period is $\le Y^{.2}$ eventually, so CRT pays the moments including multiplication by fixed $F_b$.

On $T<s<Y^{.08}$ the centered sum of $u_s-1$ has eighth moment $O(T^{-4}+Y^{-.36}(\log\log Y)^8)$: on a full period each surviving index occurs at least twice; the period of a term is $\le Y^{.64}$. Likewise from $Y^{.08}$ to $R$ the fourth moment is $O(Y^{-.16}+Y^{-.2}(\log\log Y)^4)$. These two sums give the remaining log-product up to $O(1/T)$ by Taylor expansion. The exceptional fraction at threshold $T^{-.1}$ in either sum is $O(T^{-3.2})$, negligible even against the squared supremum. This proves the limits, using the fixed mixed moment $\mathbb E_b F_b^2$ and the summable local second-order errors. The same argument applies with $.08$ as the final exponent.

## Sufficient off-diagonal price (not established)

It now suffices that
$$
 \limsup_{z\to\infty}\limsup_{Y\to\infty}
 \left[\frac{\sum_n\sum_{k\ne k'}w(n,k)w(n,k')}{YL^2}
       -\tfrac73\kappa^2\mathbb E_b F_b^2\right]\le0 .
$$
Indeed for fixed $\eta>0$ the fraction $F_n<\eta$ is $O(\eta^2)$; the fraction $|F_n-F_b|>.02\eta$ is $O(1/(z\eta^2))+o_z(1)$. Outside these sets $F_b/F_n\le1.02$ and $W_c=X'V_n(n^{.20})=(1+o(1))(n/Y)L F_n$. By the displayed variance identity and Chebyshev, the additional fraction with $S_n-\mu_n>.01W_c$ tends to zero in the indicated successive limits. Use the C035 ordinary-input credit $P_2(.20)+T_p/2>.0932 W_A$, $W_c/W_A\to.4$. Subtracting half the upper price leaves at least
$$
 \big(.0932-.2(.4363\cdot1.02+.01)-o(1)\big)W_A>.002W_A.
$$
Let $\eta$ tend to zero last. The **conditional** result is $P_2(.20)>.002W_A$ outside $o(Y)$ inputs. The assumption need not follow from the pooled mean or from local moments. No bound for the genuine paired upper, no conclusion for thin kernels and no primality of $Q$ are claimed.
