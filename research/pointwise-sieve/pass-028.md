# B028: Five factors to a wider power, and a quantitative approximation to the sparse profile

**35/100 (+0).** B1 uses the budget left after the roughness floor to extend the five-factor range. B2 compares the whole splitting profile on intervals to the subpower formula with an explicit error; this gives explicit kernel ranges for two conditional tests. Jointly checked. No actual prime-pair lower bound is deduced on these ranges.

Use [B027](pass-027.md)'s $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $n=mr_0^2$ with $m$ squarefree, $X',z,D,A=n^{.08},W_A,W_D,\mathcal T_j$. Write $\mathcal U_j$ for the squarefree $Q$ with $P^-(Q)>D,\ \Omega(Q)\le j$ here. For the profile $h,\mu,\lambda$ and cutoff $B$ see [B023](pass-023.md); for $\rho,\beta,F_0,G$ see B027. We work throughout on subsequences with those limits.

## B1: Five factors through kernel exponent .08

For every sufficiently large $n$ with $m\le n^{.08}$, $|\mathcal U_5|>.005 W_D$. This widens B027's five-factor kernel range but at the lower floor $D$, with no upper on the remaining composites.

Use B023 with $B=.02$ on a putative sequence of failures; $\lambda=0$ again impossible by [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-020.md). Set $a=1.3/28$, $H=\int_0^a h$. B027's nonnegative $F_0$ gives $H\le a+B$, and therefore
$$
 \int_a^t h\le(t-a)+\min(t-a,a+B-H),\qquad t\ge a,
$$
using $h\le2$. Use [B025](pass-025.md)'s cells $L_j=j/400$, $U_j=L_j+.0025$ for $0\le j\le26$, covering this range. Work on B025's full squarefree $P^-(Q)>D$ population with $w=6-\log_n Q/b-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+$ and $b=.61$.

For each of 10,000 equal marker cells $[l,r]$ in $[a,b]$ take $(1-l/b)/l$ times the **smaller available** B025 multiplier at $r$: the conditional actual-prime bound if $r<.498$ and its denominator is positive, the integer bound if $3l>1$. These are choices of upper bound on a whole cell, not choices depending on an offset. In the latter case $D<R<\ell$ and $.999$ is used only for integer offsets; the former still costs $.499$. Take the running maximum **from the right** of the resulting cell bounds. By summation by parts the integral of this nonincreasing majorant against $h$ is bounded by its integral against density $1+\mathbf1_{[a,a+a+B-L_j]}$, by the preceding prefix inequality. The sliver from $D$ to $n^a$ is negligible as before.

The greatest normalized debit upper minus $.99717(6-2/b)$ is $-.01376007539365$ at $j=17$. Thus $\sum w>.0137W_D$ eventually and positivity requires $\Omega\le5$, each weight at most $6-2/b+o(1)<2.722$, proving the claim.

**Check:** replace B025's JavaScript from the final `for(let j=0n;j<=37n;j++)` onwards by

```js
for(let j=0n;j<=26n;j++) {
  const lo=35n*j,U=lo+35n,P=rec(U,720n);
  const b=8540n,cap=(A+280n-lo)*M;
  let z=0n,V=0n;
  for(let i=M-1n;i>=0n;i--) {
    const l=A*M+(b-A)*i,r=l+(b-A);
    let mult=100000n*S;
    if(r<6972n*M){const q=P[N*(6986n*M-r)/(2n*A*M)];if(q<S)mult=up(S*S,S-q)}
    if(3n*l>d)mult=min(mult,up(S*2n*d,(13986n-2n*U)*M-r));
    if(mult===100000n*S)throw Error('no cover');
    V=max(V,up((b*M-l)*d*mult,b*M*l));
    z+=up(V*(b-A+max(0n,min(b-A,cap-(b-A)*i))),d);
  }
  z-=99717n*S*(6n*b-2n*D)/(100000n*b);
  certificate.push(z.toString());
}
console.log(certificate);
```

## B2: The sparse profile with a positive kernel exponent

Here $m\le n^\eta$, $B=\eta/4>0$. If $\lambda>0$, B027 gives $|G-F_0|\le B$, $G(0)\in[0,2B]$, and
$$
 \beta G'=\beta-G+(G-F_0)
