# B029: A shifted-profile correction and a conditional full-kernel estimate

**35/100 (+0).** Two active lines with mutual checks. Neither proves simultaneous primality for arbitrary inputs.

Use [B028](pass-028.md)'s high half $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$, $n=mr_0^2$ with $m$ squarefree. With [B001](pass-001.md)'s reduced-root fractions $f_\ell$, put $V(C)=\prod_{\ell<C}(1-f_\ell)$, $A=n^{.08}$, $W_A=X'V(A)$, $z=(X')^{1/28}$, $D=z^{1.3}$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$. As before $\mathcal U_j,\mathcal T_j$ require squarefree $Q$, $\Omega(Q)\le j$, and $P^-(Q)>D$, $P^-(Q)\ge A$ respectively.

## B1: An extra charge for sustained splitting

**Claim.** All sufficiently large $n$ with $m\le n^{.10}$ have $|\mathcal U_5|>.0036 W_D$. This enlarges the kernel range in B028 at the cost of a smaller constant. The full-kernel unconditional statement is still [B025](pass-025.md)'s six factors.

Take [B023](pass-023.md)'s profile at $B=.025$ along a putative sequence of failures. As before [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-020.md) precludes $\lambda=0$. Put $a=1.3/28$, $H=\int_0^a h$, and take $H\in[L,U]$ with $L=j/2000$, $U=L+.0005$, $0\le j\le142$, covering $[0,a+B]$. Set
$$
 C=a+B-L,\quad u=a+C,\quad T=.185,\quad b=.61,\quad \beta_0=\max(B,C-.0005)/2.
$$
[**B027**](pass-027.md) gives $F_0(t)=t+B-\int_0^t h=\int h(t+B-s)\,d\rho(s)$ a.e., with $\rho$ supported on $[0,B]$ and $0\le F_0\le2\beta$ everywhere, $\beta=\rho([0,B])$. Evaluating the bounds at $0,a$ yields $\beta\ge\beta_0$.

The B028 prefix envelope would allow the split mass to rise at the maximum rate from $a$ to $u$ and then continue at density one. But if the prefix inequality were saturated over a whole interval, $F_0$ would vanish there, forcing a gap in the shifted split mass as well. Charge this with
$$
 \psi(t)=.65\,t^{-2}\mathbf1_{[u,T]}(t),\qquad \Psi(t)=\int_t^\infty\psi(v)\,dv .
$$
Indeed Fubini gives
$$
 \int\psi(t) F_0(t)\,dt\ge\beta_0\int_{u+B}^T\psi(t)h(t)\,dt
$$
since on $[u+B,T]$ shifting the argument of $\psi$ back by any $B-s\in[0,B]$ can only increase it. Substituting the primitive expression for $F_0$ and interchanging again gives
$$
 \int_a^b h(t)\left(\Psi(t)+\beta_0\psi(t)\mathbf1_{[u+B,T]}(t)\right)dt
 \le \int_u^T\psi(t)(t-a+C)\,dt .
$$

Use B028's $w=6-\log_nQ/b-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+$, identical marked estimates on each cell and the same $.499,.999$ budgets. From each upper multiplier including its prefactor, subtract a lower bound on the bracket: $\Psi(r)$ for right endpoint $r$, plus $\beta_0\psi(r)$ only for cells contained in $[u+B,T]$. Take the nonnegative running maximum from the right as before and integrate against $1+\mathbf1_{[a,u]}$ on $[a,b]$. Add the last displayed right side, bounding its integrand by $.65(r-a+C)/l^2$ on each cell $[l,r]$ meeting $[u,T]$ in positive length. The resulting upper minus $.99717(6-2/b)$ is at most $-.01006605203110$ at $j=91$. Thus $\sum w>.010 W_D$ eventually; positive weights require $\mathcal U_5$ and are individually below $2.722$, proving the claim.

**Reproduction.** Use B025's integer code through the definition of `M,d`, then:
```js
for(let j=0n;j<=142n;j++) {
  const lo=7n*j,U=lo+7n,P=rec(U,720n);
  const b=8540n,cap=(A+350n-lo)*M,T=2590n*M,u=A*M+cap,be2=max(350n*M,cap-7n*M);
  let z=0n,V=0n;
  for(let i=M-1n;i>=0n;i--) {
    const l=A*M+(b-A)*i,r=l+(b-A);
    let mult=100000n*S;
    if(r<6972n*M){const q=P[N*(6986n*M-r)/(2n*A*M)];if(q<S)mult=up(S*S,S-q)}
    if(3n*l>d)mult=min(mult,up(S*2n*d,(13986n-2n*U)*M-r));
    if(mult===100000n*S)throw Error('no cover');
    let sub=r<T?(T-max(r,u))*d*S/(max(r,u)*T):0n;
    if(l>=u+350n*M&&r<=T)sub+=be2*d*S/(2n*r*r);
    if(r>=u&&l<T)z+=up(65n*(r-l)*(r-A*M+cap)*S,100n*l*l);
    V=max(V,up((b*M-l)*d*mult,b*M*l)-65n*sub/100n);
    z+=up(V*(b-A+max(0n,min(b-A,cap-(b-A)*i))),d);
  }
  z-=99717n*S*(6n*b-2n*D)/(100000n*b);
  certificate.push(z.toString());
}
console.log(certificate);
```

