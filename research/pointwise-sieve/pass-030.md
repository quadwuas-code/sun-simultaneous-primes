# B030: Five factors through kernel exponent .14, and a conditional signed saving

**35/100 (+0).** B1 sharpens the auxiliary distribution bound unconditionally. B2 combines the shifted profile with the actual determinant debit across explicit kernel ranges under a splitting hypothesis. Both seats checked the estimates. The latter result is about genuine prime pairs, but only under the extra hypothesis.

Use [B029](pass-029.md)'s high half $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$, $n=mr_0^2$ with $m$ squarefree. Keep its $V(C),A=n^{.08},W_A=X'V(A),z,D,W_D$. The sets $\mathcal U_j,\mathcal T_j$ require squarefree $Q$, $\Omega(Q)\le j$, and $P^-(Q)>D$, $P^-(Q)\ge A$ respectively.

## B1: Pricing the whole upper tail extends the five-factor range

All sufficiently large $n$ with $m\le n^{.14}$ have $|\mathcal U_5|>.002 W_D$. Use B029 unchanged except for $B=.035$, $j=0,\ldots,162$ in the $H$-cells, and this stronger [B024](pass-024.md) conditional recursion.

For the limiting auxiliary log-base-$D$ product $X$ on B029's profile subsequence put $S(y)=\Pr(X>y)$. By [B027](pass-027.md) its Laplace transform has jump intensity $h(at)\,dt/t$ on $(0,1]$, $a=1.3/28$. Differentiating gives
$$
 y\,d\Pr_X(y)=d\Pr_X*(h(at)\mathbf1_{(0,1]}\,dt)
$$
as measures; hence $X$ has a density away from 0. Locally in this argument fix $x=i/N>0$, $T=P_{\max(0,i-N)}$ from the established upper grid, $p_*=S(x)$. For a.e. $y\ge x$, $-yS'(y)\le 2(T-S(y))$ by restricting jumps to at most one, since $h\le2$ and $\Pr(X>y-1)\le T$. Thus $(T-S(y))/y^2$ is nonincreasing. Unless $T=0$ (trivial), $p_*<T$ since $S$ tends to zero. Integrate $S(y)\ge(T-(T-p_*)(y/x)^2)_+$ from $x$ onward:
$$
 \mathbb E[X\mathbf1_{X>x}]/x=p_*+x^{-1}\int_x^\infty S(y)\,dy
 \ge\frac23[p_*+T\sqrt{T/(T-p_*)}-T].
$$
The left side is at most $q=(N/i)\sum w_k P_{i-k}$ by B024's sorted-cell estimate (use 1 for nonpositive indices). Hence $4T^3\le(3q+2T-2p_*)^2(T-p_*)$. The right side decreases on $0\le p_*\le T$ so this improves the grid by bisection. No atom at a positive mesh point, so the same normalizer bound transfers. This is a bound on an auxiliary distribution, not on original row frequencies by a probabilistic model.

**Check:** use B029's final loop with `j<=162n` and every `350n` in that loop replaced by `490n`. In the [B025](pass-025.md) JavaScript preamble change the assignment to `P[i]` in `rec` to

```js
    const q=up(z*N,i*3900n),T=P[max(0n,i-N)];
    let lo=0n,hi=T;
    while(hi-lo>1n){
      const v=(lo+hi)/2n;
      if(4n*T**3n<=(3n*q+2n*T-2n*v)**2n*(T-v))lo=v;else hi=v;
    }
    P[i]=min(min(tail[i],P[i-1n]),hi);
```

Use the original $.99717$ rough coefficient in the final loop, irrespective of any improved rough output. Largest debit minus baseline $-.00617167246125$ at $j=0$. Thus the margin is $>.006$ and the positive cap $2.722$ gives the claim. No gain for unrestricted $m$ without additional hypotheses.

## B2: Paying the signed debit under a quantified hypothesis

Write $a_A=.08$, $\mathcal R=\mathcal T_4\setminus E_{.21}$ (no two different prime factors of $Q$ with product $\le n^{.21}$), $M=\sum_{\mathcal R}\mu(Q)$ (Möbius), $T_3$ the number of exactly-three-factor rows there, $P$ the actual count with $Q$ prime on the original high half. Keep [B024](pass-024.md)'s condition $\mathcal H_K$: for the input's own primitive quadratic character $\chi$ from [B023](pass-023.md), either
$$
 \lambda_n=\frac{L(1,\chi)\log n}{\sum_{d\le n}(1*\chi)(d)/d}\le\frac{K}{1+K}
 \quad\text{or}\quad
 L(\beta_\chi,\chi)=0,\quad \beta_\chi<1\text{ real},\quad (1-\beta_\chi)\log n\le K.
$$
For each line below, if **both** $m\le n^\eta$ and $\mathcal H_K$ hold, then for all sufficiently large such $n$
$$
 P>c_P W_A,\qquad M+2T_3<|\mathcal R|-2c_P W_A .
$$
Indeed $2P=|\mathcal R|-M-2T_3$ exactly. This is a conditional pointwise statement: neither the occurrence of $\mathcal H_K$ on unbounded inputs nor a saving under ordinary splitting is established.