$$
almost everywhere, with $\beta=1/\lambda-1+B>0$. This equation holds also when $\beta<B$ by the same averaging identity. Compare to $I(t)=\beta(1-e^{-t/\beta})$ by the integrating factor $e^{t/\beta}$. Then $-B\le G-I\le2B$ and $-2B\le F_0-I\le3B$. Hence for every $t\ge0$,
$$
 -2B\le\int_0^t\big[h(v)-(1-e^{-v/\beta})\big]\,dv\le3B .
$$
In particular the excess on **any** interval is at most $5B$, without assuming smoothness of $h$.

Under [B024](pass-024.md)'s hypothesis $\mathcal H_K$ we have $\beta\ge1/K$. This is immediate for the $\lambda_n$ alternative. For real zeros with scaled distance tending to $x\in(0,K]$, B024's continuation at cutoff $n$ gives
$$
 0=\int_{[0,B]}e^{xs}\,d\rho(s)+\int_B^1e^{xs}\,ds-e^x/x
   =\int_{[0,B]}e^{xs}\,d\rho(s)-e^{xB}/x.
$$
Here we divided by $\lambda$; the upper support of $\rho$ gives $\beta\ge1/x$. Pass to one alternative on a subsequence. A limiting scaled distance zero gives $\lambda=0$ by C020. When $\lambda=0$, [C019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-019.md) and C020 already give $P\sim X'V(z)\ge W_A$ and $o(X'V(z))$ composites above $D$, so the conclusions below also hold then.

### Application to the actual signed sample

Use B027's $\mathcal R=\mathcal T_4\setminus E_{.21}$, $M=\sum_{\mathcal R}\mu(Q)$ (Möbius function), $T_3$ the count with exactly three factors there, $P$ the actual prime-pair count. For all sufficiently large $n$ with **$m\le n^{.00003}$**:
* Under $\mathcal H_{1.25}$, $|\mathcal T_2|>.006 W_A$.
* Under $\mathcal H_{.55}$, $M+2P=|\mathcal R|-2T_3>.004 W_A$.

Take $\eta=.00003$, and now write $a_A=.08$. The squarefree $A$-rough parent has normalized lower $>.98622$ by B027's B1 certificate at this $\eta$. Reuse B027's B2 capped weight $g_b$. Since $1-e^{-v/\beta}\le1-e^{-Kv}$, our cumulative bound gives $\int_0^c h(v)\,dv\le Kc^2/2+3B$. Partial summation from $c$ gives $\int_c^{a_A}h(v)\,dv/v\le K(a_A-c)+5B/c$. Thus the marker multipliers become
$$
 M_1(u)=\frac{\exp(K(a_A-c)+5B/c)}{1-Kc/2-3B/c},
 \quad c=\min(a_A,(.499-u)/2),\quad a_A\le u\le .498,
$$
$$
 M_2(u)=\frac1{(.999-u)/2-Ka_A^2/2-3B},
 \qquad .498<u\le b .
$$
The first denominator exceeds $.90$ since $c\in[.0005,.08]$; $\partial_c\log M_1\le-K+K/(2\cdot.90)<0$, so $M_1$ is nondecreasing in $u$, as is $M_2$. The same BV/CRT budgets as B027 apply.

On each of $[a_A,.498],[.498,b]$ use 10,000 equal cells $[l_i,r_i]$, $v_i=g_b(l_i)M_*(r_i)/l_i$, resetting $v_0=0$ before the first cell. Bound the normalized marker cost by summing
$$
 (r_i-l_i)v_i(1-e^{-K r_i}) + 5B(v_i-v_{i-1})_+ .
$$
This is B027's superlevel-interval estimate with excess $5B$ instead of $\eta$. With B024's exponential brackets the two total upper sums at $(K,b)=(1.25,.83),(.55,.82)$ are $.97973137,.49087791$ respectively, within $.000002$. Subtract the first once or the second twice from $.98622$ and apply B027's two row inequalities.

**Boundary.** This gives explicit kernel exponents, not effective starting values, and does not assert either hypothesis occurs. The second assertion forces a positive Möbius bias **if** no prime pairs occur under that hypothesis. It does not upper-bound $M+2T_3$ away from $|\mathcal R|$.