## B2: Split-prime count by a finite Poisson convolution, no kernel restriction

For all sufficiently large $n$, with [B027](pass-027.md)'s matched $\mathcal R=\mathcal T_4\setminus E_{.21}$, $M=\sum_{\mathcal R}\mu(Q)$ (Möbius), $T_3$ the count of exactly three factors there, $P$ the actual high-half prime-pair count, and [B024](pass-024.md)'s hypotheses:

* $\mathcal H_{.003}$ implies $|\mathcal T_2|>.16 W_A$;
* $\mathcal H_{.0005}$ implies $M+2P=|\mathcal R|-2T_3>.12 W_A$.

These are conditional, with **no** kernel restriction and no assumption of occurrence. They do not upper-bound $M+2T_3$.

Set $B=1/4$. Use B028's $\beta\ge1/K$; if $\lambda=0$ that pass already handles it. For $0<a_0<b_0$ and integer $j\ge1$ with $ja_0\ge B$ write $\nu=\mathbf1_{[a_0,b_0]} h(t)dt/t$, $E=\|\nu\|$. Then
$$
 \frac{E^j/j!}{\sum_{i=0}^{j-1}E^i/i!}\le Kj b_0 .
$$
Indeed B023's convolution yields for the Laplace transform $U(s)$ of its measure $\mu$ the identity
$$
 U(s)/U(1)=\exp\left(\int_0^\infty(e^{-st}-e^{-t})h(t)\frac{dt}t\right),\quad s>0.
$$
Hence $\mu=\sigma*\sum_{i\ge0}\nu^{*i}/i!$ with $\sigma$ positive and $i=0$ the unit atom. To see positivity, tilt by $e^{-t}/U(1)$; the resulting law is a sum of independent Poisson jumps of intensity $e^{-t}h(t)dt/t$ by this transform (split into bounded bands away from zero; the total expected sum is finite). Separate jumps in the indicated interval, then undo the tilt, absorbing constants into $\sigma$. Thus
$$
 \mu[0,B]\le\sigma[0,B]\sum_{i<j}E^i/i!,\qquad
 \lambda jb_0=\mu((B,B+jb_0])\ge\sigma[0,B]E^j/j!
$$
by exactly $j$ such jumps and $\sigma$ on $[0,B]$; there is no endpoint atom after a positive jump. Divide using $\mu[0,B]=\beta\lambda$. The quotient increases in $E$ by division by $E^j$.

B025's least-prime subtraction with endpoint $.08$ in place of $1.3/28$ and 1,000 equal cells $[.023,.08]$ gives parent $|\mathcal U_A|>.827 W_A$ even unconditionally (same full allowance $P^*$ recursion, $1-.000019(.08/.023)^2$ minus its excess sum equals $.82718707$ to rounding). Every $\Omega\ge3$ row has a prime factor of exponent $v\in[.08,.667]$. Split at $1/12,1/8,.25,.35$. Against $f_\ell$ in units $W_A$, multipliers for the first four bands are $1.346,1.507,2.767,7.49$ via B025's actual-prime square through $A$, evaluated at right endpoints $r$ with $1/(1-P^*_{\lfloor120(.499-r)/.16\rfloor})$. For $.35<v\le.667$ use B019's integer square with $Q$ sieved through $n^{.055}$ and $p$ through $n^{(.999-v)/2}$. By B001, $V(n^{.055})/V(A)\le(.08/.055)^2+o(1)$ and the mean $\log_n$ product is at most $2(.055)+o(1)$, giving
$$
 2(.08/.055)^2/(.999-.667-4(.055))<38 .
$$
Same BV and CRT errors.

Band mass uppers: $.08165$ by $2\log((1/12)/.08)$; next two $(.203,.057)$ for $K=.003$ or $(.108,.023)$ for $K=.0005$ by $j=3,2$ above; last two $.35K,.667K$ by $j=1$. Thus normalized $\Omega\ge3$ limsup is at most $.657444$ or $.350282$ respectively. Subtract once or twice from $.827$ as in B027 to conclude.