| $\eta$ | $K$ | $c_P$ | rough lower | actual-prime cost | integer cost | center cost |
|---:|---:|---:|---:|---:|---:|---:|
| .00003 | .145 | .013 | .98622 | .06037770 | .64257073 | .26938971 |
| .00003 | .1 | .30 | .98622 | .04196569 | .45076603 | .18443940 |
| .005 | .1 | .05 | .827 | .03983883 | .50920161 | .22486497 |
| .01 | .08 | .13 | .827 | .03358253 | .43149791 | .23102967 |
| .02 | .05 | .15 | .827 | .02363825 | .30920259 | .33718048 |

All costs are in units of $W_A$, rounded here; the last three columns are reproducible below within $.000002$. Start with the squarefree $A$-rough population before the factor ceiling: [B027](pass-027.md) supplies the first two lower bounds and [B029](pass-029.md) the rest. Charge **every** composite by its least prime divisor $\ell$, $u=\log_n\ell\in[a_A,1]$, splitting the costs at $u=u_0$ and $.95$, with $u_0=.498$ for the first two lines and $.457$ otherwise. We give all profile-dependent changes to [C029](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3ee2f1e8fe77c6f9b44410179666d73ed727eb97/research/factor-geometry/pass-029.md)'s small-kernel proof. In particular we never substitute the subpower formula for a positive kernel exponent.

### Two profile bounds

Take $B=\eta/4$ in [B028](pass-028.md) on any sequence of failures. As there $\lambda=0$ is impossible, and $\beta=1/\lambda-1+B\ge1/K$. In particular $\lambda\le K/(1+K(1-B))$. Use $J(v)$ and $I(c,r)$ as upper bounds for $\int_0^v h$ and $\int_c^r h(t)\,dt/t$. On the first two lines use B028:
$$
 J(v)=Kv^2/2+3B,\qquad I(c,r)=K(r-c)+5B/c.
$$
On the other lines use instead the following estimate for $B\le c\le r$. Integrate B027's identity $F_0(t)=\int h(t+B-s)\,d\rho(s)\le t+B$ on $[c-B,r]$. For every $s\in[0,B]$ the shifted interval covers $[c,r]$, so
$$
 \int_c^r h(t)\,dt\le\frac{K}{2}((r+B)^2-c^2).
$$
By $h\le2$ up to $B$ and partial summation on $[c,r]$, valid choices here for $v\ge B$ are
$$
 J(v)=2B+K(v+B)^2/2,\qquad I(c,r)=K(r-c+B\log(r/c)+B+B^2/(2c)).
$$

### Two marker ranges

On $[a_A,u_0]$ use B028's actual-prime square with radius and cutoff $n^c$, $c=\min(a_A,(.499-u)/2)$. Take the multiplier
$$
 M_1(u)=\exp(I(c,a_A))/(1-H(c)),\qquad
 H(c)=\begin{cases}
 J(c)/c &\text{first two lines},\\
 2B/c+K(a_A+3B)/2 &\text{otherwise}.
 \end{cases}
$$
This uses Markov on the independent product, $H(c)\ge J(c)/c$ since $c\ge B$ in the second case. For $u_0<u\le.95$ use B024's integer square with radius $n^x$ on $p$, cutoff $n^e$ on $Q$, $x=(.999-u)/2$, $e=\min(x,a_A)$. Its multiplier is
$$
 M_2(u)=\exp(I(e,a_A))/(x-J(e)).
$$
Every denominator is positive and both multipliers are nondecreasing on their ranges: for the first two lines use B028's logarithmic derivative for $M_1$, otherwise $H$ increases as $c$ falls. For $M_2$, $J'(e)<1$ in all cases. The marker is larger than the integer radius; grouped BV and CRT errors are as in B024.

**Numerical check.** On each range $[l,r]$ separately use 10,000 equal cells $[l_i,r_i]$. For the first two lines take $v_i=M_*(r_i)/l_i$ and sum $(r_i-l_i)v_i(1-e^{-K r_i})+5B(v_i-v_{i-1})_+$ starting with $v_0=0$, as in B028. On the other lines take $v_i=M_*(r_i)$ and sum $(v_i-v_{i-1}) I(l_i,r)$ starting with $v_0=0$, by summing the tail bounds. Use B024's exponential brackets and B019's log brackets (first divide arguments above 2 repeatedly by 2, adding back the corresponding multiples of $\log 2$).

### Central debit on the actual rows

Use C029's center for $n^{.95}\le U\le n$ with exponent $x_0=.0275$. Its form count, fixed-prime averages, volume and mesh estimates are independent of the limiting profile. The large-prime correction to the class count uses [C027](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7a339dc41fca11bc120319d6b7780534d3733211/research/factor-geometry/pass-027.md)'s convolution, already valid without a kernel restriction. In the inverse normalizer the two auxiliary log products together now have mean at most $2J(x_0)+o(1)$ by the negligible anomalous-prime corrections of [C028](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/af2aadb11116ca56260704d25170f67a6c015987/research/factor-geometry/pass-028.md). The Euler majorant for the form count costs at most $\exp(I(x_0,1))+o(1)$ beyond the cutoff, and $V(n^{x_0})/V(A)\le\exp(I(x_0,a_A))+o(1)$. Thus C029's dyadic upper after summing at most $.05\log n/\log2+O(1)$ bins gives normalized limsup bounded by
$$
 \frac{.05\,K\exp(I(x_0,1)+I(x_0,a_A))}
 {(1+K(1-B))(x_0-2J(x_0))}.
$$
Subtract the three costs in each line from its rough lower. The resulting strict margins prove the claims by contradiction. These are alternative scopes, not additive counts. Stop for council.
